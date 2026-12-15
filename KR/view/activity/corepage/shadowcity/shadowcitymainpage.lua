local slot0_0
slot0_0 = class("ShadowCityMainPage", import("view.activity.CorePage.Helena.HelenaMainPage"))

slot0_0.OnInit = function(slot0)
	slot0_0.super.OnInit(slot0)

	slot0.rpManual = slot0.Manual:Find("tip")
end

slot0_0.OnFirstFlush = function(slot0_1)
	slot0_0.super.OnFirstFlush(slot0_1)
	onButton(slot0_1, slot0_1.Manual, function ()
		slot0_1:emit(ActivityMediator.ON_ADD_SUBLAYER, Context.New({
			mediator = MedalAlbumTemplateMediator,
			viewComponent = ShadowCityMedalAlbumView
		}))
	end)
end

slot0_0.OnUpdateFlush = function(slot0)
	slot0_0.super.OnUpdateFlush(slot0)
	slot0:updateTip()
end

slot0_0.updateTip = function(slot0)
	setActive(slot0.rpManual, getProxy(ActivityProxy):getActivityById(slot0.activity:getConfig("config_client").medalGroupId):readyToAchieve())
end

return slot0_0
