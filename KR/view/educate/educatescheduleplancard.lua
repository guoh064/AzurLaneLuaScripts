local slot0, slot1_0, slot2_0, slot3_0, slot4_0
slot0 = class("EducateSchedulePlanCard")
slot1_0 = {
	top = 0,
	spacing = 8,
	size = {
		x = 216,
		y = 142
	}
}
slot2_0 = {
	top = 4,
	spacing = 14,
	size = {
		x = 216,
		y = 328
	}
}
slot3_0 = {
	x = 0,
	y = 87
}
slot4_0 = {
	x = 0,
	y = 110
}

slot0.Ctor = function(slot0_1, slot1, slot2)
	pg.DelegateInfo.New(slot0_1)

	slot0_1._go = slot1
	slot0_1._tf = tf(slot0_1._go)
	slot0_1.viewComponent = slot2
	slot0_1.selectedTF = slot0_1._tf:Find("selected")
	slot0_1.iconBgTF = slot0_1._tf:Find("icon_bg")
	slot0_1.iconTF = slot0_1.iconBgTF:Find("icon")
	slot0_1.progressTF = slot0_1._tf:Find("progress")
	slot0_1.sliderTF = slot0_1._tf:Find("slider")
	slot0_1.nameTF = slot0_1._tf:Find("name_mask")
	slot0_1.nameTextTF = slot0_1.nameTF:Find("name")
	slot0_1.enNameTF = slot0_1._tf:Find("name_en")
	slot0_1.limitTF = slot0_1._tf:Find("limit")
	slot0_1.limitUIList = UIItemList.New(slot0_1.limitTF, slot0_1.limitTF:Find("tpl"))

	slot0_1.limitUIList:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			slot0_1:updateLimitItem(slot1, slot2)
		end
	end)

	slot0_1.costTF = slot0_1._tf:Find("cost")
	slot0_1.costEmptyTF = slot0_1._tf:Find("cost_empty")

	setText(slot0_1.costEmptyTF:Find("Text"), i18n("child_plan_no_cost"))

	slot0_1.costUIList = UIItemList.New(slot0_1.costTF, slot0_1.costTF:Find("tpl"))

	slot0_1.costUIList:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			slot0_1:updateCostItem(slot1, slot2)
		end
	end)

	slot0_1.awardTF = slot0_1._tf:Find("award")
	slot0_1.awardUIList = UIItemList.New(slot0_1.awardTF:Find("content"), slot0_1.awardTF:Find("content/tpl"))

	slot0_1.awardUIList:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			slot0_1:updateAwardItem(slot1, slot2)
		end
	end)

	slot0_1.foldBtn = slot0_1.awardTF:Find("fold_btn")
	slot0_1.unfoldBtn = slot0_1.awardTF:Find("unfold_btn")
	slot0_1.awardLayouCom = slot0_1.awardTF:Find("content"):GetComponent(typeof(VerticalLayoutGroup))
	slot0_1.char = getProxy(EducateProxy):GetCharData()
end

slot0.updateLimitItem = function(slot0, slot1, slot2)
	local slot5
	slot3 = slot0.limitCfg[slot1 + 1]
	slot4 = slot3[2]

	LoadImageSpriteAtlasAsync("ui/educatecommonui_atlas", "attr_" .. slot4, findTF(slot2, "icon_bg/icon"), true)
	setText(findTF(slot2, "value"), slot3[3])
	setText(findTF(slot2, "name"), pg.child_attr[slot4].name)

	slot5 = slot3[4] and "606064" or "ed7373"

	setTextColor(findTF(slot2, "value"), Color.NewHex(slot5))
	setTextColor(findTF(slot2, "name"), Color.NewHex(slot5))
end

slot0.updateCostItem = function(slot0, slot1, slot2)
	slot3 = slot0.costCfg[slot1 + 1]

	LoadImageSpriteAtlasAsync("ui/educatecommonui_atlas", "res_" .. slot3.id, findTF(slot2, "icon"), true)
	setText(findTF(slot2, "value"), "-" .. slot3.num)
	setText(findTF(slot2, "name"), pg.child_resource[slot3.id].name)
end

slot0.updateAwardItem = function(slot0, slot1, slot2)
	slot3 = slot0.awardCfg[slot1 + 1]

	EducateHelper.UpdateDropShowForAttr(slot2, {
		type = slot3[1],
		id = slot3[2],
		number = slot3[3]
	})
end

slot0.update = function(slot0_1, slot1_1, slot2)
	local slot3, slot5, slot6, slot7, slot10, slot4_1
	setActive(slot0_1.selectedTF, slot1_1.id == slot2)
	GetImageSpriteFromAtlasAsync("ui/educatescheduleui_atlas", slot1_1:GetIconBgName(), slot0_1.iconBgTF, true)
	LoadImageSpriteAsync("educateprops/" .. slot1_1:getConfig("icon"), slot0_1.iconTF, true)

	slot3 = slot1_1:getConfig("pre_next")

	setActive(slot0_1.progressTF, slot3 ~= 0)
	setActive(slot0_1.sliderTF, slot3 ~= 0)
	setActive(slot0_1.enNameTF, slot3 == 0)

	if slot3 ~= 0 then
		assert(pg.child_plan[slot3], "no exist next plan id" .. slot3)

		slot4_1 = pg.child_plan[slot3].pre[2]
		slot5 = getProxy(EducateProxy):GetPlanProxy():GetHistoryCntById(slot1_1.id)
		slot6 = slot5 / slot4_1

		setSlider(slot0_1.sliderTF, 0, 1, slot6)
		setText(slot0_1.progressTF, slot6 >= 1 and "MAX" or slot5 .. "/" .. slot4_1)
	end

	setScrollText(slot0_1.nameTextTF, slot1_1:getConfig("name"))

	slot4_1 = setLocalPosition
	slot5 = slot0_1.nameTF
	slot6 = slot3 == 0 and slot4_0

	slot4_1(slot5, slot6 or slot3_0)

	slot4_1 = not slot1_1:IsMatchAttr(slot0_1.char)

	setActive(slot0_1.limitTF, slot4_1)

	slot5 = slot1_1:getConfig("ability")
	slot0_1.limitCfg = {}

	for slot9 = 1, #slot5 do
		slot10 = Clone(slot5[slot9])

		table.insert(slot10, slot10[3] <= slot0_1.char:GetAttrById(slot10[2]))
		table.insert(slot0_1.limitCfg, slot10)
	end

	table.sort(slot0_1.limitCfg, CompareFuncs({
		function (slot0)
			return slot0[4] and 1 or 0
		end
	}))
	slot0_1.limitUIList:align(#slot0_1.limitCfg)

	slot0_1.costCfg = {}
	slot6, slot7 = slot1_1:GetCost()

	if slot6 > 0 then
		table.insert(slot0_1.costCfg, {
			id = EducateChar.RES_MONEY_ID,
			num = slot6
		})
	end

	if slot7 > 0 then
		table.insert(slot0_1.costCfg, {
			id = EducateChar.RES_MOOD_ID,
			num = slot7
		})
	end

	setActive(slot0_1.costTF, not slot4_1)
	setActive(slot0_1.costEmptyTF, not slot4_1 and #slot0_1.costCfg == 0)
	slot0_1.costUIList:align(#slot0_1.costCfg)

	slot0_1.awardCfg = slot1_1:GetResult()

	slot0_1:setAwardParam(slot1_0)
	slot0_1.awardUIList:align(#slot0_1.awardCfg > 2 and 2 or #slot0_1.awardCfg)
	setActive(slot0_1.unfoldBtn, #slot0_1.awardCfg > 2)
	setActive(slot0_1.foldBtn, false)
	onButton(slot0_1, slot0_1.unfoldBtn, function ()
		slot0_1:setAwardParam(slot2_0)
		setActive(slot0_1.foldBtn, true)
		setActive(slot0_1.unfoldBtn, false)
		setActive(slot0_1.limitTF, false)
		setActive(slot0_1.costTF, false)
		setActive(slot0_1.costEmptyTF, false)
		slot0_1.awardUIList:align(#slot0_1.awardCfg)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.foldBtn, function ()
		slot0_1:setAwardParam(slot1_0)
		setActive(slot0_1.foldBtn, false)
		setActive(slot0_1.unfoldBtn, true)
		setActive(slot0_1.limitTF, slot4_1)
		setActive(slot0_1.costTF, not slot4_1)
		setActive(slot0_1.costEmptyTF, not slot4_1 and #slot0_1.costCfg == 0)
		slot0_1.awardUIList:align(#slot0_1.awardCfg > 2 and 2 or #slot0_1.awardCfg)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1._tf, function ()
		slot0_1.viewComponent:OnPlanCardClick(slot1_1)
	end, SFX_PANEL)
end

slot0.setAwardParam = function(slot0, slot1)
	setSizeDelta(slot0.awardTF, slot1.size)

	slot0.awardLayouCom.spacing = slot1.spacing
	slot0.awardLayouCom.padding.top = slot1.top
end

slot0.dispose = function(slot0)
	pg.DelegateInfo.Dispose(slot0)
end

return slot0
