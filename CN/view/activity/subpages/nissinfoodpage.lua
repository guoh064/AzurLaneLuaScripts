slot0 = class("NissinFoodPage", import("...base.BaseActivityPage"))

slot0.OnInit = function(slot0)
	slot0.bg = slot0._tf:Find("AD")
	slot0.helpBtn = slot0.bg:Find("help_btn")
	slot0.startBtn = slot0.bg:Find("start_btn")
	slot0.cupList = slot0.bg:Find("cup_list")
end

slot0.OnFirstFlush = function(slot0)
	slot1 = slot0.activity
	slot0.hubID = slot1:getConfig("config_id")
	slot1 = slot0.activity
	slot0.drop_list = slot1:getConfig("config_client")

	onButton(slot0, slot0.helpBtn, function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = i18n("chazi_tips")
		})
	end, SFX_PANEL)
	onButton(slot0, slot0.startBtn, function ()
		pg.m02:sendNotification(GAME.GO_MINI_GAME, 29)
	end, SFX_PANEL)
end

slot0.OnUpdateFlush = function(slot0_1)
	local slot1, slot2_1
	slot1 = getProxy(MiniGameProxy)
	slot2_1 = slot1:GetHubByHubId(slot0_1.hubID)

	eachChild(slot0_1.cupList, function (slot0)
		local slot1, slot2, slot3, slot4_2
		slot1 = tonumber(slot0.name)

		setActive(slot0:Find("lock"), slot1 > slot2_1.count + slot2_1.usedtime)
		setActive(slot0:Find("got"), slot1 <= slot2_1.usedtime)

		slot2 = slot0:Find("mask/award")
		slot3 = slot0_1.drop_list[slot1]
		slot4_2 = {
			type = slot3[1],
			id = slot3[2],
			count = slot3[3]
		}

		updateDrop(slot2, slot4_2)
		onButton(slot0_1, slot2, function ()
			slot0_1:emit(BaseUI.ON_DROP, slot4_2)
		end, SFX_PANEL)
	end)

	if slot2_1.ultimate == 0 and slot2_1:getConfig("reward_need") <= slot2_1.usedtime then
		pg.m02:sendNotification(GAME.SEND_MINI_GAME_OP, {
			hubid = slot2_1.id,
			cmd = MiniGameOPCommand.CMD_ULTIMATE,
			args1 = {}
		})
	end
end

return slot0
