local slot0_0
slot0_0 = class("GuildImpeachPage", import(".GuildMemberBasePage"))

slot0_0.getUIName = function(slot0)
	return "GuildImpeachPage"
end

slot0_0.OnLoaded = function(slot0)
	slot0_0.super.OnLoaded(slot0)

	slot0.impeachconfirmBtn = slot0._tf:Find("frame/confirm_btn")
	slot0.impeachcancelBtn = slot0._tf:Find("frame/cancel_btn")
	slot0.impeachnameTF = slot0._tf:Find("frame/info/name/Text"):GetComponent(typeof(Text))
	slot0.impeachiconTF = slot0._tf:Find("frame/info/shipicon/icon"):GetComponent(typeof(Image))
	slot0.impeachduty = slot0._tf:Find("frame/duty"):GetComponent(typeof(Image))
	slot0.impeachstarsTF = slot0._tf:Find("frame/info/shipicon/stars")
	slot0.impeachstarTF = slot0._tf:Find("frame/info/shipicon/stars/star")
	slot0.impeachlevelTF = slot0._tf:Find("frame/info/level/Text"):GetComponent(typeof(Text))
	slot0.circle = slot0._tf:Find("frame/info/shipicon/frame")
end

slot0_0.OnInit = function(slot0_1)
	onButton(slot0_1, slot0_1.impeachcancelBtn, function ()
		slot0_1:Hide()
	end, SFX_CONFIRM)
	onButton(slot0_1, slot0_1._tf, function ()
		slot0_1:Hide()
	end, SFX_CONFIRM)
end

slot0_0.OnShow = function(slot0_1)
	local slot1, slot5, slot8, slot2_1, slot3_1, slot4_1
	slot1 = slot0_1.guildVO
	slot2_1 = slot0_1.playerVO
	slot3_1 = slot0_1.memberVO
	slot0_1.impeachnameTF.text = slot3_1.name
	slot4_1 = AttireFrame.attireFrameRes(slot3_1, slot3_1.id == getProxy(PlayerProxy):getRawData().id, AttireConst.TYPE_ICON_FRAME, slot3_1.propose)

	PoolMgr.GetInstance():GetPrefab("IconFrame/" .. slot4_1, slot4_1, true, function (slot0)
		if IsNil(slot0_1._tf) then
			return
		end

		if slot0_1.cirCle then
			slot0.name = slot4_1
			findTF(slot0.transform, "icon"):GetComponent(typeof(Image)).raycastTarget = false

			setParent(slot0, slot0_1.cirCle, false)
		else
			PoolMgr.GetInstance():ReturnPrefab("IconFrame/" .. slot4_1, slot4_1, slot0)
		end
	end)

	slot5 = pg.ship_data_statistics[slot3_1.icon]

	LoadSpriteAsync("qicon/" .. Ship.New({
		configId = slot3_1.icon,
		skin_id = slot3_1.skinId
	}):getPainting(), function (slot0)
		if not IsNil(slot0_1.impeachiconTF) then
			slot0_1.impeachiconTF.sprite = slot0
		end
	end)

	slot0_1.impeachduty.sprite = GetSpriteFromAtlas("dutyicon", "icon_" .. slot3_1.duty)
	slot8 = slot0_1.impeachstarsTF.childCount

	for slot12 = slot8, slot5.star - 1 do
		cloneTplTo(slot0_1.impeachstarTF, slot0_1.impeachstarsTF)
	end

	for slot12 = 1, slot8 do
		setActive(slot0_1.impeachstarsTF:GetChild(slot12 - 1), slot12 <= slot5.star)
	end

	slot0_1.impeachlevelTF.text = "Lv." .. slot3_1.level

	onButton(slot0_1, slot0_1.impeachconfirmBtn, function ()
		local slot0
		if slot3_1.id == slot2_1.id then
			return
		end

		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			content = i18n("guild_impeach_tip"),
			onYes = function ()
				slot0_1:emit(GuildMemberMediator.IMPEACH, slot3_1.id)
				slot0_1:Hide()
			end
		})
	end, SFX_CONFIRM)
end

return slot0_0
