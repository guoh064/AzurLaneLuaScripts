local slot0_0
slot0_0 = class("CommanderHomeLevelInfoPage", import("...base.BaseSubView"))

slot0_0.getUIName = function(slot0)
	return "CommanderHomeLevelUI"
end

slot0_0.OnLoaded = function(slot0)
	slot0.close = slot0._tf:Find("bg/frame/close_btn")
	slot0.scrollrect = slot0._tf:Find("bg/frame/scrollrect"):GetComponent("LScrollRect")
	slot0.levelTxt = slot0._tf:Find("bg/frame/level/Text"):GetComponent(typeof(Text))
	slot0.descPanel = slot0._tf:Find("desc_panel")
	slot0.descLevelTxt = slot0.descPanel:Find("frame/level"):GetComponent(typeof(Text))
	slot0.descTxt = slot0.descPanel:Find("frame/Text"):GetComponent(typeof(Text))
	slot0.expTxt = slot0._tf:Find("bg/frame/level/exp"):GetComponent(typeof(Text))

	setText(slot0._tf:Find("bg/frame/level/label"), i18n("commander_home_level_label"))
end

slot0_0.OnInit = function(slot0_1)
	slot0_1.cards = {}

	slot0_1.scrollrect.onInitItem = function(slot0)
		slot0_1:OnInitItem(slot0)
	end

	slot0_1.scrollrect.onUpdateItem = function(slot0, slot1)
		slot0_1:OnUpdateItem(slot0, slot1)
	end

	onButton(slot0_1, slot0_1.descPanel, function ()
		slot0_1:CloseDescWindow()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1._tf, function ()
		slot0_1:Hide()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.close, function ()
		slot0_1:Hide()
	end, SFX_PANEL)
end

slot0_0.OnInitItem = function(slot0, slot1)
	slot0.cards[slot1] = CommanderHomeLevelCard.New(slot1, slot0)
end

slot0_0.OnUpdateItem = function(slot0, slot1, slot2)
	local slot3
	slot3 = slot0.cards[slot2]

	if not slot3 then
		slot0:OnInitItem(slot2)

		slot3 = slot0.cards[slot2]
	end

	slot3:Update(slot0.home, slot0.displays[slot1 + 1])
end

slot0_0.Show = function(slot0, slot1)
	slot0_0.super.Show(slot0)

	slot0.home = slot1

	slot0:InitMainView()
end

slot0_0.InitMainView = function(slot0)
	local slot1, slot2, slot3, slot9, slot10
	slot1 = slot0.home
	slot0.levelTxt.text = "LV." .. slot1:GetLevel()

	if slot1:IsMaxLevel() then
		slot0.expTxt.text = "EXP MAX"
	else
		slot0.expTxt.text = "EXP " .. slot1.exp .. "/" .. slot1:GetNextLevelExp()
	end

	slot2 = slot1:GetAllLevel()
	slot0.displays = {}
	slot3 = slot1:bindConfigTable()

	for slot7, slot8 in ipairs(slot2) do
		slot9 = slot3[slot8]
		slot10 = slot1:GetTargetExpForLevel(slot8)

		table.insert(slot0.displays, {
			level = slot9.level,
			totalExp = slot10,
			tail = slot7 == #slot2,
			exp = slot9.home_exp,
			desc = slot3[slot8].desc
		})
	end

	slot0.scrollrect:SetTotalCount(#slot0.displays)
end

slot0_0.ShowDescWindow = function(slot0, slot1, slot2)
	setActive(slot0.descPanel, true)

	slot0.descTxt.text = slot1
	slot0.descLevelTxt.text = "LV." .. slot2
end

slot0_0.CloseDescWindow = function(slot0)
	setActive(slot0.descPanel, false)
end

slot0_0.OnDestroy = function(slot0)
	for slot4, slot5 in pairs(slot0.cards) do
		slot5:Dispose()
	end
end

return slot0_0
