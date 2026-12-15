slot0 = class("EducateTargetPanel", import("...base.BaseSubView"))

slot0.getUIName = function(slot0)
	return "EducateTargetPanel"
end

slot0.OnInit = function(slot0_1)
	slot0_1.contentTF = slot0_1._tf:Find("content")

	onButton(slot0_1, slot0_1.contentTF, function ()
		slot0_1:emit(EducateBaseUI.EDUCATE_GO_SUBLAYER, Context.New({
			mediator = EducateTargetMediator,
			viewComponent = EducateTargetLayer
		}))
	end, SFX_PANEL)

	slot0_1.taskTpl = slot0_1.contentTF:Find("tpl")

	setActive(slot0_1.taskTpl, false)

	slot0_1.listBg = slot0_1.contentTF:Find("task_list/bg")
	slot0_1.lineTF = slot0_1.contentTF:Find("task_list/line")
	slot0_1.mainTF = slot0_1.contentTF:Find("task_list/main")

	setText(slot0_1.mainTF:Find("title/Image/Text"), i18n("child_task_system_type3"))

	slot0_1.mainTaskUIList = UIItemList.New(slot0_1.mainTF:Find("list"), slot0_1.taskTpl)

	slot0_1.mainTaskUIList:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			slot0_1:updateTaskItem(slot1, slot2, "main")
		end
	end)

	slot0_1.otherTF = slot0_1.contentTF:Find("task_list/other")

	setText(slot0_1.otherTF:Find("title/Image/Text"), i18n("child_task_system_type2"))

	slot0_1.otherTaskUIList = UIItemList.New(slot0_1.otherTF:Find("list"), slot0_1.taskTpl)

	slot0_1.otherTaskUIList:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			slot0_1:updateTaskItem(slot1, slot2, "other")
		end
	end)
	slot0_1:Flush()
end

slot0.updateTaskItem = function(slot0, slot1, slot2, slot3)
	local slot4, slot6
	slot4 = slot3 == "main" and slot0.mainTaskVOs[slot1 + 1]
	slot4 = slot4 or slot0.otherTaskVOs[slot1 + 1]
	slot5 = string.format("(%s)", slot4:GetProgress() .. "/" .. slot4:GetFinishNum())

	setText(slot2:Find("progress"), slot5)

	slot6 = GetPerceptualSize(slot5)

	if PLATFORM_CODE == PLATFORM_JP then
		slot6 = slot6 + 2
	end

	setText(slot2:Find("desc"), shortenString(slot4:getConfig("name"), 11 - slot6))
end

slot0.Flush = function(slot0)
	local slot1, slot2, slot3
	if not slot0:GetLoaded() then
		return
	end

	slot0.taskProxy = getProxy(EducateProxy):GetTaskProxy()

	setActive(slot0.contentTF:Find("target_btn/tip"), slot0.taskProxy:IsShowOtherTasksTip())

	slot0.mainTaskVOs = slot0.taskProxy:FilterByGroup(slot0.taskProxy:GetMainTasksForShow())

	if not slot0.taskProxy:CanGetTargetAward() then
		slot0.otherTaskVOs = {}
	else
		slot0.otherTaskVOs = slot0.taskProxy:FilterByGroup(slot0.taskProxy:GetTargetTasksForShow(), true)
	end

	setActive(slot0.mainTF, #slot0.mainTaskVOs > 0)
	slot0.mainTaskUIList:align(#slot0.mainTaskVOs)

	slot1 = #slot0.mainTaskVOs
	slot2 = 3 - slot1

	setActive(slot0.otherTF, #slot0.otherTaskVOs > 0)

	slot3 = #slot0.otherTaskVOs
	slot3 = slot2 < slot3 and slot2 or #slot0.otherTaskVOs

	slot0.otherTaskUIList:align(slot3)
	setActive(slot0.listBg, slot1 > 0 or slot3 > 0)
	setActive(slot0.lineTF, slot1 > 0 and slot3 > 0)
end

slot0.SetPosLeft = function(slot0)
	setLocalPosition(slot0.contentTF, Vector2(-650, 0))
end

slot0.SetPosRight = function(slot0)
	setLocalPosition(slot0.contentTF, Vector2(0, 0))
end

slot0.OnDestroy = function(slot0)
end

return slot0
