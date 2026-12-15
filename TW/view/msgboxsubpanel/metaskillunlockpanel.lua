slot0 = class("MetaSkillUnlockPanel", import(".MsgboxSubPanel"))

slot0.getUIName = function(slot0)
	return "MetaSkillUnlockBox"
end

slot0.OnInit = function(slot0)
	slot0:findUI()
	slot0:initData()
	slot0:addListener()
end

slot0.UpdateView = function(slot0, slot1)
	slot0:PreRefresh(slot1)
	slot0:updateContent(slot1)

	rtf(slot0.viewParent._window).sizeDelta = Vector2.New(1000, 638)

	slot0:PostRefresh(slot1)
end

slot0.findUI = function(slot0)
	local slot2
	slot0.tipText = slot0._tf:Find("Tip")
	slot0.materialTpl = slot0._tf:Find("Material")
	slot0.materialContainer = slot0._tf:Find("MaterialContainer")
	slot0.uiItemList = UIItemList.New(slot0.materialContainer, slot0.materialTpl)
	slot0.cancelBtn = slot0._tf:Find("Buttons/CancelBtn")
	slot0.confirmBtn = slot0._tf:Find("Buttons/ConfirmBtn")
	slot2 = slot0.confirmBtn:Find("Text")

	setText(slot0.cancelBtn:Find("Text"), i18n("word_cancel"))
	setText(slot2, i18n("word_ok"))
end

slot0.initData = function(slot0)
	slot0.curMetaShipID = nil
	slot0.curUnlockSkillID = nil
	slot0.curUnlockMaterialID = nil
	slot0.curUnlockMaterialNeedCount = nil
end

slot0.addListener = function(slot0_1)
	onButton(slot0_1, slot0_1.confirmBtn, function ()
		local slot1, slot2
		if not slot0_1.curUnlockMaterialID then
			pg.TipsMgr.GetInstance():ShowTips(i18n("meta_unlock_skill_select"))

			return
		elseif getProxy(BagProxy):getItemCountById(slot0_1.curUnlockMaterialID) < slot0_1.curUnlockMaterialNeedCount then
			pg.TipsMgr.GetInstance():ShowTips(i18n("word_materal_no_enough"))
		else
			slot1 = 0
			slot2 = 0

			for slot8, slot9 in ipairs(MetaCharacterConst.getMetaSkillTacticsConfig(slot0_1.curUnlockSkillID, 1).skill_unlock) do
				if slot0_1.curUnlockMaterialID == slot9[2] then
					slot1 = slot8
					slot2 = slot9[3]

					break
				end
			end

			pg.m02:sendNotification(GAME.TACTICS_META_UNLOCK_SKILL, {
				shipID = slot0_1.curMetaShipID,
				skillID = slot0_1.curUnlockSkillID,
				materialIndex = slot1,
				materialInfo = {
					id = slot0_1.curUnlockMaterialID,
					count = slot2
				}
			})
		end

		pg.MsgboxMgr.GetInstance():hide()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.cancelBtn, function ()
		pg.MsgboxMgr.GetInstance():hide()
	end, SFX_CANCEL)
end

slot0.updateContent = function(slot0_1, slot1)
	local slot2, slot3, slot4, slot7, slot8_1
	slot2 = slot1.metaShipVO
	slot3 = slot2:getMetaCharacter()
	slot0_1.curMetaShipID = slot2.id
	slot4 = slot1.skillID
	slot0_1.curUnlockSkillID = slot4

	setText(slot0_1.tipText, i18n("meta_unlock_skill_tip", ShipGroup.getDefaultShipNameByGroupID(slot3.id), getSkillName(slot4)))

	slot7 = MetaCharacterConst.getMetaSkillTacticsConfig(slot4, 1)
	slot8_1 = slot7.skill_unlock
	slot8_1 = {
		slot7.skill_unlock[1]
	}

	slot0_1.uiItemList:make(function (slot0, slot1, slot2)
		local slot3, slot4, slot5, slot6, slot8, slot9, slot10
		if slot0 == UIItemList.EventUpdate then
			slot3 = slot8_1[slot1 + 1]
			slot4 = slot2:Find("Item")
			slot5 = slot2:Find("SelectedTag")
			slot6 = slot2:Find("Count/Text")

			updateDrop(slot4, {
				type = DROP_TYPE_ITEM,
				id = slot3[2],
				count = slot3[3]
			})
			setActive(slot5, false)

			slot8 = slot3[2]
			slot9 = slot3[3]
			slot10 = getProxy(BagProxy):getItemCountById(slot8)

			setText(slot6, (slot10 < slot9 and setColorStr(slot10, COLOR_RED) or setColorStr(slot10, COLOR_GREEN)) .. "/" .. slot9)

			slot0_1.curUnlockMaterialID = slot8
			slot0_1.curUnlockMaterialNeedCount = slot9
		end
	end)
	slot0_1.uiItemList:align(#slot8_1)
end

return slot0
