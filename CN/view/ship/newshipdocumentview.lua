local slot0_0
slot0_0 = class("NewShipDocumentView", import("..base.BaseSubView"))

slot0_0.getUIName = function(slot0)
	return "NewShipDocumentView"
end

slot0_0.getResource = function(slot0)
	local slot2, slot1_1
	slot1_1 = {}
	slot2 = slot0.contextData.ship

	if slot2 then
		_.each(pg.ship_data_template[slot2:getMaxConfigId()].buff_list_display, function (slot0)
			table.insert(slot1_1, ResPathSupport.CombinePath(ResPathSupport.ConstPath.UI.ShipSkillIcon, getSkillConfig(slot0).icon))
		end)
	end

	return table.insertto(slot1_1, slot0_0.super.getResource(slot0))
end

slot0_0.OnInit = function(slot0)
	slot0:InitUI()
	slot0:AddListener()
	setActive(slot0._tf, true)
	LeanTween.move(rtf(slot0._tf), Vector3(-30, 0, 0), 0.3)
end

slot0_0.OnDestroy = function(slot0)
	slot0._shipVO = nil
	slot0.confirmFunc = nil
end

slot0_0.InitUI = function(slot0)
	slot0.skillContainer = slot0._tf:Find("bg/skill_panel/frame/skill_list/viewport")
	slot0.skillTpl = slot0:getTpl("bg/skill_panel/frame/skilltpl", slot0._tf)
	slot0.emptyTpl = slot0:getTpl("bg/skill_panel/frame/emptytpl", slot0._tf)
	slot0.addTpl = slot0:getTpl("bg/skill_panel/frame/addtpl", slot0._tf)
end

slot0_0.AddListener = function(slot0_1)
	local slot3
	slot3 = slot0_1._tf

	onButton(slot0_1, slot3:Find("qr_btn"), function ()
		slot0_1.confirmFunc()
	end, SFX_CONFIRM)
end

slot0_0.initSkills = function(slot0_1)
	local slot3, slot11
	slot3 = 1

	for slot7, slot8_1 in ipairs(pg.ship_data_template[slot0_1._shipVO:getMaxConfigId()].buff_list_display) do
		local slot9_1, slot10_1
		slot9_1 = getSkillConfig(slot8_1)
		slot10_1 = slot0_1._shipVO.skills
		slot11 = nil

		if slot10_1[slot8_1] then
			slot11 = cloneTplTo(slot0_1.skillTpl, slot0_1.skillContainer)

			onButton(slot0_1, slot11, function ()
				slot0_1:emit(NewShipMediator.ON_SKILLINFO, slot9_1.id, slot10_1[slot8_1])
			end, SFX_PANEL)
		else
			slot11 = cloneTplTo(slot0_1.emptyTpl, slot0_1.skillContainer)

			setActive(slot11:Find("mask"), true)
			onButton(slot0_1, slot11, function ()
				slot0_1:emit(NewShipMediator.ON_SKILLINFO, slot9_1.id)
			end, SFX_PANEL)
		end

		slot3 = slot3 + 1

		LoadImageSpriteAsync("skillicon/" .. slot9_1.icon, "", findTF(slot11, "icon"))
	end

	for slot7 = slot3, 3 do
		cloneTplTo(slot0_1.addTpl, slot0_1.skillContainer)
	end
end

slot0_0.UpdatePropertyPanel = function(slot0)
	slot0.propertyPanel = PropertyPanel.New(slot0._tf:Find("bg/property_panel/frame"))

	slot0.propertyPanel:initProperty(slot0._shipVO.configId)
end

slot0_0.getTpl = function(slot0, slot1, slot2)
	slot3 = slot2:Find(slot1)

	slot3:SetParent(slot0._tf, false)
	SetActive(slot3, false)

	return slot3
end

slot0_0.SetParams = function(slot0, slot1, slot2)
	slot0._shipVO = slot1
	slot0.confirmFunc = slot2
end

slot0_0.RefreshUI = function(slot0)
	slot0:initSkills()
	slot0:UpdatePropertyPanel()
end

return slot0_0
