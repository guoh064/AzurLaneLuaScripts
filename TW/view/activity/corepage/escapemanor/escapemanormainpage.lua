local slot0_0
slot0_0 = class("EscapeManorMainPage", import("view.activity.CorePage.Helena.HelenaMainPage"))

slot0_0.OnFirstFlush = function(slot0_1)
	slot0_0.super.OnFirstFlush(slot0_1)
	onButton(slot0_1, slot0_1.Manual, function ()
		slot0_1:emit(ActivityMediator.ON_ADD_SUBLAYER, Context.New({
			mediator = MedalAlbumTemplateMediator,
			viewComponent = EscapeManorMedalAlbumView
		}))
	end)
end

slot0_0.updateUI = function(slot0_1)
	slot0_0.super.updateUI(slot0_1)
	removeOnButton(slot0_1.fight)
	onButton(slot0_1, slot0_1.fight, function ()
		slot0_1:emit(ActivityMediator.ON_BOSSRUSH_MAP)
	end)
end

return slot0_0
