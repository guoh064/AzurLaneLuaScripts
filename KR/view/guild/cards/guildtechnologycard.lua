slot0 = class("GuildTechnologyCard")

slot0.Ctor = function(slot0, slot1, slot2)
	slot0.view = slot2

	pg.DelegateInfo.New(slot0)

	slot0._go = slot1
	slot0._tf = tf(slot1)
	slot0.titleImg = slot0._tf:Find("title"):GetComponent(typeof(Text))
	slot0.iconImag = slot0._tf:Find("icon"):GetComponent(typeof(Image))
	slot0.levelTxt = slot0._tf:Find("level"):GetComponent(typeof(Text))
	slot0.descTxt = slot0._tf:Find("desc"):GetComponent(typeof(Text))
	slot0.upgradeTF = slot0._tf:Find("upgrade")
	slot0.guildRes = slot0.upgradeTF:Find("cion")
	slot0.guildResTxt = slot0.upgradeTF:Find("cion/Text"):GetComponent(typeof(Text))
	slot0.goldRes = slot0.upgradeTF:Find("gold")
	slot0.goldResTxt = slot0.upgradeTF:Find("gold/Text"):GetComponent(typeof(Text))
	slot0.upgradeBtn = slot0.upgradeTF:Find("upgrade_btn")
	slot0.maxTF = slot0._tf:Find("max")
	slot0.breakoutTF = slot0._tf:Find("breakout")
	slot0.breakoutSlider = slot0._tf:Find("progress"):GetComponent(typeof(Slider))
	slot0.breakoutTxt = slot0._tf:Find("progress/Text"):GetComponent(typeof(Text))
	slot0.livnessTF = slot0.upgradeTF:Find("livness")

	setActive(slot0.breakoutSlider.gameObject, false)
	setActive(slot0.upgradeTF, false)
	setActive(slot0.maxTF, false)
	setActive(slot0.breakoutTF, false)
end

slot0.Update = function(slot0_1, slot1_1, slot2)
	local slot3, slot5, slot7, slot9, slot11, slot12, slot13, slot6_1, slot8_1
	slot3 = slot1_1.group.id
	slot0_1.titleImg.text = slot1_1:getConfig("name")
	slot0_1.iconImag.sprite = GetSpriteFromAtlas("GuildTechnology", slot3)
	slot5 = slot1_1:GetMaxLevel()
	slot6_1 = slot1_1:GetLevel()
	slot7 = slot1_1.group:GetFakeLevel()
	slot8_1 = math.max(slot5, slot7)

	if slot1_1:IsGuildMember() then
		slot0_1.levelTxt.text = "Lv." .. slot6_1
	else
		slot0_1.levelTxt.text = "Lv." .. slot6_1 .. "/" .. slot8_1 .. string.format(" [%s+%s]", slot5, math.max(0, slot7 - slot5))
	end

	slot0_1.descTxt.text = slot1_1:GetDesc()

	setActive(slot0_1.maxTF, slot8_1 <= slot6_1)
	setActive(slot0_1.upgradeTF, slot6_1 < slot8_1)

	slot9 = slot1_1:_ReachTargetLiveness_()

	removeOnButton(slot0_1._tf)

	if slot1_1:CanUpgrade() then
		slot9 = true
		slot0_1.guildResTxt.text, slot0_1.goldResTxt.text = slot1_1:GetConsume()

		onButton(slot0_1, slot0_1._tf, function ()
			if slot8_1 <= slot6_1 then
				return
			end

			slot0_1:DoUprade(slot1_1)
		end, SFX_PANEL)
	elseif not slot9 then
		setText(slot0_1.livnessTF, i18n("guild_tech_livness_no_enough_label", slot1_1:GetTargetLivness()))
	end

	setActive(slot0_1.guildRes, slot9)
	setActive(slot0_1.goldRes, slot9)
	setActive(slot0_1.upgradeBtn, slot9)
	setActive(slot0_1.livnessTF, not slot9)

	slot11 = slot2 and slot2.id == slot3

	setActive(slot0_1.breakoutSlider.gameObject, slot11)

	if slot11 then
		slot12 = slot2:GetTargetProgress()
		slot13 = slot2:GetProgress()
		slot0_1.breakoutSlider.value = slot13 / slot12
		slot0_1.breakoutTxt.text = slot13 .. "/" .. slot12
	end
end

slot0.DoUprade = function(slot0_1, slot1_1)
	local slot2_1, slot3_1
	slot2_1 = function()
		local slot1, slot2, slot3
		slot1, slot2 = slot1_1:GetConsume()
		slot3 = pg.MsgboxMgr.GetInstance()

		slot3:ShowMsgBox({
			content = i18n("guild_tech_consume_tip", slot1, slot2, slot1_1:getConfig("name")),
			onYes = function ()
				slot0_1.view:emit(GuildTechnologyMediator.ON_UPGRADE, slot1_1.group.id)
			end
		})
	end

	slot3_1 = function(slot0)
		local slot1, slot2, slot3, slot4, slot5
		if slot1_1:IsRiseInPrice() then
			slot1, slot2, slot3 = slot1_1:CanUpgradeBySelf()
			slot4 = i18n("guild_tech_price_inc_tip")

			if slot3 and not slot2 then
				slot4 = i18n("guild_tech_livness_no_enough", slot1_1:GetLivenessOffset())
			end

			slot5 = pg.MsgboxMgr.GetInstance()

			slot5:ShowMsgBox({
				content = slot4,
				onYes = slot0
			})
		else
			slot0()
		end
	end

	seriesAsync({
		function (slot0)
			slot3_1(slot0)
		end,
		function (slot0)
			slot2_1()
		end
	})
end

slot0.Destroy = function(slot0)
	pg.DelegateInfo.Dispose(slot0)
end

return slot0
