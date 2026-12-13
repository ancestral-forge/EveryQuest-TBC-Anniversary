local previousEveryQuest = _G.EveryQuest
_G.EveryQuest = {}
dofile("EveryQuest/QuestRelations.lua")
local QuestRelations = _G.EveryQuest.QuestRelations
_G.EveryQuest = previousEveryQuest

local function assertArray(actual, expected, message)
	assert(#actual == #expected, (message or "array length mismatch") .. ": " .. #actual .. " ~= " .. #expected)
	for index, value in ipairs(expected) do
		assert(actual[index] == value, (message or "array mismatch") .. " at " .. index)
	end
end

local bundled = {
	[100] = {
		requiresAll = {90, 91, 90, 100, 0, 1.5, "92"},
		requiresAny = {80, 81, 80},
		breadcrumbs = {70, 90},
		exclusiveWith = {101, 101, 100},
		followUps = {110, 110, 100},
	},
	[120] = {requiresAll = {90}},
	[130] = {exclusiveWith = {131}},
}
local service = QuestRelations:Create(bundled, {getQuestieDB = function() return nil end})

local relations = service:Get(100)
assertArray(relations.requiresAll, {90, 91}, "requiresAll normalization")
assertArray(relations.requiresAny, {80, 81}, "requiresAny normalization")
assertArray(relations.breadcrumbs, {70, 90}, "breadcrumb normalization")
assertArray(relations.exclusiveWith, {101}, "exclusive normalization")
assertArray(relations.followUps, {110}, "follow-up normalization")
assert(relations.source == "bundled")

local reverse = service:Get(90)
assertArray(reverse.followUps, {100, 120}, "reverse follow-up index")
assert(reverse.source == "bundled")
assertArray(service:Get(131).followUps, {}, "exclusivity must not imply follow-up")

relations.requiresAll[1] = 999
relations.followUps[1] = 999
local fresh = service:Get(100)
assertArray(fresh.requiresAll, {90, 91}, "callers must receive fresh prerequisite arrays")
assertArray(fresh.followUps, {110}, "callers must receive fresh follow-up arrays")

local empty = service:Get(999)
assertArray(empty.requiresAll, {})
assertArray(empty.requiresAny, {})
assertArray(empty.breadcrumbs, {})
assertArray(empty.exclusiveWith, {})
assertArray(empty.followUps, {})
assert(empty.source == nil)

local queryCalls = 0
local queryResult = 201
local db = {
	Quest = {
		Get = function(questID, field)
			queryCalls = queryCalls + 1
			assert(field == "nextQuestInChain")
			assert(type(questID) == "number")
			return queryResult
		end,
	},
}
local oldAccessor, oldLibrary = _G.GetLibQuestieDB, _G.LibQuestieDB
local requests = 0
local function getLibrary(contract, addonName)
	requests = requests + 1
	assert(contract == 6 and addonName == "EveryQuest")
	return db
end
_G.GetLibQuestieDB = getLibrary
_G.LibQuestieDB = {Quest = {Get = function() return 999 end}}
local questie = QuestRelations:Create()

local fromQuestie = questie:Get(200)
assertArray(fromQuestie.followUps, {201})
assert(fromQuestie.source == "questie")
assertArray(questie:Get(200).followUps, {201})
assert(queryCalls == 1, "only valid Questie results should be cached")

queryResult = 0
assertArray(questie:Get(202).followUps, {}, "end of chain")
queryResult = 203
assertArray(questie:Get(202).followUps, {203})
assert(requests == 1, "reuse the negotiated library across quests")

local inlineCalls = queryCalls
local inline = questie:Get(300, {nextQuestInChain = 301})
assertArray(inline.followUps, {301})
assert(inline.source == "bundled")
assert(queryCalls == inlineCalls, "inline bundled follow-up must win over Questie")

local bothCalls = queryCalls
queryResult = 401
local both = QuestRelations:Create({[400] = {requiresAll = {399}}}):Get(400)
assertArray(both.requiresAll, {399})
assertArray(both.followUps, {401})
assert(both.source == "both")
assert(queryCalls == bothCalls + 1)

local function assertRetryableFailure(accessor, message)
	_G.GetLibQuestieDB = accessor
	local retry = QuestRelations:Create()
	assertArray(retry:Get(500).followUps, {}, message)
	_G.GetLibQuestieDB = getLibrary
	queryResult = 501
	assertArray(retry:Get(500).followUps, {501}, message .. " must remain retryable")
end

local function fail() error("provider unavailable") end
assertRetryableFailure(function() return nil, "refused" end, "refusal must not use legacy data")
assertRetryableFailure(false, "malformed accessor")
assertRetryableFailure(fail, "accessor error")
assertRetryableFailure(function() return "invalid" end, "malformed library")
assertRetryableFailure(function() return setmetatable({}, {__index = fail}) end, "field lookup error")
assertRetryableFailure(function() return {Quest = {Get = true}} end, "malformed query")
assertRetryableFailure(function() return {Quest = {Get = fail}} end, "query error")

_G.GetLibQuestieDB = nil
local legacy = QuestRelations:Create()
assertArray(legacy:Get(510).followUps, {999}, "pre-contract-6 library")
_G.LibQuestieDB = nil
assertRetryableFailure(nil, "absent QuestieDB")

local retry = QuestRelations:Create()
queryResult = nil
assertArray(retry:Get(520).followUps, {}, "nil QuestieDB answer")
queryResult = 521
assertArray(retry:Get(520).followUps, {521}, "nil QuestieDB answer must not be cached")

local invalidQuestIDs = {
	"530",
	{},
	false,
	0,
	-1,
	1.5,
	0 / 0,
	math.huge,
	16777216,
}
for index, invalidQuestID in ipairs(invalidQuestIDs) do
	queryResult = invalidQuestID
	local invalidService = QuestRelations:Create()
	local questID = 530 + index
	assertArray(invalidService:Get(questID).followUps, {}, "invalid Questie ID must fail open")
	queryResult = questID + 100
	assertArray(invalidService:Get(questID).followUps, {questID + 100}, "invalid Questie ID must remain retryable")
end

queryResult = 600
local selfService = QuestRelations:Create()
assertArray(selfService:Get(600).followUps, {}, "direct Questie self-edge must be rejected")
queryResult = 601
assertArray(selfService:Get(600).followUps, {601}, "rejected self-edge must not be cached")

local callsBeforeInvalidCurrent = queryCalls
assertArray(questie:Get("700").followUps, {})
assertArray(questie:Get(700.5).followUps, {})
assert(queryCalls == callsBeforeInvalidCurrent, "invalid current quest IDs must not query Questie")

_G.GetLibQuestieDB, _G.LibQuestieDB = oldAccessor, oldLibrary
print("Quest relations tests passed.")
