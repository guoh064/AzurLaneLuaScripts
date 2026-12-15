local slot0_0
slot0_0 = class("MetaSkillDetailBoxLayer", import("...base.BaseUI"))

slot0_0.getUIName = function(slot0)
	return "MetaSkillDetailBoxUI"
end

slot0_0.getResource = function(slot0)
	local slot1, slot3
	slot1 = {}
	slot3 = MetaCharacterConst.getTacticsSkillIDListByShipConfigID(getProxy(BayProxy):getShipById(slot0.contextData.metaShipID).configId)

	for slot7 = 1, #slot3 do
		table.insert(slot1, "skillicon/" .. getSkillConfig(slot3[slot7]).icon)
	end

	table.insertto(slot1, slot0_0.super.getResource(slot0))

	return slot1
end

slot0_0.init = function(slot0)
	slot0:initUITextTips()
	slot0:initData()
	slot0:findUI()
	slot0:addListener()
end

slot0_0.didEnter = function(slot0)
	pg.UIMgr.GetInstance():BlurPanel(slot0._tf)
	slot0:updateShipDetail()
	slot0:updateSkillList()
end

slot0_0.willExit = function(slot0)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf)
end

slot0_0.initUITextTips = function(slot0)
	local slot2, slot3
	slot2 = slot0._tf:Find("Window/MetaSkillDetailBox/ExpDetail/ExpTipText")
	slot3 = slot0._tf:Find("Window/MetaSkillDetailBox/TipText")

	setText(slot0._tf:Find("Window/top/bg/infomation/title"), i18n("battle_end_subtitle2"))
	setText(slot2, i18n("meta_skill_dailyexp"))
	setText(slot3, i18n("meta_skill_learn"))
end

slot0_0.initData = function(slot0)
	slot0.metaProxy = getProxy(MetaCharacterProxy)
	slot0.metaShipID = slot0.contextData.metaShipID
end

slot0_0.findUI = function(slot0)
	slot0.bg = slot0._tf:Find("BG")
	slot0.window = slot0._tf:Find("Window")
	slot0.closeBtn = slot0.window:Find("top/btnBack")
	slot0.panel = slot0.window:Find("MetaSkillDetailBox")
	slot0.skillTpl = slot0.panel:Find("SkillTpl")
	slot0.expDetailTF = slot0.panel:Find("ExpDetail")
	slot0.shipIcon = slot0.expDetailTF:Find("IconTpl/Icon")
	slot0.shipNameText = slot0.expDetailTF:Find("NameMask/Name")
	slot0.expProgressText = slot0.expDetailTF:Find("ExpProgressText")
	slot0.skillContainer = slot0.panel:Find("ScrollView/Content")
	slot0.skillUIItemList = UIItemList.New(slot0.skillContainer, slot0.skillTpl)
end

slot0_0.addListener = function(slot0_1)
	onButton(slot0_1, slot0_1.bg, function ()
		slot0_1:closeView()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.closeBtn, function ()
		slot0_1:closeView()
	end, SFX_PANEL)
end

slot0_0.updateSkillTF = function(slot0_1, slot1, slot2_1)
	local slot3, slot4, slot5, slot6, slot7, slot9, slot10, slot11, slot12, slot13, slot15, slot16, slot17, slot21, slot25, slot26, slot14_1, slot18_1, slot19_1, slot20_1
	slot3 = slot1:Find("frame")
	slot4 = slot1:Find("check_mark")
	slot5 = slot3:Find("skillInfo")
	slot6 = slot3:Find("mask")
	slot7 = slot3:Find("Slider")
	slot9 = slot5:Find("ExpProgressText")
	slot10 = slot5:Find("name_contain/name")
	slot11 = slot5:Find("name_contain/level_contain/Text")
	slot12 = slot3:Find("Tag/learing")
	slot13 = slot3:Find("Tag/unlockable")
	slot14_1 = getProxy(BayProxy):getShipById(slot0_1.metaShipID)
	slot15 = slot14_1:getMetaSkillLevelBySkillID(slot2_1)
	slot16 = getSkillConfig(slot2_1)

	setImageSprite(slot5:Find("icon"), LoadSprite("skillicon/" .. slot16.icon))
	setText(slot10, shortenString(getSkillName(slot16.id), 8))
	setText(slot11, slot15)

	slot17 = slot0_1.metaProxy:getMetaTacticsInfoByShipID(slot0_1.metaShipID)
	slot18_1 = slot2_1 == slot17.curSkillID
	slot19_1 = slot15 > 0
	slot20_1 = slot14_1:isSkillLevelMax(slot2_1)
	slot21 = slot17:getSkillExp(slot2_1)

	if not (pg.skill_data_template[slot2_1].max_level <= slot15) then
		if slot19_1 then
			slot25 = MetaCharacterConst.getMetaSkillTacticsConfig(slot2_1, slot15).need_exp

			setText(slot9, slot21 .. "/" .. slot25)
			setSlider(slot7, 0, slot25, slot21)
			setActive(slot9, true)
			setActive(slot7, true)
		else
			setActive(slot9, false)
			setActive(slot7, false)
		end
	else
		setText(slot9, slot21 .. "/Max")
		setSlider(slot7, 0, 1, 1)
		setActive(slot9, true)
		setActive(slot7, true)
	end

	slot26 = slot18_1 and not slot20_1

	setActive(slot4, slot26)
	setActive(slot12, slot18_1 and not slot20_1)
	setActive(slot13, not slot19_1)
	setActive(slot6, not slot19_1)
	onToggle(slot0_1, slot1, function (slot0)
		local slot1
		if slot0 then
			if not slot19_1 then
				slot1 = pg.MsgboxMgr.GetInstance()

				slot1:ShowMsgBox({
					hideYes = true,
					hideNo = true,
					type = MSGBOX_TYPE_META_SKILL_UNLOCK,
					metaShipVO = slot14_1,
					skillID = slot2_1
				})
			elseif not slot18_1 and not slot20_1 then
				slot1 = pg.MsgboxMgr.GetInstance()

				slot1:ShowMsgBox({
					content = i18n("meta_switch_skill_box_title", getSkillName(slot2_1)),
					onYes = function ()
						pg.m02:sendNotification(GAME.TACTICS_META_SWITCH_SKILL, {
							shipID = slot0_1.metaShipID,
							skillID = slot2_1
						})
					end
				})
			elseif slot20_1 then
				pg.TipsMgr.GetInstance():ShowTips(i18n("meta_skill_maxtip2"))
			end
		end
	end, SFX_PANEL)
end

slot0_0.updateSkillList = function(slot0_1)
	local slot2_1
	slot2_1 = MetaCharacterConst.getTacticsSkillIDListByShipConfigID(getProxy(BayProxy):getShipById(slot0_1.metaShipID).configId)

	slot0_1.skillUIItemList:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			slot0_1:updateSkillTF(slot2, slot2_1[slot1 + 1])
		end
	end)
	slot0_1.skillUIItemList:align(#slot2_1)
end

slot0_0.updateShipDetail = function(slot0)
	slot1 = getProxy(BayProxy):getShipById(slot0.metaShipID)
	slot2 = slot1:getPainting()

	setImageSprite(slot0.shipIcon, LoadSprite("SquareIcon/" .. slot2, slot2))
	setScrollText(slot0.shipNameText, slot1:getName())
	setText(slot0.expProgressText, setColorStr(slot0.metaProxy:getMetaTacticsInfoByShipID(slot0.metaShipID).curDayExp, "#FFF152FF") .. "/" .. pg.gameset.meta_skill_exp_max.key_value)
end

return slot0_0
