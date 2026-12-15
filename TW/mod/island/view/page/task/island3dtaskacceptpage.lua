local slot0_0
slot0_0 = class("Island3dTaskAcceptPage", import("view.base.BaseSubView"))

slot0_0.getUIName = function(slot0)
	return "Island3dTaskAcceptUI"
end

slot0_0.OnLoaded = function(slot0)
	slot0.chapterText = slot0._tf:Find("frame/chapter")
	slot0.nameText = slot0._tf:Find("frame/name")
	slot0.tipText = slot0._tf:Find("frame/tip/Text")

	setText(slot0.tipText, i18n("island_task_open"))
end

slot0_0.OnInit = function(slot0_1)
	onButton(slot0_1, slot0_1._tf, function ()
		slot0_1:TouchEvent()
	end, SFX_PANEL)
end

slot0_0.TouchEvent = function(slot0_1)
	local slot1, slot2_1
	slot1 = slot0_1._tf:GetComponent(typeof(Animation))
	slot2_1 = slot0_1._tf:GetComponent(typeof(DftAniEvent))

	slot2_1:SetEndEvent(function ()
		slot2_1:SetEndEvent(nil)

		if slot0_1.onExit then
			slot0_1.onExit()

			slot0_1.onExit = nil
		end

		if slot0_1.taskId == IslandGuideChecker.FIRST_TASK_ID then
			IslandGuideChecker.CheckGuide("ISLAND_GUIDE_4")
		end

		slot0_1:Hide()
	end)
	slot1:Play("Anim_Island3dTaskAcceptUI_out")
end

slot0_0.Show = function(slot0, slot1, slot2)
	local slot3
	slot0_0.super.Show(slot0)

	slot0.taskId = slot1
	slot3 = getProxy(IslandProxy):GetIsland():GetTaskAgency():GetTask(slot0.taskId)

	setText(slot0.chapterText, slot3:getConfig("series"))
	setText(slot0.nameText, slot3:getConfig("series_name"))

	slot0.onExit = slot2
end

slot0_0.OnDestroy = function(slot0)
end

return slot0_0
