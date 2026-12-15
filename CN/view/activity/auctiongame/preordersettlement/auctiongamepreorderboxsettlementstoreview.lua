slot1 = class("AuctionGamePreorderBoxSettlementStoreView", import("view.activity.AuctionGame.game.settlement.store.AuctionGameMainSettlementStoreView"))

slot1.Init = function(slot0)
	local slot2
	slot0.cellItemViewList = {}
	slot0.itemViewList = {}
	slot2 = getProxy(AuctionGameBaseProxy):GetMaxLineCnt() * AuctionGameConst.CELL_COL_CNT

	for slot6 = 1, slot2 do
		slot0.cellItemViewList[slot6] = AuctionGameCellItem.New(tf(Instantiate(slot0.uiCellItemTf, slot0.uiCellParentTf)), slot0._parentClass)

		slot0.cellItemViewList[slot6]:Show(true)
	end
end

slot1.didEnter = function(slot0_1)
	local slot1
	slot1 = getProxy(AuctionGameBaseProxy)
	slot0_1.itemDataList = slot1:GetItemList()
	slot0_1.showIndex = 1

	onNextTick(function ()
		slot0_1:ShowAllContour()
		slot0_1:RefreshNextItem()
	end)

	slot0_1.eventList = {}
end

return slot1
