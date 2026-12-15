local slot0_0
slot0_0 = class("NavalTacticsMetaSkillsView", import("...base.BaseSubView"))

slot0_0.getUIName = function(slot0)
	return "NavalTacticsMetaSkillsPanel"
end

slot0_0.OnInit = function(slot0)
	slot0:initUITip()
	slot0:initUI()
	slot0:addListener()
	slot0:updateSkillList()
	triggerToggle(slot0.skillToggleList[1], true)
	slot0:Show()
end

slot0_0.Show = function(slot0)
	slot0_0.super.Show(slot0)
	pg.UIMgr.GetInstance():BlurPanel(slot0._tf)
end

slot0_0.Hide = function(slot0)
	slot0_0.super.Hide(slot0)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf, pg.UIMgr.GetInstance().UIMain)
end

slot0_0.OnDestroy = function(slot0)
	slot0:Hide()
end

slot0_0.setData = function(slot0, slot1, slot2)
	slot0.metaShipID = slot1 or slot0.metaShipID
	slot0.metaShipVO = getProxy(BayProxy):getShipById(slot0.metaShipID)
	slot0.closeCB = slot2 or slot0.closeCB
	slot0.metaProxy = getProxy(MetaCharacterProxy)
	slot0.metaTacticsInfo = slot0.metaProxy:getMetaTacticsInfoByShipID(slot0.metaShipVO.id)
	slot0.selectSkillID = slot0.selectSkillID or nil
end

slot0_0.initUITip = function(slot0)
	local slot3, slot4
	slot1 = slot0._tf:Find("frame/bg/title_bg/title")
	slot3 = slot0._tf:Find("frame/buttons/unlock_btn/Image")
	slot4 = slot0._tf:Find("frame/buttons/switch_btn/Image")

	setText(slot0._tf:Find("frame/buttons/detail_btn/Image"), i18n("meta_tactics_detail"))
	setText(slot3, i18n("meta_tactics_unlock"))
	setText(slot4, i18n("meta_tactics_switch"))
end

slot0_0.initUI = function(slot0)
	slot0.bg = slot0._tf:Find("print")
	slot1 = slot0._tf:Find("frame")
	slot0.skillTpl = slot1:Find("skilltpl")
	slot0.skillContainer = slot1:Find("skill_contain/content")
	slot2 = slot1:Find("buttons")
	slot0.detailBtn = slot2:Find("detail_btn")
	slot0.unlockBtn = slot2:Find("unlock_btn")
	slot0.switchBtn = slot2:Find("switch_btn")
	slot0.skillUIItemList = UIItemList.New(slot0.skillContainer, slot0.skillTpl)
end

slot0_0.addListener = function(slot0_1)
	onButton(slot0_1, slot0_1.bg, function ()
		slot0_1:Hide()

		if slot0_1.closeCB then
			slot0_1.closeCB()
		else
			slot0_1:Destroy()
		end
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1.detailBtn, function ()
		pg.m02:sendNotification(GAME.GO_SCENE, SCENE.METACHARACTER, {
			autoOpenTactics = true,
			autoOpenShipConfigID = slot0_1.metaShipVO.configId
		})
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.unlockBtn, function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			hideYes = true,
			hideNo = true,
			type = MSGBOX_TYPE_META_SKILL_UNLOCK,
			metaShipVO = slot0_1.metaShipVO,
			skillID = slot0_1.selectSkillID
		})
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.switchBtn, function ()
		pg.m02:sendNotification(GAME.TACTICS_META_SWITCH_SKILL, {
			shipID = slot0_1.metaShipVO.id,
			skillID = slot0_1.selectSkillID
		})
	end, SFX_PANEL)
end

slot0_0.updateSkillTF = function(slot0_1, slot1, slot2_1)
	local slot3, slot4, slot5, slot6, slot8, slot9, slot10, slot11, slot12, slot13, slot14, slot15, slot16, slot17, slot18, slot19, slot21
	slot3 = slot1:Find("frame")
	slot4 = slot3:Find("skillInfo")
	slot5 = slot3:Find("empty")
	slot6 = slot3:Find("mask")
	slot8 = slot4:Find("descView/Viewport/desc")
	slot9 = slot4:Find("next_contain/label")
	slot10 = slot4:Find("next_contain/Text")
	slot11 = slot4:Find("name_contain/name")
	slot12 = slot4:Find("name_contain/level_contain/Text")
	slot13 = slot3:Find("Tag/learing")
	slot14 = slot3:Find("Tag/unlockable")
	slot15 = slot0_1.metaShipVO:getMetaSkillLevelBySkillID(slot2_1)
	slot16 = getSkillConfig(slot2_1)
	slot17 = slot2_1 == slot0_1.metaTacticsInfo.curSkillID
	slot18 = slot15 > 0

	setImageSprite(slot4:Find("icon"), LoadSprite("skillicon/" .. slot16.icon))
	setText(slot8, getSkillDesc(slot2_1, slot18 and slot15 or 1))
	setText(slot11, getSkillName(slot16.id))
	setText(slot12, slot15)

	slot19 = slot0_1.metaTacticsInfo:getSkillExp(slot2_1)
	slot21 = pg.skill_data_template[slot2_1].max_level <= slot15

	if not slot21 then
		if slot18 then
			setText(slot10, setColorStr(slot19, COLOR_GREEN) .. "/" .. MetaCharacterConst.getMetaSkillTacticsConfig(slot2_1, slot15).need_exp)
			setActive(slot9, true)
			setActive(slot10, true)
		else
			setActive(slot9, false)
			setActive(slot10, false)
		end
	else
		setText(slot10, "Max")
	end

	setActive(slot13, slot17 and not slot21)
	setActive(slot14, not slot18)
	setActive(slot6, not slot18)
	onToggle(slot0_1, slot1, function (slot0)
		if slot0 then
			slot0_1.selectSkillID = slot2_1

			slot0_1:updateButtons(slot0_1.selectSkillID)
		end
	end, SFX_PANEL)
end

slot0_0.updateSkillList = function(slot0_1)
	local slot1_1
	slot1_1 = MetaCharacterConst.getTacticsSkillIDListByShipConfigID(slot0_1.metaShipVO.configId)

	slot0_1.skillUIItemList:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			slot1 = slot1 + 1
			slot0_1.skillToggleList = slot0_1.skillToggleList or {}
			slot0_1.skillToggleList[slot1] = slot2

			slot0_1:updateSkillTF(slot2, slot1_1[slot1])
		end
	end)
	slot0_1.skillUIItemList:align(#slot1_1)
end

slot0_0.updateButtons = function(slot0, slot1)
	local slot2, slot3, slot4
	slot2 = slot1 or slot0.selectSkillID
	slot3 = slot2 == slot0.metaTacticsInfo.curSkillID
	slot4 = slot0.metaShipVO:getMetaSkillLevelBySkillID(slot2) > 0
	slot5 = slot0.metaShipVO:isSkillLevelMax(slot2)

	if slot3 or slot5 then
		setActive(slot0.detailBtn, true)
		setActive(slot0.unlockBtn, false)
		setActive(slot0.switchBtn, false)
	elseif not slot4 then
		setActive(slot0.detailBtn, true)
		setActive(slot0.unlockBtn, true)
		setActive(slot0.switchBtn, false)
	elseif slot4 and not slot3 then
		setActive(slot0.detailBtn, true)
		setActive(slot0.unlockBtn, false)
		setActive(slot0.switchBtn, true)
	end
end

slot0_0.reUpdate = function(slot0, slot1, slot2)
	slot0:setData(slot1, slot2)
	slot0:updateSkillList()
	slot0:updateButtons()
end

return slot0_0
