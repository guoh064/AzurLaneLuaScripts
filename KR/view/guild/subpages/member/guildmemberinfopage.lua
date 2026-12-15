local slot0_0, slot1_0
slot0_0 = class("GuildMemberInfoPage", import(".GuildMemberBasePage"))

slot0_0.getUIName = function(slot0)
	return "GuildMemberInfoPage"
end

slot1_0 = {
	{
		value = "shipCount",
		type = 1,
		tag = i18n("friend_resume_ship_count")
	},
	{
		type = 3,
		tag = i18n("friend_resume_collection_rate"),
		value = {
			"collectionCount"
		}
	},
	{
		value = "attackCount",
		type = 1,
		tag = i18n("friend_resume_attack_count")
	},
	{
		type = 2,
		tag = i18n("friend_resume_attack_win_rate"),
		value = {
			"attackCount",
			"winCount"
		}
	},
	{
		value = "pvp_attack_count",
		type = 1,
		tag = i18n("friend_resume_manoeuvre_count")
	},
	{
		type = 2,
		tag = i18n("friend_resume_manoeuvre_win_rate"),
		value = {
			"pvp_attack_count",
			"pvp_win_count"
		}
	},
	{
		value = "collect_attack_count",
		type = 1,
		tag = i18n("friend_event_count")
	}
}

slot0_0.OnLoaded = function(slot0)
	slot0_0.super.OnLoaded(slot0)

	slot0.infonameTF = slot0._tf:Find("frame/info/name/Text"):GetComponent(typeof(Text))
	slot0.infoiconTF = slot0._tf:Find("frame/info/shipicon/icon"):GetComponent(typeof(Image))
	slot0.infoduty = slot0._tf:Find("frame/duty"):GetComponent(typeof(Image))
	slot0.infostarsTF = slot0._tf:Find("frame/info/shipicon/stars")
	slot0.infostarTF = slot0._tf:Find("frame/info/shipicon/stars/star")
	slot0.infolevelTF = slot0._tf:Find("frame/info/level/Text"):GetComponent(typeof(Text))
	slot0.circle = slot0._tf:Find("frame/info/shipicon/frame")
	slot0.resumeInfo = slot0._tf:Find("frame/content")
end

slot0_0.OnInit = function(slot0_1)
	onButton(slot0_1, slot0_1._tf, function ()
		slot0_1:Hide()
	end, SFX_CONFIRM)
end

slot0_0.Show = function(slot0, slot1, slot2, slot3, slot4)
	slot0.guildVO = slot1
	slot0.playerVO = slot2
	slot0.memberVO = slot3

	slot0:emit(GuildMemberMediator.OPEN_DESC_INFO, slot3)

	if slot4 then
		slot4()
	end
end

slot0_0.Flush = function(slot0_1, slot1)
	local slot2, slot3, slot5, slot8, slot14, slot15, slot4_1
	pg.UIMgr.GetInstance():BlurPanel(slot0_1._tf)
	setActive(slot0_1._tf, true)
	slot0_1._tf:SetAsLastSibling()
	slot0_1.onShowCallBack(slot0_1.buttonPos)

	slot2 = slot0_1.guildVO
	slot3 = slot0_1.memberVO
	slot0_1.infonameTF.text = slot3.name
	slot4_1 = AttireFrame.attireFrameRes(slot3, slot3.id == getProxy(PlayerProxy):getRawData().id, AttireConst.TYPE_ICON_FRAME, slot3.propose)

	PoolMgr.GetInstance():GetPrefab("IconFrame/" .. slot4_1, slot4_1, true, function (slot0)
		if IsNil(slot0_1._tf) then
			return
		end

		if slot0_1.circle then
			slot0.name = slot4_1
			findTF(slot0.transform, "icon"):GetComponent(typeof(Image)).raycastTarget = false

			setParent(slot0, slot0_1.circle, false)
		else
			PoolMgr.GetInstance():ReturnPrefab("IconFrame/" .. slot4_1, slot4_1, slot0)
		end
	end)

	slot5 = pg.ship_data_statistics[slot3.icon]

	LoadSpriteAsync("qicon/" .. Ship.New({
		configId = slot3.icon,
		skin_id = slot3.skinId
	}):getPainting(), function (slot0)
		if not IsNil(slot0_1.infoiconTF) then
			slot0_1.infoiconTF.sprite = slot0
		end
	end)

	slot0_1.infoduty.sprite = GetSpriteFromAtlas("dutyicon", "icon_" .. slot3.duty)
	slot8 = slot0_1.infostarsTF.childCount

	for slot12 = slot8, slot5.star - 1 do
		cloneTplTo(slot0_1.infostarTF, slot0_1.infostarsTF)
	end

	for slot12 = 1, slot8 do
		setActive(slot0_1.infostarsTF:GetChild(slot12 - 1), slot12 <= slot5.star)
	end

	slot0_1.infolevelTF.text = "Lv." .. slot3.level

	for slot12, slot13 in ipairs(slot1_0) do
		slot14 = slot0_1.resumeInfo:GetChild(slot12 - 1)

		setText(slot14:Find("tag"), slot13.tag)

		slot15 = slot14:Find("tag (1)")

		if slot13.type == 1 then
			setText(slot15, slot1[slot13.value])
		elseif slot13.type == 2 then
			setText(slot15, string.format("%0.2f", math.max(slot1[slot13.value[2]], 0) / math.max(slot1[slot13.value[1]], 1) * 100) .. "%")
		elseif slot13.type == 3 then
			setText(slot15, string.format("%0.2f", (slot1[slot13.value[1]] or 1) / getProxy(CollectionProxy):getCollectionTotal() * 100) .. "%")
		end
	end
end

return slot0_0
