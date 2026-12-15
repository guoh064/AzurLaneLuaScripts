slot0 = class("NewNavalTacticsEmptyCard", import(".NewNavalTacticsBaseCard"))

slot0.OnInit = function(slot0_1)
	onButton(slot0_1, slot0_1._tf, function ()
		slot0_1:emit(NewNavalTacticsLayer.ON_ADD_STUDENT, slot0_1.index)
	end, SFX_PANEL)
end

return slot0
