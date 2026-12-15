local slot0_0
slot0_0 = class("FifthInvitePage", import(".FourthInvitePage"))

slot0_0.OnFirstFlush = function(slot0)
	slot0_0.super.OnFirstFlush(slot0)
	onButton(slot0, slot0.helpBtn, function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = pg.gametip.five_qingdian.tip
		})
	end, SFX_PANEL)
end

return slot0_0
