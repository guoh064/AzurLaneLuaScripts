local slot5, slot0_0, slot1_0, slot2_0, slot3_0, slot4_0, slot6_0
slot0_0 = rawget
slot1_0 = UnityEngine.Time
slot2_0 = tolua.gettime
slot3_0 = {
	maximumDeltaTime = 0.3333333,
	frameCount = 1,
	time = 0,
	fixedDeltaTime = 0,
	timeScale = 1,
	unscaledTime = 0,
	timeSinceLevelLoad = 0,
	realtimeSinceStartup = 0,
	unscaledDeltaTime = 0,
	deltaTime = 0,
	fixedTime = 0
}
slot4_0 = {}

slot4_0.fixedDeltaTime = function(slot0)
	slot3_0.fixedDeltaTime = slot0
	slot1_0.fixedDeltaTime = slot0
end

slot4_0.maximumDeltaTime = function(slot0)
	slot3_0.maximumDeltaTime = slot0
	slot1_0.maximumDeltaTime = slot0
end

slot4_0.timeScale = function(slot0)
	slot3_0.timeScale = slot0
	slot1_0.timeScale = slot0
end

slot4_0.captureFramerate = function(slot0)
	slot3_0.captureFramerate = slot0
	slot1_0.captureFramerate = slot0
end

slot4_0.timeSinceLevelLoad = function(slot0)
	slot3_0.timeSinceLevelLoad = slot0
end

slot3_0.__index = function(slot0, slot1)
	local slot2
	slot2 = slot0_0(slot3_0, slot1)

	if slot2 then
		return slot2
	end

	return slot1_0:__index(slot1)
end

slot3_0.__newindex = function(slot0, slot1, slot2)
	local slot3
	slot3 = slot0_0(slot4_0, slot1)

	if slot3 then
		return slot3(slot2)
	end

	error(string.format("Property or indexer `UnityEngine.Time.%s' cannot be assigned to (it is read only)", slot1))
end

slot5 = {}
slot6_0 = 1

slot5.SetDeltaTime = function(slot0, slot1, slot2)
	local slot3
	slot3 = slot3_0
	slot3.deltaTime = slot1
	slot3.unscaledDeltaTime = slot2
	slot6_0 = slot6_0 - 1

	if slot6_0 == 0 and slot1_0 then
		slot3.time = slot1_0.time
		slot3.timeSinceLevelLoad = slot1_0.timeSinceLevelLoad
		slot3.unscaledTime = slot1_0.unscaledTime
		slot3.realtimeSinceStartup = slot1_0.realtimeSinceStartup
		slot3.frameCount = slot1_0.frameCount
		slot6_0 = 1000000
	else
		slot3.time = slot3.time + slot1
		slot3.realtimeSinceStartup = slot3.realtimeSinceStartup + slot2
		slot3.timeSinceLevelLoad = slot3.timeSinceLevelLoad + slot1
		slot3.unscaledTime = slot3.unscaledTime + slot2
	end
end

slot5.SetFixedDelta = function(slot0, slot1)
	slot3_0.deltaTime = slot1
	slot3_0.fixedDeltaTime = slot1
	slot3_0.fixedTime = slot3_0.fixedTime + slot1
end

slot5.SetFrameCount = function(slot0)
	slot3_0.frameCount = slot3_0.frameCount + 1
end

slot5.SetTimeScale = function(slot0, slot1)
	slot3_0.timeScale = slot1
	slot1_0.timeScale = slot1

	return slot3_0.timeScale
end

slot5.GetTimestamp = function(slot0)
	return slot2_0()
end

UnityEngine.Time = slot5

setmetatable(slot5, slot3_0)

if slot1_0 ~= nil then
	slot3_0.maximumDeltaTime = slot1_0.maximumDeltaTime
	slot3_0.timeScale = slot1_0.timeScale
end

return slot5
