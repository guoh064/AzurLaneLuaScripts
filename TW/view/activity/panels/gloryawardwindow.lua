local slot0, slot1_0
slot0 = class("GloryAwardWindow", import(".PtAwardWindow"))

slot1_0 = function(slot0_1)
	local slot1_1, slot2_1
	slot1_1 = slot0_1.taskList
	slot2_1 = getProxy(TaskProxy)

	slot0_1.UIlist:make(function (slot0, slot1, slot2)
		local slot3, slot4, slot5
		if slot0 == UIItemList.EventUpdate then
			local slot6_2
			slot3 = slot1_1[slot1 + 1]
			slot4 = slot2_1:getTaskVO(slot3)

			setText(slot2:Find("title/Text"), "PHASE " .. slot1 + 1)
			setText(slot2:Find("target/title"), slot4:getConfig("desc"))
			setText(slot2:Find("target/Text"), "")

			slot5 = slot4:getConfig("award_display")[1]

			warning(slot3)

			slot6_2 = {
				type = slot5[1],
				id = slot5[2],
				count = slot5[3]
			}

			updateDrop(slot2:Find("award"), slot6_2)
			onButton(slot0_1.binder, slot2:Find("award"), function ()
				slot0_1.binder:emit(BaseUI.ON_DROP, slot6_2)
			end, SFX_PANEL)
			setActive(slot2:Find("award/mask"), slot4:isReceive())
		end
	end)
	slot0_1.UIlist:align(#slot1_1)
end

slot0.Show = function(slot0, slot1)
	slot0.taskList = slot1.taskList
	slot0.taskVO = slot1.taskVO

	slot1_0(slot0)

	slot0.totalTxt.text = slot0.taskVO:getProgress()
	slot0.totalTitleTxt.text = i18n("pt_total_count", i18n("pass_times"))

	setActive(slot0._tf, true)
end

return slot0
