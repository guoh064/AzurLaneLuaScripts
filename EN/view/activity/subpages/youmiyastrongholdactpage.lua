slot0 = class("YoumiyaStrongholdActPage", import("view.activity.CorePage.CoreActivityPage"))

slot0.OnInit = function(slot0_1)
	local slot5
	onButton(slot0_1, slot0_1._tf:Find("panel/go_btn"), function ()
		slot0_1:emit(ActivityMediator.OPEN_LAYER, Context.New({
			mediator = YoumiyaStrongholdMediator,
			viewComponent = YoumiyaStrongholdLayer
		}))
	end, SFX_PANEL)

	slot5 = "panel/go_btn/tip"

	setActive(slot0_1._tf:Find(slot5), YoumiyaStrongholdLayer.ShouldShowTip())

	for slot5 = 1, 3 do
		setText(slot0_1._tf:Find("bg/" .. tostring(slot5) .. "/name"), i18n("yumia_base_name_" .. slot5))
	end

	setText(slot0_1._tf:Find("panel/go_btn/text"), i18n("yumia_stronghold_1"))
end

return slot0
