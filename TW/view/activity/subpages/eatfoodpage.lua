local slot0, slot1_0, slot2_0
slot0 = class("EatFoodPage", import("...base.BaseActivityPage"))
slot1_0 = 35
slot2_0 = 31

slot0.OnInit = function(slot0_1)
	local slot1, slot3, slot2_1
	slot2_1 = slot0_1._tf
	slot2_1 = slot0_1._tf
	slot2_1 = slot0_1._tf
	slot2_1 = slot0_1._tf
	slot2_1 = slot0_1._tf
	slot2_1 = slot0_1._tf
	slot2_1 = slot0_1._tf
	slot0_1.icons = {
		slot2_1:Find("AD/bg/npc1"),
		slot2_1:Find("AD/bg/npc2"),
		slot2_1:Find("AD/bg/npc3"),
		slot2_1:Find("AD/bg/npc4"),
		slot2_1:Find("AD/bg/npc5"),
		slot2_1:Find("AD/bg/npc6"),
		slot2_1:Find("AD/bg/npc7")
	}
	slot2_1 = slot0_1._tf
	slot2_1 = slot0_1._tf
	slot2_1 = slot0_1._tf
	slot2_1 = slot0_1._tf
	slot2_1 = slot0_1._tf
	slot2_1 = slot0_1._tf
	slot2_1 = slot0_1._tf
	slot0_1.locks = {
		slot2_1:Find("AD/bg/lock1"),
		slot2_1:Find("AD/bg/lock2"),
		slot2_1:Find("AD/bg/lock3"),
		slot2_1:Find("AD/bg/lock4"),
		slot2_1:Find("AD/bg/lock5"),
		slot2_1:Find("AD/bg/lock6"),
		slot2_1:Find("AD/bg/lock7")
	}
	slot1 = slot0_1._tf
	slot0_1.helpBtn = slot1:Find("AD/help")
	slot1 = slot0_1._tf
	slot0_1.goBtn = slot1:Find("AD/go")
	slot2_1 = Drop.Create(pg.mini_game_hub[slot1_0].reward_display)
	slot3 = slot0_1._tf

	onButton(slot0_1, slot3:Find("AD/btnFinalAward"), function ()
		slot0_1:emit(BaseUI.ON_DROP, slot2_1)
	end, SFX_PANEL)
end

slot0.SetData = function(slot0)
	local slot2
	slot2 = getProxy(MiniGameProxy):GetHubByHubId(slot1_0)
	slot0.data = slot2
	slot0.ultimate = slot2.ultimate
	slot0.usedtime = slot2.usedtime
	slot0.count = slot2.count
end

slot0.OnFirstFlush = function(slot0)
	slot0:SetData()
	onButton(slot0, slot0.goBtn, function ()
		pg.m02:sendNotification(GAME.GO_MINI_GAME, slot2_0)
	end, SFX_PANEL)
	onButton(slot0, slot0.helpBtn, function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = pg.gametip.eatgame_tips.tip
		})
	end, SFX_PANEL)
	slot0:UpdateSigned()
	slot0:CheckGet()
end

slot0.UpdateSigned = function(slot0)
	local slot2, slot10, slot11
	slot1 = slot0.data:getConfig("reward_need")
	slot2 = slot0.usedtime
	slot3 = slot0.ultimate == 0
	slot4 = slot2 + slot0.count

	for slot8, slot9 in ipairs(slot0.icons) do
		slot10 = slot8 <= slot2
		slot11 = slot8 <= slot4

		setActive(slot0.icons[slot8], false)
		setActive(slot0.locks[slot8], false)

		if slot10 then
			setActive(slot0.icons[slot8], slot10)
		elseif not slot11 then
			setActive(slot0.locks[slot8], not slot11)
		end
	end
end

slot0.CheckGet = function(slot0)
	if slot0.ultimate == 0 then
		if slot0.usedtime < slot0.data:getConfig("reward_need") then
			return
		end

		pg.m02:sendNotification(GAME.SEND_MINI_GAME_OP, {
			hubid = slot1_0,
			cmd = MiniGameOPCommand.CMD_ULTIMATE,
			args1 = {}
		})
	end
end

return slot0
