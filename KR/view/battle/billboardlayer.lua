local slot0_0
slot0_0 = class("BillboardLayer", import("..base.BaseUI"))
slot0_0.PAGE_MILITARY = "military_btn"
slot0_0.PAGE_POWER = "fighting_btn"
slot0_0.PAGE_CHALLENGE = "challenge_btn"
slot0_0.PAGE_EXTRA_CHAPTER = "extra_chpater_btn"
slot0_0.PAGE_BOSS_BATTLE = "act_boss_battle_btn"
slot0_0.type2name = {
	"fighting",
	"collect",
	"pt",
	"pledge",
	"challenge",
	"extra_chpater",
	"act_boss_battle",
	military = "military"
}
slot0_0.type2pic = {
	"chara_battle",
	"chara_rank_collect",
	"chara_rank_pt",
	"chara_rank_collect",
	"challenge_rank",
	"title_extra_chapter",
	"title_extra_chapter",
	military = "chara_rank_mil"
}
slot0_0.tpye2titleWord = {
	{
		5,
		7,
		8,
		1
	},
	{
		5,
		7,
		8,
		2
	},
	{
		5,
		7,
		8,
		9
	},
	{
		5,
		7,
		8,
		3
	},
	{
		5,
		7,
		8,
		4
	},
	{
		5,
		7,
		8,
		4
	},
	{
		5,
		7,
		8,
		4
	},
	military = {
		5,
		6,
		8,
		9
	}
}

slot0_0.getUIName = function(slot0)
	return "BillboardUI"
end

slot0_0.getRankMsgList = function(slot0)
	if not slot0.rankMsgList then
		slot0.rankMsgList, slot0.rankMsgInfo = BillboardMediator:getRankMsg()
	end

	return slot0.rankMsgList
end

slot0_0.getRankMsgInfo = function(slot0, slot1)
	if not slot0.rankMsgInfo then
		slot0:getRankMsgList()
	end

	return slot0.rankMsgInfo[slot1]
end

slot0_0.getRankMsgId = function(slot0, slot1, slot2)
	local slot9, slot10
	for slot7, slot8 in ipairs(slot0:getRankMsgList()) do
		slot9 = slot0.rankMsgInfo[slot8]
		slot10 = slot9.type

		if slot10 == slot1 then
			if slot2 then
				slot10 = slot9.act_id

				if slot2 == slot10 then
					return slot2 or slot1
				end
			end
		end
	end

	return nil
end

slot0_0.setBillboard = function(slot0, slot1)
	slot0.billboard = slot1 or {}

	slot0:updateBillboard()
end

slot0_0.setRank = function(slot0, slot1, slot2, slot3, slot4, slot5)
	local slot6, slot8
	slot8 = slot4
	slot6 = slot0:getRankMsgId(slot8, slot5)

	if not slot0.rankList[slot6] then
		slot8 = {}
		slot0.rankList[slot6] = slot8
	end

	slot3 = slot3 or 1
	slot0.rankList[slot6][slot3] = slot1 or {}
	slot0.nextTime[slot6] = slot2

	if slot3 < 5 and slot0.rankList[slot6][slot3] and #slot0.rankList[slot6][slot3] >= 20 then
		slot0:emit(BillboardMediator.GET_POWERRANK, slot4, slot3 + 1, slot5)
	else
		slot0:updateRankCount(slot6)
		slot0:addRefreshTimer(slot0.nextTime[slot6], slot6)
	end
end

slot0_0.setPresonalPoint = function(slot0, slot1, slot2, slot3)
	local slot4
	slot4 = slot0:getRankMsgId(slot2, slot3)
	slot0.myPoint[slot4] = slot0.myPoint[slot4] and math.max(slot0.myPoint[slot4], slot1) or slot1
end

slot0_0.setPlayerRank = function(slot0, slot1, slot2, slot3, slot4)
	local slot5
	slot5 = slot0:getRankMsgId(slot3, slot4)
	slot0.myPoint[slot5] = slot0.myPoint[slot5] and math.max(slot0.myPoint[slot5], slot1) or slot1
	slot0.myRank[slot5] = slot0.myRank[slot5] and math.max(slot0.myRank[slot5], slot2) or slot2

	slot0:updatePlayerRankInfo(slot5)
end

slot0_0.setSeasonInfo = function(slot0, slot1)
	assert(slot1, "必须存在赛季信息")

	slot0.seasonInfo = slot1
end

slot0_0.setPlayer = function(slot0, slot1)
	slot0.player = slot1
end

slot0_0.setPlayerShip = function(slot0, slot1)
	slot0.playerShip = slot1
end

slot0_0.init = function(slot0_1)
	local slot1, slot8, slot9, slot11, slot13
	slot0_1.rankList = {}
	slot0_1.myPoint = {}
	slot0_1.myRank = {}
	slot0_1.nextTime = {}
	slot0_1.initedRank = {}
	slot0_1.scroll = {}
	slot0_1.rankItems = {}
	slot0_1.rtPage = {}
	slot0_1.rtBtn = {}
	slot0_1.closeBtn = slot0_1:findTF("top/btnBack")
	slot0_1.res = slot0_1:findTF("frame/res")
	slot0_1.sortBtns = slot0_1:findTF("frame/table_panel")
	slot0_1.tableTpl = slot0_1:findTF("btn_tpl", slot0_1.sortBtns)
	slot0_1.tipText = slot0_1:findTF("tip", slot0_1.sortBtns)
	slot0_1.mainPanel = slot0_1:findTF("frame/main_panel")
	slot0_1.pageTpl = slot0_1:findTF("page_tpl", slot0_1.mainPanel)
	slot0_1.militaryPage = slot0_1:findTF("military_page", slot0_1.mainPanel)
	slot0_1.collectCountAll = getProxy(CollectionProxy):getCollectionTotal()
	slot1 = slot0_1:findTF("title/frame", slot0_1.militaryPage)

	for slot5 = 1, 4 do
		local slot7_1
		slot7_1 = slot1:GetChild(slot5 - 1)

		setText(slot7_1, i18n("ranking_word_" .. slot0_1.tpye2titleWord.military[slot5]))
	end

	setActive(slot0_1.tableTpl, false)
	setActive(slot0_1.pageTpl, false)
	SetParent(slot0_1.tipText, slot0_1.res)

	for slot6, slot7_1 in ipairs(slot0_1:getRankMsgList()) do
		slot8 = slot0_1.rankMsgInfo[slot7_1]
		slot13 = slot0_1.type2name[slot8.type] .. "_page"
		slot0_1.rtPage[slot7_1] = cloneTplTo(slot0_1.pageTpl, slot0_1.mainPanel, slot13)

		setActive(slot0_1.rtPage[slot7_1], false)

		slot9 = slot0_1:findTF("title/frame", slot0_1.rtPage[slot7_1])

		for slot13 = 1, 4 do
			setText(slot9:GetChild(slot13 - 1), i18n("ranking_word_" .. slot0_1.tpye2titleWord[slot8.type][slot13]))
		end

		if slot8.type == 3 then
			setText(slot9:GetChild(3), pg.gameset.activity_res_id.description)
		end

		slot11 = slot0_1:findTF("content/rank_list", slot0_1.rtPage[slot7_1])
		slot0_1.scroll[slot7_1] = slot11:GetComponent("LScrollRect")
		slot0_1.rankItems[slot7_1] = {}

		slot0_1.scroll[slot7_1].onInitItem = function (slot0)
			slot0_1.rankItems[slot7_1][slot0] = slot0_1:createRankItem(slot0)
		end

		slot0_1.scroll[slot7_1].onUpdateItem = function (slot0, slot1)
			local slot2, slot3, slot4
			slot2 = slot0_1.rankItems[slot7_1][slot1]

			if not slot2 then
				slot2 = slot0_1:createPowerRankItem(slot1)
				slot0_1.rankItems[slot7_1][slot1] = slot2
			end

			slot3 = slot0_1.rankList[slot7_1][math.floor(slot0 / 20) + 1][slot0 % 20 + 1]
			slot4 = slot0_1:getRankMsgInfo(slot7_1)
			slot3.medal_small = slot4.medal_small
			slot3.max = slot4.type == 2 and slot0_1.collectCountAll or nil
			slot3.isTypePower = slot4.type == 1

			slot0_1:updatePowerRankTF(slot2.tf, slot3)
		end

		slot0_1.rtBtn[slot7_1] = cloneTplTo(slot0_1.tableTpl, slot0_1.sortBtns, slot0_1.type2name[slot8.type] .. "_btn")

		GetImageSpriteFromAtlasAsync("ui/billboardui_atlas", slot0_1.type2pic[slot8.type], slot0_1:findTF("Image", slot0_1.rtBtn[slot7_1]), true)
		GetImageSpriteFromAtlasAsync("ui/billboardui_atlas", slot0_1.type2pic[slot8.type] .. "_sel", slot0_1:findTF("check_mark/Image", slot0_1.rtBtn[slot7_1]), true)
		onToggle(slot0_1, slot0_1.rtBtn[slot7_1], function (slot0)
			setActive(slot0_1.rtPage[slot7_1], slot0)
			setActive(slot0_1.tipText, slot0)
		end, SFX_UI_TAG)
	end

	SetParent(slot0_1.tipText, slot0_1.sortBtns)

	slot0_1.title = slot0_1:findTF("title", slot0_1.militaryPage)
	slot0_1.content = slot0_1:findTF("content", slot0_1.militaryPage)
	slot0_1.rankContainer = slot0_1:findTF("rank_list/content", slot0_1.content)
	slot0_1.rankTpl = slot0_1:getTpl("rank_list/ranktpl", slot0_1.content)
	slot0_1.starty = slot0_1.rankContainer.anchoredPosition.y
	slot0_1.height = slot0_1.rankTpl:GetComponent(typeof(LayoutElement)).preferredHeight + slot0_1.rankContainer:GetComponent(typeof(VerticalLayoutGroup)).spacing
	slot0_1.scrollRect = slot0_1:findTF("military_page/content/rank_list", slot0_1.mainPanel)
end

slot0_0.didEnter = function(slot0_1)
	local slot1, slot3, slot4, slot8
	onButton(slot0_1, slot0_1.closeBtn, function ()
		slot0_1:emit(slot0_0.ON_BACK)
	end, SFX_CANCEL)

	slot1 = pg.SystemOpenMgr:GetInstance():isOpenSystem(slot0_1.player.level, "BillboardMediator")

	for slot6, slot7 in ipairs(slot0_1:getRankMsgList()) do
		slot8 = slot0_1.rankMsgInfo[slot7]

		if slot8.type == 1 or slot8.type == 2 then
			setActive(slot0_1.sortBtns:GetChild(slot6), slot1)
		end
	end

	onToggle(slot0_1, slot0_1.sortBtns:Find("military_btn"), function (slot0)
		setActive(slot0_1.militaryPage, slot0)
		setActive(slot0_1.tipText, not slot0)
	end, SFX_UI_TAG)
	slot0_1:updatePlayerMilitaryRankInfo()

	slot3 = slot0_1.contextData.index
	slot3 = slot3 or BillboardLayer.PAGE_MILITARY

	triggerToggle(slot0_1.sortBtns:Find(slot3), true)

	slot4 = slot3 == BillboardLayer.PAGE_EXTRA_CHAPTER and slot0_1.contextData.view == "LevelScene2"

	setActive(slot0_1.sortBtns, not slot4)
	setActive(slot0_1:findTF("frame/extra_chapter_bg"), slot4)
	setActive(slot0_1.sortBtns:Find("pledge_btn"), false)
end

slot0_0.filter = function(slot0, slot1)
end

slot0_0.updateBillboard = function(slot0_1)
	local slot6
	if not slot0_1.isInitBillboard then
		local slot1_1
		eachChild(slot0_1.rankContainer, function (slot0)
			setActive(slot0, false)
		end)
		assert(slot0_1.billboard, "排行榜数据为空")

		slot0_1.rankTFs = {}

		for slot4, slot5 in ipairs(slot0_1.billboard) do
			slot6 = nil

			if slot4 > 3 then
				slot6 = cloneTplTo(slot0_1.rankTpl, slot0_1.rankContainer)
			elseif slot4 > 0 and slot4 <= 3 then
				slot6 = slot0_1.rankContainer:Find("ranktpl_" .. slot4)

				setActive(slot6, true)
			end

			slot0_1.rankTFs[slot5.id] = slot6
		end

		slot0_1.loadRanks = Clone(slot0_1.billboard)
		slot1_1 = getBounds(slot0_1.scrollRect)

		onScroll(slot0_1, slot0_1.scrollRect, throttle(function (slot0)
			local slot1, slot8
			if not slot0_1._isLoaded then
				return
			end

			slot1 = {}

			for slot5, slot6 in pairs(slot0_1.loadRanks) do
				slot8 = slot0_1.rankTFs[slot6.id]

				assert(slot8, "rankTF should exist")

				if getBounds(slot8):Intersects(slot1_1) and go(slot8).activeSelf then
					slot0_1:updateRankInfo(slot6)
				else
					table.insert(slot1, slot6)
				end
			end

			slot0_1.loadRanks = slot1
		end, 0.01, true))
		scrollTo(slot0_1.scrollRect, 0, 1)

		slot0_1.isInitBillboard = true
	end
end

slot0_0.updateRankTF = function(slot0, slot1, slot2, slot3)
	local slot6
	setActive(findTF(slot1, "rank"), slot2.rank <= 3)
	setActive(findTF(slot1, "rank_num"), slot2.rank > 3)

	if slot2.rank > 3 then
		setText(findTF(slot1, "rank_num"), slot2.rank)
	else
		slot0:setSpriteTo("resources/" .. slot2.rank, findTF(slot1, "rank"), true)
	end

	setText(findTF(slot1, "name_bg/Text"), slot2.name)
	setText(findTF(slot1, "score_bg/Text"), slot2.score)
	setText(findTF(slot1, "medal/Text"), "")
	LoadImageSpriteAsync("emblem/" .. SeasonInfo.getEmblem(slot2.score, slot2.rank), findTF(slot1, "medal"))

	if slot2.icon and slot2.icon ~= 0 then
		slot6 = findTF(slot1, "shiptpl")

		updateDrop(slot6, {
			type = DROP_TYPE_SHIP,
			id = slot2.icon,
			skinId = slot2.skinId,
			remoulded = slot2.remoulded,
			propose = slot2.proposeTime
		})
	end

	setText(findTF(slot1, "shiptpl/icon_bg/lv/Text"), slot2.level)
end

slot0_0.updateRankInfo = function(slot0_1, slot1_1)
	local slot2
	slot2 = slot0_1.rankTFs[slot1_1.id]

	slot0_1:updateRankTF(slot2, slot1_1)
	onButton(slot0_1, slot2, function ()
		slot0_1:emit(BillboardMediator.OPEN_RIVAL_INFO, slot1_1.id)
	end)
end

slot0_0.updatePlayerMilitaryRankInfo = function(slot0_1)
	local slot1, slot6
	slot1 = slot0_1:findTF("military_page/content/player_info", slot0_1.mainPanel)
	slot6 = slot0_1.playerShip

	slot0_1:updateRankTF(slot1, {
		rank = slot0_1.seasonInfo.rank,
		name = slot0_1.player.name,
		score = slot0_1.seasonInfo.score,
		icon = slot0_1.playerShip.configId,
		skinId = slot0_1.playerShip.skinId,
		level = slot0_1.player.level,
		remoulded = slot6:isRemoulded(),
		proposeTime = slot0_1.playerShip.proposeTime
	})
	onButton(slot0_1, slot1, function ()
		slot0_1:scroll2PlayerRank(slot0_1.seasonInfo.rank)
	end, SFX_PANEL)
end

slot0_0.scroll2PlayerRank = function(slot0, slot1)
	slot1 = math.min(#slot0.billboard - 2, slot1)

	if slot1 > 0 then
		rtf(slot0.rankContainer).anchoredPosition = Vector3(0, slot0.starty + slot0.height * (slot1 - 1), 0)
	end
end

slot0_0.willExit = function(slot0)
	local slot1
	slot1 = GameObject.Find("/UICamera/Canvas/UIMain/MilitaryExerciseUI(Clone)/bottom/buttons/rank_btn")

	if slot1 then
		triggerToggle(slot1, false)
	end
end

slot0_0.addRefreshTimer = function(slot0_1, slot1_1, slot2_1)
	local slot3_1, slot4_1
	slot3_1 = function()
		if not slot0_1.refreshTimer then
			slot0_1.refreshTimer = {}
		end

		if slot0_1.refreshTimer[slot2_1] then
			slot0_1.refreshTimer[slot2_1]:Stop()

			slot0_1.refreshTimer[slot2_1] = nil
		end
	end

	slot3_1()

	slot4_1 = slot0_1:getRankMsgInfo(slot2_1)
	slot0_1.refreshTimer[slot2_1] = Timer.New(function ()
		if slot1_1 + 1 - pg.TimeMgr.GetInstance():GetServerTime() <= 0 then
			slot3_1()
			slot0_1:emit(BillboardMediator.GET_POWERRANK, slot4_1.type, 1, slot4_1.act_id)
		end
	end, 1, -1)

	slot0_1.refreshTimer[slot2_1]:Start()
	slot0_1.refreshTimer[slot2_1].func()
end

slot0_0.updatePowerRankTF = function(slot0, slot1, slot2)
	local slot3, slot4
	if slot2.id then
		setActive(findTF(slot1, "bg_1"), slot2.rank == 1)
		setActive(findTF(slot1, "bg_2"), slot2.rank == 2)
		setActive(findTF(slot1, "bg_3"), slot2.rank == 3)
		setActive(findTF(slot1, "bg_nor"), slot2.rank > 3 or slot2.rank == 0)

		findTF(slot1, "medal").transform.localScale = slot2.rank <= 3 and Vector3(0.45, 0.45, 1) or Vector3(0.34, 0.34, 1)
	end

	setActive(findTF(slot1, "rank"), slot2.rank <= 3 and slot2.rank > 0)
	setActive(findTF(slot1, "rank_num"), slot2.rank > 3)
	setActive(findTF(slot1, "rank_none"), slot2.rank == 0)
	setActive(findTF(slot1, "medal_small"), slot2.medal_small)

	if slot2.medal_small then
		LoadImageSpriteAsync(slot2.medal_small, findTF(slot1, "medal_small"))
	end

	if slot2.rank <= 3 and slot2.rank > 0 then
		slot0:setSpriteTo("resources/" .. slot2.rank, findTF(slot1, "rank"), true)
	else
		setText(findTF(slot1, "rank_num"), slot2.rank)
	end

	setText(findTF(slot1, "nameText"), slot2.name)

	if slot2.max and slot2.max > 0 then
		setText(findTF(slot1, "scoreText"), string.format("%0.01f", slot2.power / slot2.max * 100) .. "%")
	else
		setText(findTF(slot1, "scoreText"), slot2.isTypePower and math.floor(slot2.power^0.667) or slot2.power)
	end

	if findTF(slot1, "medal") then
		slot3 = slot2.arenaRank

		assert(slot3, "emblem canot be nil" .. slot2.name)

		slot3 = math.max(slot3, 1)

		if slot3 > 14 then
			slot3 = 14
		end

		LoadImageSpriteAsync("emblem/" .. slot3, findTF(slot1, "medal"))
	end

	if slot2.icon and slot2.icon ~= 0 then
		slot4 = findTF(slot1, "shiptpl")

		updateDrop(slot4, {
			type = DROP_TYPE_SHIP,
			id = slot2.icon,
			skinId = slot2.skinId,
			remoulded = slot2.remoulded,
			propose = slot2.proposeTime
		})
	end

	setText(findTF(slot1, "shiptpl/icon_bg/lv/Text"), slot2.lv)
end

slot0_0.updatePlayerRankInfo = function(slot0, slot1)
	local slot3, slot7
	slot2 = slot0:findTF("content/player_info", slot0.rtPage[slot1])
	slot3 = slot0:getRankMsgInfo(slot1)

	if not slot0.collectCountAll then
		slot0.collectCountAll = getProxy(CollectionProxy):getCollectionTotal()
	end

	slot7 = {
		rank = slot0.myRank[slot1] or 0,
		power = slot0.myPoint[slot1],
		icon = slot0.playerShip.configId,
		skinId = slot0.playerShip.skinId,
		lv = slot0.player.level,
		arenaRank = slot0.player.maxRank,
		name = slot0.player.name,
		remoulded = slot0.playerShip:isRemoulded(),
		proposeTime = slot0.playerShip.proposeTime,
		medal_small = slot3.medal_small,
		max = slot3.type == 2 and slot0.collectCountAll or nil,
		isTypePower = slot3.type == 1
	}

	slot0:updatePowerRankTF(slot2, slot7)
end

slot0_0.updateRankCount = function(slot0, slot1)
	if not slot0.initedRank[slot1] then
		slot0.scroll[slot1]:SetTotalCount(slot0:getRankCount(slot1), -1)

		slot0.initedRank[slot1] = true
	else
		slot0.scroll[slot1]:SetTotalCount(slot0:getRankCount(slot1), -1)
	end
end

slot0_0.getRankCount = function(slot0, slot1)
	local slot2
	slot2 = 0

	for slot6 = 1, #slot0.rankList[slot1] do
		slot2 = slot2 + #slot0.rankList[slot1][slot6]
	end

	return slot2
end

slot0_0.createRankItem = function(slot0, slot1)
	return {
		go = slot1,
		tf = tf(slot1)
	}
end

return slot0_0
