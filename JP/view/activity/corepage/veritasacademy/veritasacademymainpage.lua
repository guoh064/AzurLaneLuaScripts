local slot0_0
slot0_0 = class("VeritasAcademyMainPage", import("view.activity.CorePage.Helena.HelenaMainPage"))

slot0_0.OnInit = function(slot0)
	slot0.super.OnInit(slot0)

	slot0.rpManual = slot0.Manual:Find("tip")
end

slot0_0.OnFirstFlush = function(slot0_1)
	slot0_0.super.OnFirstFlush(slot0_1)
	removeOnButton(slot0_1.Manual)
	onButton(slot0_1, slot0_1.Manual, function ()
		slot0_1:emit(ActivityMediator.ON_ADD_SUBLAYER, Context.New({
			mediator = MedalAlbumTemplateMediator,
			viewComponent = slot0_1:GetMedalAlbumView()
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

slot0_0.GetMedalAlbumView = function(slot0)
	return VeritasAcademyMedalAlbumView
end

return slot0_0
