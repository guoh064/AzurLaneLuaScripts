local slot0_0
slot0_0 = class("MainCommissionBtn4Mellow", import(".MainCommissionBtn"))

slot0_0.Ctor = function(slot0, slot1, slot2, slot3)
	slot0_0.super.Ctor(slot0, slot1, slot2, 0)

	slot0.animationPlayer = slot1:GetComponent(typeof(Animation))
end

slot0_0.OnClick = function(slot0)
	slot0.animationPlayer:Play("anim_newmain_extend_show")
	slot0:emit(NewMainMediator.OPEN_COMMISION)
end

slot0_0.ResetCommissionBtn = function(slot0)
	slot0.animationPlayer:Play("anim_newmain_extend_hide")
end

slot0_0.Flush = function(slot0, slot1)
	slot3 = getProxy(ContextProxy):getCurrentContext():getContextByMediator(CommissionInfoMediator)

	if not slot1 and not slot3 then
		slot0:ResetCommissionBtn()
	end
end

return slot0_0
