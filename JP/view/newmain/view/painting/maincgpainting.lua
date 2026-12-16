local slot3, slot0_0, slot1_0, slot2_0
slot0_0 = class("MainCGPainting", import(".MainBasePainting"))
slot1_0 = 1
slot2_0 = 2
slot3 = 3

slot0_0.Ctor = function(slot0, slot1, slot2)
	slot0_0.super.Ctor(slot0, slot1, slot2)

	slot0.cgContainer = slot1:Find("cg")
	slot0.effectContainer = slot1:Find("effect")
	slot0.uiCamera = GameObject.Find("UICamera"):GetComponent(typeof(Camera))
end

slot0_0.GetPaintingName = function(slot0)
	return slot0.paintingName
end

slot0_0.OnLoad = function(slot0_1, slot1_1)
	local slot3
	slot3 = slot0_1.ship

	SplitPackConst.DownloadByLuaArr(slot3:GetResource(), function ()
		slot0_1:loadingPainting(slot1_1)
	end)
end

slot0_0.loadingPainting = function(slot0_1, slot1_1)
	local slot3, slot4, slot5, slot7, slot2_1, slot6_1
	slot2_1 = slot0_1:GetPaintingName()
	slot3 = slot0_1.ship:getCgConfig("main_offset")
	slot4 = tonumber(slot0_1.ship:getCgConfig("tag"))
	slot5 = Vector3(slot3[1], slot3[2], 0)
	slot6_1 = Vector3(slot3[3], slot3[3], slot3[3])

	if slot4 == slot1_0 then
		-- Nothing
	elseif slot4 == slot2_0 then
		slot7 = SpinePainting.GenerateData({
			ship = slot0_1.ship,
			position = slot5,
			parent = slot0_1.cgContainer,
			effectParent = slot0_1.effectContainer
		})

		slot0_1:ClearScalePart()
		SpinePainting.New(slot7, function (slot0)
			if slot0_1.loadPaintingName and slot0_1.loadPaintingName ~= slot2_1 then
				slot0:Dispose()

				return
			end

			if not slot0_1.spinePainting then
				slot0_1.spinePainting = slot0
			end

			slot0_1.loadPaintingName = slot2_1
			slot0_1.loadPaintingTF = slot0:GetSpineTransform()
			slot0_1.loadPaintingTF.localScale = slot6_1

			if slot1_1 then
				slot1_1(slot0_1)
			end
		end)
	end
end

slot0_0.OnClick = function(slot0)
	slot0:TriggerEvent("main_" .. math.random(1, slot0.ship.mainVoiceCount))
end

slot0_0.TriggerEventAtFirstTime = function(slot0)
end

slot0_0.DisplayWord = function(slot0, slot1)
	slot0:OnStartChatting()

	slot2, slot3, slot4 = slot0.ship:GetCvMainVoiceData()

	if not slot4 or slot4 == nil or slot4 == "" or slot4 == "nil" then
		slot0:OnEndChatting()
		slot0:OnDisplayWordEnd()

		return
	end

	slot0:emit(MainWordView.SET_CONTENT, slot1, slot4)
	slot0:PlayCvAndAnimation(slot2, slot3, slot4)
end

slot0_0.OnDisplayWorld = function(slot0, slot1)
	slot2 = pg.AssistantInfo.GetAssistantEvents(slot1)

	if slot0.spinePainting then
		-- Nothing
	end
end

slot0_0.OnDisplayWordEnd = function(slot0)
	slot0_0.super.OnDisplayWordEnd(slot0)

	if slot0.spinePainting then
		slot0.spinePainting:SetEmptyAction(1)
		slot0.spinePainting:displayWord(false)
	end
end

slot0_0.PlayCvAndAnimation = function(slot0_1, slot1_1, slot2_1, slot3)
	local slot4_1
	if getProxy(ContextProxy):getContextByMediator(NewShipMediator) then
		slot0_1:OnEndChatting()

		return
	end

	slot4_1 = -1

	seriesAsync({
		function (slot0_2)
			local slot1
			slot1 = pg.CriMgr.GetInstance()

			slot1:playCueSheetVoice(slot1_1, slot2_1, false, function (slot0)
				local slot1, slot2
				slot1 = slot0_1
				slot2 = slot1

				if not slot1.IsUnload(slot2) then
					slot1 = slot0_1
					slot2 = slot1

					if slot1.IsExited(slot2) then
						if slot0 then
							slot1 = pg.CriMgr.GetInstance()
							slot2 = slot1

							slot1.StopPlaybackInfoForce(slot2, slot0)
						end

						return
					end
				end

				slot0_1.cvLoader._currentVoice = slot0 and slot0.playback
				slot1 = slot0 and slot0:GetLength() / 1000
				slot4_1 = slot1 or 5

				slot0_2()
			end)
		end,
		function (slot0)
			slot0_1:StartChatAnimtion(slot4_1, slot0)
		end
	}, function ()
		slot0_1:OnDisplayWordEnd()
	end)
end

slot0_0.OnTimerTriggerEvent = function(slot0)
	if slot0:OnEnableTimerEvent() then
		slot0:TriggerEvent("main_" .. math.random(1, slot0.ship.mainVoiceCount))
	end
end

slot0_0.GetPaintingTransform = function(slot0)
	return slot0.loadPaintingTF
end

slot0_0.GetPartStateType = function(slot0)
	return MainPaintingView.STATE_CG
end

slot0_0.Unload = function(slot0)
	slot0_0.super.Unload(slot0)
end

slot0_0.OnUnload = function(slot0)
	if slot0.spinePainting then
		slot0.spinePainting:Dispose()

		slot0.spinePainting = nil
	end
end

slot0_0.Dispose = function(slot0)
	slot0_0.super.Dispose(slot0)
end

return slot0_0
