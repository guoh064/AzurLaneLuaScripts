local slot0_0, slot1_0, slot2_0
slot0_0 = class("MainBGView", import("..base.MainBaseView"))
slot1_0 = {
	{
		{
			0,
			5
		},
		"bg_main_night"
	},
	{
		{
			5,
			8
		},
		"bg_main_twilight"
	},
	{
		{
			8,
			16
		},
		"bg_main_day"
	},
	{
		{
			16,
			19
		},
		"bg_main_twilight"
	},
	{
		{
			19,
			24
		},
		"bg_main_night"
	}
}
slot2_0 = 0

slot0_0.GetBgAndBgm = function()
	local slot0, slot1, slot2, slot8
	slot0 = slot1_0
	slot1 = getProxy(ActivityProxy):RawGetActivityById(pg.gameset.dayandnight_bgm.key_value)

	if slot1 and not slot1:isEnd() then
		slot0 = pg.gameset.dayandnight_bgm.description
	end

	slot2 = pg.TimeMgr.GetInstance():GetServerHour()

	for slot6, slot7 in ipairs(slot0) do
		slot8 = slot7[1]

		if slot8[1] <= slot2 and slot2 < slot8[2] then
			return slot7[2], slot7[3]
		end
	end
end

slot0_0.Ctor = function(slot0, slot1)
	slot0_0.super.Ctor(slot0, slot1, nil)

	slot0._tf = slot1
	slot0._go = slot1.gameObject
	slot0.paintingCanvases = {
		slot1.parent.parent:Find("paintBg"):GetComponent(typeof(Canvas)),
		slot1.parent.parent:Find("paint"):GetComponent(typeof(Canvas))
	}
	slot0.isSpecialBg = false
	slot0.isloading = false
end

slot0_0.getUIName = function(slot0)
	return "MainBGView"
end

slot0_0.Init = function(slot0, slot1)
	local slot2, slot3, slot4, slot5, slot6
	slot0.ship = slot1

	slot0:ClearSpecailBg()

	slot2 = slot1:getShipBgPrint()
	slot0.isSpecialBg = slot2 ~= slot1:rarity2bgPrintForGet()
	slot3, slot4 = MainPaintingView.GetAssistantStatus(slot1)
	slot0._showBg = slot4

	if slot0.isSpecialBg and slot4 then
		slot0:SetSpecailBg(slot2)
		slot0:ClearMapBg()
		slot0:ClearCommonBg()
	elseif slot2_0 and slot2_0 ~= 0 then
		slot5 = pg.expedition_data_by_map[slot2_0]

		assert(slot5, "expedition_data_by_map >>> " .. slot2_0)

		slot6 = slot5.bg .. "_" .. slot5.ani_name

		if slot0.mapLoaderKey ~= slot6 then
			slot0:ClearMapBg()

			slot0.mapLoaderKey = slot6

			slot0:SetMapBg(slot5.bg, slot5.ani_name)
		end

		slot0:ClearCommonBg()
	else
		slot5 = slot0_0.GetBgAndBgm()

		if slot0.commonBg == slot5 then
			return
		end

		slot0:SetCommonBg(slot5)
		slot0:ClearMapBg()

		slot0.commonBg = slot5
	end
end

slot0_0.ClearCommonBg = function(slot0)
	slot0.commonBg = nil
end

slot0_0.Refresh = function(slot0, slot1)
	slot0:Init(slot1)
end

slot0_0.SetSpecailBg = function(slot0_1, slot1)
	local slot3, slot2_1
	slot0_1.isloading = true
	slot2_1 = slot0_0.GetBgAndBgm()
	slot3 = pg.DynamicBgMgr.GetInstance()

	slot3:LoadBg(slot0_1, slot1, slot0_1._tf.parent, slot0_1._tf, function (slot0)
		slot0_1:SetCommonBg(slot2_1)
		setActive(slot0_1._tf, true)
		tf(slot0):SetAsLastSibling()

		slot0_1.isloading = false
		slot0.transform.localPosition = Vector3(0, 0, 200)
	end, function ()
		slot0_1.isloading = false
	end)
end

slot0_0.SetMapBg = function(slot0_1, slot1_1, slot2_1)
	slot0_1.isloading = true
	slot0_1.effectGo = nil

	parallelAsync({
		function (slot0_2)
			local slot1
			slot1 = PoolMgr.GetInstance()

			slot1:GetSprite("levelmap/" .. slot1_1, "", true, function (slot0)
				setImageSprite(slot0_1._tf, slot0)
				slot0_2()
			end)
		end,
		function (slot0_2)
			local slot1
			if not slot2_1 or slot2_1 == "" then
				slot0_2()

				return
			end

			slot1 = PoolMgr.GetInstance()

			slot1:GetPrefab("ui/" .. slot2_1, "", true, function (slot0)
				setParent(slot0, slot0_1._tf)
				slot0_1:AdjustMapEffect(slot0)

				slot0_1.effectGo = slot0

				slot0_2()
			end)
		end
	}, function ()
		slot0_1.isloading = false
	end)
end

slot0_0.ClearMapBg = function(slot0)
	if not IsNil(slot0.effectGo) then
		Object.Destroy(slot0.effectGo)

		slot0.effectGo = nil
	end

	for slot4, slot5 in ipairs(slot0.paintingCanvases) do
		slot5.overrideSorting = false
		slot5.sortingOrder = 0
	end

	slot0.mapLoaderKey = nil
end

slot0_0.AdjustMapEffect = function(slot0, slot1)
	local slot2, slot10
	slot2 = -math.huge

	for slot7, slot8 in ipairs(slot1:GetComponentsInChildren(typeof(Canvas)):ToTable()) do
		if slot2 < slot8.sortingOrder then
			slot2 = slot8.sortingOrder
		end
	end

	for slot8, slot9 in ipairs(slot1:GetComponentsInChildren(typeof("UnityEngine.ParticleSystemRenderer")):ToTable()) do
		slot10 = slot9.sortingOrder

		if slot2 < slot10 then
			slot2 = slot10
		end
	end

	for slot8, slot9 in ipairs(slot0.paintingCanvases) do
		slot9.overrideSorting = true
		slot9.sortingOrder = slot2 + (slot8 == 3 and 2 or 1)
	end
end

slot0_0.SetCommonBg = function(slot0, slot1)
	local slot3
	setActive(slot0._tf, false)
	setActive(slot0._tf, true)

	slot3 = slot0._tf:GetComponent(typeof(Image)).sprite

	setImageSprite(slot0._tf, LoadSprite("commonbg/" .. slot1, ""))

	if slot3 then
		Resources.UnloadAsset(slot3.texture)
	end
end

slot0_0.ClearSpecailBg = function(slot0)
	if slot0.isSpecialBg then
		pg.DynamicBgMgr.GetInstance():ClearBg(slot0:getUIName())

		slot0.isSpecialBg = false
	end
end

slot0_0.IsLoading = function(slot0)
	return slot0.isloading
end

slot0_0.Disable = function(slot0)
	slot0:ClearSpecailBg()
end

slot0_0.Dispose = function(slot0)
	slot0_0.super.Dispose(slot0)
	slot0:ClearSpecailBg()
	slot0:ClearMapBg()
end

return slot0_0
