local slot0_0, slot1_0
slot0_0 = class("GuildAppiontPage", import(".GuildMemberBasePage"))

slot0_0.getUIName = function(slot0)
	return "GuildAppiontPage"
end

slot1_0 = {
	"commander",
	"deputyCommander",
	"picked",
	"normal"
}

slot0_0.OnLoaded = function(slot0)
	slot0_0.super.OnLoaded(slot0)

	slot0.dutyContainer = slot0._tf:Find("frame/duty")
	slot0.print = slot0._tf:Find("frame/prints/print"):GetComponent(typeof(Image))
	slot0.confirmBtn = slot0._tf:Find("frame/confirm_btn")
	slot0.nameTF = slot0._tf:Find("frame/info/name/Text"):GetComponent(typeof(Text))
	slot0.iconTF = slot0._tf:Find("frame/info/shipicon/icon"):GetComponent(typeof(Image))
	slot0.starsTF = slot0._tf:Find("frame/info/shipicon/stars")
	slot0.starTF = slot0._tf:Find("frame/info/shipicon/stars/star")
	slot0.levelTF = slot0._tf:Find("frame/info/level/Text"):GetComponent(typeof(Text))
	slot0.circle = slot0._tf:Find("frame/info/shipicon/frame")
	slot0.toggles = slot0._tf:Find("frame/duty"):GetComponent(typeof(ToggleGroup))
end

slot0_0.OnInit = function(slot0_1)
	onButton(slot0_1, slot0_1._tf, function ()
		slot0_1:Hide()
	end, SFX_PANEL)
end

slot0_0.ShouldShow = function(slot0)
	return slot0.memberVO.id ~= slot0.playerVO.id
end

slot0_0.OnShow = function(slot0_1)
	local slot3, slot5, slot6, slot7, slot9, slot10, slot12, slot14, slot15, slot16, slot2_1, slot4_1, slot8_1, slot11_1
	slot2_1 = slot0_1.memberVO
	slot3 = slot0_1.guildVO
	slot4_1 = slot3:getDutyByMemberId(slot0_1.playerVO.id)
	slot5 = slot3:getEnableDuty(slot4_1, slot2_1.duty)
	slot6 = slot3:getAssistantMaxCount()
	slot7 = slot3:getAssistantCount()
	slot8_1 = nil

	for slot12_1, slot13 in ipairs(slot1_0) do
		local slot14_1
		slot14_1 = slot0_1.dutyContainer:Find(slot13)
		slot15 = slot14_1:Find("Text")
		slot16 = false

		if slot2_1.duty == slot12_1 then
			setText(slot15, i18n("guild_duty_tip_1"))

			slot16 = true
		elseif not table.contains(slot5, slot12_1) then
			if slot6 <= slot7 and slot12_1 == 2 then
				setText(slot15, i18n("guild_deputy_commander_cnt_is_full"))
			else
				setText(slot15, i18n("guild_duty_tip_2"))
			end

			slot16 = true
		end

		setActive(slot15, not table.contains(slot5, slot12_1))

		if slot4_1 == GuildConst.DUTY_COMMANDER and slot12_1 == 2 and not slot16 then
			if slot6 <= slot7 then
				setText(slot15, i18n("guild_deputy_commander_cnt_is_full"))
			else
				setText(slot15, i18n("guild_deputy_commander_cnt", slot7, slot6))
			end

			setActive(slot15, true)
		end

		setToggleEnabled(slot14_1, table.contains(slot5, slot12_1))
		onToggle(slot0_1, slot14_1, function (slot0)
			if slot0 then
				slot8_1 = slot12_1
				slot0_1.selectedToggle = slot14_1
			end
		end, SFX_PANEL)
	end

	slot9 = slot0_1.dutyContainer:Find("commander/Image2")

	if slot4_1 == GuildConst.DUTY_COMMANDER and GuildConst.DUTY_DEPUTY_COMMANDER < slot2_1.duty then
		onButton(slot0_1, slot9, function ()
			pg.TipsMgr.GetInstance():ShowTips(i18n("guild_duty_shoule_be_deputy_commander"))
		end, SFX_PANEL)
	else
		slot10 = slot9:GetComponent(typeof(Button))

		if not IsNil(slot10) then
			Object.Destroy(slot10)
		end
	end

	slot10 = slot3:getFaction()

	if slot10 == GuildConst.FACTION_TYPE_BLHX then
		slot0_1.print.color = Color.New(0.4235294117647059, 0.6313725490196078, 0.9568627450980393)
	elseif slot10 == GuildConst.FACTION_TYPE_CSZZ then
		slot0_1.print.color = Color.New(0.9568627450980393, 0.44313725490196076, 0.42745098039215684)
	end

	slot0_1.nameTF.text = slot2_1.name
	slot11_1 = AttireFrame.attireFrameRes(slot2_1, slot2_1.id == getProxy(PlayerProxy):getRawData().id, AttireConst.TYPE_ICON_FRAME, slot2_1.propose)

	PoolMgr.GetInstance():GetPrefab("IconFrame/" .. slot11_1, slot11_1, true, function (slot0)
		if IsNil(slot0_1._tf) then
			return
		end

		if slot0_1.circle then
			slot0.name = slot11_1
			findTF(slot0.transform, "icon"):GetComponent(typeof(Image)).raycastTarget = false

			setParent(slot0, slot0_1.circle, false)
		else
			PoolMgr.GetInstance():ReturnPrefab("IconFrame/" .. slot11_1, slot11_1, slot0)
		end
	end)

	slot12 = pg.ship_data_statistics[slot2_1.icon]

	LoadSpriteAsync("qicon/" .. Ship.New({
		configId = slot2_1.icon,
		skin_id = slot2_1.skinId
	}):getPainting(), function (slot0)
		if not IsNil(slot0_1.iconTF) then
			slot0_1.iconTF.sprite = slot0
		end
	end)

	slot14 = slot0_1.starsTF.childCount

	for slot18 = slot14, slot12.star - 1 do
		cloneTplTo(slot0_1.starTF, slot0_1.starsTF)
	end

	for slot18 = 1, slot14 do
		setActive(slot0_1.starsTF:GetChild(slot18 - 1), slot18 <= slot12.star)
	end

	slot0_1.levelTF.text = "Lv." .. slot2_1.level

	onButton(slot0_1, slot0_1.confirmBtn, function ()
		local slot0, slot1
		slot0 = function()
			slot0_1:emit(GuildMemberMediator.SET_DUTY, slot2_1.id, slot8_1)
			slot0_1:Hide()
		end

		if slot4_1 == GuildConst.DUTY_COMMANDER and slot8_1 == GuildConst.DUTY_COMMANDER then
			slot1 = pg.MsgboxMgr.GetInstance()

			slot1:ShowMsgBox({
				content = i18n("guild_transfer_president_confirm", slot2_1.name),
				onYes = slot0
			})
		else
			slot0()
		end
	end, SFX_CONFIRM)
end

slot0_0.Hide = function(slot0)
	slot0.toggles:SetAllTogglesOff()
	slot0_0.super.Hide(slot0)
end

return slot0_0
