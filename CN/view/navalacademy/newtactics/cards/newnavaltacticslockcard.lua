slot0 = class("NewNavalTacticsLockCard", import(".NewNavalTacticsBaseCard"))

slot0.UnlockCnt2ShopId = function(slot0, slot1)
	return ({
		21,
		22
	})[slot1 - 1]
end

slot0.OnInit = function(slot0_1)
	onButton(slot0_1, slot0_1._tf, function ()
		slot0_1:emit(NewNavalTacticsLayer.ON_UNLOCK, slot0_1:UnlockCnt2ShopId(getProxy(NavalAcademyProxy):getSkillClassNum()))
	end, SFX_PANEL)
end

return slot0
