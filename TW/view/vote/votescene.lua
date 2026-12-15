local slot0_0
slot0_0 = class("VoteScene", import("..base.BaseUI"))
slot0_0.ShipIndexData = {
	customPanels = {
		typeIndex = {
			blueSeleted = true,
			mode = CustomIndexLayer.Mode.AND,
			options = ShipIndexConst.TypeIndexs,
			names = ShipIndexConst.TypeNames
		},
		campIndex = {
			blueSeleted = true,
			mode = CustomIndexLayer.Mode.AND,
			options = ShipIndexConst.CampIndexs,
			names = ShipIndexConst.CampNames
		},
		rarityIndex = {
			blueSeleted = true,
			mode = CustomIndexLayer.Mode.AND,
			options = ShipIndexConst.RarityIndexs,
			names = ShipIndexConst.RarityNames
		}
	},
	groupList = {
		{
			dropdown = false,
			titleENTxt = "indexsort_indexeng",
			titleTxt = "indexsort_index",
			tags = {
				"typeIndex"
			}
		},
		{
			dropdown = false,
			titleENTxt = "indexsort_campeng",
			titleTxt = "indexsort_camp",
			tags = {
				"campIndex"
			}
		},
		{
			dropdown = false,
			titleENTxt = "indexsort_rarityeng",
			titleTxt = "indexsort_rarity",
			tags = {
				"rarityIndex"
			}
		}
	}
}

slot0_0.getUIName = function(slot0)
	return "VoteUI"
end

slot0_0.LoadUIFromPool = function(slot0, slot1, slot2)
	local slot3, slot4
	slot3 = slot0.contextData.voteGroup
	slot4 = nil

	slot0_0.super.LoadUIFromPool(slot0, slot3:isFinalsRace() and "VoteUIForFinal" or slot3:isResurrectionRace() and "VoteUIForResurrection" or slot3:IsFunMetaRace() and "VoteUIForMeta" or slot3:IsFunSireRace() and "VoteUIForSire" or slot3:IsFunKidRace() and "VoteUIForKid" or "VoteUI", slot2)
end

slot0_0.init = function(slot0)
	slot0.title = slot0._tf:Find("main/right_panel/title/main"):GetComponent(typeof(Text))
	slot0.titleBg1 = slot0._tf:Find("main/right_panel/title/title_bg1")
	slot0.titleBg2 = slot0._tf:Find("main/right_panel/title/title_bg2")
	slot0.titleBg3 = slot0._tf:Find("main/right_panel/title/title_bg3")
	slot0.subTitle = slot0._tf:Find("main/right_panel/title/Text"):GetComponent(typeof(Text))
	slot0.tagtimeTF = slot0._tf:Find("main/right_panel/title/main/sub"):GetComponent(typeof(Text))
	slot0.backBtn = slot0._tf:Find("blur_panel/adapt/top/back_btn")
	slot0.helpBtn = slot0._tf:Find("main/right_panel/title/help")
	slot0.filterBtn = slot0._tf:Find("main/right_panel/filter_bg/filter_btn")
	slot0.filterSel = slot0._tf:Find("main/right_panel/filter_bg/filter_btn/Image")
	slot0.scheduleBtn = slot0._tf:Find("main/right_panel/title/schedule")
	slot0.awardBtn = slot0._tf:Find("main/right_panel/filter_bg/award_btn")
	slot0.ticketBtn = slot0._tf:Find("main/right_panel/filter_bg/ticket")
	slot0.numberTxt = slot0._tf:Find("main/right_panel/filter_bg/Text"):GetComponent(typeof(Text))
	slot1 = slot0._tf
	slot0.search = slot1:Find("main/right_panel/filter_bg/search")

	setText(slot0._tf:Find("main/right_panel/filter_bg/search/hold"), i18n("dockyard_search_holder"))

	slot0.ShipIndex = {
		typeIndex = ShipIndexConst.TypeAll,
		campIndex = ShipIndexConst.CampAll,
		rarityIndex = ShipIndexConst.RarityAll
	}
end

slot0_0.GetPageMap = function(slot0)
	return {
		[VoteConst.RACE_TYPE_PRE] = {
			VotePreRaceShipPage,
			VotePreRaceRankPage
		},
		[VoteConst.RACE_TYPE_GROUP] = {
			VoteGroupRaceShipPage,
			VoteGroupRaceRankPage
		},
		[VoteConst.RACE_TYPE_RESURGENCE] = {
			VoteGroupRaceShipPage,
			VoteGroupRaceRankPage
		},
		[VoteConst.RACE_TYPE_FINAL] = {
			VoteFinalsRaceShipsPage,
			VoteFinalsRaceRankPage
		},
		[VoteConst.RACE_TYPE_PRE_RESURGENCE] = {
			VoteGroupRaceShipPage,
			VoteGroupRaceRankPage
		},
		[VoteConst.RACE_TYPE_FUN] = {
			FunRaceShipsPage,
			VoteFunRaceRankPage
		}
	}
end

slot0_0.didEnter = function(slot0_1)
	local slot1, slot2
	slot1 = slot0_1:GetPageMap()
	slot2 = slot0_1.contextData.voteGroup:getConfig("type")
	slot0_1.shipsPage = slot1[slot2][1].New(slot0_1._tf:Find("main/right_panel"), slot0_1.event, slot0_1.contextData)

	slot0_1.shipsPage:SetCallBack(function (slot0_2, slot1_2)
		seriesAsync({
			function (slot0)
				slot0_1:CheckPaintingRes(slot0_2, slot0)
			end
		}, function ()
			slot0_1:OnVote(slot0_2, slot1_2)
		end)
	end)

	slot0_1.rankPage = slot1[slot2][2].New(slot0_1._tf:Find("main/left_panel"), slot0_1.event, slot0_1.contextData)
	slot0_1.voteMsgBox = VoteDiaplayPage.New(slot0_1._tf, slot0_1.event)
	slot0_1.awardWindowPage = VoteAwardWindowPage.New(slot0_1._tf, slot0_1.event)

	onButton(slot0_1, slot0_1.backBtn, function ()
		slot0_1:closeView()
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1.helpBtn, function ()
		local slot0, slot1
		slot0 = slot0_1.contextData.voteGroup:getConfig("help_text")
		slot1 = pg.MsgboxMgr.GetInstance()

		slot1:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = pg.gametip[slot0].tip
		})
	end, SFX_PANEL)
	setActive(slot0_1.helpBtn, false)
	onButton(slot0_1, slot0_1.filterBtn, function ()
		local slot0
		slot0 = Clone(slot0_0.ShipIndexData)
		slot0.indexDatas = Clone(slot0_1.ShipIndex)

		slot0.callback = function(slot0)
			slot0_1.ShipIndex.typeIndex = slot0.typeIndex
			slot0_1.ShipIndex.rarityIndex = slot0.rarityIndex
			slot0_1.ShipIndex.campIndex = slot0.campIndex

			slot0_1:initShips()
		end

		slot0_1:emit(VoteMediator.ON_FILTER, slot0)
	end, SFX_PANEL)
	onInputEndEdit(slot0_1, slot0_1.search, function ()
		slot0_1:initShips()
	end)
	onButton(slot0_1, slot0_1.scheduleBtn, function ()
		slot0_1:emit(VoteMediator.ON_SCHEDULE)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.awardBtn, function ()
		slot0_1.awardWindowPage:ExecuteAction("Show")
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.ticketBtn, function ()
		slot0_1:emit(VoteMediator.OPEN_EXCHANGE)
	end)
	slot0_1:updateMainview()
	slot0_1:initTitles()
end

slot0_0.CheckPaintingRes = function(slot0, slot1, slot2)
	local slot5
	slot5 = {}

	for slot9, slot10 in ipairs({
		slot1.voteShip:getPainting()
	}) do
		PaintingGroupConst.AddPaintingNameWithFilteMap(slot5, slot10)
	end

	PaintingGroupConst.PaintingDownload({
		isShowBox = true,
		paintingNameList = slot5,
		finishFunc = slot2
	})
end

slot0_0.OnVote = function(slot0_1, slot1, slot2)
	local slot4, slot6, slot3_1, slot5_1
	slot3_1 = slot1.voteShip
	slot4 = slot0_1.contextData.voteGroup
	slot5_1 = slot0_1:GetVotes()
	slot6 = slot0_1.voteMsgBox

	slot6:ExecuteAction("Open", slot3_1, slot4:GetRank(slot3_1), slot5_1, defaultValue(slot2, false), function (slot0)
		if slot0_1.contextData.voteGroup:GetStage() ~= VoteGroup.VOTE_STAGE then
			pg.TipsMgr.GetInstance():ShowTips(i18n("common_activity_end"))

			return
		end

		if slot0 <= slot5_1 then
			slot0_1:emit(VoteMediator.ON_VOTE, slot0_1.contextData.voteGroup.id, slot3_1.group, slot0)
		else
			pg.TipsMgr.GetInstance():ShowTips(i18n("vote_not_enough"))
		end
	end)
end

slot0_0.updateMainview = function(slot0)
	slot0:initShips()
	slot0:initRanks()
	slot0:updateNumber()
end

slot0_0.initRanks = function(slot0)
	slot0.rankPage:ExecuteAction("Update", slot0.contextData.voteGroup)
end

slot0_0.initShips = function(slot0)
	local slot2, slot8
	slot0.displays = {}
	slot2 = getInputText(slot0.search)

	for slot6, slot7 in ipairs(slot0.contextData.voteGroup:GetRankList()) do
		if slot0.ShipIndex.typeIndex == ShipIndexConst.TypeAll and slot0.ShipIndex.rarityIndex == ShipIndexConst.RarityAll and slot0.ShipIndex.campIndex == ShipIndexConst.CampAll and slot7:IsMatchSearchKey(slot2) then
			table.insert(slot0.displays, slot7)
		else
			slot8 = slot7

			if ShipIndexConst.filterByType(slot8, slot0.ShipIndex.typeIndex) and ShipIndexConst.filterByRarity(slot8, slot0.ShipIndex.rarityIndex) and ShipIndexConst.filterByCamp(slot8, slot0.ShipIndex.campIndex) and slot7:IsMatchSearchKey(slot2) then
				table.insert(slot0.displays, slot7)
			end
		end
	end

	slot0.shipsPage:ExecuteAction("Update", slot0.contextData.voteGroup, slot0.displays, slot0:GetVotes())
	setActive(slot0.filterSel, slot0.ShipIndex.typeIndex ~= ShipIndexConst.TypeAll or slot0.ShipIndex.campIndex ~= ShipIndexConst.CampAll or slot0.ShipIndex.rarityIndex ~= ShipIndexConst.RarityAll)
end

slot0_0.initTitles = function(slot0)
	slot0.tagtimeTF.text = slot0.contextData.voteGroup:getTimeDesc()

	if not slot0.contextData.voteGroup:isFinalsRace() then
		slot0.title.text = slot0.contextData.voteGroup:getConfig("name")
	end

	slot0.subTitle.text = slot0.contextData.voteGroup:getConfig("desc")
end

slot0_0.updateNumber = function(slot0)
	slot0.numberTxt.text = "X" .. slot0:GetVotes()
end

slot0_0.GetVotes = function(slot0)
	return getProxy(VoteProxy):GetVotesByConfigId(slot0.contextData.voteGroup.configId)
end

slot0_0.onBackPressed = function(slot0)
	if slot0.voteMsgBox and slot0.voteMsgBox:GetLoaded() and slot0.voteMsgBox:isShowing() then
		slot0.voteMsgBox:Close()

		return
	end

	if slot0.awardWindowPage and slot0.awardWindowPage:GetLoaded() and slot0.awardWindowPage:isShowing() then
		slot0.awardWindowPage:Hide()

		return
	end

	slot0:emit(slot0_0.ON_BACK_PRESSED)
end

slot0_0.willExit = function(slot0)
	if slot0.rankPage then
		slot0.rankPage:Destroy()

		slot0.rankPage = nil
	end

	if slot0.shipsPage then
		slot0.shipsPage:Destroy()

		slot0.shipsPage = nil
	end

	if slot0.voteMsgBox then
		slot0.voteMsgBox:Destroy()

		slot0.voteMsgBox = nil
	end

	if slot0.awardWindowPage then
		slot0.awardWindowPage:Destroy()

		slot0.awardWindowPage = nil
	end
end

return slot0_0
