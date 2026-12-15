local slot0, slot1_0, slot2_0, slot3_0
slot0 = class("IslandWeatherSystem")
slot1_0 = 60
slot2_0 = 240
slot3_0 = 86400

slot0.Ctor = function(slot0, slot1)
	warning(tostring(slot0) .. "weatehr init")

	slot0.view = slot1
	slot0.TOD = GameObject.Find("/[MainBlock]/[Climat]/day/[Settings]/TOD_Timeline")
	slot0._inited = false

	if slot0.TOD then
		setActive(slot0.TOD, true)
	end

	if not slot0.TOD then
		warning("TOD_Timeline不存在 如果是室内场景 忽略这条警告")

		return
	end

	slot0.director = slot0.TOD:GetComponent(typeof(UnityEngine.Playables.PlayableDirector))
	slot0.speedComp = GetOrAddComponent(slot0.TOD, "TimelineSpeed")
	slot0.settingComp = GetOrAddComponent(slot0.TOD, "TODSettings")

	slot0:Init()
end

slot0.Init = function(slot0)
	local slot1
	slot1 = pg.island_set.island_time_rate.key_value_int

	assert(slot1 and slot1 > 0, "Invalid island time rate")

	slot0.gameDaySec = math.floor(slot3_0 / slot1)

	slot0.director:Stop()

	slot0.director.playOnAwake = false
	slot0.director.extrapolationMode = UnityEngine.Playables.DirectorWrapMode.Loop
	slot0._inited = true

	if slot0.settingComp.pauseOnEnterTime then
		slot0:PauseOnEnterTime()
	else
		slot0:Play()
	end
end

slot0.Play = function(slot0)
	local slot1
	if not slot0._inited then
		return
	end

	slot1 = slot0:GetFrame()

	if IsNil(slot0.director) then
		return
	end

	slot0.director.time = slot1 / slot1_0

	slot0.director:Play()
	slot0.speedComp:SetTimelineSpeed(slot2_0 / slot1_0 / slot0.gameDaySec)
end

slot0.PauseOnEnterTime = function(slot0)
	if not slot0._inited then
		return
	end

	slot0.director.time = slot0:GetFrame() / slot1_0

	slot0.director:Play()
	slot0.speedComp:SetTimelineSpeed(0)
end

slot0.GetFrame = function(slot0)
	local slot1
	if not slot0._inited then
		return 0
	end

	slot1 = pg.TimeMgr.GetInstance()

	return math.floor((slot1:GetServerTime() - slot1._sAnchorTime) % slot3_0 % slot0.gameDaySec / slot0.gameDaySec * slot2_0)
end

slot0.Dispose = function(slot0)
end

return slot0
