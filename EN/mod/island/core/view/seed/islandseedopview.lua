slot0 = class("IslandSeedOpView", import("..IslandBaseOpView"))

slot0.GetUIName = function(slot0)
	return "IslandSeedOpUI"
end

slot0.OnInit = function(slot0_1, slot1)
	slot0_1.seedSelectPlane = slot0_1._tf:Find("seed_select")
	slot0_1.seed_detals = slot0_1._tf:Find("seed_detals")
	slot0_1.uiSeedItemList = UIItemList.New(slot0_1.seedSelectPlane:Find("content"), slot0_1.seedSelectPlane:Find("content/itemSeed"))

	onButton(slot0_1, slot0_1._tf, function ()
		setActive(slot0_1.seed_detals, false)
		slot0_1:ActiveSeedSelect(false)
	end, SFX_PANEL)
	setActive(slot0_1.seed_detals, false)
	slot0_1:ActiveSeedSelect(false)
end

slot0.ActiveSeedDetals = function(slot0, slot1)
	setActive(slot0.seed_detals, slot1)
end

slot0.ActiveSeedSelect = function(slot0, slot1)
	if slot1 then
		slot3 = GameObject.Find("UICamera"):GetComponent(typeof(Camera))
		slot0.seedSelectPlane.localPosition = LuaHelper.ScreenToLocal(slot0._tf, slot3:WorldToScreenPoint(slot0:GetView():GetSubView(IslandOpView):GetSeedBtnWorldPos()), slot3)

		slot0._tf:SetAsLastSibling()
	end

	setActive(slot0.seedSelectPlane, slot1)
	setActive(slot0._tf, slot1)
end

slot0.RefreshSeedPlane = function(slot0_1, slot1)
	local slot10, slot13, slot14, slot3_1, slot5_1, slot6_1, slot7_1
	slot3_1 = pg.island_production_slot[slot1:GetDataVO().slotData.configId].place
	slot5_1 = getProxy(IslandProxy):GetIsland():GetInventoryAgency()
	slot6_1 = {}

	for slot10, slot11 in ipairs(pg.island_production_place[slot3_1].seed_list) do
		if slot5_1:GetItemById(pg.island_farm_seed[slot11].itemid) then
			table.insert(slot6_1, slot11)
		end
	end

	slot7_1 = #slot6_1
	slot10 = slot0_1.seedSelectPlane:Find("content"):GetComponent(typeof(GridLayoutGroup))
	slot13 = math.min(slot7_1, 7)
	slot14 = math.ceil(slot7_1 / 7)
	slot0_1.seedSelectPlane:Find("content").sizeDelta = Vector2(slot10.cellSize.x * slot13 + slot10.spacing.x * (slot13 - 1) + slot10.padding.right + 40, slot10.cellSize.y * slot14 + slot10.spacing.y * (slot14 - 1) + slot10.padding.bottom + 30)

	slot0_1.uiSeedItemList:make(function (slot0, slot1, slot2_2)
		if slot0 == UIItemList.EventUpdate then
			local slot3_2, slot5_2, slot6_2
			slot3_2 = slot6_1[slot1 + 1]

			setActive(slot2_2:Find("select"), slot0_1.selectseedItemId == slot3_2)

			slot5_2 = slot5_1:GetItemById(pg.island_farm_seed[slot3_2].itemid)

			updateCustomDrop(slot2_2, Drop.New({
				type = DROP_TYPE_ISLAND_ITEM,
				id = slot5_2.id,
				count = slot5_2:GetCount()
			}))

			slot6_2 = nil

			onButton(slot0_1, slot2_2, function ()
				if slot6_2 then
					slot6_2 = false

					return
				end

				slot0_1.selectseedItemId = slot3_2

				PlayerPrefs.SetInt("island_last_selectItemId" .. slot3_1, slot0_1.selectseedItemId)
				slot0_1.uiSeedItemList:align(slot7_1)
				slot0_1:GetView():GetSubView(IslandOpView):RefreshCurrentSlectSeed()
				slot0_1:ActiveSeedSelect(false)
				setActive(slot0_1.seed_detals, false)
			end, SFX_PANEL)
			GetOrAddComponent(slot2_2, typeof(UILongPressTrigger)).onLongPressed:AddListener(function ()
				slot6_2 = true

				setActive(slot0_1.seed_detals, true)

				slot0_1.seed_detals.position = slot2_2.position

				setText(slot0_1.seed_detals:Find("bg/itemSeed/icon_bg/count_bg/count"), slot5_2:GetCount())
				GetImageSpriteFromAtlasAsync("island/" .. slot5_2:GetIcon(), "", slot0_1.seed_detals:Find("bg/itemSeed/icon_bg/icon"))
				setText(slot0_1.seed_detals:Find("bg/detaiView/Viewport/detaiViewText"), slot5_2:GetDesc())
				setText(slot0_1.seed_detals:Find("bg/seedName"), slot5_2:GetName())
			end)
		end
	end)
	slot0_1.uiSeedItemList:align(slot7_1)
end

slot0.CheckSeedEmpty = function(slot0, slot1)
	local slot5, slot6, slot13
	slot3 = pg.island_production_slot[slot1:GetDataVO().slotData.configId].place
	slot4 = pg.island_production_place[slot3].seed_list
	slot5 = getProxy(IslandProxy):GetIsland():GetInventoryAgency()
	slot0.selectseedItemId = nil
	slot6 = PlayerPrefs.GetInt("island_last_selectItemId" .. slot3, 0)

	if slot6 ~= 0 and slot5:GetOwnCount(pg.island_farm_seed[slot6].itemid) > 0 then
		slot0.selectseedItemId = slot6

		return false
	end

	for slot10, slot11 in ipairs(slot4) do
		slot13 = slot5:GetItemById(pg.island_farm_seed[slot11].itemid)

		if slot13 and slot13:GetCount() ~= 0 then
			slot0.selectseedItemId = slot11

			return false
		end
	end

	return true
end

return slot0
