slot0 = class("EducateTopPanel", import("...base.BaseSubView"))

slot0.getUIName = function(slot0)
	return "EducateTopPanel"
end

slot0.OnInit = function(slot0)
	slot0.helpBtn = slot0._tf:Find("content/btns/help")
	slot0.homeBtn = slot0._tf:Find("content/btns/home")

	setActive(slot0.homeBtn, not (slot0.contextData and slot0.contextData.hideBack))

	slot0.refresh = slot0._tf:Find("content/btns/refresh")

	slot0:addListener()
end

slot0.addListener = function(slot0_1)
	onButton(slot0_1, slot0_1.refresh, function ()
		slot0_1:emit(EducateBaseUI.EDUCATE_ON_MSG_TIP, {
			content = i18n("child_refresh_sure_tip"),
			onYes = function ()
				pg.m02:sendNotification(GAME.EDUCATE_REFRESH)
			end
		})
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.helpBtn, function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = pg.gametip.child_main_help.tip
		})
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.homeBtn, function ()
		slot0_1:emit(EducateBaseUI.ON_HOME)
	end, SFX_PANEL)
end

slot0.OnDestroy = function(slot0)
end

return slot0
