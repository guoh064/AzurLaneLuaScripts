local slot0_0, slot1_0, slot2_0
slot0_0 = class("CourtYardBGMAgent", import(".CourtYardAgent"))
slot1_0 = 0
slot2_0 = 1

slot0_0.Ctor = function(slot0, slot1)
	slot0_0.super.Ctor(slot0, slot1)

	slot0.recoders = {}
	slot0.playName = nil
	slot0.waitForStop = false
	slot0.defaultBgm = slot0:GetDefaultBgm()

	slot0:PlayVoice(slot0.defaultBgm)
end

slot0_0.Play = function(slot0_1, slot1, slot2_1)
	if not slot1 or slot1 == "" then
		return
	end

	slot2_1 = slot2_1 or slot1_0

	if not slot0_1.recoders[slot1] then
		slot0_1.recoders = {}

		slot0_1:PlayVoice(slot1, function (slot0)
			if slot2_1 == slot2_0 then
				slot0_1:HandlePlayOnce(slot0)
			end
		end)
	end

	slot0_1.recoders[slot1] = (slot0_1.recoders[slot1] or 0) + 1
end

slot0_0.HandlePlayOnce = function(slot0, slot1)
	slot0:AddTimerToStopBgm(long2int(slot1.length) * 0.001)
end

slot0_0.AddTimerToStopBgm = function(slot0_1, slot1)
	slot0_1.waitForStop = true
	slot0_1.timer = Timer.New(function ()
		slot0_1:Reset()

		slot0_1.waitForStop = false
	end, slot1, 1)

	slot0_1.timer:Start()
end

slot0_0.RemoveTimer = function(slot0)
	if slot0.timer then
		slot0.timer:Stop()

		slot0.timer = nil
	end
end

slot0_0.Stop = function(slot0, slot1)
	if slot0.waitForStop then
		return
	end

	if not slot0.recoders[slot1] then
		return
	end

	slot0.recoders[slot1] = slot0.recoders[slot1] - 1

	if slot0.recoders[slot1] == 0 then
		slot0:Reset()
	end
end

slot0_0.Reset = function(slot0)
	slot0.recoders = {}

	slot0:PlayVoice(slot0.defaultBgm)
end

slot0_0.PlayVoice = function(slot0, slot1_1, slot2_1)
	local slot4
	if slot0.playName == slot1_1 then
		return
	end

	slot4 = CriWareMgr.Inst

	slot4:PlayBGM("bgm-" .. slot1_1, CriWareMgr.CRI_FADE_TYPE.FADE_INOUT, function (slot0)
		if slot0 == nil then
			warning("Missing BGM :" .. (slot1_1 or "NIL"))
		elseif slot2_1 then
			slot2_1(slot0.cueInfo)
		end
	end)

	slot0.playName = slot1_1
end

slot0_0.Clear = function(slot0)
	slot0:RemoveTimer()

	slot0.recoders = {}
	slot0.playName = nil
	slot0.waitForStop = false

	pg.CriMgr.GetInstance():StopBGM()
end

slot0_0.Dispose = function(slot0)
	slot0:Clear()

	slot0.recoders = nil

	slot0:RemoveTimer()
end

return slot0_0
