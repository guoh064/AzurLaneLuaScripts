slot0 = class("IslandShipSkillPage", import("...base.IslandBasePage"))

slot0.getUIName = function(slot0)
	return "IslandShipSkillUI"
end

slot0.OnLoaded = function(slot0)
	slot0.skillIcon = slot0._tf:Find("adapt/attr_panel/skill/icon")
	slot0.skillName = slot0._tf:Find("adapt/attr_panel/skill/name"):GetComponent(typeof(Text))
	slot0.skillLv = slot0._tf:Find("adapt/attr_panel/skill/level"):GetComponent(typeof(Text))
	slot0.descTxt = slot0._tf:Find("adapt/attr_panel/desc/Text"):GetComponent(typeof(Text))
	slot0.descList = UIItemList.New(slot0._tf:Find("adapt/attr_panel/desc/list"), slot0._tf:Find("adapt/attr_panel/desc/list/tpl"))
	slot0.consumeList = UIItemList.New(slot0._tf:Find("adapt/attr_panel/consume/list"), slot0._tf:Find("adapt/attr_panel/consume/list/tpl"))
	slot0.upgradeBtn = slot0._tf:Find("adapt/attr_panel/consume/upgrade")
	slot0.tipTxt = slot0._tf:Find("adapt/attr_panel/consume/tip"):GetComponent(typeof(Text))
	slot0.goldTr = slot0._tf:Find("adapt/attr_panel/consume/label")
	slot0.goldTxt = slot0._tf:Find("adapt/attr_panel/consume/label/Text"):GetComponent(typeof(Text))
	slot0.goldIco = slot0._tf:Find("adapt/attr_panel/consume/label/icon")

	setText(slot0._tf:Find("adapt/attr_panel/consume/label/label1"), i18n("island_ship_breakout_consume"))
end

slot0.OnInit = function(slot0)
end

slot0.AddListeners = function(slot0)
	slot0:AddListener(GAME.ISLAND_UPGRADE_SKILL_DONE, slot0.OnSkillUpgrade)
end

slot0.RemoveListeners = function(slot0)
	slot0:RemoveListener(GAME.ISLAND_UPGRADE_SKILL_DONE, slot0.OnSkillUpgrade)
end

slot0.OnSkillUpgrade = function(slot0)
	slot0:Flush()
end

slot0.OnShow = function(slot0, slot1)
	slot0.selectedId = slot1

	slot0:Flush()
end

slot0.Flush = function(slot0)
	local slot1
	slot1 = getProxy(IslandProxy):GetIsland():GetCharacterAgency():GetShipById(slot0.selectedId)

	if slot1 == nil then
		return
	end

	slot0:UpdateMainView(slot1)
end

slot0.UpdateMainView = function(slot0, slot1)
	slot2 = slot1:GetMainSkill()
	slot3 = slot1:GetNextLevelMainSkillId()

	slot0:FlushLevelAndIcon(slot1, slot2, slot3)
	slot0:FlushDesc(slot1, slot2, slot3)
	slot0:FlushConsume(slot1, slot2, slot3)
	slot0:FlushUpgradeBtn(slot1, slot2, slot3)
end

slot0.FlushLevelAndIcon = function(slot0, slot1, slot2, slot3)
	local slot4
	slot4 = pg.island_chara_skill[slot2]

	GetImageSpriteFromAtlasAsync("island/IslandSkillIcon/" .. slot4.icon, "", slot0.skillIcon)

	slot0.skillName.text = slot4.name

	if slot3 then
		slot0.skillLv.text = "<color=#393a3c>[ Lv." .. slot4.level .. " ]</color><color=#006cff>   >   [ Lv." .. slot4.level + 1 .. " ]</color>"
	else
		slot0.skillLv.text = "<color=#393a3c>MAX</color>"
	end
end

slot0.FlushDesc = function(slot0, slot1, slot2_1, slot3)
	local slot4_1
	slot4_1 = slot1:GetMainSkillUpgradeEffectDesc()

	slot0.descList:make(function (slot0, slot1, slot2)
		local slot3, slot4, slot6, slot7
		if slot0 == UIItemList.EventUpdate then
			slot3 = slot4_1[slot1 + 1]
			slot4 = slot3.level
			slot6 = pg.island_chara_skill[slot2_1].level
			slot7 = slot6 + 1 == slot4 and "#006cff" or "#393a3c"

			setText(slot2:Find("level"), "<color=" .. slot7 .. ">[ Lv." .. slot4 .. " ]</color>")
			setText(slot2:Find("Text"), "<color=" .. slot7 .. ">" .. i18n("island_word_unlock") .. slot3.desc .. "</color>")

			GetOrAddComponent(slot2, typeof(CanvasGroup)).alpha = slot4 <= slot6 + 1 and 1 or 0.4
		end
	end)
	slot0.descList:align(#slot4_1)

	if slot3 then
		slot0.descTxt.text = pg.island_chara_skill[slot3].desc
	else
		slot0.descTxt.text = pg.island_chara_skill[slot2_1].desc
	end
end

slot0.FlushConsume = function(slot0_1, slot1, slot2, slot3)
	local slot4_1, slot5_1
	slot4_1 = slot1:GetUpgradeSkillConsume()
	slot5_1 = getProxy(IslandProxy):GetIsland():GetInventoryAgency()

	slot0_1.consumeList:make(function (slot0, slot1, slot2)
		local slot3, slot5
		if slot0 == UIItemList.EventUpdate then
			local slot4_2
			slot3 = slot4_1[slot1 + 2]
			slot4_2 = Drop.New({
				type = slot3[1],
				id = slot3[2],
				count = slot3[3]
			})

			updateCustomDrop(slot2, slot4_2)

			slot5 = slot5_1:GetOwnCount(slot4_2.id)

			setText(slot2:Find("icon_bg/count"), setColorStr(slot5, slot4_2.count <= slot5 and "#FFFFFF" or "#ff7e7e") .. "/" .. slot4_2.count)
			onButton(slot0_1, slot2, function ()
				slot0_1:ShowMsgBox({
					title = i18n("island_word_ship_buff_desc"),
					type = IslandMsgBox.TYPE_ITEM_DESC,
					itemId = slot4_2.id
				})
			end, SFX_PANEL)
		end
	end)
	slot0_1.consumeList:align(math.max(0, #slot4_1 - 1))
end

slot0.FlushUpgradeBtn = function(slot0_1, slot1_1, slot2, slot3)
	local slot4, slot6, slot7, slot8, slot5_1
	slot4 = slot1_1:GetUpgradeSkillConsume()
	slot5_1 = slot1_1:CanUpgradeMainSkill()
	slot0_1.upgradeBtn:GetComponent(typeof(Image)).color = slot5_1 and Color.New(0.2235294, 0.7490196, 1, 1) or Color.New(0.6117647, 0.6117647, 0.6117647, 1)
	slot6 = true

	if slot3 then
		slot8 = pg.island_chara_skill[slot3].upgrade_unlock
		slot6 = slot8 <= slot1_1:GetLevel()
		slot0_1.tipTxt.text = i18n("island_need_ship_level", slot8)
	end

	slot7 = slot4[1]

	if slot7 then
		slot8 = Drop.New({
			type = slot7[1],
			id = slot7[2],
			count = slot7[3]
		})

		GetImageSpriteFromAtlasAsync(slot8:getConfigTable().icon, "", slot0_1.goldIco)

		slot0_1.goldTxt.text = slot8.count
	end

	setActive(slot0_1.tipTxt.gameObject, not slot6)
	setActive(slot0_1.goldTr, slot6 and slot7)
	setActive(slot0_1.upgradeBtn, not slot1_1:IsMaxMainSkillLevel())
	onButton(slot0_1, slot0_1.upgradeBtn, function ()
		if not slot5_1 then
			return
		end

		slot0_1:emit(IslandMediator.UPGRADE_SKILL, slot1_1.id)
	end, SFX_PANEL)
end

slot0.OnDestroy = function(slot0)
end

return slot0
