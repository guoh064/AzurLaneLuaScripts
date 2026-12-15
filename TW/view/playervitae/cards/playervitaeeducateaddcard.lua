slot0 = class("PlayerVitaeEducateAddCard", import(".PlayerVitaeEducateBaseCard"))

slot0.Flush = function(slot0_1)
	onButton(slot0_1, slot0_1._tf, function ()
		slot0_1:emit(PlayerVitaeMediator.ON_SEL_EDUCATE_CHAR)
	end, SFX_PANEL)
end

slot0.Clear = function(slot0)
	removeOnButton(slot0._tf)
end

return slot0
