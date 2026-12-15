local slot0_0
slot0_0 = class("IslandMallDelegationPage", import("Mod.Island.View.page.building.IslandRoleDelegationPage"))

slot0_0.getUIName = function(slot0)
	return "IslandMallDelegationUI"
end

slot0_0.OnInit = function(slot0_1)
	slot0_0.super.OnInit(slot0_1)
	onButton(slot0_1, slot0_1._tf:Find("adapt/handbookBtn"), function ()
		slot0_1:OpenPage(IslandSetMealHandbookPage)
	end)
	setActive(slot0_1._tf:Find("adapt/handbookBtn"), getProxy(IslandProxy):GetIsland():GetAblityAgency():HasAbility(29001))
end

return slot0_0
