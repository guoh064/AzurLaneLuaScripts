local slot0_0
slot0_0 = class("AuctionGameMainRoundOverPlayer", import("view.base.BasePanel"))

slot0_0.Ctor = function(slot0, slot1, slot2)
	slot0._go = slot1.gameObject

	slot0_0.super.Ctor(slot0, slot0._go)

	slot0._parentClass = slot2

	slot0:attach(slot2)
	slot0:Init()
end

slot0_0.Init = function(slot0)
	setText(slot0.uiSuccessStateText, i18n("auction_main_win"))
	setText(slot0.uiFailStateText, i18n("auction_main_fail"))
end

slot0_0.didEnter = function(slot0_1, slot1)
	local slot2, slot3, slot4, slot8, slot9, slot5_1
	slot2 = getProxy(AuctionGameProxy)
	slot3 = slot2:GetPlayerVO(slot1.playerID)

	setScrollText(slot0_1.uiNameText, slot3.name)

	slot4 = nil

	LoadSpriteAsync("qicon/" .. ((slot3.icon ~= AuctionGameConst.TB_NPC_ID or pg.ship_skin_template[slot3.icon].prefab) and Ship.New({
		configId = slot3.icon,
		skin_id = slot3.skinId
	}):getPrefab()), function (slot0)
		if not IsNil(slot0_1.uiIconImage) then
			slot0_1.uiIconImage.sprite = slot0
		end
	end)

	slot5_1 = AttireFrame.attireFrameRes(slot3, false, AttireConst.TYPE_ICON_FRAME, slot3.propose)

	PoolMgr.GetInstance():GetPrefab("IconFrame/" .. slot5_1, slot5_1, true, function (slot0)
		if IsNil(slot0_1.uiFrameGo) then
			return
		end

		if slot0_1.uiFrameGo then
			slot0.name = slot5_1
			findTF(slot0.transform, "icon"):GetComponent(typeof(Image)).raycastTarget = false

			setParent(slot0, tf(slot0_1.uiFrameGo), false)
		else
			PoolMgr.GetInstance():ReturnPrefab("IconFrame/" .. slot5_1, slot5_1, slot0)
		end
	end)

	slot8 = slot2:GetRoundEventAndBidInfo(slot2:GetRound(), slot3.id)
	slot8 = slot8 or {}

	setText(slot0_1.uiBidText, StringHelper.ForamtNumber(slot8.bidValue))

	if AuctionGameTools.IsNoBid() then
		setActive(slot0_1.uiFailStateGo, true)
		setActive(slot0_1.uiSuccessStateGo, false)
	elseif AuctionGameTools.IsBidSuccess() then
		setActive(slot0_1.uiFailStateGo, false)
		setActive(slot0_1.uiSuccessStateGo, slot8.state == 1)
	else
		setActive(slot0_1.uiFailStateGo, false)
		setActive(slot0_1.uiSuccessStateGo, false)
	end

	LoadSpriteAtlasAsync("ui/auctiongameui_atlas", slot1.num, function (slot0)
		if not IsNil(slot0_1.uiNumImage) then
			slot0_1.uiNumImage.sprite = slot0
		end
	end)

	slot9 = slot2:GetRound()

	LoadSpriteAsync(pg.auction_event[slot8.eventID or 501].icon, function (slot0)
		if not IsNil(slot0_1.uiEventImage) then
			slot0_1.uiEventImage.sprite = slot0
		end
	end)
end

slot0_0.willExit = function(slot0)
	local slot1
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
