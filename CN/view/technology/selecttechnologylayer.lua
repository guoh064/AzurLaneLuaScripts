local slot0_0
slot0_0 = class("SelectTechnologyLayer", import("..base.BaseUI"))

slot0_0.getUIName = function(slot0)
	return "SelectTechnologyUI"
end

slot0_0.ResUISettings = function(slot0)
	return true
end

slot0_0.setPlayer = function(slot0, slot1)
	slot0.playerVO = slot1
end

slot0_0.init = function(slot0)
	pg.UIMgr.GetInstance():OverlayPanel(slot0._tf)

	slot0.bg = slot0._tf:Find("frame/bg")
	slot0.bluePrintBtn = slot0.bg:Find("blueprint_btn")
	slot0.bluePrintBtnTip = slot0.bluePrintBtn:Find("tip")
	slot0.technologyBtn = slot0.bg:Find("technology_btn")
	slot0.technologyBtnTip = slot0.technologyBtn:Find("tip")
	slot0.fleetBtn = slot0.bg:Find("fleet_btn")
	slot0.fleetBtnTip = slot0.fleetBtn:Find("tip")
	slot0.transformBtn = slot0.bg:Find("transform_btn")
	slot0.transformBtnTip = slot0.transformBtn:Find("tip")

	setActive(slot0.transformBtn, not LOCK_EQUIPMENT_TRANSFORM)

	slot0.metaBtn = slot0.bg:Find("meta_btn")
	slot0.metaBtnTip = slot0.metaBtn:Find("tip")

	setActive(slot0.metaBtn, true)

	slot0.helpBtn = slot0._tf:Find("help_btn")
	slot0.lockedTpl = slot0._tf:Find("lockedTpl")
	slot0.backBtn = slot0._tf:Find("blur_panel/adapt/top/back")

	if not OPEN_TEC_TREE_SYSTEM then
		setActive(slot0.fleetBtn, false)
	end
end

slot0_0.didEnter = function(slot0_1)
	slot0_1:checkSystemOpen("ShipBluePrintMediator", slot0_1.bluePrintBtn)
	slot0_1:checkSystemOpen("TechnologyMediator", slot0_1.technologyBtn)
	slot0_1:checkSystemOpen("EquipmentTransformTreeMediator", slot0_1.transformBtn)
	slot0_1:checkSystemOpen("MetaCharacterMediator", slot0_1.metaBtn)
	onButton(slot0_1, slot0_1.fleetBtn, function ()
		slot0_1:emit(TechnologyConst.OPEN_TECHNOLOGY_TREE_SCENE)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.bluePrintBtn, function ()
		slot0_1:emit(SelectTechnologyMediator.ON_BLUEPRINT)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.technologyBtn, function ()
		slot0_1:emit(SelectTechnologyMediator.ON_TECHNOLOGY)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.transformBtn, function ()
		slot0_1:emit(SelectTechnologyMediator.ON_TRANSFORM_EQUIPMENT)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.metaBtn, function ()
		if isActive(slot0_1.metaBtn:Find("word")) then
			slot0_1:emit(SelectTechnologyMediator.ON_META)
		else
			pg.TipsMgr.GetInstance():ShowTips(i18n("meta_sys_lock_tip"))
		end
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.backBtn, function ()
		slot0_1:emit(slot0_0.ON_BACK)
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1.helpBtn, function ()
		local slot1, slot2
		slot1 = pg.SystemOpenMgr.GetInstance():isOpenSystem(slot0_1.playerVO.level, "ShipBluePrintMediator") and "help_technolog" or "help_technolog0"

		if pg.gametip[slot1] then
			slot2 = pg.MsgboxMgr.GetInstance()

			slot2:ShowMsgBox({
				type = MSGBOX_TYPE_HELP,
				helps = pg.gametip[slot1].tip
			})
		end
	end, SFX_PANEL)
end

slot0_0.checkSystemOpen = function(slot0, slot1, slot2)
	local slot3, slot4
	if slot1 == "MetaCharacterMediator" then
		slot3 = true

		setActive(slot2:Find("word"), slot3)
		setGray(slot2, not slot3)

		slot2:GetComponent(typeof(Image)).color = Color.New(1, 1, 1, slot3 and 1 or 0.7)
		slot4 = slot2:Find("locked")

		if slot4 then
			setActive(slot4, false)
		end

		if not slot3 then
			if IsNil(slot4) then
				slot4 = cloneTplTo(slot0.lockedTpl, slot2)
				slot4.localPosition = Vector3.zero
			end

			setActive(slot4, true)
		end

		return
	end

	slot3 = pg.SystemOpenMgr.GetInstance():isOpenSystem(slot0.playerVO.level, slot1)

	setActive(slot2:Find("word"), slot3)
	setGray(slot2, not slot3)

	slot2:GetComponent(typeof(Image)).color = Color.New(1, 1, 1, slot3 and 1 or 0.7)
	slot4 = slot2:Find("locked")

	if slot4 then
		setActive(slot4, false)
	end

	if not slot3 then
		if IsNil(slot4) then
			slot4 = cloneTplTo(slot0.lockedTpl, slot2)
			slot4.localPosition = Vector3.zero
		end

		setActive(slot4, true)
	end
end

slot0_0.notifyTechnology = function(slot0, slot1)
	setActive(slot0.technologyBtnTip, slot1)
end

slot0_0.notifyBlueprint = function(slot0, slot1)
	setActive(slot0.bluePrintBtnTip, slot1)
end

slot0_0.notifyFleet = function(slot0, slot1)
	setActive(slot0.fleetBtnTip, slot1)
end

slot0_0.notifyTransform = function(slot0, slot1)
	setActive(slot0.transformBtnTip, slot1)
end

slot0_0.notifyMeta = function(slot0, slot1)
	setActive(slot0.metaBtnTip, slot1)
end

slot0_0.willExit = function(slot0)
end

return slot0_0
