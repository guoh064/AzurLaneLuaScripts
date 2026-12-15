local slot0_0
slot0_0 = class("ToLoveCollabBackHillScene", import("..TemplateMV.BackHillTemplate"))

slot0_0.getUIName = function(slot0)
	return "ToLoveCollabBackHillUI"
end

slot0_0.init = function(slot0)
	slot0.top = slot0._tf:Find("top")
	slot0._map = slot0._tf:Find("map")
	slot0._upper = slot0._tf:Find("upper")
end

slot0_0.didEnter = function(slot0_1)
	onButton(slot0_1, slot0_1._tf:Find("upper/task"), function ()
		slot0_1:emit(ToLoveCollabBackHillMediator.TASK)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1._tf:Find("upper/jinianzhang"), function ()
		slot0_1:emit(ToLoveCollabBackHillMediator.TROPHY)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1._tf:Find("upper/help"), function ()
		slot0_1:emit(ToLoveCollabBackHillMediator.PUZZLE)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1._tf:Find("top/return_btn"), function ()
		slot0_1:emit(slot0_0.ON_BACK)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1._tf:Find("top/return_main_btn"), function ()
		slot0_1:emit(slot0_0.ON_HOME)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1._tf:Find("top/help_btn"), function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = pg.gametip.tolove_main_help.tip
		})
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1._tf:Find("upper/xiaoyouxi"), function ()
		slot0_1:emit(ToLoveCollabBackHillMediator.MINI_GAME)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1._tf:Find("upper/tebiezuozhan"), function ()
		local slot0, slot1, slot2
		slot0 = getProxy(ChapterProxy)
		slot1, slot2 = slot0:getLastMapForActivity()

		if not slot1 or not slot0:getMapById(slot1):isUnlock() then
			pg.TipsMgr.GetInstance():ShowTips(i18n("common_activity_end"))
		else
			slot0_1:emit(BackHillMediatorTemplate.GO_SCENE, SCENE.LEVEL, {
				chapterId = slot2,
				mapIdx = slot1
			})
		end
	end, SFX_PANEL)
	slot0_1:UpdateView()
end

slot0_0.UpdateView = function(slot0)
	local slot2
	slot1 = getProxy(ActivityProxy)

	setActive(slot0._tf:Find("upper/task/tips"), ToLoveCollabTaskMediator.GetTaskRedTip())

	slot2 = getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_PUZZLA)
	slot3 = false

	for slot7, slot8 in ipairs(slot2.data1_list) do
		if not table.contains(slot2.data2_list, slot8) then
			slot3 = true

			break
		end
	end

	if #slot2:GetPicturePuzzleIds() == #slot2.data2_list and slot2.data1 ~= 1 then
		slot3 = true
	end

	setActive(slot0._tf:Find("upper/jinianzhang/tips"), slot3)
	setActive(slot0._tf:Find("upper/help/tips"), PuzzleConnectMediator.GetRedTip())
	setActive(slot0._tf:Find("upper/xiaoyouxi/tips"), ToLoveGameVo.ShouldShowTip())
end

slot0_0.willExit = function(slot0)
end

slot0_0.IsShowMainTip = function()
	slot0 = getProxy(ActivityProxy)

	return (function ()
		return ToLoveCollabTaskMediator.GetTaskRedTip()
	end)() or (function ()
		local slot0
		slot0 = getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_PUZZLA)
		slot1 = false

		for slot5, slot6 in ipairs(slot0.data1_list) do
			if not table.contains(slot0.data2_list, slot6) then
				slot1 = true

				break
			end
		end

		if #slot0:GetPicturePuzzleIds() == #slot0.data2_list and slot0.data1 ~= 1 then
			slot1 = true
		end

		return slot1
	end)() or (function ()
		return PuzzleConnectMediator.GetRedTip()
	end)() or (function ()
		return ToLoveGameVo.ShouldShowTip()
	end)()
end

return slot0_0
