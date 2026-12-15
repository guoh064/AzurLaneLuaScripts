local slot0_0
slot0_0 = class("CommissionInfoLayer", import("...base.BaseUI"))

slot0_0.getUIName = function(slot0)
	if getProxy(SettingsProxy):IsMellowStyle() then
		return "CommissionInfoUI4Mellow"
	else
		return "CommissionInfoUI"
	end
end

slot0_0.getResource = function(slot0)
	local slot2_1
	slot2_1 = function(slot0, slot1)
		if noEmptyStr(slot1) and not table.contains(slot0, slot1) then
			table.insert(slot0, slot1)
		end
	end

	return ResPathSupport.MergeLuaArr({
		"ui/commissioninfoui4mellow",
		"ui/commissioninfoui",
		"ui/CommissionInfoUI4Mellow_atlas",
		"ui/commissioninfoui_atlas"
	}, (function ()
		slot0 = {}

		table.insert(slot0, Item.getConfigData(getProxy(NavalAcademyProxy):GetClassVO():GetResourceType()).icon)

		return slot0
	end)(), (function ()
		local slot6, slot7, slot8, slot9, slot10, slot11, slot0_2, slot1_2, slot2_2, slot3_2, slot4_2, slot5_2
		slot0_2 = {}
		slot1_2 = {}

		slot2_2 = function(slot0)
			slot2_1(slot0_2, slot0)
		end

		slot3_2 = function(slot0)
			local slot1, slot2
			slot1 = ipairs
			slot2 = slot0 or {}

			for slot4, slot5 in slot1(slot2) do
				slot2_2(slot5)
			end
		end

		slot4_2 = function(slot0)
			local slot1, slot2
			slot3_2(ResPathSupport.GetPaintingSquareIconListByPaintingName(slot0:getPainting()))
			slot3_2(ResPathSupport.GetPaintingShipYardIconListByPaintingName(slot0:getPainting()))
			slot2_2(string.format(ResPathSupport.ConstPath.BG.ShipCard, slot0:rarity2bgPrint()))

			slot1, slot2 = slot0:GetFrameAndEffect()

			slot2_2(ResPathSupport.CombinePath(ResPathSupport.ConstPath.UI.Effect, slot2))
		end

		slot5_2 = function(slot0)
			Drop.Change(slot0)

			if slot0.type == DROP_TYPE_SHIP then
				slot4_2(Ship.New({
					configId = slot0.id,
					skin_id = slot0.skinId,
					propose = slot0.propose
				}))
			else
				slot2_2(slot0:getIcon())
			end
		end

		slot6 = function(slot0)
			local slot1, slot2, slot3
			slot1 = slot0.template

			slot2_2("eventtype/" .. slot1.icon)

			slot2 = ipairs
			slot3 = slot1.ship_type or {}

			for slot5, slot6 in slot2(slot3) do
				slot1_2[slot6] = true
			end

			slot2 = ipairs
			slot3 = slot1.drop_display or {}

			for slot5, slot6 in slot2(slot3) do
				slot5_2({
					type = slot6.type,
					id = slot6.id,
					count = slot6.nums
				})
			end

			if slot1.special_drop and slot1.special_drop.type then
				slot5_2({
					type = slot1.special_drop.type,
					id = slot1.special_drop.id,
					count = slot1.special_drop.nums
				})
			end

			slot2 = ipairs
			slot3 = slot0:getShipList() or {}

			for slot5, slot6 in slot2(slot3) do
				slot4_2(slot6)
			end
		end

		slot2_2("ui/EventUI")
		slot2_2("ui/eventui_atlas")
		slot2_2("ui/ShipExpUI")
		slot2_2("ui/proposeshipcard")
		slot2_2("battlescore/grade_label_task_complete")

		slot7 = getProxy(EventProxy)
		slot8 = ipairs
		slot9 = slot7:getEventList() or {}

		for slot11, slot12 in slot8(slot9) do
			slot6(slot12)
		end

		slot8 = getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_COLLECTION_EVENT)

		if slot8 and not slot8:isEnd() then
			slot6(slot7:GetEventByActivityId(slot8.id))
		end

		slot10 = pairs
		slot11 = getProxy(BayProxy):getRawData() or {}

		for slot13, slot14 in slot10(slot11) do
			if slot1_2[slot14:getShipType()] and not slot14:isActivityNpc() then
				slot4_2(slot14)
			end
		end

		return slot0_2
	end)())
end

slot0_0.init = function(slot0)
	slot0.frame = slot0._tf:Find("frame")
	slot0.parentTr = slot0._tf.parent
	slot0.resourcesTF = slot0.frame:Find("resources")
	slot0.oilTF = slot0.resourcesTF:Find("canteen/bubble/Text"):GetComponent(typeof(Text))
	slot0.goldTF = slot0.resourcesTF:Find("merchant/bubble/Text"):GetComponent(typeof(Text))
	slot0.classTF = slot0.resourcesTF:Find("class/bubble/Text"):GetComponent(typeof(Text))
	slot0.classLockTF = slot0.resourcesTF:Find("class/lock")
	slot0.oilbubbleTF = slot0.resourcesTF:Find("canteen/bubble")
	slot0.goldbubbleTF = slot0.resourcesTF:Find("merchant/bubble")
	slot0.classbubbleTF = slot0.resourcesTF:Find("class/bubble")
	slot0.oilbubbleCG = GetOrAddComponent(slot0.oilbubbleTF, typeof(CanvasGroup))
	slot0.goldbubbleCG = GetOrAddComponent(slot0.goldbubbleTF, typeof(CanvasGroup))
	slot0.classbubbleCG = GetOrAddComponent(slot0.classbubbleTF, typeof(CanvasGroup))
	slot0.classbubbleTF:Find("icon"):GetComponent(typeof(Image)).sprite = LoadSprite(Item.getConfigData(getProxy(NavalAcademyProxy):GetClassVO():GetResourceType()).icon)
	slot3 = slot0.frame
	slot0.projectContainer = slot3:Find("main/content")
	slot0.items = {
		CommissionInfoEventItem.New(slot0._tf:Find("frame/main/content/event"), slot0),
		CommissionInfoClassItem.New(slot0._tf:Find("frame/main/content/class"), slot0),
		CommissionInfoTechnologyItem.New(slot0._tf:Find("frame/main/content/technology"), slot0),
		CommissionInfoChapterAutoItem.New(slot0._tf:Find("frame/main/content/chapterauto"), slot0)
	}

	slot0:BlurPanel()

	slot0.linkBtnPanel = slot0._tf:Find("frame/link_btns/btns")
	slot0.activityInsBtn = slot0._tf:Find("frame/link_btns/btns/ins")
	slot0.activtyUrExchangeBtn = slot0._tf:Find("frame/link_btns/btns/urEx")
	slot0.activtyUrExchangeTxt = slot0._tf:Find("frame/link_btns/btns/urEx/Text"):GetComponent(typeof(Text))
	slot0.activtyUrExchangeCG = slot0.activtyUrExchangeBtn:GetComponent(typeof(CanvasGroup))
	slot0.activtyUrExchangeTip = slot0._tf:Find("frame/link_btns/btns/urEx/tip")
	slot0.activityCrusingBtn = slot0._tf:Find("frame/link_btns/btns/crusing")
	slot0.metaBossBtn = CommissionMetaBossBtn.New(slot0._tf:Find("frame/link_btns/btns/meta_boss"), slot0.event)
end

slot0_0.BlurPanel = function(slot0)
	pg.UIMgr.GetInstance():BlurPanel(slot0._tf)
end

slot0_0.UnBlurPanel = function(slot0)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf, slot0.parentTr)
end

slot0_0.UpdataClassUnlock = function(slot0)
	setActive(slot0.classLockTF, not pg.SystemOpenMgr.GetInstance():isOpenSystem(slot0.playerVO.level, "ClassMediator"))
end

slot0_0.UpdateUrItemEntrance = function(slot0_1)
	local slot2, slot4, slot5
	if pg.SystemOpenMgr.GetInstance():isOpenSystem(slot0_1.playerVO.level, "FragmentShop") and not LOCK_UR_SHIP then
		slot2 = pg.gameset.urpt_chapter_max.description
		slot4 = slot2[2]
		slot5 = getProxy(BagProxy):GetLimitCntById(slot2[1])
		slot0_1.activtyUrExchangeTxt.text = slot5 .. "/" .. slot4
		slot0_1.activtyUrExchangeCG.alpha = slot5 == slot4 and 0.6 or 1

		setActive(slot0_1.activtyUrExchangeTip, NotifyTipHelper.ShouldShowUrTip())
		onButton(slot0_1, slot0_1.activtyUrExchangeBtn, function ()
			slot0_1:emit(CommissionInfoMediator.ON_UR_ACTIVITY)
		end, SFX_PANEL)
	else
		setActive(slot0_1.activtyUrExchangeBtn, false)
	end
end

slot0_0.updateCrusingEntrance = function(slot0_1)
	local slot1, slot2, slot4
	slot1 = getProxy(ActivityProxy):getAliveActivityByType(ActivityConst.ACTIVITY_TYPE_PT_CRUSING)

	if slot1 and not slot1:isEnd() then
		setActive(slot0_1.activityCrusingBtn, true)

		slot2 = slot1:GetCrusingInfo()
		slot4 = math.floor((slot1.stopTime - pg.TimeMgr.GetInstance():GetServerTime()) / 86400)

		if slot4 <= pg.gameset.world_cruise_due_days.key_value then
			setActive(slot0_1.activityCrusingBtn:Find("LastDay"), true)
			setText(slot0_1.activityCrusingBtn:Find("LastDay/text"), i18n("guild_left_supply_day", slot4))
		else
			setActive(slot0_1.activityCrusingBtn:Find("LastDay"), false)
		end

		setText(slot0_1.activityCrusingBtn:Find("Text"), slot2.phase .. "/" .. #slot2.awardList)
		setActive(slot0_1.activityCrusingBtn:Find("tip"), #slot1:GetCrusingUnreceiveAward() > 0)
	else
		setActive(slot0_1.activityCrusingBtn, false)
	end

	onButton(slot0_1, slot0_1.activityCrusingBtn, function ()
		slot0_1:emit(CommissionInfoMediator.ON_CRUSING)
	end, SFX_PANEL)
end

slot0_0.NotifyIns = function(slot0)
	setActive(slot0.activityInsBtn, false)
end

slot0_0.UpdateLinkPanel = function(slot0)
	slot1 = false

	for slot5 = 1, slot0.linkBtnPanel.childCount do
		if isActive(slot0.linkBtnPanel:GetChild(slot5 - 1)) then
			slot1 = true

			break
		end
	end

	setActive(slot0.linkBtnPanel.parent, slot1)
end

slot0_0.didEnter = function(slot0_1)
	onButton(slot0_1, slot0_1.oilbubbleTF, function ()
		if not getProxy(PlayerProxy):getRawData():CanGetResource(PlayerConst.ResOil) then
			pg.TipsMgr.GetInstance():ShowTips(i18n("player_harvestResource_error_fullBag"))

			return
		end

		slot0_1:PlayGetResAnimation(slot0_1.oilbubbleTF, function ()
			slot0_1:emit(CommissionInfoMediator.GET_OIL_RES)
		end)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.goldbubbleTF, function ()
		if not getProxy(PlayerProxy):getRawData():CanGetResource(PlayerConst.ResGold) then
			pg.TipsMgr.GetInstance():ShowTips(i18n("player_harvestResource_error_fullBag"))

			return
		end

		slot0_1:PlayGetResAnimation(slot0_1.goldbubbleTF, function ()
			slot0_1:emit(CommissionInfoMediator.GET_GOLD_RES)
		end)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.classbubbleTF, function ()
		if not getProxy(NavalAcademyProxy):GetClassVO():CanGetRes() then
			pg.TipsMgr.GetInstance():ShowTips(i18n("player_harvestResource_error_fullBag"))

			return
		end

		slot0_1:PlayGetResAnimation(slot0_1.classbubbleTF, function ()
			slot0_1:emit(CommissionInfoMediator.GET_CLASS_RES)
		end)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1._tf, function ()
		if slot0_1.contextData.inFinished then
			return
		end

		slot0_1.isPaying = true

		slot0_1:PlayUIAnimation(slot0_1._tf, "exit", function ()
			slot0_1:emit(slot0_0.ON_CLOSE)

			slot0_1.isPaying = false
		end)
	end, SOUND_BACK)
	onButton(slot0_1, slot0_1.classLockTF, function ()
		slot0 = pg.open_systems_limited[9]

		pg.TipsMgr.GetInstance():ShowTips(i18n("no_open_system_tip", slot0.name, slot0.level))
	end, SFX_PANEL)
	slot0_1:InitItems()
	slot0_1:UpdataClassUnlock()
	slot0_1:UpdateUrItemEntrance()
	slot0_1:updateCrusingEntrance()
	slot0_1.metaBossBtn:Flush()
end

slot0_0.PlayGetResAnimation = function(slot0_1, slot1, slot2_1)
	local slot3, slot4_1
	slot0_1.isPaying = true
	slot3 = slot1:GetComponent(typeof(Animation))
	slot4_1 = slot1:GetComponent(typeof(DftAniEvent))

	slot4_1:SetEndEvent(nil)
	slot4_1:SetEndEvent(function ()
		slot4_1:SetEndEvent(nil)
		slot2_1()

		slot0_1.isPaying = false
	end)
	slot3:Play("anim_commission_bubble_get")
end

slot0_0.InitItems = function(slot0)
	for slot4, slot5 in ipairs(slot0.items) do
		slot5:Init()
	end
end

slot0_0.OnUpdateEventInfo = function(slot0)
	slot0.items[1]:Update()
end

slot0_0.OnUpdateClass = function(slot0)
	slot0.items[2]:Update()
end

slot0_0.OnUpdateTechnology = function(slot0)
	slot0.items[3]:Update()
end

slot0_0.OnUpdateChapterAuto = function(slot0)
	slot0.items[4]:Update()
end

slot0_0.setPlayer = function(slot0, slot1)
	slot0.playerVO = slot1

	slot0:UpdateOilRes(slot1)
	slot0:UpdateGoldRes(slot1)
	slot0:UpdateClassRes()
end

slot0_0.OnPlayerUpdate = function(slot0, slot1)
	local slot2, slot3
	slot2 = slot0.playerVO
	slot3 = slot1

	if slot3.oilField ~= slot2.oilField then
		slot0:UpdateOilRes(slot3)
	end

	if slot3.goldField ~= slot2.goldField then
		slot0:UpdateGoldRes(slot3)
	end

	if slot3.expField ~= slot2.expField then
		slot0:UpdateClassRes()
	end

	slot0.playerVO = slot3
end

slot0_0.UpdateOilRes = function(slot0, slot1)
	slot0.oilbubbleCG.alpha = 1
	slot0.oilbubbleTF.localScale = Vector3.one

	setActive(slot0.oilbubbleTF, slot1.oilField ~= 0)

	slot0.oilTF.text = slot1.oilField
end

slot0_0.UpdateGoldRes = function(slot0, slot1)
	slot0.goldbubbleCG.alpha = 1
	slot0.goldbubbleTF.localScale = Vector3.one

	setActive(slot0.goldbubbleTF, slot1.goldField ~= 0)

	slot0.goldTF.text = slot1.goldField
end

slot0_0.UpdateClassRes = function(slot0)
	local slot2
	slot2 = getProxy(NavalAcademyProxy):GetClassVO():GetGenResCnt()
	slot0.classbubbleCG.alpha = 1
	slot0.classbubbleTF.localScale = Vector3.one

	setActive(slot0.classbubbleTF, slot2 > 0)

	slot0.classTF.text = slot2
end

slot0_0.onBackPressed = function(slot0)
	pg.CriMgr.GetInstance():PlaySoundEffect_V3(SFX_CANCEL)
	triggerButton(slot0._tf)
end

slot0_0.willExit = function(slot0)
	slot0:UnBlurPanel()

	for slot4, slot5 in ipairs(slot0.items) do
		slot5:Dispose()
	end

	slot0.items = nil

	slot0.metaBossBtn:Dispose()

	slot0.metaBossBtn = nil
end

return slot0_0
