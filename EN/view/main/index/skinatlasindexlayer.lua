local slot0_0, slot1_0
slot0_0 = class("SkinAtlasIndexLayer", import("...common.CustomIndexLayer"))
slot0_0.ExtraL2D = bit.lshift(1, 0)
slot0_0.ExtraDBG = bit.lshift(1, 1)
slot0_0.ExtraBG = bit.lshift(1, 2)
slot0_0.ExtraBGM = bit.lshift(1, 3)
slot0_0.ExtraCANTUSE = bit.lshift(1, 4)
slot0_0.ExtraUNUSE = bit.lshift(1, 5)
slot0_0.ExtraIndexs = {
	slot0_0.ExtraL2D,
	slot0_0.ExtraDBG,
	slot0_0.ExtraBG,
	slot0_0.ExtraBGM,
	slot0_0.ExtraCANTUSE,
	slot0_0.ExtraUNUSE
}
slot0_0.ExtraALL = IndexConst.BitAll(slot0_0.ExtraIndexs)

table.insert(slot0_0.ExtraIndexs, 1, slot0_0.ExtraALL)

slot0_0.ExtraNames = {
	"index_all",
	"index_L2D",
	"index_DBG",
	"index_BG",
	"index_BGM",
	"index_CANTUSE",
	"index_UNUSE"
}
slot1_0 = {
	function ()
		return true
	end,
	function (slot0)
		return slot0:IsLive2d()
	end,
	function (slot0)
		return slot0:IsDbg()
	end,
	function (slot0)
		return slot0:IsBG()
	end,
	function (slot0)
		return slot0:isBgm()
	end,
	function (slot0)
		return slot0:CantUse()
	end,
	function (slot0)
		return slot0:WithoutUse()
	end
}

slot0_0.filterByExtra = function(slot0, slot1)
	if not slot1 or slot1 == slot0_0.ExtraALL then
		return true
	end

	for slot5 = 2, #slot1_0 do
		if bit.band(bit.lshift(1, slot5 - 2), slot1) > 0 and slot1_0[slot5](slot0) then
			return true
		end
	end

	return false
end

slot0_0.init = function(slot0)
	local slot1
	slot0_0.super.init(slot0)

	slot1 = slot0.contextData
	slot0.OnFilter = slot1.OnFilter
	slot0.indexDatas = slot1.defaultIndex or {}
end

slot0_0.BlurPanel = function(slot0)
	pg.UIMgr.GetInstance():BlurPanel(slot0._tf)
end

slot0_0.didEnter = function(slot0)
	slot0.contextData = slot0:InitData()

	slot0_0.super.didEnter(slot0)
end

slot0_0.InitData = function(slot0_1)
	return {
		indexDatas = Clone(slot0_1.indexDatas),
		customPanels = {
			minHeight = 650,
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
			},
			extraIndex = {
				blueSeleted = true,
				mode = CustomIndexLayer.Mode.AND,
				options = slot0_0.ExtraIndexs,
				names = slot0_0.ExtraNames
			},
			layoutPos = Vector2(0, -25)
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
			},
			{
				dropdown = false,
				titleENTxt = "indexsort_indexeng",
				titleTxt = "indexsort_extraindex",
				tags = {
					"extraIndex"
				}
			}
		},
		callback = function (slot0)
			slot0_1.OnFilter(slot0)
		end
	}
end

return slot0_0
