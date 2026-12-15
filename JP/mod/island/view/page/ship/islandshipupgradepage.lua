slot0 = class("IslandShipUpgradePage", import("...base.IslandBasePage"))

slot0.getUIName = function(slot0)
	return "IslandShipUpgradeUI"
end

slot0.OnLoaded = function(slot0)
	slot0.expBar = slot0._tf:Find("frame/frame_1/exp/bar")
	slot0.expBarPre = slot0._tf:Find("frame/frame_1/exp/bar_pre")
	slot0.levelTxt = slot0._tf:Find("frame/frame_1/exp/level"):GetComponent(typeof(Text))
	slot0.expTxt = slot0._tf:Find("frame/frame_1/exp/Text"):GetComponent(typeof(Text))
	slot0.closeBtn = slot0._tf:Find("frame/frame_1/close")
	slot0.confirmBtn = slot0._tf:Find("frame/btn_confirm")
	slot0.delBtn = slot0._tf:Find("frame/frame_2/del")
	slot0.maxBtn = slot0._tf:Find("frame/frame_2/max")
	slot0.switchBtn = slot0._tf:Find("frame/frame_1/switch")
	slot0.uiBreakList = UIItemList.New(slot0._tf:Find("frame/frame_1/attr/stars"), slot0._tf:Find("frame/frame_1/attr/stars/tpl"))
	slot0.uiAttrList = UIItemList.New(slot0._tf:Find("frame/frame_1/attr/list"), slot0._tf:Find("frame/frame_1/attr/list/tpl"))
	slot0.uiItemList = UIItemList.New(slot0._tf:Find("frame/frame_2/items"), slot0._tf:Find("frame/frame_2/items/tpl"))

	setText(slot0._tf:Find("frame/frame_1/title"), i18n("island_word_ship_level_upgrade"))
	setText(slot0._tf:Find("frame/frame_2/sub_title/Text"), i18n("island_skill_consume_title"))
	setText(slot0._tf:Find("frame/frame_1/attr/label"), i18n("island_word_ship_level_upgrade_1"))
	setText(slot0._tf:Find("frame/frame_1/attr/title/Text"), i18n("island_word_ship_rank"))
	setText(slot0.confirmBtn:Find("Text"), i18n("island_chara_up_button"))
end

slot0.OnInit = function(slot0_1)
	onButton(slot0_1, slot0_1._tf, function ()
		slot0_1:Hide()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.closeBtn, function ()
		slot0_1:Hide()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.confirmBtn, function ()
		if slot0_1:NothingSelected() then
			return
		end

		slot0_1:emit(IslandMediator.USE_SHIP_EXP_BOOK, slot0_1.ship.id, slot0_1.selected)
		slot0_1:Hide()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.delBtn, function ()
		slot0_1.selected = {}

		slot0_1:UpdateConsume(slot0_1.ship)
		slot0_1:UpdateLevelPreview()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.maxBtn, function ()
		slot0_1:FillSelected(slot0_1.ship)
		slot0_1:UpdateLevelPreview()
	end, SFX_PANEL)

	slot0_1.isShowAttrPanel = false

	onToggle(slot0_1, slot0_1.switchBtn, function (slot0)
		slot0_1.isShowAttrPanel = slot0

		if slot0 then
			slot0_1:UpdateAttrs(slot0_1.ship)
			slot0_1:UpdateBreakOutLevel(slot0_1.ship)
		end
	end, SFX_PANEL)
end

slot0.OnShow = function(slot0, slot1)
	slot0.ship = slot1
	slot0.selected = {}

	slot0:UpdateLevelAndExp(slot1)
	slot0:UpdateConsume(slot1)
	slot0:BlurPanel()
end

slot0.UpdateLevelAndExp = function(slot0, slot1, slot2)
	setActive(slot0.expBarPre, false)

	slot3 = slot1:GetExp()
	slot4 = slot1:GetTargetExp()
	slot5 = slot1:GetLevel()

	if slot1:IsMaxLevel() then
		setFillAmount(slot0.expBar, 1)

		slot0.expTxt.text = ""
	else
		setFillAmount(slot0.expBar, slot3 / slot4)

		slot0.expTxt.text = "<color=#39BFFF>" .. slot3 .. "</color>/" .. slot4
	end

	slot0.levelTxt.text = slot5
end

slot0.UpdateConsume = function(slot0_1, slot1)
	local slot3_1
	slot3_1 = getProxy(IslandProxy):GetIsland():GetInventoryAgency():GetShipExpBooks()

	slot0_1.uiItemList:make(function (slot0, slot1, slot2_2)
		if slot0 == UIItemList.EventUpdate then
			local slot3_2
			slot3_2 = slot3_1[slot1 + 1]

			updateCustomDrop(slot2_2, Drop.New({
				type = DROP_TYPE_ISLAND_ITEM,
				id = slot3_2.id,
				count = slot3_2.count
			}))
			setActive(slot2_2:Find("icon_bg/count_bg"), true)
			setText(slot2_2:Find("icon_bg/count_bg/count"), "X" .. slot3_2.count)
			onButton(slot0_1, slot2_2, function ()
				if slot3_2.count <= 0 or slot0_1:CheckMaxLevel() then
					return
				end

				slot0_1:OpenCalcPanel(slot2_2, slot3_2)
			end, SFX_PANEL)
			slot0_1:UpdateCalcPanel(slot2_2, slot3_2)
		end
	end)
	slot0_1.uiItemList:align(#slot3_1)
end

slot0.OpenCalcPanel = function(slot0, slot1, slot2)
	slot0.selected[slot2.id] = math.min(slot2.count, (slot0.selected[slot2.id] or 0) + 1)

	slot0:UpdateCalcPanel(slot1, slot2)
	slot0:UpdateLevelPreview()
end

slot0.CheckMaxLevel = function(slot0)
	slot1 = Clone(slot0.ship)

	slot1:AddExp(slot0:CalcExpAddition(slot0.selected))

	return slot1:IsMaxLevel()
end

slot0.UpdateLevelPreview = function(slot0)
	local slot1, slot2, slot6
	slot1 = Clone(slot0.ship)
	slot2 = slot0:CalcExpAddition(slot0.selected)

	slot1:AddExp(slot2)
	setActive(slot0.expBarPre, slot2 > 0)

	slot3 = slot0.ship:GetLevel()

	if slot2 > 0 then
		slot4 = slot1:GetExp()
		slot5 = slot1:GetTargetExp()
		slot6 = slot1:GetLevel()

		if slot1:IsMaxLevel() then
			setFillAmount(slot0.expBarPre, 1)

			slot0.expTxt.text = ""
		else
			setFillAmount(slot0.expBarPre, slot4 / slot5)

			slot0.expTxt.text = "<color=#39BFFF>" .. slot4 .. "</color>/" .. slot5
		end

		if slot3 < slot6 then
			slot0.levelTxt.text = slot6

			setFillAmount(slot0.expBar, 0)
		end
	else
		slot0:UpdateLevelAndExp(slot0.ship)
	end
end

slot0.UpdateCalcPanel = function(slot0_1, slot1_1, slot2_1)
	local slot3
	slot3 = slot0_1.selected[slot2_1.id]
	slot3 = slot3 or 0

	setText(slot1_1:Find("calc/Text"), slot3)
	setActive(slot1_1:Find("calc"), slot3 > 0)
	onButton(slot0_1, slot1_1:Find("calc/bg"), function ()
		slot0_1.selected[slot2_1.id] = (slot0_1.selected[slot2_1.id] or 0) - 1

		slot0_1:UpdateCalcPanel(slot1_1, slot2_1)
		slot0_1:UpdateLevelPreview()
	end, SFX_PANEL)
	setGray(slot0_1.confirmBtn, slot0_1:NothingSelected(), true)
	slot0_1:UpdateAttrs(slot0_1.ship)
	slot0_1:UpdateBreakOutLevel(slot0_1.ship)
end

slot0.NothingSelected = function(slot0)
	for slot4, slot5 in pairs(slot0.selected) do
		if slot5 > 0 then
			return false
		end
	end

	return true
end

slot0.FillSelected = function(slot0, slot1)
	local slot2
	slot0.selected = {}
	slot2 = Clone(slot1)
	slot3 = getProxy(IslandProxy)
	slot3 = slot3:GetIsland()
	slot3 = slot3:GetInventoryAgency()
	slot4 = slot3:GetShipExpBooks()

	table.sort(slot4, function (slot0, slot1)
		return slot1:GetRarity() < slot0:GetRarity()
	end)

	for slot8, slot9 in ipairs(slot4) do
		for slot13 = 1, slot9.count do
			if slot2:IsMaxLevel() then
				break
			end

			slot2:AddExp(tonumber(slot9:GetUseArg()))

			slot0.selected[slot9.id] = (slot0.selected[slot9.id] or 0) + 1
		end
	end

	slot0:UpdateConsume(slot0.ship)
end

slot0.CalcExpAddition = function(slot0, slot1)
	local slot2
	slot2 = 0
	slot3 = getProxy(IslandProxy):GetIsland():GetInventoryAgency()

	for slot7, slot8 in pairs(slot1) do
		for slot12 = 1, slot8 do
			slot2 = slot2 + tonumber(slot3:GetItemById(slot7):GetUseArg())
		end
	end

	return slot2
end

slot0.UpdateAttrs = function(slot0, slot1_1)
	local slot2_1
	if not slot0.isShowAttrPanel then
		return
	end

	slot2_1 = slot1_1:GetGrowthAtt()

	slot0.uiAttrList:make(function (slot0, slot1, slot2)
		local slot3
		if slot0 == UIItemList.EventUpdate then
			slot3 = IslandShipAttr.ATTRS[slot1 + 1]
			slot2:Find("grade_bg"):GetComponent(typeof(Image)).sprite = GetSpriteFromAtlas("ui/IslandShipUI_atlas", IslandShipAttr.Grade2Img(slot1_1:GetAttrGrade(slot3))[2])

			setText(slot2:Find("name"), IslandShipAttr.ToChinese(slot3))
			setText(slot2:Find("value"), "+" .. (slot2_1[slot3] or 0))
		end
	end)
	slot0.uiAttrList:align(#IslandShipAttr.ATTRS)
end

slot0.UpdateBreakOutLevel = function(slot0, slot1)
	if not slot0.isShowAttrPanel then
		return
	end

	slot0.uiBreakList:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			setActive(slot2:Find("Image"), true)
		end
	end)
	slot0.uiBreakList:align(slot1:GetBreakLevel())
end

slot0.OnHide = function(slot0)
	slot0:UnBlurPanel()

	slot0.selected = {}
end

return slot0
