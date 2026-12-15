local slot0_0, slot1_0, slot2_0, slot3_0, slot4_0, slot5_0, slot6_0, slot7_0, slot8_0, slot9_0, slot10_0
pg = pg or {}
pg.NewGuideMgr = singletonClass("NewGuideMgr")
slot0_0 = pg.NewGuideMgr
slot0_0.ENABLE_GUIDE = true

require("Mgr/Guide/Include")

slot1_0 = true
slot2_0 = 0
slot3_0 = 1
slot4_0 = 2
slot5_0 = 3
slot6_0 = 4
slot7_0 = 5

slot8_0 = function(...)
	if not slot1_0 then
		return
	end

	print(...)
end

slot9_0 = function(slot0, slot1)
	slot0.players = {
		[GuideStep.TYPE_DOFUNC] = GuideDoFunctionPlayer.New(slot1),
		[GuideStep.TYPE_DONOTHING] = GuideDoNothingPlayer.New(slot1),
		[GuideStep.TYPE_FINDUI] = GuideFindUIPlayer.New(slot1),
		[GuideStep.TYPE_HIDEUI] = GuideHideUIPlayer.New(slot1),
		[GuideStep.TYPE_SENDNOTIFIES] = GuideSendNotifiesPlayer.New(slot1),
		[GuideStep.TYPE_SHOWSIGN] = GuideShowSignPlayer.New(slot1),
		[GuideStep.TYPE_STORY] = GuideStoryPlayer.New(slot1)
	}
end

slot10_0 = function(slot0)
	return Guide.New(require("GameCfg.guide.newguide.segments." .. slot0))
end

slot0_0.Init = function(slot0_1, slot1_1)
	slot0_1.sceneRecords = {}
	slot0_1.state = slot2_0

	LoadAndInstantiateAsync("ui", "NewGuideUI", function (slot0)
		slot0_1._go = slot0
		slot0_1._tf = slot0_1._go.transform

		slot0_1._go:SetActive(false)
		slot0_1._go.transform:SetParent(pg.UIMgr.GetInstance().OverlayToast, false)

		slot0_1.uiFinder = GuideUIFinder.New(slot0_1._tf)
		slot0_1.uiDuplicator = GuideUIDuplicator.New(slot0_1._tf:Find("target"))
		slot0_1.uiLoader = GuideUILoader.New(slot0_1._tf:Find("target"))
		slot0_1.uiFloatCollctor = GuideUIFloatCollector.New(slot0_1._tf:Find("target"))
		slot0_1.dialogueWindows = {
			[GuideStep.DIALOGUE_BLUE] = slot0_1._tf:Find("windows/window_1")
		}
		slot0_1.counsellors = {}
		slot0_1.state = slot3_0
		slot0_1.uiLongPress = GetOrAddComponent(slot0_1._tf:Find("BG/close_btn"), typeof(UILongPressTrigger))
		slot0_1.uiLongPress.longPressThreshold = 10

		slot9_0(slot0_1, slot0_1._tf)
		slot1_1()
	end, true, true)
end

slot0_0.PlayNothing = function(slot0)
	SetActive(slot0._go, true)
end

slot0_0.StopNothing = function(slot0)
	SetActive(slot0._go, false)
end

slot0_0.Play = function(slot0, slot1, slot2, slot3, slot4, slot5)
	if not slot0:CanPlay() then
		slot8_0("can not play guide " .. slot1)
		slot3()

		return
	end

	slot8_0("play guide : " .. slot1)

	slot0.currentGuideName = slot1

	slot0:PlayScript(slot10_0(slot1), slot2, slot3, slot4, slot5)
end

slot0_0._Play = function(slot0, slot1, slot2, slot3, slot4)
	slot0:PlayScript(Guide.New(slot1), slot2, slot3, slot4, onStep)
end

slot0_0.PlayScript = function(slot0_1, slot1, slot2, slot3_1, slot4, slot5_1)
	local slot6, slot10
	if not slot1 then
		slot8_0("should exist guide file ")
		slot3_1()

		return
	end

	slot0_1.OnFailed = slot4

	slot0_1:OnStart()

	slot6 = {}
	slot10 = slot2

	for slot10, slot11_1 in ipairs(slot1:GetStepsWithCode(slot10)) do
		local slot12_1
		slot12_1 = slot10

		table.insert(slot6, function (slot0_2)
			local slot1, slot2_2
			if slot0_1:IsStop() then
				return
			end

			slot1 = slot0_1.players[slot11_1:GetType()]
			slot2_2 = pg.TimeMgr.GetInstance():GetServerTime()

			slot1:Execute(slot11_1, function ()
				if slot5_1 then
					slot5_1(slot12_1, slot2_2)
				end

				slot0_2()
			end)

			slot0_1.player = slot1
		end)
	end

	seriesAsync(slot6, function ()
		slot0_1:OnEnd(slot3_1)
	end)
end

slot0_0.CanPlay = function(slot0)
	if pg.MsgboxMgr.GetInstance()._go.activeSelf or pg.NewStoryMgr.GetInstance():IsRunning() or not slot0_0.ENABLE_GUIDE or not slot0:IsLoaded() or slot0:IsPause() or slot0:IsBusy() then
		return false
	end

	return true
end

slot0_0.OnStart = function(slot0_1)
	pg.DelegateInfo.New(slot0_1)

	slot0_1.state = slot4_0

	pg.m02:sendNotification(GAME.START_GUIDE)
	slot0_1._go.transform:SetAsLastSibling()
	slot0_1._go:SetActive(true)
	slot0_1.uiLongPress.onLongPressed:AddListener(function ()
		slot0_1:Stop()
	end)
end

slot0_0.OnEnd = function(slot0, slot1)
	slot0.currentGuideName = nil

	slot0.uiLongPress.onLongPressed:RemoveAllListeners()
	pg.DelegateInfo.Dispose(slot0)

	slot0.state = slot3_0

	slot0:Clear()

	if slot1 then
		slot1()
	end
end

slot0_0.Pause = function(slot0)
	if slot0:IsBusy() then
		slot0.state = slot6_0

		SetActive(slot0._go, false)
	end
end

slot0_0.Resume = function(slot0)
	if slot0:IsPause() then
		slot0.state = slot4_0

		SetActive(slot0._go, true)
	end
end

slot0_0.Stop = function(slot0)
	if slot0.state ~= slot5_0 then
		if slot0.OnFailed then
			slot0.OnFailed()
		end

		slot0.state = slot5_0

		slot0.uiFinder:Clear()
		slot0.uiDuplicator:Clear()
		slot0.uiLoader:Clear()
		slot0.uiFloatCollctor:Clear()
		slot0:Clear()
	end
end

slot0_0.NextStep = function(slot0)
	if slot0.state == slot4_0 and slot0.player then
		slot0.player:NextOne()
	end
end

slot0_0.Clear = function(slot0)
	slot0.OnFailed = nil
	slot0.sceneRecords = {}

	slot0._go:SetActive(false)

	for slot4, slot5 in ipairs(slot0.players) do
		slot5:Clear()
	end

	if slot0.player then
		slot0.player = nil
	end

	pg.m02:sendNotification(GAME.END_GUIDE)
end

slot0_0.IsPause = function(slot0)
	return slot0.state and slot0.state == slot6_0
end

slot0_0.IsBusy = function(slot0)
	return slot0.state and slot0.state == slot4_0
end

slot0_0.IsLoaded = function(slot0)
	return slot0.state and slot2_0 < slot0.state
end

slot0_0.IsStop = function(slot0)
	return slot0.state and slot0.state == slot5_0
end

slot0_0.OnSceneEnter = function(slot0, slot1)
	if not slot0:IsLoaded() then
		return
	end

	if not table.contains(slot0.sceneRecords, slot1.view) then
		table.insert(slot0.sceneRecords, slot1.view)
	end

	if slot0.player then
		slot0.player:OnSceneEnter()
	end
end

slot0_0.OnSceneExit = function(slot0, slot1)
	if not slot0:IsLoaded() then
		return
	end

	if table.contains(slot0.sceneRecords, slot1.view) then
		table.removebyvalue(slot0.sceneRecords, slot1.view)
	end
end

slot0_0.ExistScene = function(slot0, slot1)
	return table.contains(slot0.sceneRecords, slot1)
end

slot0_0.GetCurrentGuideName = function(slot0)
	return slot0.currentGuideName
end

slot0_0.Exit = function(slot0)
	slot0:Clear()
	slot0.uiFinder:Clear()
	slot0.uiDuplicator:Clear()
	slot0.uiLoader:Clear()
	slot0.uiFloatCollctor:Clear()

	slot0.state = slot7_0
end
