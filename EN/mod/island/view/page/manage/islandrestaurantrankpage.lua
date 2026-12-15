slot0 = class("IslandRestaurantRankPage", import("...base.IslandBasePage"))

slot0.getUIName = function(slot0)
	return "IslandRestaurantRankUI"
end

slot0.OnLoaded = function(slot0)
	slot0.viewTF = slot0._tf:Find("window/view")
	slot1 = slot0.viewTF:Find("content")
	slot2 = slot1:Find("tpl")

	setText(slot2:Find("info/top/exp/name"), i18n("island_manage_need_ext"))
	setText(slot2:Find("info/top/finished/Text"), i18n("island_manage_reach"))
	setText(slot2:Find("info/bottom/content/shelf/info/name"), i18n("island_manage_slot"))
	setText(slot2:Find("info/bottom/content/capacity/info/name"), i18n("island_manage_food_cnt"))
	setText(slot2:Find("info/bottom/content/percent/info/name"), i18n("island_manage_sale_ratio"))
	setText(slot2:Find("info/bottom/content/assistant/info/name"), i18n("island_manage_worker_cnt"))

	slot0.uiList = UIItemList.New(slot1, slot2)
end

slot0.OnInit = function(slot0_1)
	local slot1, slot3
	slot3 = slot0_1._tf

	onButton(slot0_1, slot3:Find("mask"), function ()
		slot0_1:Hide()
	end, SFX_PANEL)

	slot3 = slot0_1._tf

	onButton(slot0_1, slot3:Find("window/close"), function ()
		slot0_1:Hide()
	end, SFX_PANEL)

	slot1 = slot0_1.uiList

	slot1:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventInit then
			slot0_1:InitItem(slot1, slot2)
		elseif slot0 == UIItemList.EventUpdate then
			slot0_1:UpdataItem(slot1, slot2)
		end
	end)

	slot0_1.rankIds = pg.island_manage_rank.all

	table.sort(slot0_1.rankIds)
end

slot0.InitItem = function(slot0, slot1, slot2)
	slot3 = pg.island_manage_rank[slot0.rankIds[slot1 + 1]]
	slot2.name = slot3.id

	LoadImageSpriteAsync("island/islandrestaurant/" .. slot3.icon, "", slot2:Find("icon"))
	setText(slot2:Find("info/top/name"), slot3.name)

	slot4 = slot2:Find("info/bottom/content")

	setText(slot4:Find("shelf/info/value"), slot3.slot_num[1])
	setText(slot4:Find("capacity/info/value"), slot3.slot_num[2])
	setText(slot4:Find("percent/info/value"), slot3.bonus_coefficient / 100 .. "%")
	setText(slot4:Find("assistant/info/value"), slot3.assistant_num)
	setActive(slot2:Find("dot/silder"), slot1 + 1 ~= #slot0.rankIds)
end

slot0.UpdataItem = function(slot0, slot1, slot2)
	local slot5, slot6, slot7
	slot3 = slot0.rankIds[slot1 + 1]
	slot5 = slot0.expData[slot3]
	slot6 = slot3 <= slot0.level

	setActive(slot2:Find("dot/finished"), slot6)
	setActive(slot2:Find("info/top/finished"), slot6)
	setActive(slot2:Find("info/top/exp"), not slot6)

	slot7 = slot0.expData[slot0.rankIds[slot1]]
	slot7 = slot7 or 0
	slot8 = 0

	if slot5 ~= slot7 then
		slot8 = (slot0.sales - slot7) / (slot5 - slot7)
	end

	setSlider(slot2:Find("dot/silder"), 0, 1, slot8)
	setText(slot2:Find("info/top/exp/value"), slot0.sales .. "/" .. slot7)
end

slot0.OnShow = function(slot0_1, slot1)
	local slot3, slot2_1
	slot0_1:BlurPanel()

	slot2_1 = getProxy(IslandProxy)
	slot2_1 = slot2_1:GetIsland()
	slot2_1 = slot2_1:GetManageAgency()
	slot0_1.rest = slot2_1:GetRestaurant(slot1)
	slot2_1 = slot0_1.rest
	slot0_1.level = slot2_1:GetRankLevel()
	slot2_1 = slot0_1.rest
	slot0_1.sales = slot2_1:GetSales()
	slot0_1.expData = IslandRestaurant.GET_RNAK_EXPS(slot1)
	slot2_1 = slot0_1.uiList

	slot2_1:align(#slot0_1.rankIds)

	slot2_1 = {}
	slot3 = slot0_1.uiList

	slot3:eachActive(function (slot0, slot1_2)
		slot1_2:GetComponent(typeof(CanvasGroup)).alpha = 0

		table.insert(slot2_1, function (slot0_3)
			local slot1
			slot1 = slot1_2
			slot1:GetComponent(typeof(CanvasGroup)).alpha = 1
			slot1 = slot1_2
			slot1 = slot1:GetComponent(typeof(Animation))

			slot1:Play()

			slot1 = slot0_1

			slot1:managedTween(LeanTween.delayedCall, function ()
				slot0_3()
			end, 0.03, nil)
		end)
	end)
	seriesAsync(slot2_1, function ()
		scrollTo(slot0_1.viewTF, 0, 1 - (slot0_1.level - 1) / (#slot0_1.rankIds - 3))
	end)
end

slot0.OnHide = function(slot0)
	slot0:UnBlurPanel()
end

slot0.OnDestroy = function(slot0)
	slot0:OnHide()
end

return slot0
