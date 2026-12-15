local slot1, slot4, slot0_0, slot2_0, slot3_0, slot5_0
slot0_0 = class("BuildShipDetailLayer", import("...base.BaseUI"))
slot1 = 10
slot2_0 = 2
slot3_0 = 1
slot4 = 2
slot5_0 = {
	"resources/1",
	"resources/2",
	"resources/3",
	"resources/1"
}

slot0_0.getResource = function(slot0)
	local slot1, slot7
	slot1 = {
		"ui/building"
	}

	for slot5, slot6 in ipairs(pg.ship_data_create_material.all) do
		slot7 = pg.ship_data_create_material[slot6]

		if slot7 then
			if noEmptyStr(slot7.ship_icon) then
				table.insert(slot1, ResPathSupport.ConstPath.UI.ShipModelBuliding .. slot7.ship_icon)
			end

			if noEmptyStr(slot7.build_anim) then
				table.insert(slot1, ResPathSupport.CombinePath(ResPathSupport.ConstPath.UI.Base, slot7.build_anim))
			end
		end
	end

	return table.insertto(slot1, slot0_0.super.getResource(slot0))
end

slot0_0.getUIName = function(slot0)
	return "BuildShipDetailUI1"
end

slot0_0.setItems = function(slot0, slot1)
	slot0.itemVO = slot1[ITEM_ID_EQUIP_QUICK_FINISH] or {
		count = 0,
		id = ITEM_ID_EQUIP_QUICK_FINISH
	}
end

slot0_0.setWorkCount = function(slot0, slot1)
	slot0.workCount = slot1
end

slot0_0.setBuildSpeedUpRemind = function(slot0, slot1)
	slot0.isStopSpeedUpRemind = slot1
end

slot0_0.MODEL_INDEX = 2

slot0_0.setProjectList = function(slot0, slot1)
	local slot2
	slot0.projectList = slot1
	slot2 = slot0_0.MODEL_INDEX < #slot0.projectList and slot2_0
	slot0.MODEL = slot2 or slot3_0
end

slot0_0.init = function(slot0)
	slot0.multLineTF = slot0._tf:Find("list_mult_line")
	slot0.multLineContain = slot0._tf:Find("list_mult_line/content")
	slot0.multLineTpl = slot0.multLineContain:Find("project_tpl")
	slot0.multList = UIItemList.New(slot0.multLineContain, slot0.multLineTpl)
	slot0.singleLineTF = slot0._tf:Find("list_single_line")
	slot0.singleLineContain = slot0._tf:Find("list_single_line/content")
	slot0.singleLineTpl = slot0.singleLineContain:Find("project_tpl")
	slot0.singleList = UIItemList.New(slot0.singleLineContain, slot0.singleLineTpl)
	slot0.listCountTF = slot0._tf:Find("title/value")
	slot0.quickCount = slot0._tf:Find("adapt/quick_count")
	slot0.quickCountTF = slot0._tf:Find("adapt/quick_count/value")
	slot0.noneBg = slot0._tf:Find("none_bg")
	slot0.allLaunch = slot0._tf:Find("adapt/all_launch")
	slot0.aniBgTF = slot0._tf:Find("aniBg")
	slot0.autoLockShipToggle = slot0._tf:Find("adapt/autolockship/Toggle"):GetComponent(typeof(Toggle))
	slot0.canvasgroup = GetOrAddComponent(slot0._tf, typeof(CanvasGroup))

	setText(slot0._tf:Find("title/text"), i18n("build_detail_intro"))
	setText(slot0._tf:Find("adapt/autolockship/Text"), i18n("lock_new_ship"))
end

slot0_0.updatePlayer = function(slot0, slot1)
	slot0._player = slot1
end

slot0_0.didEnter = function(slot0_1)
	local slot3, slot2_1
	slot0_1.projectTFs = {}

	slot0_1.multList:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			slot2.gameObject.name = "project_" .. slot1 + 1
			slot0_1.projectTFs[slot1 + 1] = slot2

			slot0_1:updateProject(slot1 + 1, slot0_1.projectList[slot1 + 1])
		end
	end)
	slot0_1.singleList:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			slot2.gameObject.name = "project_" .. slot1 + 1
			slot0_1.projectTFs[slot1 + 1] = slot2

			slot0_1:updateProject(slot1 + 1, slot0_1.projectList[slot1 + 1])
		end
	end)
	slot0_1:initProjectList()
	slot0_1:updateItem()
	slot0_1:updateListCount()
	slot0_1.aniBgTF.transform:SetParent(GameObject.Find("Overlay/UIOverlay").transform, false)
	onButton(slot0_1, slot0_1.allLaunch, function ()
		local slot0
		slot0 = slot0_1:getNeedCount()

		if slot0 > 0 and not slot0_1.isStopSpeedUpRemind then
			local slot1_2
			slot1_2 = pg.MsgboxMgr.GetInstance()

			slot1_2:ShowMsgBox({
				showStopRemind = true,
				content = i18n("ship_buildShipScene_quest_quickFinish", slot0, slot0_1.itemVO.count == 0 and COLOR_RED or COLOR_GREEN, slot0_1.itemVO.count),
				stopRamindContent = i18n("common_dont_remind_dur_login"),
				onYes = function ()
					slot0_1:emit(BuildShipDetailMediator.LAUNCH_ALL, slot1_2.stopRemindToggle.isOn)
				end
			})

			return
		end

		if #slot0_1.projectList > 0 then
			slot0_1:emit(BuildShipDetailMediator.LAUNCH_ALL)
		else
			pg.TipsMgr.GetInstance():ShowTips(i18n("ship_getShip_error_noShip"))
		end
	end, SFX_UI_BUILDING_FASTBUILDING)
	onButton(slot0_1, slot0_1.quickCount, function ()
		slot0 = 61009

		shoppingBatch(slot0, {
			id = ShopConst.GetShopConfig(slot0).effect_args[1]
		}, 9, "build_ship_quickly_buy_tool")
	end)

	slot2_1 = pg.settings_other_template[22]
	slot3 = getProxy(PlayerProxy):getRawData():GetCommonFlag(_G[slot2_1.name])

	if slot2_1.default == 1 then
		slot3 = not slot3
	end

	slot0_1.autoLockShipToggle.isOn = slot3 or false

	onToggle(slot0_1, go(slot0_1.autoLockShipToggle), function (slot0)
		slot0_1:ChangeAutoLockShip(slot2_1, slot0)
	end, SFX_PANEL)
end

slot0_0.onBackPressed = function(slot0)
	if slot0.isPlayAnim then
		return
	end

	slot0:emit(slot0_0.ON_BACK_PRESSED, true)
end

slot0_0.getNeedCount = function(slot0)
	local slot1
	slot1 = 0

	for slot5, slot6 in ipairs(slot0.projectList) do
		if slot6.state ~= BuildShip.FINISH then
			slot1 = slot1 + 1
		end
	end

	return slot1
end

slot0_0.updateListCount = function(slot0)
	setText(slot0.listCountTF, slot0.workCount)
end

slot0_0.updateItem = function(slot0)
	setText(slot0.quickCountTF, slot0.itemVO.count)
end

slot0_0.initProjectList = function(slot0)
	local slot1, slot2
	slot1 = pairs
	slot2 = slot0.buildTimers or {}

	for slot4, slot5 in slot1(slot2) do
		pg.TimeMgr.GetInstance():RemoveTimer(slot5)
	end

	slot0.buildTimers = {}
	slot1 = slot0.MODEL == slot2_0 and #slot0.projectList
	slot1 = slot1 or 0
	slot2 = slot0.MODEL == slot3_0 and #slot0.projectList
	slot2 = slot2 or 0

	setActive(slot0.multLineTF, slot1 > 0)
	setActive(slot0.singleLineTF, slot2 > 0)
	slot0.multList:align(slot1)
	slot0.singleList:align(slot2)
	setActive(slot0.noneBg, #slot0.projectList <= 0)
end

slot0_0.initMultLine = function(slot0)
	slot0.multList:align(#slot0.projectList)
end

slot0_0.initSingleLine = function(slot0)
	slot0.singleList:align(#slot0.projectList)
end

slot0_0.updateProject = function(slot0_1, slot1_1, slot2_1)
	local slot3, slot6, slot8, slot9, slot11, slot12, slot17, slot4_1, slot5_1, slot10_1
	assert(isa(slot2_1, BuildShip), "必须是实例BuildShip")

	slot3 = slot0_1.projectTFs[slot1_1]

	if IsNil(slot3) then
		return
	end

	slot4_1 = slot3:Find("frame/buiding")
	slot5_1 = slot3:Find("frame/finished")
	slot6 = slot3:Find("frame/waiting")

	setActive(slot6, false)
	setActive(slot4_1, slot2_1.state == BuildShip.ACTIVE)
	setActive(slot5_1, slot2_1.state == BuildShip.FINISH)

	slot3:GetComponent("CanvasGroup").alpha = slot2_1.state == BuildShip.INACTIVE and 0.6 or 1
	slot8 = pg.ship_data_create_material[slot2_1.type]
	slot9 = tonumber(slot8.ship_icon)
	slot10_1 = slot4_1:Find("ship_modal")

	for slot14_1 = 0, slot10_1.childCount - 1 do
		setActive(slot10_1:GetChild(slot14_1), false)
	end

	if slot2_1.state == BuildShip.ACTIVE then
		local slot13_1, slot14_1, slot15_1
		slot11 = GetComponent(slot4_1, typeof(CanvasGroup))

		if slot11 then
			slot11.alpha = 1
		end

		slot12 = slot10_1:Find("shipModelBuliding" .. slot9)

		if not slot12 then
			slot13_1 = PoolMgr.GetInstance()

			slot13_1:GetUI("shipModelBuliding" .. slot9, true, function (slot0)
				slot0.transform:SetParent(slot10_1, false)

				slot0.transform.localPosition = Vector3(1, 1, 1)
				slot0.transform.localScale = Vector3(1, 1, 1)

				slot0.transform:SetAsFirstSibling()
				setActive(slot0, true)
			end)
		else
			setActive(slot12, true)
		end

		slot13_1 = slot4_1:Find("timer/Text")

		onButton(slot0_1, slot4_1:Find("quick_btn"), function ()
			local slot0, slot1, slot2
			slot0, slot1, slot2 = BuildShip.canQuickBuildShip(slot1_1)

			if not slot0 then
				if slot2 then
					GoShoppingMsgBox(i18n("switch_to_shop_tip_1"), ChargeScene.TYPE_ITEM, slot2)
				else
					pg.TipsMgr.GetInstance():ShowTips(slot1)
				end

				return
			end

			if slot0_1.isStopSpeedUpRemind then
				slot0_1:emit(BuildShipDetailMediator.ON_QUICK, slot1_1)
			else
				local slot3_2
				slot3_2 = pg.MsgboxMgr.GetInstance()

				slot3_2:ShowMsgBox({
					showStopRemind = true,
					content = i18n("ship_buildShipScene_quest_quickFinish", 1, slot0_1.itemVO.count == 0 and COLOR_RED or COLOR_GREEN, slot0_1.itemVO.count),
					stopRamindContent = i18n("dont_remind_session"),
					onYes = function ()
						slot0_1:emit(BuildShipDetailMediator.ON_QUICK, slot1_1, slot3_2.stopRemindToggle.isOn)
					end
				})
			end
		end, SFX_UI_BUILDING_FASTBUILDING)

		slot14_1 = function()
			pg.TimeMgr.GetInstance():RemoveTimer(slot0_1.buildTimers[slot1_1])

			slot0_1.buildTimers[slot1_1] = nil

			setActive(slot4_1, false)
			setActive(slot5_1, true)
		end

		slot15_1 = function(slot0)
			setText(slot13_1, pg.TimeMgr.GetInstance():DescCDTime(slot0))
		end

		if slot0_1.buildTimers[slot1_1] then
			pg.TimeMgr.GetInstance():RemoveTimer(slot0_1.buildTimers[slot1_1])

			slot0_1.buildTimers[slot1_1] = nil
		end

		slot17 = pg.TimeMgr.GetInstance()
		slot0_1.buildTimers[slot1_1] = slot17:AddTimer("timer" .. slot1_1, 0, 1, function ()
			local slot0
			slot0 = slot2_1:getLeftTime()

			if slot0 <= 0 then
				slot14_1()
			else
				slot15_1(slot0)
			end
		end)

		return
	end

	if slot2_1.state == BuildShip.FINISH then
		local slot13_1_1
		GetOrAddComponent(slot4_1, typeof(CanvasGroup)).alpha = 0

		setActive(slot4_1, true)

		slot12 = slot10_1:Find("shipModelBuliding" .. slot9)

		if slot12 then
			setActive(slot12, true)
		end

		slot0_1:setSpriteTo(slot5_0[tonumber(slot8.ship_icon)], slot5_1:Find("ship_modal"), false)

		slot13_1_1 = findTF(slot5_1, "launched_btn")

		onButton(slot0_1, slot13_1_1, function ()
			slot0_1:emit(BuildShipDetailMediator.ON_LAUNCHED, slot1_1)
		end, SFX_PANEL)
		onButton(slot0_1, slot3, function ()
			triggerButton(slot13_1_1)
		end, SFX_PANEL)
	elseif slot2_1.state == BuildShip.INACTIVE then
		setActive(slot6, true)
		setActive(slot4_1, false)
		setActive(slot5_1, false)
	end
end

slot0_0.playGetShipAnimate = function(slot0_1, slot1_1, slot2)
	local slot4, slot3_1
	slot0_1.canvasgroup.blocksRaycasts = false
	slot3_1 = pg.ship_data_create_material[slot2]
	slot0_1.isPlayAnim = true
	slot0_1.onLoading = true
	slot4 = pg.CpkPlayMgr.GetInstance()

	slot4:PlayCpkMovie(function ()
		slot0_1.onLoading = false

		if slot3_1 and slot3_1.build_voice ~= "" then
			slot0_1:playCV(slot3_1.build_voice)
		end

		warning("BuildingCPK PlayCallBack", pg.CpkPlayMgr.GetInstance()._ratioFitter.enabled)
	end, function ()
		slot0_1.isPlayAnim = false
		slot0_1.canvasgroup.blocksRaycasts = true

		slot1_1()
	end, "ui", slot3_1.build_anim or "Building", true, false, 4.5, true)
end

slot0_0.willExit = function(slot0)
	pg.CpkPlayMgr.GetInstance():DisposeCpkMovie()

	for slot4, slot5 in pairs(slot0.buildTimers) do
		pg.TimeMgr.GetInstance():RemoveTimer(slot5)
	end

	if slot0.aniBgTF then
		SetParent(slot0.aniBgTF, slot0._tf)
	end

	slot0.buildTimers = nil

	slot0:stopCV()

	slot0.onLoading = false
	slot1 = slot0.multList

	slot1:each(function (slot0, slot1)
		eachChild(slot1:Find("frame/buiding/ship_modal"), function (slot0)
			PoolMgr.GetInstance():ReturnUI(slot0.name, slot0)
		end)
	end)

	slot1 = slot0.singleList

	slot1:each(function (slot0, slot1)
		eachChild(slot1:Find("frame/buiding/ship_modal"), function (slot0)
			PoolMgr.GetInstance():ReturnUI(slot0.name, slot0)
		end)
	end)
end

slot0_0.playCV = function(slot0, slot1)
	slot0:stopCV()

	slot2 = "event:/cv/build/" .. slot1

	pg.CriMgr.GetInstance():PlaySoundEffect_V3(slot2)

	slot0.voiceContent = slot2
end

slot0_0.stopCV = function(slot0)
	if slot0.voiceContent then
		pg.CriMgr.GetInstance():UnloadSoundEffect_V3(slot0.voiceContent)
	end

	slot0.voiceContent = nil
end

slot0_0.ChangeAutoLockShip = function(slot0, slot1, slot2)
	local slot3
	slot3 = _G[slot1.name]
	slot4 = getProxy(PlayerProxy):getRawData():GetCommonFlag(slot3)
	slot5 = not slot2

	if slot1.default == 1 then
		slot5 = slot2
	end

	if slot5 then
		pg.m02:sendNotification(GAME.CANCEL_COMMON_FLAG, {
			flagID = slot3
		})
	else
		pg.m02:sendNotification(GAME.COMMON_FLAG, {
			flagID = slot3
		})
	end
end

return slot0_0
