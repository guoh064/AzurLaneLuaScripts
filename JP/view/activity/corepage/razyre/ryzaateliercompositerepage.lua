slot0 = class("RyzaAtelierCompositeRePage", import("view.activity.CorePage.CoreActivityPage"))

slot0.OnInit = function(slot0_1)
	local slot3
	slot3 = slot0_1._tf

	onButton(slot0_1, slot3:Find("adapt/helpBtn"), function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = i18n("ryza_composite_help_tip")
		})
	end)

	slot3 = slot0_1._tf

	onButton(slot0_1, slot3:Find("adapt/storeBtn"), function ()
		local slot1
		slot1 = getProxy(ContextProxy):getCurrentContext():getContextByMediator(CoreActivityMainMediator)

		addSubLayer(Context.New({
			mediator = AtelierStoreBaseMediator,
			viewComponent = AtelierStoreBaseScene,
			data = {
				activity = getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_ATELIER_LINK)
			}
		}), slot1)
	end)

	slot3 = slot0_1._tf

	onButton(slot0_1, slot3:Find("adapt/atelierBtn"), function ()
		slot0_1:emit(ActivityMediator.EVENT_GO_SCENE, SCENE.ATELIER_COMPOSITE, {
			activityID = 50043,
			versionIndex = 1
		})
	end)
end

return slot0
