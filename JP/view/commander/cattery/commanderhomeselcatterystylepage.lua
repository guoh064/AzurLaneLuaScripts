slot0 = class("CommanderHomeSelCatteryStylePage", import("...base.BaseSubView"))

slot0.getUIName = function(slot0)
	return "CommanderHomeSelCatteryStylePage"
end

slot0.OnCatteryUpdate = function(slot0, slot1)
	slot0.cattery = slot1

	slot0:Update(slot0.home, slot1)
end

slot0.OnCatteryStyleUpdate = function(slot0, slot1)
	slot0:OnCatteryUpdate(slot1)
end

slot0.OnLoaded = function(slot0)
	slot0.scrollrect = slot0._tf:Find("scrollrect"):GetComponent("LScrollRect")
	slot0.okBtn = slot0._tf:Find("ok_button")

	setActive(slot0._tf, true)
end

slot0.OnInit = function(slot0_1)
	slot0_1.cards = {}

	slot0_1.scrollrect.onInitItem = function(slot0)
		slot0_1:OnInitItem(slot0)
	end

	slot0_1.scrollrect.onUpdateItem = function(slot0, slot1)
		slot0_1:OnUpdateItem(slot0, slot1)
	end

	onButton(slot0_1, slot0_1.okBtn, function ()
		if slot0_1.selectedID then
			slot0_1:emit(CommanderHomeMediator.ON_CHANGE_STYLE, slot0_1.cattery.id, slot0_1.selectedID)
		end
	end, SFX_PANEL)
end

slot0.OnInitItem = function(slot0_1, slot1)
	local slot2_1
	slot2_1 = CatteryStyleCard.New(slot1)

	onButton(slot0_1, slot2_1._tf, function ()
		local slot0
		if not slot2_1.style:IsOwn() then
			pg.TipsMgr.GetInstance():ShowTips(i18n("cathome_style_unlock"))

			return
		end

		slot0 = slot2_1.style.id
		slot0_1.selectedID = slot0

		slot0_1:emit(CatteryDescPage.CHANGE_STYLE, slot0)
	end, SFX_PANEL)

	slot0_1.cards[slot1] = slot2_1
end

slot0.OnUpdateItem = function(slot0, slot1, slot2)
	local slot3, slot4
	slot3 = slot0.cards[slot2]

	if not slot3 then
		slot0:OnInitItem(slot2)

		slot3 = slot0.cards[slot2]
	end

	slot4 = slot0.displays[slot1 + 1]

	slot3:Update(slot4, slot0.cattery:GetStyle() == slot4.id)
end

slot0.Update = function(slot0, slot1, slot2)
	local slot9
	slot0:Show()

	slot0.home = slot1
	slot0.cattery = slot2
	slot0.displays = {}
	slot3 = slot1:GetOwnStyles()

	for slot7, slot8 in ipairs(pg.commander_home_style.all) do
		slot9 = table.contains(slot3, slot8)

		table.insert(slot0.displays, CatteryStyle.New({
			id = slot8,
			own = slot9
		}))
	end

	slot0.scrollrect:SetTotalCount(#slot0.displays)
end

slot0.OnDestroy = function(slot0)
	for slot4, slot5 in pairs(slot0.cards) do
		slot5:Dispose()
	end
end

return slot0
