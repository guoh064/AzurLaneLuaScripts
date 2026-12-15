local slot0_0
slot0_0 = class("AuctionGameStoreItem", import("view.base.BasePanel"))

slot0_0.Ctor = function(slot0, slot1, slot2)
	slot0._go = slot1.gameObject

	slot0_0.super.Ctor(slot0, slot0._go)

	slot0._parentClass = slot2

	slot0:attach(slot2)
	slot0:Init()
end

slot0_0.Init = function(slot0_1)
	local slot1
	setActive(slot0_1.uiCoutourGo, false)
	setActive(slot0_1.uiRarityGo, false)
	setActive(slot0_1.uiIconImage, false)
	setActive(slot0_1.uiPosGo, false)
	onButton(slot0_1, slot0_1.uiBtn, function ()
		if pg.NewGuideMgr.GetInstance():IsBusy() then
			return
		end

		slot0_1:OnClickItem()
	end, SFX_PANEL)

	slot0_1.contourList = UIItemList.New(slot0_1.uiContourParent, slot0_1.uiContourItem)
	slot1 = slot0_1.contourList

	slot1:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			-- Nothing
		end
	end)
end

slot0_0.didEnter = function(slot0_1, slot1_1)
	local slot3
	slot0_1:ShowSize(slot1_1)

	slot0_1._tf.name = slot1_1.uid

	if slot1_1.id and slot1_1.id ~= 0 then
		local slot2_1
		if slot0_1.data and slot0_1.data.id == slot1_1.id then
			return
		end

		setActive(slot0_1.uiIconImage, false)
		setActive(slot0_1.uiPosGo, false)
		slot0_1:HideContour()
		slot0_1:ShowRarity(slot1_1)

		slot2_1 = AuctionGameTools.GetRevealItemEffectName(slot1_1.id)
		slot3 = PoolMgr.GetInstance()

		slot3:GetPrefab(slot2_1, "", true, function (slot0)
			if not IsNil(slot0_1._go) then
				slot0_1.effectGo = slot0

				setParent(slot0, slot0_1._tf)
				setActive(slot0, true)
				LoadSpriteAsync(pg.auction_collection[slot1_1.id].icon, function (slot0)
					if not IsNil(slot0_1.uiIconImage) then
						slot0_1.uiIconImage.sprite = slot0

						setActive(slot0_1.uiIconImage, true)
					end
				end)
				setActive(slot0_1._go, true)
			else
				PoolMgr.GetInstance():ReturnPrefab(slot2_1, "", slot0, true)
			end
		end)
	else
		setActive(slot0_1.uiPosGo, false)

		if slot1_1.showRarity then
			slot0_1:ShowRarity(slot1_1)
			slot0_1:HideContour()
		elseif slot1_1.showContour then
			slot0_1:ShowContour(slot1_1)
		end

		if not slot1_1.showContour and not slot1_1.showRarity and slot1_1.showPos then
			setActive(slot0_1.uiPosGo, true)
		end

		setActive(slot0_1._go, true)
	end

	slot0_1.data = slot1_1
end

slot0_0.OnClickItem = function(slot0)
	local slot1
	slot1 = slot0.data

	if slot1 == nil then
		return
	end

	if slot1.id and slot1.id ~= 0 then
		slot0:emit(BaseUI.ON_ADD_SUBLAYER, Context.New({
			viewComponent = AuctionGameCollectionInfoLayer,
			mediator = AuctionGameCollectionInfoMediator,
			data = {
				id = slot1.id
			}
		}))
	else
		slot2 = nil

		if slot1.showContour then
			slot2 = slot1.contour
		end

		slot0:emit(BaseUI.ON_ADD_SUBLAYER, Context.New({
			viewComponent = AuctionGameCollectionListLayer,
			mediator = AuctionGameCollectionListMediator,
			data = {
				rarityIndex = slot1.rarity,
				contour = slot2
			}
		}))
	end
end

slot0_0.ShowSize = function(slot0, slot1)
	if slot1.contour then
		slot0.uiItemTf.sizeDelta = Vector2(slot1.contour[1] * AuctionGameConst.CELL_WIDTH, slot1.contour[2] * AuctionGameConst.CELL_HEIGHT)
	end
end

slot0_0.ShowRarity = function(slot0_1, slot1)
	setActive(slot0_1.uiRarityGo, true)

	if slot1.showContour then
		setActive(slot0_1.uiRarityImage, true)
		setActive(slot0_1.uiRarityContourImage, false)
		LoadSpriteAtlasAsync("ui/auctiongameui_atlas", string.format("main_cell_item_rarity_%s", slot1.rarity), function (slot0)
			if not IsNil(slot0_1.uiRarityImage) then
				slot0_1.uiRarityImage.sprite = slot0
			end
		end)
	else
		setActive(slot0_1.uiRarityImage, false)
		setActive(slot0_1.uiRarityContourImage, true)
		LoadSpriteAtlasAsync("ui/auctiongameui_atlas", string.format("main_cell_item_contour_rarity_%s", slot1.rarity), function (slot0)
			if not IsNil(slot0_1.uiRarityContourImage) then
				slot0_1.uiRarityContourImage.sprite = slot0
			end
		end)
	end

	LoadSpriteAtlasAsync("ui/auctiongameui_atlas", string.format("main_cell_item_frame_rarity_%s", slot1.rarity), function (slot0)
		if not IsNil(slot0_1.uiRarityFrameImage) then
			slot0_1.uiRarityFrameImage.sprite = slot0
		end
	end)
end

slot0_0.ShowContour = function(slot0, slot1)
	setActive(slot0.uiCoutourGo, true)
	slot0.contourList:align(slot1.contour[1] * slot1.contour[2])
end

slot0_0.HideContour = function(slot0)
	setActive(slot0.uiCoutourGo, false)
end

slot0_0.SetPosition = function(slot0, slot1)
	slot0.uiItemTf.localPosition = slot1
end

slot0_0.willExit = function(slot0)
	slot0:detach()

	if slot0.effectGo then
		PoolMgr.GetInstance():ReturnPrefab(AuctionGameTools.GetRevealItemEffectName(slot0.data.id), "", slot0.effectGo, true)
	end

	Object.Destroy(slot0._go)
end

return slot0_0
