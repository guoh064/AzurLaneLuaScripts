local slot0_0
slot0_0 = class("SVOrderPanel", import("view.base.BaseSubView"))

slot0_0.getUIName = function(slot0)
	return "SVOrderPanel"
end

slot0_0.getBGM = function(slot0)
	return "echo-loop"
end

slot0_0.OnLoaded = function(slot0)
end

slot0_0.OnInit = function(slot0_1)
	local slot1, slot2, slot3, slot4, slot5
	slot1 = slot0_1._tf
	slot2 = slot1:Find("adapt/order_list")
	slot0_1.btnRedeploy = slot2:Find("redeploy")
	slot0_1.btnExpansion = slot2:Find("expansion")
	slot0_1.btnMaintenance = slot2:Find("maintenance")
	slot0_1.btnFOV = slot2:Find("fov")
	slot0_1.btnSubmarine = slot2:Find("submarine")
	slot0_1.btnHelp = slot1:Find("adapt/help")

	onButton(slot0_1, slot0_1.btnHelp, function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = i18n("world_instruction_help_1")
		})
	end, SFX_PANEL)

	slot0_1.btnBack = slot1:Find("adapt/back")

	onButton(slot0_1, slot0_1.btnBack, function ()
		slot0_1:Hide()
	end, SFX_CANCEL)

	slot0_1.rtRing = slot1:Find("bg/ring")
	slot0_1.wsCompass = WSCompass.New()
	slot0_1.wsCompass.tf = slot1:Find("bg/ring/compass")
	slot0_1.wsCompass.pool = slot0_1.contextData.wsPool
	slot3 = slot0_1.wsCompass

	slot3:Setup(true)

	slot0_1.rtMsgbox = slot1:Find("Msgbox")
	slot4 = slot0_1.rtMsgbox

	setText(slot4:Find("window/top/bg/infomation/title"), i18n("title_info"))
	setActive(slot0_1.rtMsgbox, false)

	slot5 = slot0_1.rtMsgbox

	onButton(slot0_1, slot5:Find("bg"), function ()
		slot0_1:HideMsgbox()
	end, SFX_CANCEL)

	slot5 = slot0_1.rtMsgbox

	onButton(slot0_1, slot5:Find("window/top/btnBack"), function ()
		slot0_1:HideMsgbox()
	end, SFX_CANCEL)

	slot3 = slot0_1.rtMsgbox
	slot0_1.rtMsgStamina = slot3:Find("window/top/bg/stamina")
	slot4 = slot0_1.rtMsgStamina

	setText(slot4:Find("name"), i18n("world_ap"))

	slot3 = slot0_1.rtMsgbox
	slot0_1.rtMsgBase = slot3:Find("window/msg_panel/base")
	slot3 = slot0_1.rtMsgbox
	slot0_1.rtMsgExtra = slot3:Find("window/msg_panel/extra")
	slot3 = slot0_1.rtMsgbox
	slot0_1.rtMsgBtns = slot3:Find("window/button_container")
	slot4 = slot0_1.rtMsgBtns

	setText(slot4:Find("btn_setting/pic"), i18n("msgbox_text_save"))

	slot4 = slot0_1.rtMsgBtns

	setText(slot4:Find("btn_confirm/pic"), i18n("text_confirm"))

	slot4 = slot0_1.rtMsgBtns

	setText(slot4:Find("btn_cancel/pic"), i18n("text_cancel"))

	slot5 = slot0_1.rtMsgBtns

	onButton(slot0_1, slot5:Find("btn_cancel"), function ()
		slot0_1:HideMsgbox()
	end, SFX_CANCEL)
end

slot0_0.OnDestroy = function(slot0)
	slot0:ClearBtnTimers()
	slot0.wsCompass:Dispose()
end

slot0_0.Show = function(slot0)
	pg.UIMgr.GetInstance():BlurPanel(slot0._tf)
	slot0_0.super.Show(slot0)
end

slot0_0.Hide = function(slot0)
	if isActive(slot0.rtMsgbox) then
		slot0:HideMsgbox()
	end

	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf, slot0._parentTf)
	slot0:ClearComppass()
	slot0:ClearBtnTimers()
	slot0_0.super.Hide(slot0)
end

slot0_0.Setup = function(slot0, slot1, slot2, slot3)
	slot0:Update(slot1, slot2)
	slot0.wsCompass:SetAnchorEulerAngles(slot3)
end

slot0_0.Update = function(slot0, slot1, slot2)
	if slot0.entrance ~= slot1 or slot0.map ~= slot2 or slot0.gid ~= slot2.gid then
		slot0.entrance = slot1
		slot0.map = slot2
		slot0.gid = slot2.gid
	end

	slot0:UpdateCompassMarks()
	slot0:UpdateOrderBtn()
end

slot0_0.SetButton = function(slot0_1, slot1, slot2_1)
	local slot3, slot5, slot4_1
	slot3 = slot1:Find("type_lock")
	slot4_1 = slot1:Find("type_unable")
	slot5 = slot1:Find("type_enable")

	setActive(slot3, not nowWorld():IsSystemOpen(slot2_1.system))
	setActive(slot4_1, not isActive(slot3) and (slot2_1.isLock or slot2_1.timeStamp and pg.TimeMgr.GetInstance():GetServerTime() < slot2_1.timeStamp))
	setActive(slot5, not isActive(slot3) and not isActive(slot4_1))

	if isActive(slot3) then
		onButton(slot0_1, slot3, function ()
			pg.TipsMgr.GetInstance():ShowTips(i18n("world_instruction_all_1"))
		end, SFX_CONFIRM)
	end

	if isActive(slot4_1) then
		setActive(slot4_1:Find("cost"), slot2_1.isLock)
		setActive(slot4_1:Find("time"), not slot2_1.isLock)

		if slot2_1.isLock then
			setText(slot4_1:Find("cost/Text"), slot2_1.cost)
			onButton(slot0_1, slot4_1, slot2_1.lockFunc, SFX_CONFIRM)
		else
			slot0_1.timers[slot4_1] = Timer.New(function ()
				local slot0
				slot0 = slot2_1.timeStamp - pg.TimeMgr.GetInstance():GetServerTime()

				if slot0 < 0 then
					slot0_1:UpdateOrderBtn()
				else
					setText(slot4_1:Find("time/Text"), string.format("%d:%02d:%02d", math.floor(slot0 / 3600), math.floor(slot0 % 3600 / 60), slot0 % 60))
				end
			end, 1, -1)

			slot0_1.timers[slot4_1].func()
			slot0_1.timers[slot4_1]:Start()
			onButton(slot0_1, slot4_1, slot2_1.timeFunc, SFX_CONFIRM)
		end
	end

	if isActive(slot5) then
		setText(slot5:Find("cost/Text"), slot2_1.cost)
		onButton(slot0_1, slot5, slot2_1.enableFunc, SFX_CONFIRM)
	end
end

slot0_0.UpdateOrderBtn = function(slot0_1)
	local slot3, slot4, slot5, slot6, slot1_1, slot2_1, slot7_1, slot9_1
	slot0_1:ClearBtnTimers()

	slot0_1.timers = {}
	slot1_1 = nowWorld()
	slot2_1 = slot0_1.map:GetConfig("instruction_available")
	slot3 = checkExist(slot0_1.map, {
		"GetPort"
	})
	slot4 = slot1_1:GetRealm()
	slot5 = slot1_1:IsSystemOpen(WorldConst.SystemOrderRedeploy)

	if slot5 then
		if slot4 == checkExist(slot3, {
			"GetRealm"
		}) then
			slot5 = checkExist(slot3, {
				"IsOpen",
				{
					slot4,
					slot1_1:GetProgress()
				}
			})

			if slot5 then
				slot5 = slot1_1:BuildFormationIds()
			end
		else
			slot5 = false
		end
	end

	slot6 = {
		system = WorldConst.SystemOrderRedeploy,
		isLock = not slot5,
		lockFunc = function ()
			pg.TipsMgr.GetInstance():ShowTips(i18n("world_instruction_redeploy_1"))
		end,
		cost = slot1_1:CalcOrderCost(WorldConst.OpReqRedeploy),
		enableFunc = function (slot0, slot1)
			slot0_1:Hide()
			slot0_1:emit(WorldScene.SceneOp, "OpRedeploy")
		end
	}

	slot0_1:SetButton(slot0_1.btnRedeploy, slot6)
	slot0_1:SetButton(slot0_1.btnExpansion, slot6)
	setActive(slot0_1.btnRedeploy, slot5 ~= WorldConst.FleetExpansion)
	setActive(slot0_1.btnExpansion, slot5 == WorldConst.FleetExpansion)
	slot0_1:SetButton(slot0_1.btnSubmarine, {
		system = WorldConst.SystemOrderSubmarine,
		isLock = slot2_1[1] == 0 or not slot1_1:CanCallSubmarineSupport() or slot1_1:IsSubmarineSupporting() and slot1_1:GetSubAidFlag(),
		lockFunc = function ()
			if slot2_1[1] == 0 then
				pg.TipsMgr.GetInstance():ShowTips(i18n("world_instruction_submarine_1"))
			elseif not slot1_1:CanCallSubmarineSupport() then
				pg.TipsMgr.GetInstance():ShowTips(i18n("world_instruction_submarine_4"))
			else
				pg.TipsMgr.GetInstance():ShowTips(i18n("world_instruction_submarine_3"))
			end
		end,
		cost = slot1_1:CalcOrderCost(WorldConst.OpReqSub),
		enableFunc = function ()
			slot0_1:ShowMsgbox(WorldConst.OpReqSub)
		end
	})
	slot0_1:SetButton(slot0_1.btnFOV, {
		system = WorldConst.SystemOrderFOV,
		isLock = slot2_1[2] == 0 or slot0_1.map.visionFlag,
		lockFunc = function ()
			if slot2_1[2] == 0 then
				pg.TipsMgr.GetInstance():ShowTips(i18n("world_instruction_submarine_1"))
			else
				pg.TipsMgr.GetInstance():ShowTips(i18n("world_instruction_detect_2"))
			end
		end,
		cost = slot1_1:CalcOrderCost(WorldConst.OpReqVision),
		enableFunc = function ()
			slot0_1:ShowMsgbox(WorldConst.OpReqVision)
		end
	})

	slot7_1 = pg.TimeMgr.GetInstance()
	slot9_1 = slot1_1:GetReqCDTime(WorldConst.OpReqMaintenance) + pg.gameset.world_instruction_maintenance.description[2]

	slot0_1:SetButton(slot0_1.btnMaintenance, {
		system = WorldConst.SystemOrderMaintenance,
		isLock = slot2_1[3] == 0,
		lockFunc = function ()
			pg.TipsMgr.GetInstance():ShowTips(i18n("world_instruction_submarine_1"))
		end,
		timeStamp = slot9_1,
		timeFunc = function (slot0)
			pg.TipsMgr.GetInstance():ShowTips(i18n("world_instruction_supply_2", slot7_1:DescCDTime(slot9_1 - pg.TimeMgr.GetInstance():GetServerTime())))
		end,
		cost = slot1_1:CalcOrderCost(WorldConst.OpReqMaintenance),
		enableFunc = function ()
			slot0_1:ShowMsgbox(WorldConst.OpReqMaintenance)
		end
	})
end

slot0_0.ClearBtnTimers = function(slot0)
	if slot0.timers then
		for slot4, slot5 in pairs(slot0.timers) do
			slot5:Stop()
		end
	end

	slot0.timers = nil
end

slot0_0.UpdateCompassMarks = function(slot0)
	slot0.wsCompass:ClearMarks()
	slot0.wsCompass:Update(slot0.entrance, slot0.map)
end

slot0_0.ClearComppass = function(slot0)
	slot0.wsCompass.map = nil

	slot0.wsCompass:RemoveCellsListener()
end

slot0_0.ShowMsgbox = function(slot0_1, slot1)
	local slot3, slot5, slot6, slot8, slot2_1, slot4_1, slot7_1
	slot2_1 = nowWorld()
	slot3 = slot2_1.staminaMgr:GetTotalStamina()

	setText(slot0_1.rtMsgStamina:Find("Text"), slot3)

	slot4_1 = slot2_1:CalcOrderCost(slot1)
	slot5 = ""
	slot6 = ""
	slot7_1 = nil

	if slot1 == WorldConst.OpReqMaintenance then
		slot5 = i18n("world_instruction_morale_1", setColorStr(slot4_1, COLOR_GREEN), setColorStr(slot3, slot4_1 <= slot3 and COLOR_GREEN or COLOR_RED))
		slot6 = i18n("world_instruction_morale_4")

		slot7_1 = function()
			slot0_1:emit(WorldScene.SceneOp, "OpReqMaintenance", slot0_1.map:GetFleet().id)
		end
	elseif slot1 == WorldConst.OpReqSub then
		slot5 = i18n(slot2_1:IsSubmarineSupporting() and "world_instruction_submarine_7" or "world_instruction_submarine_2", setColorStr(slot4_1, COLOR_GREEN), setColorStr(slot3, slot4_1 <= slot3 and COLOR_GREEN or COLOR_RED))
		slot6 = i18n("world_instruction_submarine_8")

		slot7_1 = function()
			slot0_1:emit(WorldScene.SceneOp, "OpReqSub")
		end
	elseif slot1 == WorldConst.OpReqVision then
		slot5 = i18n("world_instruction_detect_1", setColorStr(slot4_1, COLOR_GREEN), setColorStr(slot3, slot4_1 <= slot3 and COLOR_GREEN or COLOR_RED))
		slot6 = i18n("world_instruction_submarine_8")

		slot7_1 = function()
			slot0_1:emit(WorldScene.SceneOp, "OpReqVision")
		end
	else
		assert(false, "req error")
	end

	setText(slot0_1.rtMsgBase:Find("content"), slot5)
	setText(slot0_1.rtMsgBase:Find("other"), slot6)
	onButton(slot0_1, slot0_1.rtMsgBtns:Find("btn_confirm"), function ()
		slot0_1:Hide()

		if slot2_1.staminaMgr:GetTotalStamina() < slot4_1 then
			slot2_1.staminaMgr:Show()
		else
			slot7_1()
		end
	end, SFX_CONFIRM)
	setActive(slot0_1.rtMsgExtra, slot1 == WorldConst.OpReqSub)

	if slot1 == WorldConst.OpReqSub then
		local slot9_1, slot10_1, slot11_1, slot12_1
		setText(slot0_1.rtMsgExtra:Find("content/text_1"), i18n("world_instruction_submarine_9"))

		slot8 = slot0_1.rtMsgExtra:Find("content/toggle_area/toggle")
		slot9_1 = PlayerPrefs.GetInt("world_sub_auto_call", 0) == 1

		triggerToggle(slot8, slot9_1)
		onToggle(slot0_1, slot8, function (slot0)
			slot9_1 = slot0

			slot0_1:DisplayAutoSetting(true)
		end, SFX_PANEL)

		slot10_1 = pg.gameset.world_instruction_submarine.description[1]
		slot11_1 = math.clamp(PlayerPrefs.GetInt("world_sub_call_line", 0), 0, slot10_1)
		slot12_1 = slot0_1.rtMsgExtra:Find("content/counter")

		setText(slot12_1:Find("number/Text"), slot11_1)
		pressPersistTrigger(slot12_1:Find("minus"), 0.5, function (slot0)
			if slot11_1 == 0 then
				slot0()

				return
			end

			slot11_1 = math.clamp(slot11_1 - 1, 0, slot10_1)

			setText(slot12_1:Find("number/Text"), slot11_1)
			slot0_1:DisplayAutoSetting(true)
		end, nil, true, true, 0.1, SFX_PANEL)
		pressPersistTrigger(slot12_1:Find("plus"), 0.5, function (slot0)
			if slot11_1 == slot10_1 then
				slot0()

				return
			end

			slot11_1 = math.clamp(slot11_1 + 1, 0, slot10_1)

			setText(slot12_1:Find("number/Text"), slot11_1)
			slot0_1:DisplayAutoSetting(true)
		end, nil, true, true, 0.1, SFX_PANEL)
		onButton(slot0_1, slot0_1.rtMsgBtns:Find("btn_setting"), function ()
			isSetting = false

			PlayerPrefs.SetInt("world_sub_auto_call", slot9_1 and 1 or 0)
			PlayerPrefs.SetInt("world_sub_call_line", slot11_1)
			slot0_1:DisplayAutoSetting(false)
			pg.TipsMgr.GetInstance():ShowTips(i18n("world_instruction_submarine_11"))
		end, SFX_PANEL)
	end

	slot0_1:DisplayAutoSetting(false)
	setActive(slot0_1.rtMsgbox, true)
	pg.UIMgr.GetInstance():BlurPanel(slot0_1.rtMsgbox)
end

slot0_0.HideMsgbox = function(slot0)
	setActive(slot0.rtMsgbox, false)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0.rtMsgbox, slot0._tf)
end

slot0_0.DisplayAutoSetting = function(slot0, slot1)
	setActive(slot0.rtMsgBtns:Find("btn_confirm"), not slot1)
	setActive(slot0.rtMsgBtns:Find("btn_setting"), slot1)
end

return slot0_0
