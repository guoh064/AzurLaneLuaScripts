local slot0_0, slot1_0
slot0_0 = class("resumeLayer", import("..base.BaseUI"))

slot0_0.getUIName = function(slot0)
	return "resumeUI"
end

slot0_0.setPlayerVO = function(slot0, slot1)
	slot0.player = slot1
end

slot0_0.init = function(slot0)
	local slot1
	slot0.frame = slot0._tf:Find("frame")
	slot0.resumeIcon = slot0._tf:Find("frame/window/info/circle/head")
	slot0.resumeStars = slot0._tf:Find("frame/window/info/circle/head/stars")
	slot0.resumeStarTpl = slot0._tf:Find("frame/window/info/circle/head/star")
	slot0.resumeLv = slot0._tf:Find("frame/window/info/player_info/level_bg/level"):GetComponent(typeof(Text))
	slot0.resumeName = slot0._tf:Find("frame/window/info/player_info/name_bg/name"):GetComponent(typeof(Text))
	slot0.resumeInfo = slot0._tf:Find("frame/window/summary/content")
	slot0.resumeEmblem = slot0._tf:Find("frame/window/info/rank_bg/rank/Image")
	slot0.resumeEmblemLabel = slot0._tf:Find("frame/window/info/rank_bg/rank/label")
	slot0.resumeMedalList = slot0._tf:Find("frame/window/medalList/container")
	slot0.resumeMedalTpl = slot0._tf:Find("frame/window/medal_tpl")
	slot0.closeBtn = slot0._tf:Find("frame/window/title_bg/close_btn")
	slot0.circle = slot0._tf:Find("frame/window/info/circle/head/frame")
	slot0.titleText = slot0._tf:Find("frame/title/label_cn/text")
	slot1 = i18n("friend_resume_title_detail")

	if slot1 then
		setText(slot0.titleText, slot1)
	end
end

slot0_0.didEnter = function(slot0_1)
	slot0_1:display(slot0_1.player)
	onButton(slot0_1, slot0_1._tf, function ()
		slot0_1:emit(slot0_0.ON_CLOSE)
	end, SOUND_BACK)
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

slot0_0.display = function(slot0_1, slot1)
	local slot2, slot3, slot5, slot7, slot13, slot14, slot15, slot4_1
	if slot0_1.contextData.parent then
		setParent(slot0_1._tf, slot0_1.contextData.parent)
	else
		pg.UIMgr.GetInstance():BlurPanel(slot0_1._tf)
	end

	slot2 = SeasonInfo.getMilitaryRank(slot1.score, slot1.rank)
	slot3 = SeasonInfo.getEmblem(slot1.score, slot1.rank)

	LoadImageSpriteAsync("emblem/" .. slot3, slot0_1.resumeEmblem)
	LoadImageSpriteAsync("emblem/n_" .. slot3, slot0_1.resumeEmblemLabel)

	slot0_1.resumeName.text = slot1.name
	slot0_1.resumeLv.text = "Lv." .. slot1.level

	LoadSpriteAsync("qicon/" .. slot1:getPainting(), function (slot0)
		local slot1
		if not IsNil(slot0_1.resumeIcon) then
			slot1 = slot0_1.resumeIcon:GetComponent(typeof(Image))
			slot1.color = Color.white
			slot1.sprite = slot0 or LoadSprite("heroicon/unknown")
		end
	end)

	slot4_1 = AttireFrame.attireFrameRes(slot1, slot1.id == getProxy(PlayerProxy):getRawData().id, AttireConst.TYPE_ICON_FRAME, slot1.propose)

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

	slot5 = pg.ship_data_statistics[slot1.icon]
	slot7 = slot0_1.resumeStars.childCount

	for slot12 = slot7, Ship.New({
		configId = slot5.id
	}):getStar() - 1 do
		cloneTplTo(slot0_1.resumeStarTpl, slot0_1.resumeStars)
	end

	for slot12 = 0, slot0_1.resumeStars.childCount - 1 do
		slot0_1.resumeStars:GetChild(slot12).gameObject:SetActive(slot12 < slot5.star)
	end

	removeAllChildren(slot0_1.resumeMedalList)

	for slot12 = 1, 5 do
		slot13 = cloneTplTo(slot0_1.resumeMedalTpl, slot0_1.resumeMedalList)

		setActive(slot13:Find("empty"), slot12 > #slot1.displayTrophyList)

		if slot12 <= #slot1.displayTrophyList then
			setActive(slot13:Find("icon"), true)

			slot14 = slot1.displayTrophyList[slot12]

			if Trophy.IsLoveLetterID(slot14) then
				setLoveLetterMedal(slot13, LoveLetterTrophy.New({
					id = slot14
				}), {
					hideMark = true
				})
			else
				LoadImageSpriteAsync("medal/" .. pg.medal_template[slot1.displayTrophyList[slot12]].icon, slot13:Find("icon"), true)
			end
		end
	end

	for slot12, slot13 in ipairs(slot1_0) do
		slot14 = slot0_1.resumeInfo:GetChild(slot12 - 1)

		setText(slot14:Find("tag"), slot13.tag)

		slot15 = slot14:Find("value")

		if slot13.type == 1 then
			setText(slot15, slot0_1.player[slot13.value])
		elseif slot13.type == 2 then
			setText(slot15, string.format("%0.2f", math.max(slot0_1.player[slot13.value[2]], 0) / math.max(slot0_1.player[slot13.value[1]], 1) * 100) .. "%")
		elseif slot13.type == 3 then
			setText(slot15, string.format("%0.2f", (slot0_1.player[slot13.value[1]] or 1) / getProxy(CollectionProxy):getCollectionTotal() * 100) .. "%")
		end
	end
end

slot0_0.willExit = function(slot0)
	if not slot0.contextData.parent then
		pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf)
	end

	if slot0.circle.childCount > 0 then
		slot1 = slot0.circle:GetChild(0).gameObject

		PoolMgr.GetInstance():ReturnPrefab("IconFrame/" .. slot1.name, slot1.name, slot1)
	end
end

return slot0_0
