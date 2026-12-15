slot0 = class("AnniversaryIslandSpringTaskSubmitWindow", import("view.base.BaseUI"))

slot0.getUIName = function(slot0)
	return "AnniversaryIslandSpringTaskSubmitWindow"
end

slot0.init = function(slot0)
	setText(slot0._tf:Find("Content/Tips"), i18n("sub_item_warning"))
end

slot0.didEnter = function(slot0_1)
	local slot1, slot3, slot4, slot5, slot2_1
	slot3 = slot0_1._tf

	onButton(slot0_1, slot3:Find("BG"), function ()
		slot0_1:onBackPressed()
	end)

	slot3 = slot0_1._tf

	onButton(slot0_1, slot3:Find("Content/Cancel"), function ()
		slot0_1:onBackPressed()
	end, SFX_CANCEL)

	slot3 = slot0_1._tf

	onButton(slot0_1, slot3:Find("Content/Submit"), function ()
		slot0_1:emit(AnniversaryIslandSpringTask2023Mediator.SUBMIT_TASK)
	end, SFX_CONFIRM)

	slot1 = slot0_1.contextData.task
	slot2_1 = {
		{
			type = tonumber(slot1:getConfig("target_id")),
			id = tonumber(slot1:getConfig("target_id_2")),
			count = slot1:getConfig("target_num")
		}
	}
	slot4 = slot0_1._tf
	slot5 = slot0_1._tf
	slot5 = slot5:Find("Content/Icons")

	UIItemList.StaticAlign(slot4:Find("Content/Icons"), slot5:GetChild(0), #slot2_1, function (slot0, slot1, slot2)
		local slot3_2
		if slot0 ~= UIItemList.EventUpdate then
			return
		end

		slot3_2 = slot2_1[slot1 + 1]

		updateDrop(slot2:Find("Mask/IconTpl"), slot3_2)
		onButton(slot0_1, slot2, function ()
			if slot3_2.type == DROP_TYPE_WORKBENCH_DROP then
				slot0_1:emit(WorkBenchItemDetailMediator.SHOW_DETAIL, WorkBenchItem.New({
					configId = slot3_2.id,
					count = slot3_2.count
				}))
			else
				slot0_1:emit(BaseUI.ON_DROP, slot3_2)
			end
		end)
	end)
end

slot0.willExit = function(slot0)
end

return slot0
