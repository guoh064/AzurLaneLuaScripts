local slot0_0
slot0_0 = class("IslandOrderLevelInfoPage", import("...base.IslandBasePage"))

slot0_0.getUIName = function(slot0)
	return "IslandOrderLevelInfoUI"
end

slot0_0.OnLoaded = function(slot0)
	slot0.levelTxt = slot0._tf:Find("frame/animroot/level"):GetComponent(typeof(Text))
	slot0.expTr = slot0._tf:Find("frame/animroot/slider")
	slot0.expTxt = slot0._tf:Find("frame/animroot/exp"):GetComponent(typeof(Text))
	slot0.cntTxt = slot0._tf:Find("frame/bg/Image/cnt"):GetComponent(typeof(Text))
	slot0.uiItemList = UIItemList.New(slot0._tf:Find("frame/animroot/rect/content"), slot0._tf:Find("frame/animroot/rect/content/tpl"))
	slot0.canvasGroup = GetOrAddComponent(slot0._tf, typeof(CanvasGroup))
end

slot0_0.OnInit = function(slot0_1)
	onButton(slot0_1, slot0_1._tf, function ()
		slot0_1:Hide()
	end, SFX_PANEL)
end

slot0_0.AddListeners = function(slot0)
	slot0:AddListener(IslandOrderAgency.ORDER_FINISH_UPDATE, slot0.OnReset)
end

slot0_0.RemoveListeners = function(slot0)
	slot0:RemoveListener(IslandOrderAgency.ORDER_FINISH_UPDATE, slot0.OnReset)
end

slot0_0.OnReset = function(slot0)
	slot0:Flush()
end

slot0_0.Show = function(slot0)
	slot0_0.super.Show(slot0)
	slot0:Flush()
end

slot0_0.Flush = function(slot0)
	slot1 = getProxy(IslandProxy):GetIsland():GetOrderAgency()

	slot0:FlushCnt(slot1)
	slot0:FlushLevelInfo(slot1)
	slot0:FlushList(slot1)
end

slot0_0.FlushCnt = function(slot0, slot1)
	slot0.cntTxt.text = i18n("island_order_leftcnt_dispaly", slot1:GetLeftUrgentCnt())
end

slot0_0.FlushLevelInfo = function(slot0, slot1)
	slot0.levelTxt.text = "Lv." .. slot1:GetLevel()

	if slot1:IsMaxLevel() then
		setSlider(slot0.expTr, 0, 1, 1)

		slot0.expTxt.text = "MAX"
	else
		slot2 = slot1:GetExp()
		slot3 = math.max(1, slot1:GetNextTargetExp())

		setSlider(slot0.expTr, 0, 1, slot2 / slot3)

		slot0.expTxt.text = "<size=60><color=#ffaf1b>" .. slot2 .. "</color></size><color=#979797>/" .. slot3 .. "</color>"
	end
end

slot0_0.FlushList = function(slot0_1, slot1_1)
	local slot2_1, slot3_1
	slot2_1 = pg.island_order_favor.all
	slot3_1 = 1

	slot0_1.uiItemList:make(function (slot0, slot1, slot2)
		local slot3
		if slot0 == UIItemList.EventUpdate then
			slot3 = slot2_1[slot1 + 1]

			slot0_1:UpdateCard(slot1_1, slot2, slot3)

			if slot1_1:IsGotAward(slot3) then
				slot3_1 = slot1 + 1
			end
		end
	end)
	slot0_1.uiItemList:align(#slot2_1)
	scrollTo(slot0_1.uiItemList.container.parent, 0, 1)
	slot0_1:ScrollTo(slot3_1, slot2_1)
end

slot0_0.ScrollTo = function(slot0_1, slot1_1, slot2_1)
	onNextTick(function ()
		local slot4
		slot4 = slot0_1.uiItemList.container.localPosition
		slot0_1.uiItemList.container.localPosition = Vector3(slot4.x - math.abs(slot0_1.uiItemList.container:GetChild(math.min(slot1_1, #slot2_1 * 0.5 - 1)).localPosition.x - slot0_1.uiItemList.container:GetChild(0).localPosition.x), slot4.y, 0)
	end)
end

slot0_0.UpdateCard = function(slot0_1, slot1, slot2, slot3_1)
	local slot6, slot4_1, slot5_1
	slot0_1:UpdateAwards(slot2, slot3_1)

	slot4_1 = slot1:IsGotAward(slot3_1)
	slot6 = slot1
	slot5_1 = slot1.CanGetAward(slot6, slot3_1)
	slot6 = slot5_1 or slot4_1

	setActive(slot2:Find("got"), slot4_1)
	setActive(slot2:Find("finish"), slot6)
	setText(slot2:Find("num"), setColorStr(slot3_1 < 10 and "0" .. slot3_1 or slot3_1, slot6 and "#FFFFFF" or "#979797"))
	onButton(slot0_1, slot2, function ()
		if slot5_1 and not slot4_1 then
			slot0_1:emit(IslandMediator.ON_GET_ORDER_EXP_AWARD, slot3_1)
		end
	end, SFX_PANEL)
end

slot0_0.UpdateAwards = function(slot0, slot1, slot2)
	local slot4, slot3_1
	slot3_1 = pg.island_order_favor[slot2].award_display
	slot4 = UIItemList.New(slot1:Find("awards"), slot1:Find("awards/IslandItemTpl"))

	slot4:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			updateCustomDrop(slot2, Drop.Create(slot3_1[slot1 + 1]))
		end
	end)
	slot4:align(math.min(2, #slot3_1))
end

slot0_0.OnDestroy = function(slot0)
end

return slot0_0
