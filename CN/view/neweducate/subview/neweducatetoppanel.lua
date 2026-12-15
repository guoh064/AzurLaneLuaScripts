local slot0_0
slot0_0 = class("NewEducateTopPanel", import("view.base.BaseSubView"))

slot0_0.getUIName = function(slot0)
	return "NewEducateTopPanel"
end

slot0_0.OnLoaded = function(slot0)
	slot0.animCom = slot0._tf:GetComponent(typeof(Animation))
	slot0.progressPart = NewEducateTopProgress.New(slot0._tf:Find("progress"), slot0)
	slot0.resPart = NewEducateTopRes.New(slot0._tf:Find("res"), slot0)

	slot0.resPart:SetBgEnable(not slot0.contextData.hideBlurBg)

	slot0.toolbarTF = slot0._tf:Find("toolbar")

	setActive(slot0.toolbarTF:Find("btns/home"), not slot0.contextData.hideHome)
	setActive(slot0.toolbarTF:Find("btns/help/line"), not slot0.contextData.hideHome)

	slot1 = pg.gameset.child2_rank_switch.key_value == 1 and slot0.contextData.char:GetPermanentData():IsTarotType()

	setActive(slot0.toolbarTF:Find("btns/rank"), slot1)
	setAnchoredPosition(slot0.resPart._tf, {
		x = slot1 and -697 or -565
	})
end

slot0_0.OnInit = function(slot0_1)
	onButton(slot0_1, slot0_1.toolbarTF:Find("btns/rank"), function ()
		slot0_1:emit(NewEducateBaseUI.GO_SUBLAYER, Context.New({
			mediator = NewEducateRankMediator,
			viewComponent = NewEducateRankLayer
		}))
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.toolbarTF:Find("btns/collect"), function ()
		slot0_1:emit(NewEducateBaseUI.GO_SUBLAYER, Context.New({
			mediator = NewEducateCollectEntranceMediator,
			viewComponent = NewEducateCollectEntranceLayer,
			data = {
				id = slot0_1.contextData.char.id
			}
		}))
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.toolbarTF:Find("btns/refresh"), function ()
		slot0_1:emit(NewEducateBaseUI.ON_BOX, {
			content = i18n("child_refresh_sure_tip"),
			onYes = function ()
				pg.m02:sendNotification(GAME.NEW_EDUCATE_REFRESH, {
					id = slot0_1.contextData.char.id,
					difficulty = slot0_1.contextData.char.difficulty
				})
			end
		})
	end, SFX_PANEL)

	slot0_0.helps = {
		"child2_main_help",
		"child2_explorer_main_help"
	}

	onButton(slot0_1, slot0_1.toolbarTF:Find("btns/help"), function ()
		local slot1
		slot1 = pg.MsgboxMgr.GetInstance()

		slot1:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = i18n(slot0_0.helps[slot0_1.contextData.char.id])
		})
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.toolbarTF:Find("btns/home"), function ()
		NewEducateHelper.TrackExitTime()
		slot0_1:emit(NewEducateBaseUI.ON_HOME)
	end, SFX_PANEL)
	slot0_1:OverlayPanel(slot0_1._tf, {
		pbList = {
			slot0_1.resPart._tf
		}
	})
	slot0_1:Flush()
end

slot0_0.Flush = function(slot0)
	slot0.progressPart:Update(slot0.contextData.char)
	slot0.resPart:Update(slot0.contextData.char)
end

slot0_0.FlushRes = function(slot0)
	slot0.resPart:Update(slot0.contextData.char)
end

slot0_0.FlushProgress = function(slot0, slot1)
	slot0.progressPart:Update(slot0.contextData.char, slot1)
end

slot0_0.PlayShow = function(slot0)
	slot0.animCom:Play("anim_educate_topui_show")
end

slot0_0.PlayHide = function(slot0)
	slot0.animCom:Play("anim_educate_topui_hide")
end

slot0_0.OnDestroy = function(slot0)
	slot0.progressPart:Dispose()
	slot0.resPart:Dispose()
	slot0:UnOverlayPanel(slot0._tf)
end

return slot0_0
