local slot0_0
slot0_0 = class("BlackSunMainPage", import("view.activity.CorePage.ShadowCity.ShadowCityMainPage"))

slot0_0.OnFirstFlush = function(slot0_1)
	slot0_0.super.OnFirstFlush(slot0_1)
	onButton(slot0_1, slot0_1.Manual, function ()
		slot0_1:emit(ActivityMediator.ON_ADD_SUBLAYER, Context.New({
			mediator = MedalAlbumTemplateMediator,
			viewComponent = BlackSunMedalAlbumView
		}))
	end)
end

return slot0_0
