local slot0_0
ResPathSupport = {}
slot0_0 = ResPathSupport
slot0_0.ConstPath = {
	BG = {}
}
slot0_0.ConstPath.BG.Base = "bg"
slot0_0.ConstPath.BG.CommonBG = "commonbg"
slot0_0.ConstPath.BG.ShipRarityBG = "bg/star_level_bg_%s%s"
slot0_0.ConstPath.BG.ShipRarityUI = "ui/star_level_bg_%s%s"
slot0_0.ConstPath.BG.ShipRarityEffect = "ui/al_bg02_%s"
slot0_0.ConstPath.BG.ShipCard = "bg/star_level_card_%s"
slot0_0.ConstPath.BG.ShipBGFixList = {
	"",
	"_0",
	"_1"
}
slot0_0.ConstPath.BG.LoadingBGList = {
	"loadingbg",
	"loadingbg_hx"
}
slot0_0.ConstPath.BG.LoadingBG = "loadingbg"
slot0_0.ConstPath.Sound = {
	Default = "cue/%s.b",
	BGM = "cue/bgm-%s.b"
}
slot0_0.ConstPath.Painting = {
	Base = "painting/%s%s",
	FixList = {
		"",
		"_blueprint",
		"_ex",
		"_hx",
		"_n",
		"_n_ex",
		"_n_hx",
		"_n_rw",
		"_pt_hx",
		"_rank",
		"_shophx",
		"_wjz",
		"_wjz_hx"
	},
	ShopFixList = {
		"",
		"_hx",
		"_shophx"
	}
}
slot0_0.ConstPath.PaintingFace = {
	Base = "paintingface/%s%s",
	FixList = {
		"",
		"_hx"
	}
}
slot0_0.ConstPath.PaintingShipYardIcon = {
	Base = "shipyardicon/%s%s",
	FixList = {
		"",
		"_hx"
	}
}
slot0_0.ConstPath.PaintingSquareIcon = {
	Base = "squareicon/%s%s",
	FixList = {
		"",
		"_hx"
	}
}
slot0_0.ConstPath.PaintingHeroHrzIcon = {
	Base = "herohrzicon/%s%s",
	FixList = {
		"",
		"_hx"
	}
}
slot0_0.ConstPath.Live2D = {
	Base = "live2d/%s%s",
	FixList = {
		"",
		"_hx"
	}
}
slot0_0.ConstPath.SpinePainting = {
	Base = "spinepainting/%s%s",
	FixList = {
		"",
		"_hx"
	}
}
slot0_0.ConstPath.SpineChar = {
	Base = "char/%s%s",
	FixList = {
		"",
		"_hx",
		"_l",
		"_r"
	}
}
slot0_0.ConstPath.SpineQIcon = {
	Base = "qicon/%s%s",
	FixList = {
		"",
		"_hx",
		"_l",
		"_r"
	}
}
slot0_0.ConstPath.SpineModel = {
	Base = "shipmodels/%s%s",
	FixList = {
		"",
		"_hx",
		"_l",
		"_r"
	}
}
slot0_0.ConstPath.Ship = {
	Rarity = {}
}
slot0_0.ConstPath.Ship.Rarity.NewShipBG = "newshipbg/bg_%s"
slot0_0.ConstPath.Ship.Rarity.EffectDesign = "raritydesign/%s"
slot0_0.ConstPath.Ship.Rarity.EffectMeta = "raritymeta/%s"
slot0_0.ConstPath.Ship.Rarity.ShipRarity = "shiprarity/%s%s%s"
slot0_0.ConstPath.Ship.Rarity.ShipRarityFixList1 = {
	"",
	"0",
	"1"
}
slot0_0.ConstPath.Ship.Rarity.ShipRarityFixList2 = {
	"m",
	"s"
}
slot0_0.ConstPath.Ship.Rarity.GetRole = "ui/getrole_%s%s"
slot0_0.ConstPath.Ship.Rarity.GetRoleFixList = {
	"",
	"_1",
	"_2"
}
slot0_0.ConstPath.Ship.Nation = {
	Prints = "prints/%s%s",
	PrintsFixList = {
		"_0"
	}
}
slot0_0.ConstPath.Commander = {
	CommanderHrz = "commanderhrz",
	CommanderSkillIcon = "commanderskillicon"
}
slot0_0.ConstPath.Equipment = {
	Equip = "equips"
}
slot0_0.ConstPath.LevelMap = "levelmap"
slot0_0.ConstPath.ChapterPic = "chapter/pic"
slot0_0.ConstPath.Enemies = "enemies"
slot0_0.ConstPath.StrategyIcon = "strategyicon"
slot0_0.ConstPath.FurnitureIcon = "furnitureicon"
slot0_0.ConstPath.UI = {
	Base = "ui",
	Atlas = "_atlas",
	LivingAreaCover = "livingareacover",
	ActivityBanner = "activitybanner",
	LinkButton = "linkbutton",
	ShipSkillIcon = "skillicon",
	Effect = "effect",
	ShipModelBuliding = "ui/shipmodelbuliding",
	BuildPainting = "ui/buildpainting",
	IconFrame = "iconframe"
}

slot0_0.MergeLuaArr = function(...)
	local slot0
	slot0 = {}

	for slot4, slot5 in pairs({
		...
	}) do
		if slot5 then
			for slot9 = 1, #slot5 do
				slot0[#slot0 + 1] = slot5[slot9]
			end
		end
	end

	return slot0
end

slot0_0.UniqueLuaArr = function(slot0)
	local slot1, slot2, slot7
	slot1 = {}
	slot2 = {}

	if slot0 then
		for slot6 = 1, #slot0 do
			slot7 = slot0[slot6]

			if slot7 and slot7 ~= "" and not slot2[slot7] then
				slot2[slot7] = true
				slot1[#slot1 + 1] = slot7
			end
		end
	end

	return slot1
end

slot0_0.CombinePath = function(...)
	return table.concat({
		...
	}, "/")
end

slot0_0.GetSoundResList = function(slot0_1)
	local slot1, slot2_1
	slot1 = {
		slot0_0.ConstPath.Sound.Default,
		slot0_0.ConstPath.Sound.BGM
	}
	slot2_1 = {}

	if slot0_1 and #slot0_1 > 0 then
		_.each(slot1, function (slot0)
			table.insert(slot2_1, string.format(slot0, slot0_1))
		end)
	end

	return slot2_1
end

slot0_0.GetShipRarityBgList = function(slot0)
	local slot2, slot3_1, slot4_1, slot6_1
	slot2 = pg.ship_data_statistics[slot0].rarity
	slot3_1 = {
		slot2,
		slot2 + 1
	}
	slot4_1 = slot0_0.ConstPath.BG.ShipBGFixList
	slot6_1 = {}

	_.each({
		slot0_0.ConstPath.BG.ShipRarityBG,
		slot0_0.ConstPath.BG.ShipRarityUI
	}, function (slot0_2)
		_.each(slot3_1, function (slot0)
			local slot1_3
			slot1_3 = shipRarity2bgPrint(slot0, false, false)

			_.each(slot4_1, function (slot0)
				table.insert(slot6_1, string.lower(string.format(slot0_2, slot1_3, slot0)))
			end)
		end)
	end)
	_.each(slot3_1, function (slot0)
		if slot0 > 2 then
			table.insert(slot6_1, string.lower(string.format(slot0_0.ConstPath.BG.ShipRarityEffect, slot0 - 1)))
		end
	end)

	return slot6_1
end

slot0_0.GetShipSkinBgList = function(slot0)
	local slot1, slot2_1, slot4_1
	slot1 = pg.ship_skin_template[slot0]
	slot2_1 = {
		slot1.bg_sp,
		slot1.bg,
		slot1.rarity_bg
	}
	slot4_1 = {}

	_.each({
		slot0_0.ConstPath.BG.ShipRarityBG,
		slot0_0.ConstPath.BG.ShipRarityUI
	}, function (slot0_2)
		_.each(slot2_1, function (slot0)
			if slot0 and #slot0 > 0 then
				table.insert(slot4_1, string.lower(string.format(slot0_2, slot0, "")))
			end
		end)
	end)

	return slot4_1
end

slot0_0.GetSkillIconList = function(slot0)
	local slot1_1, slot3_1
	slot1_1 = slot0_0.ConstPath.UI.ShipSkillIcon
	slot3_1 = {}

	_.each(pg.ship_data_template[slot0].buff_list_display, function (slot0)
		local slot2
		slot2 = tostring(getSkillConfig(slot0).icon)

		if slot2 and #slot2 > 0 then
			table.insert(slot3_1, string.lower(slot0_0.CombinePath(slot1_1, slot2)))
		end
	end)

	return slot3_1
end

slot0_0.GetSpineCharListByPrefabName = function(slot0_1)
	local slot2, slot1_1, slot3_1
	slot1_1 = slot0_0.ConstPath.SpineChar.Base
	slot2 = slot0_0.ConstPath.SpineChar.FixList
	slot3_1 = {}

	if slot0_1 and #slot0_1 > 0 then
		_.each(slot2, function (slot0)
			table.insert(slot3_1, string.lower(string.format(slot1_1, slot0_1, slot0)))
		end)
	end

	return slot3_1
end

slot0_0.GetSpineQIconListByPrefabName = function(slot0_1)
	local slot2, slot1_1, slot3_1
	slot1_1 = slot0_0.ConstPath.SpineQIcon.Base
	slot2 = slot0_0.ConstPath.SpineQIcon.FixList
	slot3_1 = {}

	if slot0_1 and #slot0_1 > 0 then
		_.each(slot2, function (slot0)
			table.insert(slot3_1, string.lower(string.format(slot1_1, slot0_1, slot0)))
		end)
	end

	return slot3_1
end

slot0_0.GetSpineModelsByPrefabName = function(slot0_1)
	local slot2, slot1_1, slot3_1
	slot1_1 = slot0_0.ConstPath.SpineModel.Base
	slot2 = slot0_0.ConstPath.SpineModel.FixList
	slot3_1 = {}

	if slot0_1 and #slot0_1 > 0 then
		_.each(slot2, function (slot0)
			table.insert(slot3_1, string.lower(string.format(slot1_1, slot0_1, slot0)))
		end)
	end

	return slot3_1
end

slot0_0.GetPaintingListByPaintingName = function(slot0_1)
	local slot2, slot1_1, slot3_1
	slot1_1 = slot0_0.ConstPath.Painting.Base
	slot2 = slot0_0.ConstPath.Painting.FixList
	slot3_1 = {}

	if slot0_1 and #slot0_1 > 0 then
		_.each(slot2, function (slot0)
			table.insert(slot3_1, string.lower(string.format(slot1_1, slot0_1, slot0)))
		end)
	end

	return slot3_1
end

slot0_0.GetShopPaintingListByPaintingName = function(slot0_1)
	local slot2, slot1_1, slot3_1
	slot1_1 = slot0_0.ConstPath.Painting.Base
	slot2 = slot0_0.ConstPath.Painting.ShopFixList
	slot3_1 = {}

	if slot0_1 and #slot0_1 > 0 then
		_.each(slot2, function (slot0)
			table.insert(slot3_1, string.lower(string.format(slot1_1, slot0_1, slot0)))
		end)
	end

	return slot3_1
end

slot0_0.GetPaintingFaceListByPaintingName = function(slot0_1)
	local slot2, slot1_1, slot3_1
	slot1_1 = slot0_0.ConstPath.PaintingFace.Base
	slot2 = slot0_0.ConstPath.PaintingFace.FixList
	slot3_1 = {}

	if slot0_1 and #slot0_1 > 0 then
		_.each(slot2, function (slot0)
			table.insert(slot3_1, string.lower(string.format(slot1_1, slot0_1, slot0)))
		end)
	end

	return slot3_1
end

slot0_0.GetPaintingShipYardIconListByPaintingName = function(slot0_1)
	local slot2, slot1_1, slot3_1
	slot1_1 = slot0_0.ConstPath.PaintingShipYardIcon.Base
	slot2 = slot0_0.ConstPath.PaintingShipYardIcon.FixList
	slot3_1 = {}

	if slot0_1 and #slot0_1 > 0 then
		_.each(slot2, function (slot0)
			table.insert(slot3_1, string.lower(string.format(slot1_1, slot0_1, slot0)))
		end)
	end

	return slot3_1
end

slot0_0.GetPaintingSquareIconListByPaintingName = function(slot0_1)
	local slot2, slot1_1, slot3_1
	slot1_1 = slot0_0.ConstPath.PaintingSquareIcon.Base
	slot2 = slot0_0.ConstPath.PaintingSquareIcon.FixList
	slot3_1 = {}

	if slot0_1 and #slot0_1 > 0 then
		_.each(slot2, function (slot0)
			table.insert(slot3_1, string.lower(string.format(slot1_1, slot0_1, slot0)))
		end)
	end

	return slot3_1
end

slot0_0.GetPaintingHeroHrzIconListByPaintingName = function(slot0_1)
	local slot2, slot1_1, slot3_1
	slot1_1 = slot0_0.ConstPath.PaintingHeroHrzIcon.Base
	slot2 = slot0_0.ConstPath.PaintingHeroHrzIcon.FixList
	slot3_1 = {}

	if slot0_1 and #slot0_1 > 0 then
		_.each(slot2, function (slot0)
			table.insert(slot3_1, string.lower(string.format(slot1_1, slot0_1, slot0)))
		end)
	end

	return slot3_1
end

slot0_0.GetShipSkinPaintingList = function(slot0)
	return slot0_0.GetPaintingListByPaintingName(pg.ship_skin_template[slot0].painting)
end

slot0_0.GetShipSkinPaintingFaceList = function(slot0)
	return slot0_0.GetPaintingFaceListByPaintingName(pg.ship_skin_template[slot0].painting)
end

slot0_0.GetShipSkinPaintingShipYardIconList = function(slot0)
	return slot0_0.GetPaintingShipYardIconListByPaintingName(pg.ship_skin_template[slot0].painting)
end

slot0_0.GetShipSkinPaintingSquareIconList = function(slot0)
	return slot0_0.GetPaintingSquareIconListByPaintingName(pg.ship_skin_template[slot0].painting)
end

slot0_0.GetShipSkinPaintingHeroHrzIconList = function(slot0)
	return slot0_0.GetPaintingHeroHrzIconListByPaintingName(pg.ship_skin_template[slot0].painting)
end

slot0_0.GetShipSkinSpineQIconList = function(slot0)
	local slot1_1, slot4_1, slot5_1
	slot1_1 = slot0_0.ConstPath.SpineQIcon.Base
	slot4_1 = pg.ship_skin_template[slot0].painting
	slot5_1 = {}

	_.each(slot0_0.ConstPath.SpineQIcon.FixList, function (slot0)
		table.insert(slot5_1, string.format(slot1_1, slot4_1, slot0))
	end)

	return slot5_1
end

slot0_0.GetShipSkinSpineShipModelList = function(slot0)
	local slot1_1, slot4_1, slot5_1
	slot1_1 = slot0_0.ConstPath.SpineModel.Base
	slot4_1 = pg.ship_skin_template[slot0].painting
	slot5_1 = {}

	_.each(slot0_0.ConstPath.SpineModel.FixList, function (slot0)
		table.insert(slot5_1, string.format(slot1_1, slot4_1, slot0))
	end)

	return slot5_1
end

slot0_0.GetShipSkinSpineCharList = function(slot0)
	local slot1_1, slot4_1, slot5_1
	slot1_1 = slot0_0.ConstPath.SpineChar.Base
	slot4_1 = pg.ship_skin_template[slot0].painting
	slot5_1 = {}

	_.each(slot0_0.ConstPath.SpineChar.FixList, function (slot0)
		table.insert(slot5_1, string.format(slot1_1, slot4_1, slot0))
	end)

	return slot5_1
end

slot0_0.GetShipSkinLive2DListByPaintingName = function(slot0_1)
	local slot2, slot1_1, slot3_1
	slot1_1 = slot0_0.ConstPath.Live2D.Base
	slot2 = slot0_0.ConstPath.Live2D.FixList
	slot3_1 = {}

	if slot0_1 and #slot0_1 > 0 then
		_.each(slot2, function (slot0)
			table.insert(slot3_1, string.format(slot1_1, slot0_1, slot0))
		end)
	end

	return slot3_1
end

slot0_0.GetShipSkinLive2DList = function(slot0)
	return slot0_0.GetShipSkinLive2DListByPaintingName(pg.ship_skin_template[slot0].painting)
end

slot0_0.GetShipSkinSpinePaintingList = function(slot0)
	local slot1_1, slot4_1, slot5_1
	slot1_1 = slot0_0.ConstPath.SpinePainting.Base
	slot4_1 = pg.ship_skin_template[slot0].painting
	slot5_1 = {}

	_.each(slot0_0.ConstPath.SpinePainting.FixList, function (slot0)
		table.insert(slot5_1, string.format(slot1_1, slot4_1, slot0))
	end)

	return slot5_1
end

slot0_0.GetShipSkinEffectList = function(slot0)
	local slot1, slot2, slot3
	slot1 = slot0_0.ConstPath.UI.Base
	slot2 = {}
	slot3 = pg.ship_skin_template[slot0]

	if slot3.special_effects and #slot3.special_effects > 0 then
		table.insert(slot2, slot0_0.CombinePath(slot1, slot3.special_effects[1]))
	end

	return slot2
end

slot0_0.GetShipSkinSoundList = function(slot0)
	local slot2, slot3
	slot2 = pg.ship_skin_template[slot0].bgm
	slot3 = {}

	if slot2 and #slot2 > 0 then
		slot3 = slot0_0.GetSoundResList(slot2)
	end

	return slot3
end

slot0_0.GetShipAllRes = function(slot0)
	local slot1, slot2
	slot1 = slot0.configId
	slot2 = slot0:getSkinId()

	return slot0_0.MergeLuaArr({
		"spinematerials",
		"ui/lihui_qiehuan01",
		"ui/lihui_qiehuan02",
		"effect/jiehuntexiao"
	}, slot0_0.GetShipRarityBgList(slot1), slot0_0.GetShipSkinBgList(slot2), slot0_0.GetSkillIconList(slot1), slot0_0.GetShipSkinSoundList(slot2), slot0_0.GetShipSkinSpineQIconList(slot2), slot0_0.GetShipSkinSpineShipModelList(slot2), slot0_0.GetShipSkinSpineCharList(slot2), slot0_0.GetShipSkinSpinePaintingList(slot2), slot0_0.GetShipSkinPaintingList(slot2), slot0_0.GetShipSkinPaintingFaceList(slot2), slot0_0.GetShipSkinPaintingShipYardIconList(slot2), slot0_0.GetShipSkinPaintingSquareIconList(slot2), slot0_0.GetShipSkinPaintingHeroHrzIconList(slot2), slot0_0.GetShipSkinEffectList(slot2))
end
