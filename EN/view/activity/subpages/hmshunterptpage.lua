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

slot0_0.flush_task_list_pt = function(slot0_1)
	local slot1, slot3, slot4, slot7, slot8, slot10, slot5_1
	slot1 = slot0_1.activity
	slot3, slot4, slot5_1 = slot0_1:getDoingTask(slot1)
	slot7 = getProxy(ActivityProxy):getActivityById(slot1:getConfig("config_client").rank_act_id).data1

	setText(slot0_1.phaseTxt, slot3 .. "/" .. #_.flatten(slot1:getConfig("config_data")))

	if slot5_1 then
		local slot11_1
		slot8 = slot5_1:getConfig("target_num")

		setText(slot0_1.progressTxt, slot7 .. "/" .. setColorStr(slot8, "#FFE7B3"))
		setSlider(slot0_1.progress, 0, slot8, math.min(slot7, slot8))

		slot10 = slot5_1:getConfig("award_display")[1]
		slot11_1 = {
			type = slot10[1],
			id = slot10[2],
			count = slot10[3]
		}

		updateDrop(slot0_1.award, slot11_1)
		onButton(slot0_1, slot0_1.award, function ()
			slot0_1:emit(BaseUI.ON_DROP, slot11_1)
		end, SFX_PANEL)

		slot0_1.btn:GetComponent(typeof(Image)).enabled = not slot5_1:isFinish()

		setActive(slot0_1.btn:Find("get"), slot5_1:isFinish() and not slot5_1:isReceive())
		setActive(slot0_1.btn:Find("achieved"), slot5_1:isReceive())
		onButton(slot0_1, slot0_1.btn, function ()
			if not slot5_1:isFinish() then
				slot0_1:emit(ActivityMediator.ON_TASK_GO, slot5_1)
			end
		end, SFX_PANEL)
		onButton(slot0_1, slot0_1.btn:Find("get"), function ()
			if slot5_1:isFinish() and not slot5_1:isReceive() then
				slot0_1:emit(ActivityMediator.ON_TASK_SUBMIT, slot5_1)
			end
		end)
		setButtonEnabled(slot0_1.btn, not slot5_1:isReceive())
	end
end

return slot0_0
