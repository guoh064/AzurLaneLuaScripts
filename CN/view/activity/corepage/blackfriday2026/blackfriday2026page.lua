local slot0_0
slot0_0 = class("BlackFriday2026Page", import("view.activity.CorePage.PSS.PSSHei5Page"))

slot0_0.OnFirstFlush = function(slot0_1)
	slot0_0.super.OnFirstFlush(slot0_1)
	onButton(slot0_1, slot0_1.btn, function ()
		slot0_1:emit(ActivityMediator.OPEN_LAYER, Context.New({
			mediator = BlackFriday2026Mediator,
			viewComponent = BlackFriday2026Scene
		}))
	end, SOUND_BACK)
end

return slot0_0
