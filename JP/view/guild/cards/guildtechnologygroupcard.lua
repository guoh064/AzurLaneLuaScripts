local slot0_0
slot0_0 = class("GuildTechnologyGroupCard", import(".GuildTechnologyCard"))

slot0_0.Ctor = function(slot0, slot1, slot2)
	slot0_0.super.Ctor(slot0, slot1, slot2)

	slot0.devBtn = slot0.breakoutTF:Find("dev_btn")
	slot0.cancelBtn = slot0.breakoutTF:Find("cancel_btn")
	slot0.devBtnTxt = slot0.devBtn:Find("Text"):GetComponent(typeof(Text))
end

slot0_0.Update = function(slot0_1, slot1_1, slot2, slot3_1)
	local slot5, slot6, slot7, slot8, slot9, slot4_1
	slot4_1 = slot1_1.id
	slot0_1.titleImg.text = slot1_1:getConfig("name")
	slot0_1.iconImag.sprite = GetSpriteFromAtlas("GuildTechnology", slot4_1)
	slot0_1.descTxt.text = slot1_1:GetDesc()
	slot5 = slot1_1:GetMaxLevel()
	slot6 = slot1_1:GetLevel()
	slot7 = slot1_1:GetState()

	setActive(slot0_1.maxTF, slot5 <= slot6)
	setActive(slot0_1.breakoutTF, slot6 < slot5)
	setActive(slot0_1.devBtn, slot7 == GuildTechnologyGroup.STATE_STOP and slot6 < slot5)
	setActive(slot0_1.breakoutSlider.gameObject, slot7 == GuildTechnologyGroup.STATE_START)
	setActive(slot0_1.cancelBtn, false)

	if slot6 < slot5 then
		onButton(slot0_1, slot0_1._tf, function ()
			local slot0
			if not slot3_1 then
				pg.TipsMgr.GetInstance():ShowTips(i18n("guild_tech_non_admin"))

				return
			end

			slot0 = pg.MsgboxMgr.GetInstance()

			slot0:ShowMsgBox({
				content = i18n("guild_start_tech_group_tip", slot1_1:getConfig("name")),
				onYes = function ()
					slot0_1.view:emit(GuildTechnologyMediator.ON_START, slot4_1)
				end
			})
		end, SFX_PANEL)

		slot0_1.levelTxt.text = "Lv." .. slot6 .. "/" .. slot5
	else
		slot0_1.levelTxt.text = "Lv." .. slot5 .. "/" .. slot5
	end

	if slot7 == GuildTechnologyGroup.STATE_START then
		slot8 = slot1_1:GetTargetProgress()
		slot9 = slot1_1:GetProgress()
		slot0_1.breakoutSlider.value = slot9 / slot8
		slot0_1.breakoutTxt.text = slot9 .. "/" .. slot8
	end

	onButton(slot0_1, slot0_1.cancelBtn, function ()
		local slot0
		if not slot3_1 then
			pg.TipsMgr.GetInstance():ShowTips(i18n("guild_tech_non_admin"))

			return
		end

		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			content = i18n("guild_cancel_tech_tip", slot1_1:getConfig("name")),
			onYes = function ()
				slot0_1.view:emit(GuildTechnologyMediator.ON_CANCEL_TECH, slot4_1)
			end
		})
	end, SFX_PANEL)

	slot0_1.devBtnTxt.text = i18n("guild_tech_donate_target", slot1_1:GetTargetProgress())
end

return slot0_0
