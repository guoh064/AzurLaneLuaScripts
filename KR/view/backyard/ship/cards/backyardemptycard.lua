slot0 = class("BackYardEmptyCard", import(".BackYardBaseCard"))

slot0.OnInit = function(slot0_1)
	onButton(slot0_1, slot0_1._content, function ()
		slot0_1:emit(NewBackYardShipInfoMediator.OPEN_CHUANWU, slot0_1.type)
	end, SFX_PANEL)
end

return slot0
