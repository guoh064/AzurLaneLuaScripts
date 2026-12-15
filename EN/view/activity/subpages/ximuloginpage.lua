local slot0_0
slot0_0 = class("XimuLoginPage", import(".TemplatePage.LoginTemplatePage"))

slot0_0.OnInit = function(slot0)
	slot0_0.super.OnInit(slot0)

	slot0.items2 = slot0.bg:Find("items2")
end

slot0_0.OnUpdateFlush = function(slot0_1)
	local slot5
	slot0_0.super.OnUpdateFlush(slot0_1)
	removeAllChildren(slot0_1.items2)
	eachChild(slot0_1.items, function (slot0)
		local slot1
		slot1 = slot0:Find("day/Text")

		setText(slot1, setColorStr(getText(slot1), slot0:GetSiblingIndex() < slot0_1.nday and COLOR_GREY or COLOR_WHITE))
	end)

	for slot4 = slot0_1.Day, 4, -1 do
		slot5 = slot0_1.items:GetChild(slot4 - 1)

		setParent(slot5, slot0_1.items2, false)
		slot5:SetAsFirstSibling()
	end
end

return slot0_0
