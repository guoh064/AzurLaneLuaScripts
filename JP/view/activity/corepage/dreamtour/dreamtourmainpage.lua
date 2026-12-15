local slot0_0
slot0_0 = class("DreamTourMainPage", import("view.activity.CorePage.Helena.HelenaMainPage"))

slot0_0.OnFirstFlush = function(slot0_1)
	slot0_0.super.OnFirstFlush(slot0_1)
	onButton(slot0_1, slot0_1.Manual, function ()
		slot0_1:emit(ActivityMediator.ON_ADD_SUBLAYER, Context.New({
			mediator = MedalAlbumTemplateMediator,
			viewComponent = DreamTourMedalAlbumView
		}))
	end)
end

return slot0_0
