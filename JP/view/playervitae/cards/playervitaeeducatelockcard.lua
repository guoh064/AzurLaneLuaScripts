local slot0_0
slot0_0 = class("PlayerVitaeEducateLockCard", import(".PlayerVitaeEducateBaseCard"))

slot0_0.Ctor = function(slot0_1, slot1, slot2)
	slot0_0.super.Ctor(slot0_1, slot1, slot2)
	setText(slot1:Find("desc/Text"), i18n("flagship_educate_slot_lock_tip"))
	onButton(slot0_1, slot1:Find("go"), function ()
		if LOCK_NEW_EDUCATE_SYSTEM then
			slot0_1:emit(PlayerVitaeMediator.GO_SCENE, SCENE.EDUCATE)
		else
			slot0_1:emit(PlayerVitaeMediator.GO_SCENE, SCENE.NEW_EDUCATE_SELECT)
		end
	end, SFX_PANEL)
end

return slot0_0
