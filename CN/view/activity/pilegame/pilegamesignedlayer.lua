local slot0_0
slot0_0 = class("PileGameSignedLayer", import("...base.BaseUI"))

slot0_0.getUIName = function(slot0)
	return "PileSignedUI"
end

slot0_0.SetData = function(slot0, slot1)
	slot0.data = slot1
	slot0.ultimate = slot1.ultimate
	slot0.usedtime = slot1.usedtime
end

slot0_0.init = function(slot0)
	slot0.icons = {
		slot0._tf:Find("bg/icon/npc1"),
		slot0._tf:Find("bg/icon/npc2"),
		slot0._tf:Find("bg/icon/npc3"),
		slot0._tf:Find("bg/icon/npc4"),
		slot0._tf:Find("bg/icon/npc5"),
		slot0._tf:Find("bg/icon/npc6"),
		slot0._tf:Find("bg/icon/npc7")
	}
	slot0.helpBtn = slot0._tf:Find("bg/btn/pngbtn_help")
	slot0.getBtn = slot0._tf:Find("bg/btn/btn_djlq")
	slot0.gotBtn = slot0._tf:Find("bg/btn/btn_ylq")
	slot0.parent = slot0._tf.parent

	pg.UIMgr.GetInstance():BlurPanel(slot0._tf)
end

slot0_0.didEnter = function(slot0_1)
	onButton(slot0_1, slot0_1._tf, function ()
		slot0_1:emit(slot0_0.ON_CLOSE)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.helpBtn, function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = pg.gametip.help_chunjie_stamp.tip
		})
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.getBtn, function ()
		if slot0_1.usedtime < slot0_1.data:getConfig("reward_need") then
			return
		end

		slot0_1:emit(PileGameSignedMediator.ON_GET_AWARD)
	end, SFX_PANEL)
	slot0_1:UpdateIconDesc()
	slot0_1:UpdateSigned()
end

slot0_0.UpdateIconDesc = function(slot0)
	for slot4_1, slot5 in ipairs(slot0.icons) do
		onButton(slot0, slot5, function ()
			local slot0
			slot0 = pg.MsgboxMgr.GetInstance()

			slot0:ShowMsgBox({
				content = i18n("special_animal" .. slot4_1)
			})
		end, SFX_PANEL)
	end
end

slot0_0.UpdateSigned = function(slot0)
	local slot1, slot2
	slot1 = slot0.data:getConfig("reward_need")
	slot2 = slot0.usedtime
	slot3 = slot0.ultimate == 0

	setActive(slot0.getBtn, slot3)
	setActive(slot0.gotBtn, not slot3)
	setGray(slot0.getBtn, slot3 and slot2 < slot1, true)

	for slot7, slot8 in ipairs(slot0.icons) do
		slot8:GetComponent(typeof(Image)).color = slot7 <= slot2 and Color.New(1, 1, 1, 1) or Color.New(1, 1, 1, 0.1)
	end
end

slot0_0.willExit = function(slot0)
	slot0.icons = nil

	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf, slot0.parent)
end

return slot0_0
