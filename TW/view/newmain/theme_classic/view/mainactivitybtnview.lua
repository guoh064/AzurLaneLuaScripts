local slot0_0
slot0_0 = class("MainActivityBtnView", import("...base.MainBaseView"))

slot0_0.Ctor = function(slot0, slot1, slot2)
	slot0_0.super.Ctor(slot0, slot1, slot2)

	slot0.initPos = nil
	slot0.isInit = nil
	slot0.actBtnTpl = slot1:Find("actBtn")
	slot0.linkBtnTopFoldableHelper = MainFoldableHelper.New(slot0._tf.parent:Find("link_top"), Vector2(0, 1))
	slot0.checkNotchRatio = NotchAdapt.CheckNotchRatio

	slot0:InitBtns()
	slot0:Register()
end

slot0_0.GetActivityBtnList = function()
	return {
		MainActSummaryBtn,
		MainCoreActivityBtn,
		MainActEscortBtn,
		MainActMapBtn,
		MainActBossBtn,
		MainActBackHillBtn,
		MainActAtelierBtn,
		MainLanternFestivalBtn,
		MainActBossRushBtn,
		MainActAprilFoolBtn,
		MainActMedalCollectionBtn,
		MainActSenranBtn,
		MainActBossSingleBtn,
		MainActLayerBtn,
		MainActDreamlandBtn,
		MainActBoatAdBtn,
		MainActBlackFridaySalesBtn,
		MainActToLoveBtn,
		MainActHolidayVillaBtn,
		MainCoreActivityBtn2,
		MainCoreActivityBtn3,
		MainActRemasterBtn,
		MainActRemasterActivaingBtn,
		MainActRemasterMapBtn
	}
end

slot0_0.GetSpecailBtns = function()
	return {
		MainActInsBtn,
		MainActTraingCampBtn,
		MainActRefluxBtn,
		MainActNewServerBtn,
		MainActDelegationBtn,
		MainIslandActDelegationBtn,
		MainVoteEntranceBtn,
		MainActCompensatBtn,
		MainManualsBtn
	}
end

slot0_0.InitBtns = function(slot0)
	slot0.activityBtns = {}

	for slot4, slot5 in ipairs(slot0_0.GetActivityBtnList()) do
		if slot4 == 1 then
			table.insert(slot0.activityBtns, slot5.New(slot0.actBtnTpl, slot0.event, true))
		elseif slot4 == 2 then
			table.insert(slot0.activityBtns, slot5.New(slot0.actBtnTpl, slot0.event, false))
		else
			table.insert(slot0.activityBtns, slot5.New(slot0.actBtnTpl, slot0.event))
		end
	end

	slot0.specailBtns = {}

	for slot4, slot5 in ipairs(slot0_0.GetSpecailBtns()) do
		table.insert(slot0.specailBtns, slot5.New(slot0._tf, slot0.event))
	end

	if pg.SdkMgr.GetInstance():CheckAudit() then
		slot0.specailBtns = {
			MainActTraingCampBtn.New(slot0._tf, slot0.event)
		}
	end
end

slot0_0.Register = function(slot0_1)
	slot0_1:bind(GAME.REMOVE_LAYERS, function (slot0, slot1)
		slot0_1:OnRemoveLayer(slot1.context)
	end)
	slot0_1:bind(GAME.REQ_NEW_INSTAGRAM_DATA_DONE, function (slot0)
		slot0_1:OnInstagramDataUpdate()
	end)
	slot0_1:bind(MiniGameProxy.ON_HUB_DATA_UPDATE, function (slot0)
		slot0_1:Refresh()
	end)
	slot0_1:bind(GAME.SEND_MINI_GAME_OP_DONE, function (slot0)
		slot0_1:Refresh()
	end)
	slot0_1:bind(GAME.GET_FEAST_DATA_DONE, function (slot0)
		slot0_1:Refresh()
	end)
	slot0_1:bind(GAME.FETCH_VOTE_INFO_DONE, function (slot0)
		slot0_1:Refresh()
	end)
	slot0_1:bind(GAME.ZERO_HOUR_OP_DONE, function (slot0)
		slot0_1:Refresh()
	end)
	slot0_1:bind(CompensateProxy.UPDATE_ATTACHMENT_COUNT, function (slot0)
		slot0_1:Refresh()
	end)
	slot0_1:bind(CompensateProxy.All_Compensate_Remove, function (slot0)
		slot0_1:Refresh()
	end)
end

slot0_0.GetBtn = function(slot0, slot1)
	for slot5, slot6 in ipairs(slot0.activityBtns) do
		if isa(slot6, slot1) then
			return slot6
		end
	end

	for slot5, slot6 in ipairs(slot0.specailBtns) do
		if isa(slot6, slot1) then
			return slot6
		end
	end

	return nil
end

slot0_0.OnRemoveLayer = function(slot0, slot1)
	local slot2
	slot2 = nil

	if slot1.mediator == LotteryMediator then
		slot2 = slot0:GetBtn(MainActLotteryBtn)
	elseif slot1.mediator == InstagramMainMediator then
		slot2 = slot0:GetBtn(MainActInsBtn)
	end

	if slot2 and slot2:InShowTime() then
		slot2:OnInit()
	end
end

slot0_0.OnInstagramDataUpdate = function(slot0)
	local slot1
	slot1 = slot0:GetBtn(MainActInsBtn)

	if slot1 and not IsNil(slot1._tf) and slot1:InShowTime() then
		slot1:OnInit()
	end
end

slot0_0.Init = function(slot0)
	slot0:Flush()

	slot0.isInit = true
end

slot0_0.FilterActivityBtns = function(slot0)
	local slot1, slot2
	slot1 = {}
	slot2 = {}

	for slot6, slot7 in ipairs(slot0.activityBtns) do
		if slot7:InShowTime() then
			table.insert(slot1, slot7)
		else
			table.insert(slot2, slot7)
		end
	end

	table.sort(slot1, CompareFuncs({
		function (slot0)
			return slot0.config.group_id
		end
	}))

	return slot1, slot2
end

slot0_0.FilterSpActivityBtns = function(slot0)
	local slot1, slot2
	slot1 = {}
	slot2 = {}

	for slot6, slot7 in ipairs(slot0.specailBtns) do
		if slot7:InShowTime() then
			table.insert(slot1, slot7)
		else
			table.insert(slot2, slot7)
		end
	end

	return slot1, slot2
end

slot0_0.Flush = function(slot0_1)
	local slot1, slot2, slot3, slot4, slot5, slot7, slot8, slot6_1
	if slot0_1.checkNotchRatio ~= NotchAdapt.CheckNotchRatio then
		slot0_1.checkNotchRatio = NotchAdapt.CheckNotchRatio
		slot0_1.initPos = nil
	end

	slot1, slot2 = slot0_1:FilterActivityBtns()

	for slot6_1, slot7 in ipairs(slot1) do
		slot7:Init(slot6_1)
	end

	for slot6_1, slot7 in ipairs(slot2) do
		slot7:Clear()
	end

	slot3 = #slot1
	slot4 = slot3 <= 3
	slot5 = slot4 and 1 or 0.85
	slot6_1 = slot4 and 390 or 420
	slot0_1._tf.localScale = Vector3(slot5, slot5, 1)
	slot0_1.initPos = slot0_1.initPos or slot0_1._tf.localPosition

	onNextTick(function ()
		if not IsNil(slot0_1._tf) then
			slot0_1._tf.localPosition = Vector3(slot0_1.initPos.x, slot6_1, 0)
		end
	end)

	slot7, slot8 = slot0_1:FilterSpActivityBtns()

	for slot12, slot13 in pairs(slot7) do
		slot13:Init(not slot4, math.max(slot3 - 4, 0))
	end

	for slot12, slot13 in pairs(slot8) do
		slot13:Clear()
	end
end

slot0_0.Refresh = function(slot0)
	if not slot0.isInit then
		return
	end

	slot0:Flush()

	for slot4, slot5 in ipairs(slot0.specailBtns) do
		if slot5:InShowTime() then
			slot5:Refresh()
		end
	end
end

slot0_0.Disable = function(slot0)
	for slot4, slot5 in ipairs(slot0.specailBtns) do
		if slot5:InShowTime() then
			slot5:Disable()
		end
	end
end

slot0_0.Dispose = function(slot0)
	slot0_0.super.Dispose(slot0)
	slot0.linkBtnTopFoldableHelper:Dispose()

	for slot4, slot5 in ipairs(slot0.activityBtns) do
		slot5:Dispose()
	end

	for slot4, slot5 in ipairs(slot0.specailBtns) do
		slot5:Dispose()
	end

	slot0.specailBtns = nil
	slot0.activityBtns = nil
end

slot0_0.Fold = function(slot0, slot1, slot2)
	slot0_0.super.Fold(slot0, slot1, slot2)
	slot0.linkBtnTopFoldableHelper:Fold(slot1, slot2)
end

slot0_0.GetDirection = function(slot0)
	return Vector2(1, 0)
end

return slot0_0
