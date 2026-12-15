local slot0_0, slot1_0
slot0_0 = class("ShipType")
slot0_0.QuZhu = 1
slot0_0.QingXun = 2
slot0_0.ZhongXun = 3
slot0_0.ZhanXun = 4
slot0_0.ZhanLie = 5
slot0_0.QingHang = 6
slot0_0.ZhengHang = 7
slot0_0.QianTing = 8
slot0_0.HangXun = 9
slot0_0.HangZhan = 10
slot0_0.LeiXun = 11
slot0_0.WeiXiu = 12
slot0_0.ZhongPao = 13
slot0_0.QianMu = 17
slot0_0.ChaoXun = 18
slot0_0.Yunshu = 19
slot0_0.DaoQuV = 20
slot0_0.DaoQuM = 21
slot0_0.FengFanS = 22
slot0_0.FengFanV = 23
slot0_0.FengFanM = 24
slot0_0.YuLeiTing = 14
slot0_0.JinBi = 15
slot0_0.ZiBao = 16
slot0_0.WeiZhi = 25
slot0_0.AllShipType = {
	1,
	2,
	3,
	18,
	4,
	5,
	6,
	7,
	10,
	17,
	13,
	8,
	12,
	19,
	20,
	21,
	22,
	23,
	24
}
slot0_0.SpecificTypeTable = {
	torpedo = "TORP",
	auxiliary = "AUX",
	gunner = "GNR"
}
slot0_0.SpecificTableTips = {
	AUX = "breakout_tip_ultimatebonus_aux",
	TORP = "breakout_tip_ultimatebonus_torpedo",
	GNR = "breakout_tip_ultimatebonus_gunner"
}

slot0_0.Type2Name = function(slot0)
	return pg.ship_data_by_type[slot0].type_name
end

slot0_0.Type2Print = function(slot0)
	if not slot0_0.prints then
		slot0_0.prints = {
			"quzhu",
			"qingxun",
			"zhongxun",
			"zhanlie",
			"zhanlie",
			"hangmu",
			"hangmu",
			"qianting",
			"zhanlie",
			"hangzhan",
			"zhanlie",
			"weixiu",
			"zhongpao",
			"quzhu",
			"battle_jinbi",
			"battle_zibao",
			"qianmu",
			"chaoxun",
			"yunshu",
			"daoquv",
			"daoqum",
			"fengfans",
			"fengfanv",
			"fengfanm",
			"weizhi"
		}
	end

	return slot0_0.prints[slot0]
end

slot0_0.Type2BattlePrint = function(slot0)
	if not slot0_0.bprints then
		slot0_0.bprints = {
			"battle_quzhu",
			"battle_qingxun",
			"battle_zhongxun",
			"battle_zhanlie",
			"battle_zhanlie",
			"battle_hangmu",
			"battle_hangmu",
			"battle_qianting",
			"battle_zhanlie",
			"battle_hangmu",
			"battle_zhanlie",
			"battle_hangmu",
			"battle_zhanlie",
			"battle_weixiu",
			"battle_zhanlie",
			"battle_quzhu",
			"battle_jinbi",
			"battle_zibao",
			"battle_hangmu",
			"battle_zhanlie",
			"battle_yunshu",
			"battle_daoqu",
			"battle_daoqu",
			"battle_fengfans",
			"battle_fengfanv",
			"battle_fengfanm",
			"battle_weizhi"
		}
	end

	return slot0_0.bprints[slot0]
end

slot0_0.Type2CNLabel = function(slot0)
	if not slot0_0.cnLabel then
		slot0_0.cnLabel = {
			"label_1",
			"label_2",
			"label_3",
			"label_4",
			"label_5",
			"label_6",
			"label_7",
			"label_19",
			"label_3",
			"label_10",
			"label_3",
			"label_20",
			"label_21",
			"label_1",
			"label_1",
			"label_1",
			"label_17",
			"label_18",
			"label_22",
			"label_23",
			"label_23",
			"label_24",
			"label_25",
			"label_26",
			fengfan = "label_27"
		}
	end

	return slot0_0.cnLabel[slot0]
end

slot0_0.BundleBattleShip = "zhan"
slot0_0.BundleAircraftCarrier = "hang"
slot0_0.BundleSubmarine = "qian"
slot0_0.BundleLargeCrusier = "zhong"
slot0_0.BundleAntiSubmarine = "fanqian"
slot0_0.BundleList = {
	zhan = {
		slot0_0.ZhanXun,
		slot0_0.ZhanLie
	},
	hang = {
		slot0_0.QingHang,
		slot0_0.ZhengHang
	},
	qian = {
		slot0_0.QianTing,
		slot0_0.QianMu,
		slot0_0.FengFanS
	},
	zhong = {
		slot0_0.ZhongXun,
		slot0_0.ChaoXun
	},
	fanqian = {
		slot0_0.QuZhu,
		slot0_0.QingXun,
		slot0_0.DaoQuV
	},
	quzhu = {
		slot0_0.QuZhu,
		slot0_0.DaoQuM,
		slot0_0.DaoQuV
	},
	fengfan = {
		slot0_0.FengFanS,
		slot0_0.FengFanV,
		slot0_0.FengFanM
	},
	qianpaiquzhu = {
		slot0_0.QuZhu,
		slot0_0.DaoQuV
	}
}

slot0_0.BundleType2CNLabel = function(slot0)
	if not slot0_0.bundleLabel then
		slot0_0.bundleLabel = {
			zhong = "label_13",
			qianpaiquzhu = "label_1",
			zhan = "label_11",
			fanqian = "label_55",
			qian = "label_8",
			hang = "label_12",
			quzhu = "label_1"
		}
	end

	return slot0_0.bundleLabel[slot0]
end

slot0_0.GetShipTypesFromLimit = function(slot0)
	if type(slot0) == "string" then
		return slot0_0.BundleList[slot0]
	elseif type(slot0) == "number" then
		if slot0 == 0 then
			return "all"
		else
			return {
				slot0
			}
		end

		return slot0 == 0 or shipType == slot0
	else
		assert(false)
	end
end

slot0_0.ContainInLimitBundle = function(slot0, slot1_1)
	local slot2
	slot2 = slot0_0.GetShipTypesFromLimit(slot0)

	if slot2 == "all" then
		return true
	else
		return underscore.any(slot2, function (slot0)
			return slot0 == slot1_1
		end)
	end
end

slot0_0.CloakShipTypeList = {
	slot0_0.QingHang,
	slot0_0.ZhengHang,
	slot0_0.DaoQuM
}

slot0_0.CloakShipType = function(slot0)
	return table.contains(slot0_0.CloakShipTypeList, slot0)
end

slot0_0.QuZhuShipType = {}

for slot4, slot5 in ipairs(slot0_0.BundleList.quzhu) do
	slot0_0.QuZhuShipType[slot5] = true
end

slot0_0.IsTypeQuZhu = function(slot0)
	return slot0_0.QuZhuShipType[slot0]
end

slot0_0.FilterOverQuZhuType = function(slot0)
	local slot1_1
	slot1_1 = false

	return underscore.filter(slot0, function (slot0)
		local slot1
		if not slot1_1 or not slot0_0.IsTypeQuZhu(slot0) then
			slot1 = slot1_1
			slot1_1 = slot1 or slot0_0.IsTypeQuZhu(slot0)

			return true
		else
			return false
		end
	end)
end

slot0_0.FengFanType = {}

for slot4, slot5 in ipairs(slot0_0.BundleList.fengfan) do
	slot0_0.FengFanType[slot5] = true
end

slot0_0.IsTypeFengFan = function(slot0)
	return slot0_0.FengFanType[slot0]
end

slot0_0.FilterOverFengFanType = function(slot0)
	local slot1_1
	slot1_1 = false

	return underscore.filter(slot0, function (slot0)
		local slot1
		if not slot1_1 or not slot0_0.IsTypeFengFan(slot0) then
			slot1 = slot1_1
			slot1_1 = slot1 or slot0_0.IsTypeFengFan(slot0)

			return true
		else
			return false
		end
	end)
end

slot0_0.MergeFengFanType = function(slot0, slot1_1, slot2_1)
	local slot3_1
	slot3_1 = slot0_0.BundleList.fengfan[1]

	if underscore.all(slot0_0.BundleList.fengfan, function (slot0)
		return slot1_1[slot3_1] == slot1_1[slot0] and slot2_1[slot3_1] == slot2_1[slot0]
	end) then
		slot0 = underscore.filter(slot0, function (slot0)
			return not table.contains(slot0_0.BundleList.fengfan, slot0)
		end)

		table.insert(slot0, table.indexof(slot0, slot3_1), "fengfan")

		slot1_1.fengfan = slot1_1[slot3_1]
		slot2_1.fengfan = slot2_1[slot3_1]
	end

	return slot0
end

slot0_0.VanguardShipType = {
	slot0_0.QuZhu,
	slot0_0.QingXun,
	slot0_0.ZhongXun,
	slot0_0.HangXun,
	slot0_0.LeiXun,
	slot0_0.ChaoXun,
	slot0_0.Yunshu,
	slot0_0.DaoQuV,
	slot0_0.FengFanV
}
slot0_0.MainShipType = {
	slot0_0.ZhanXun,
	slot0_0.ZhanLie,
	slot0_0.QingHang,
	slot0_0.ZhengHang,
	slot0_0.HangZhan,
	slot0_0.WeiXiu,
	slot0_0.ZhongPao,
	slot0_0.DaoQuM,
	slot0_0.FengFanM
}
slot0_0.SubShipType = {
	slot0_0.QianTing,
	slot0_0.QianMu,
	slot0_0.FengFanS
}
slot1_0 = nil

slot0_0.GetTeamFromShipType = function(slot0)
	local slot4
	if not slot1_0 then
		slot1_0 = {}
		slot4 = slot0_0.SubShipType

		for slot4, slot5 in pairs({
			[TeamType.Vanguard] = slot0_0.VanguardShipType,
			[TeamType.Main] = slot0_0.MainShipType,
			[TeamType.Submarine] = slot4
		}) do
			for slot9, slot10 in ipairs(slot5) do
				slot1_0[slot10] = slot4
			end
		end
	end

	return slot1_0[slot0]
end

return slot0_0
