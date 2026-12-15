local slot0_0
slot0_0 = class("AuctionGameMainRightPlayerInfo", import("view.base.BasePanel"))

slot0_0.Ctor = function(slot0, slot1, slot2)
	slot0._go = slot1.gameObject

	slot0_0.super.Ctor(slot0, slot0._go)

	slot0._parentClass = slot2

	slot0:attach(slot2)
	slot0:Init()
end

slot0_0.Init = function(slot0_1)
	setText(slot0_1.uiCompleteText, i18n("auction_main_done"))
	setText(slot0_1.uiOperateText, i18n("auction_main_doing"))
	LoadSpriteAtlasAsync("ui/auctiongameui_atlas", string.format("main_emoji_open"), function (slot0)
		if not IsNil(slot0_1.uiEmojiImage) then
			slot0_1.uiEmojiImage.sprite = slot0
		end
	end)
	onButton(slot0_1, slot0_1.uiEmojiBtn, function ()
		slot0_1:emit(BaseUI.ON_ADD_SUBLAYER, Context.New({
			viewComponent = AuctionGameMainEmojiLayer,
			mediator = AuctionGameMainEmojiMediator
		}))
	end)
end

slot0_0.didEnter = function(slot0_1, slot1)
	local slot2, slot3_1
	slot0_1.playerVO = slot1

	setScrollText(slot0_1.uiNameText, slot1.name)

	slot2 = nil

	LoadSpriteAsync("qicon/" .. ((slot1.icon ~= AuctionGameConst.TB_NPC_ID or pg.ship_skin_template[slot1.icon].prefab) and Ship.New({
		configId = slot1.icon,
		skin_id = slot1.skinId
	}):getPrefab()), function (slot0)
		if not IsNil(slot0_1.uiIconImage) then
			slot0_1.uiIconImage.sprite = slot0
		end
	end)

	slot3_1 = AttireFrame.attireFrameRes(slot1, false, AttireConst.TYPE_ICON_FRAME, slot1.propose)

	PoolMgr.GetInstance():GetPrefab("IconFrame/" .. slot3_1, slot3_1, true, function (slot0)
		if IsNil(slot0_1.uiFrameGo) then
			return
		end

		if slot0_1.uiFrameGo then
			slot0.name = slot3_1
			findTF(slot0.transform, "icon"):GetComponent(typeof(Image)).raycastTarget = false

			setParent(slot0, tf(slot0_1.uiFrameGo), false)
		else
			PoolMgr.GetInstance():ReturnPrefab("IconFrame/" .. slot3_1, slot3_1, slot0)
		end
	end)
	setActive(slot0_1.uiEmojiBtn, slot1.id == getProxy(PlayerProxy):getPlayerId())
	slot0_1:RefreshUI()
	slot0_1:RefreshEmojiBtn()
end

slot0_0.RefreshUI = function(slot0)
	local slot1, slot2, slot4
	slot1 = getProxy(AuctionGameProxy)
	slot2 = slot0.playerVO
	slot4 = slot1:GetPlayerOptStateList()[slot2.id]
	slot5 = table.keyof(slot1:GetLeaverList(), slot2.id) or table.keyof(slot1:GetForfeitList(), slot2.id) and slot1:GetAuctionState() ~= AuctionGameConst.AUCTION_PHASE.PERSONAL_EVENT or slot4 == 1 or slot4 == 2

	setActive(slot0.uiCompleteGo, slot5)
	setActive(slot0.uiOperateGo, not slot5)
end

slot0_0.RefreshEmojiBtn = function(slot0_1)
	local slot2
	slot2 = getProxy(AuctionGameProxy):GetSwitchEmojiFlag()

	if slot0_1.playerVO.id == getProxy(PlayerProxy):getPlayerId() then
		LoadSpriteAtlasAsync("ui/auctiongameui_atlas", slot2 == 1 and "main_emoji_close" or "main_emoji_open", function (slot0)
			if not IsNil(slot0_1.uiEmojiImage) then
				slot0_1.uiEmojiImage.sprite = slot0
			end
		end)
	end
end

slot0_0.ShowEmoji = function(slot0_1, slot1, slot2)
	local slot3_1
	if slot0_1.playerVO.id ~= slot1 then
		return
	end

	slot0_1:ReturnEmoji()

	slot0_1.emojiID = slot2
	slot3_1 = pg.emoji_template[slot2]

	PoolMgr.GetInstance():GetPrefab("emoji/" .. slot3_1.pic, slot3_1.pic, true, function (slot0)
		local slot1, slot2
		if not IsNil(slot0_1.uiEmojiTf) then
			slot0.name = slot3_1.pic
			slot1 = slot0:GetComponent(typeof(Image))

			if slot1 then
				slot1.preserveAspect = true
			end

			tf(slot0).anchoredPosition = Vector2.zero
			rtf(slot0).sizeDelta = Vector2.New(210, 210)
			slot2 = slot0:GetComponent("Animator")

			if slot2 then
				slot2.enabled = false
			end

			slot2 = slot0:GetComponent("CriManaEffectUI")

			if slot2 then
				slot2:Pause(true)
			end

			setParent(slot0, slot0_1.uiEmojiTf)

			slot0_1.emojiTf = slot0
		else
			PoolMgr.GetInstance():ReturnPrefab("emoji/" .. slot3_1.pic, slot3_1.pic, slot0)
		end
	end)
	slot0_1:AddEmojiTimer()
end

slot0_0.ReturnEmoji = function(slot0)
	if not slot0.emojiID then
		return
	end

	if not IsNil(slot0.emojiTf) then
		slot1 = pg.emoji_template[slot0.emojiID]

		PoolMgr.GetInstance():ReturnPrefab("emoji/" .. slot1.pic, slot1.pic, slot0.emojiTf)

		slot0.emojiTf = nil
	end
end

slot0_0.AddEmojiTimer = function(slot0_1)
	local slot1_1
	slot0_1:StopEmojiTimer()
	setActive(slot0_1.uiEmojiGo, true)

	slot1_1 = pg.TimeMgr.GetInstance():GetServerTime() + pg.gameset.auction_emoji_duration.key_value
	slot0_1.emojiTimer = Timer.New(function ()
		if slot1_1 - pg.TimeMgr.GetInstance():GetServerTime() <= 0 then
			slot0_1:StopEmojiTimer()
		end
	end, 1, -1)

	slot0_1.emojiTimer:Start()
end

slot0_0.StopEmojiTimer = function(slot0)
	setActive(slot0.uiEmojiGo, false)

	if slot0.emojiTimer then
		slot0.emojiTimer:Stop()

		slot0.emojiTimer = nil
	end
end

slot0_0.willExit = function(slot0)
	local slot1
	slot0:StopEmojiTimer()
	slot0:ReturnEmoji()

	if not IsNil(slot0.uiFrameGo) then
		slot1 = tf(slot0.uiFrameGo)

		if slot1.childCount > 0 then
			slot2 = slot1:GetChild(0)
			slot3 = slot2.gameObject.name

			PoolMgr.GetInstance():ReturnPrefab("IconFrame/" .. slot3, slot3, slot2.gameObject)
		end
	end

	slot0:detach()
end

return slot0_0
