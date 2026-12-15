local slot0_0
slot0_0 = class("IslandOtherCardLayer", import(".IslandSelfCardLayer"))
slot0_0.DOUBLE_CLICK_TIME = 0.5

slot0_0.getUIName = function(slot0)
	return "IslandOtherCardUI"
end

slot0_0.preload = function(slot0_1, slot1_1)
	local slot2_1
	slot2_1 = slot0_1.contextData.userId

	seriesAsync({
		function (slot0_2)
			local slot1
			slot1 = getProxy(IslandProxy):GetIsland()

			if slot1 then
				slot0_1.island = slot1

				slot0_2()
			else
				pg.m02:sendNotification(GAME.ISLAND_GET_DATA, {
					isCardRequest = true,
					id = slot2_1,
					list = {},
					callback = function ()
						slot0_1.island = getProxy(IslandProxy):GetIsland()

						slot0_2()
					end
				})
			end
		end,
		function (slot0_2)
			pg.m02:sendNotification(GAME.ISLAND_GET_CARD_DATA, {
				userId = slot2_1,
				callback = function (slot0)
					slot0_1.card = slot0

					slot0_2()
				end
			})
		end
	}, function ()
		slot1_1()
	end)
end

slot0_0.getResource = function(slot0)
	local slot1, slot3, slot4
	slot1 = slot0_0.super.getResource(slot0)
	slot3 = ipairs
	slot4 = {
		"ui/islandcardui_atlas"
	} or {}

	for slot6, slot7 in slot3(slot4) do
		if not table.contains(slot1, slot7) then
			table.insert(slot1, slot7)
		end
	end

	return slot1
end

slot0_0.init = function(slot0)
	local slot1
	slot0_0.super.init(slot0)
	setText(slot0._tf:Find("panel/achvs/tpl/empty/Text"), i18n("island_card_no_achv_other"))

	slot1 = slot0._tf
	slot0.likeGreyTF = slot1:Find("panel/photo/like_grey")

	for slot5, slot6 in ipairs({
		slot0.photoSwitchBtn,
		slot0.editBtn,
		slot0.diyBtn,
		slot0.setAchvsBtn
	}) do
		setActive(slot6, false)
		removeOnButton(slot6)
	end

	slot0.lableFlagLinkTFs = {
		slot0.labelsTF
	}
	slot0.socialFlagLinkTFs = {
		slot0.likeTF,
		slot0.likeGreyTF,
		slot0._tf:Find("panel/btns/visit")
	}
end

slot0_0.didEnter = function(slot0_1)
	local slot3
	slot0_0.super.didEnter(slot0_1)

	slot3 = slot0_1._tf

	onButton(slot0_1, slot3:Find("panel/photo/like_btn"), function ()
		if not slot0_1.card:ShowSocial() then
			return
		end

		slot0_1:GiveLike()
	end)
	onButton(slot0_1, slot0_1.addBtn, function ()
		if slot0_1.isFriend then
			return
		end

		slot0_1.requestFriendBox:ExecuteAction("Show", slot0_1.card.userId)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.removeBtn, function ()
		local slot0
		if not slot0_1.isFriend then
			return
		end

		slot0 = pg.NewStyleMsgboxMgr.GetInstance()

		slot0:Show(pg.NewStyleMsgboxMgr.TYPE_COMMON_MSGBOX, {
			contentText = i18n("remove_friend_tip"),
			onConfirm = function ()
				slot0_1:emit(IslandOtherCardMediator.REMOVE_FRIEND, slot0_1.card.userId)
			end
		})
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.whitelistBtn, function ()
		if slot0_1.card.whiteMark then
			pg.TipsMgr.GetInstance():ShowTips(i18n("island_repeat_vip"))

			return
		end

		slot0_1:emit(IslandOtherCardMediator.ADD_WHITE_LIST, slot0_1.card.userId)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.blacklistBtn, function ()
		if slot0_1.card.blackMark then
			pg.TipsMgr.GetInstance():ShowTips(i18n("island_repeat_blacklist"))

			return
		end

		slot0_1:emit(IslandOtherCardMediator.ADD_BLACK_LIST, slot0_1.card.userId)
	end, SFX_PANEL)
end

slot0_0.InitAchvUIList = function(slot0_1)
	local slot1
	slot1 = slot0_1.achvUIList

	slot1:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			slot0_1:UpdataAchvItem(slot1, slot2)
		end
	end)
end

slot0_0.InitBoxs = function(slot0)
	slot0.setLabelBox = IslandSetCardLabelBox.New(slot0._tf, slot0.event)
	slot0.requestFriendBox = IslandRequestFriendBox.New(slot0._tf, slot0.event)
end

slot0_0.Flush = function(slot0)
	slot0:UpdataPhoto()
	slot0:UpdataLabels()
	slot0:UpdataInfos()
	slot0:FlushFlagTFs()

	slot0.isFriend = getProxy(FriendProxy):isFriend(slot0.card.userId)

	slot0:FlushFriendBtns()
	slot0:FlushLikeTFs()
	setText(slot0.likeGreyTF, slot0.card.likeCnt)
end

slot0_0.OnSetAchvsDone = function(slot0_1, slot1)
	local slot3, slot2_1
	slot2_1 = slot0_1.setAchvsBox

	slot2_1:ExecuteAction("Hide")

	slot0_1.card.achvList = slot1
	slot2_1 = slot0_1.achvUIList

	slot2_1:align(slot0_0.ACHV_SHOW_CNT)

	slot2_1 = {}
	slot3 = slot0_1.achvUIList

	slot3:eachActive(function (slot0, slot1_2)
		if slot0_1.card.achvList[slot0 + 1] then
			local slot3_2
			slot3_2 = slot1_2:Find("content/Image")
			slot3_2:GetComponent(typeof(CanvasGroup)).alpha = 0

			table.insert(slot2_1, function (slot0_3)
				local slot1
				slot1 = slot1_2
				slot1 = slot1:GetComponent(typeof(Animation))

				slot1:Play()

				slot1 = slot3_2
				slot1:GetComponent(typeof(CanvasGroup)).alpha = 1
				slot1 = slot0_1

				slot1:managedTween(LeanTween.delayedCall, function ()
					slot0_3()
				end, 0.08, nil)
			end)
		end
	end)
	seriesAsync(slot2_1)
end

slot0_0.FlushFlagTFs = function(slot0)
	for slot4, slot5 in ipairs(slot0.lableFlagLinkTFs) do
		setActive(slot5, slot0.card:ShowLabel())
	end

	for slot4, slot5 in ipairs(slot0.socialFlagLinkTFs) do
		setActive(slot5, slot0.card:ShowSocial())
	end
end

slot0_0.FlushFriendBtns = function(slot0)
	setActive(slot0.addBtn, not slot0.isFriend)
	setActive(slot0.removeBtn, slot0.isFriend)
end

slot0_0.FlushLikeTFs = function(slot0)
	if not slot0.card:ShowSocial() then
		return
	end

	setActive(slot0.likeTF, slot0.card.likeMark)
	setActive(slot0.likeGreyTF, not slot0.card.likeMark)
end

slot0_0.UpdateGrayLabel = function(slot0_1, slot1)
	LoadImageSpriteAtlasAsync("ui/islandcardui_atlas", "bg_label_gray", slot1, true)
	setTextColor(slot1:Find("name"), Color.NewHex("#F7F7F7"))
	setText(slot1:Find("name"), i18n("island_card_edit_label"))
	setText(slot1:Find("value"), "")
	onButton(slot0_1, slot1, function ()
		if slot0_1.card.labelMark then
			pg.TipsMgr.GetInstance():ShowTips(i18n("island_card_label_done"))

			return
		end

		slot0_1.setLabelBox:ExecuteAction("Show", slot0_1.card.userId, slot0_1.card.labelData)
	end, SFX_PANEL)
end

slot0_0.GiveLike = function(slot0)
	if slot0.card.likeMark then
		pg.TipsMgr.GetInstance():ShowTips(i18n("island_card_like_done"))

		return
	end

	slot0:emit(IslandOtherCardMediator.GIVE_CARD_LIKE, slot0.card.userId)
end

slot0_0.OnGiveLikeDone = function(slot0)
	slot0.card.likeCnt = slot0.card.likeCnt + 1

	setText(slot0.likeTF, slot0.card.likeCnt)
	setText(slot0.likeGreyTF, slot0.card.likeCnt)

	slot0.card.likeMark = true

	slot0:FlushLikeTFs()
	slot0.likeTF:GetComponent(typeof(Animation)):Play()
end

slot0_0.OnGiveLabelDone = function(slot0, slot1)
	slot0.setLabelBox:ExecuteAction("Hide")
	slot0.card:AddLabel(slot1)

	slot0.card.labelMark = true

	slot0:UpdataLabels()
end

slot0_0.OnAddFriendDone = function(slot0, slot1)
	slot0.requestFriendBox:ExecuteAction("Hide")
end

slot0_0.OnAddFriendPass = function(slot0, slot1)
	if slot0.card.userId ~= slot1 then
		return
	end

	slot0.isFriend = true

	slot0:FlushFriendBtns()
end

slot0_0.OnRemoveFriendDone = function(slot0, slot1)
	slot0.isFriend = false

	slot0:FlushFriendBtns()
end

slot0_0.OnAccessOpDone = function(slot0, slot1)
	if slot1 == IslandConst.ACCESS_OP_ADD_WHITELIST then
		slot0.card.whiteMark = true
	elseif slot1 == IslandConst.ACCESS_OP_ADD_BLACKLIST then
		slot0.card.blackMark = true
	end
end

slot0_0.willExit = function(slot0)
	if not slot0.contextData.isIslandPage then
		pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf)
	end

	if slot0.setLabelBox then
		slot0.setLabelBox:Destroy()

		slot0.setLabelBox = nil
	end

	if slot0.requestFriendBox then
		slot0.requestFriendBox:Destroy()

		slot0.requestFriendBox = nil
	end
end

return slot0_0
