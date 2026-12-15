local slot0_0
slot0_0 = class("FireworkFactory2022View", import(".FireworkFactoryView"))

slot0_0.getUIName = function(slot0)
	return "FireworkFactory2022UI"
end

slot0_0.didEnter = function(slot0)
	slot0_0.super.didEnter(slot0)
	onButton(slot0, slot0.btn_help, function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = pg.gametip.help_xinnian2022_firework.tip
		})
	end)
end

return slot0_0
