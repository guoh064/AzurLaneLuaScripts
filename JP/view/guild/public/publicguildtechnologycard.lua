slot0 = class("PublicGuildTechnologyCard", import("..cards.GuildTechnologyCard"))

slot0.Update = function(slot0_1, slot1)
	local slot3, slot7, slot8, slot9, slot10, slot2_1, slot4_1, slot5_1, slot6_1
	slot2_1 = slot1.group.id
	slot3 = slot1.group
	slot4_1 = slot1:getConfig("name")
	slot0_1.titleImg.text = slot4_1
	slot0_1.iconImag.sprite = GetSpriteFromAtlas("GuildTechnology", slot2_1)
	slot5_1 = slot1:GetMaxLevel()
	slot6_1 = slot1:GetLevel()

	if slot1:IsGuildMember() then
		slot0_1.levelTxt.text = "Lv." .. slot6_1
	else
		slot0_1.levelTxt.text = "Lv." .. slot6_1 .. "/" .. slot5_1
	end

	slot0_1.descTxt.text = slot1:GetDesc()

	setActive(slot0_1.maxTF, slot5_1 <= slot6_1)
	setActive(slot0_1.upgradeTF, slot6_1 < slot5_1)

	slot7 = true

	removeOnButton(slot0_1._tf)

	if slot6_1 < slot5_1 then
		local slot8_1, slot9_1
		slot8_1, slot9_1 = slot1:GetConsume()
		slot0_1.guildResTxt.text = slot8_1
		slot0_1.goldResTxt.text = slot9_1

		onButton(slot0_1, slot0_1._tf, function ()
			local slot0
			if slot5_1 <= slot6_1 then
				return
			end

			slot0 = pg.MsgboxMgr.GetInstance()

			slot0:ShowMsgBox({
				content = i18n("guild_tech_consume_tip", slot8_1, slot9_1, slot4_1),
				onYes = function ()
					slot0_1.view:emit(PublicGuildMainMediator.UPGRADE_TECH, slot2_1)
				end
			})
		end, SFX_PANEL)
	end

	setActive(slot0_1.guildRes, slot7)
	setActive(slot0_1.goldRes, slot7)
	setActive(slot0_1.upgradeBtn, slot7)
	setActive(slot0_1.livnessTF, not slot7)

	slot8 = true

	setActive(slot0_1.breakoutSlider.gameObject, slot8)

	if slot8 then
		slot9 = slot3:GetTargetProgress()
		slot10 = slot3:GetProgress()
		slot0_1.breakoutSlider.value = slot10 / slot9
		slot0_1.breakoutTxt.text = slot10 .. "/" .. slot9
	end
end

return slot0
