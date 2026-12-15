local slot0_0
slot0_0 = class("AuctionGameMainNoticeBoardPlayer", import("view.base.BasePanel"))

slot0_0.Ctor = function(slot0, slot1, slot2)
	slot0._go = slot1.gameObject

	slot0_0.super.Ctor(slot0, slot0._go)

	slot0._parentClass = slot2

	slot0:attach(slot2)
	slot0:Init()
end

slot0_0.Init = function(slot0)
	slot0.itemViewList = {}
end

slot0_0.didEnter = function(slot0_1, slot1)
	local slot2, slot4, slot7, slot11, slot6_1
	slot0_1.index = slot1
	slot2 = getProxy(AuctionGameProxy)
	slot4 = slot2:GetPlayerList()[slot1]

	setScrollText(slot0_1.uiNameText, slot4.name)
	LoadSpriteAsync("qicon/" .. Ship.New({
		configId = slot4.icon,
		skin_id = slot4.skinId
	}):getPrefab(), function (slot0)
		if not IsNil(slot0_1.uiIconImage) then
			slot0_1.uiIconImage.sprite = slot0
		end
	end)

	slot6_1 = AttireFrame.attireFrameRes(slot4, false, AttireConst.TYPE_ICON_FRAME, slot4.propose)
	slot11 = true

	PoolMgr.GetInstance():GetPrefab("IconFrame/" .. slot6_1, slot6_1, slot11, function (slot0)
		if IsNil(slot0_1.uiFrameGo) then
			return
		end

		if slot0_1.uiFrameGo then
			slot0.name = slot6_1
			findTF(slot0.transform, "icon"):GetComponent(typeof(Image)).raycastTarget = false

			setParent(slot0, tf(slot0_1.uiFrameGo), false)
		else
			PoolMgr.GetInstance():ReturnPrefab("IconFrame/" .. slot6_1, slot6_1, slot0)
		end
	end)

	slot7 = slot2:GetRoundEventAndBidInfoList()

	for slot11 = 1, slot2:GetRound() - 1 do
		slot0_1.itemViewList[slot11] = AuctionGameMainNoticeBoardItem.New(Instantiate(slot0_1.uiItemTf, slot0_1._tf), slot0_1._parentClass)

		slot0_1.itemViewList[slot11]:didEnter(slot7[slot11][slot4.id])
	end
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

	for slot4, slot5 in ipairs(slot0.itemViewList) do
		slot5:willExit()
	end

	slot0.itemViewList = nil

	slot0:detach()
end

return slot0_0
