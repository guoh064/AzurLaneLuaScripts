local slot0_0
slot0_0 = class("HMSHunterPTPage", import(".TemplatePage.PtTemplatePage"))

slot0_0.OnInit = function(slot0)
	local slot1
	slot0_0.super.OnInit(slot0)

	slot1 = slot0.bg
	slot0.helpBtn = slot1:Find("help")

	onButton(slot0, slot0.helpBtn, function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = i18n("hunter_npc")
		})
	end, SFX_PANEL)
end

return slot0_0
