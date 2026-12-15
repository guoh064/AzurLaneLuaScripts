slot0 = class("SVSalvageResult", import("view.base.BaseSubView"))
slot0.HideView = "SVSalvageResult.HideView"

slot0.getUIName = function(slot0)
	return "SVSalvageResult"
end

slot0.OnLoaded = function(slot0)
end

slot0.OnInit = function(slot0_1)
	local slot1, slot2, slot3
	slot1 = slot0_1._tf
	slot0_1.rtPanel = slot1:Find("window/display_panel")
	slot2 = slot0_1.rtPanel

	setText(slot2:Find("info/Text"), i18n("world_catsearch_help_1"))

	slot2 = slot0_1.rtPanel

	setText(slot2:Find("info/items_btn/Text"), i18n("world_catsearch_help_2"))

	slot3 = slot0_1.rtPanel

	onButton(slot0_1, slot3:Find("info/items_btn"), function ()
		slot0_1:emit(BaseUI.ON_DROP_LIST, {
			item2Row = true,
			itemList = _.map(pg.gameset.world_catsearchdrop_show.description, function (slot0)
				return {
					type = slot0[1],
					id = slot0[2],
					count = slot0[3]
				}
			end),
			content = i18n("world_catsearch_help_6")
		})
	end, SFX_PANEL)

	slot3 = slot0_1._tf

	onButton(slot0_1, slot3:Find("bg"), function ()
		slot0_1:Hide()
	end, SFX_CANCEL)

	slot1 = slot0_1._tf
	slot0_1.btnBack = slot1:Find("window/top/btnBack")

	onButton(slot0_1, slot0_1.btnBack, function ()
		slot0_1:Hide()
	end, SFX_CANCEL)

	slot1 = slot0_1._tf
	slot0_1.btnCanel = slot1:Find("window/button_container/custom_button_2")

	onButton(slot0_1, slot0_1.btnCanel, function ()
		slot0_1:Hide()
	end, SFX_CANCEL)

	slot1 = slot0_1.rtPanel
	slot0_1.btnHelp = slot1:Find("info/help")

	onButton(slot0_1, slot0_1.btnHelp, function ()
		slot0_1:Hide()
		slot0_1:emit(WorldScene.SceneOp, "OpOpenLayer", Context.New({
			mediator = WorldHelpMediator,
			viewComponent = WorldHelpLayer,
			data = {
				titleId = 3,
				pageId = 10
			}
		}))
	end, SFX_PANEL)

	slot1 = slot0_1._tf
	slot0_1.btnConfirm = slot1:Find("window/button_container/custom_button_1")

	onButton(slot0_1, slot0_1.btnConfirm, function ()
		slot0_1:Hide()
		slot0_1:emit(WorldScene.SceneOp, "OpReqCatSalvage", slot0_1.fleetId)
	end, SFX_CONFIRM)
end

slot0.OnDestroy = function(slot0)
end

slot0.Show = function(slot0)
	setActive(slot0._tf, true)
	pg.UIMgr.GetInstance():BlurPanel(slot0._tf)
end

slot0.Hide = function(slot0)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf, slot0._parentTf)
	setActive(slot0._tf, false)
end

slot0.Setup = function(slot0, slot1)
	slot0.fleetId = slot1
end

return slot0
