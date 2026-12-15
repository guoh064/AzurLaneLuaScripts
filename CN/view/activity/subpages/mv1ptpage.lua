local slot0_0, slot1_0, slot2_0
slot0_0 = class("Mv1PtPage", import(".TemplatePage.SkinTemplatePage"))
slot1_0 = 3
slot2_0 = nil

slot0_0.OnInit = function(slot0)
	slot0_0.super.OnInit(slot0)
end

slot0_0.initMv = function(slot0_1)
	local slot4
	slot0_1.showItemNum = slot1_0
	slot0_1.mvTf = findTF(slot0_1._tf, "AD/mvPage")

	setActive(slot0_1.mvTf, false)

	slot0_1.mvContent = findTF(slot0_1._tf, "AD/mvPage/movie/view/content")
	slot0_1.movieWord = findTF(slot0_1._tf, "AD/mvPage/movie/movieWord")
	slot0_1.descClose = findTF(slot0_1._tf, "AD/mvPage/descClose")

	setText(slot0_1.descClose, i18n("island_act_tips1"))

	slot0_1.mvIndex = 1

	slot0_1:pageUpdate()

	slot0_1.mvBottom = findTF(slot0_1.mvTf, "bottom")
	slot0_1.btnPlay = findTF(slot0_1.mvTf, "movie/btnPlay")
	slot0_1.btnStop = findTF(slot0_1.mvTf, "movie/btnStop")
	slot0_1.btnRepeat = findTF(slot0_1.mvTf, "movie/btnRepeat")

	onButton(slot0_1, slot0_1.btnPlay, function ()
		if slot2_0 and Time.realtimeSinceStartup - slot2_0 < 1 then
			return
		end

		slot2_0 = Time.realtimeSinceStartup

		if slot0_1.mvManaCpkUI and not slot0_1.mvCompleteFlag then
			print("恢复播放")
			slot0_1.mvManaCpkUI:Pause(false)
			slot0_1:onPlayerStart()
		end
	end)
	onButton(slot0_1, slot0_1.btnStop, function ()
		if slot2_0 and Time.realtimeSinceStartup - slot2_0 < 1 then
			return
		end

		slot2_0 = Time.realtimeSinceStartup

		if slot0_1.mvManaCpkUI and not slot0_1.mvCompleteFlag then
			print("暂停播放")
			slot0_1.mvManaCpkUI:Pause(true)
			slot0_1:onPlayerStop()
		end
	end)
	onButton(slot0_1, slot0_1.btnRepeat, function ()
		if slot2_0 and Time.realtimeSinceStartup - slot2_0 < 1 then
			return
		end

		slot2_0 = Time.realtimeSinceStartup

		if slot0_1.mvManaCpkUI and slot0_1.mvCompleteFlag then
			print("重新播放")
			slot0_1:loadMv()
		end
	end)
	onButton(slot0_1, slot0_1.mvBottom, function ()
		if slot2_0 and Time.realtimeSinceStartup - slot2_0 < 1 then
			return
		end

		slot2_0 = Time.realtimeSinceStartup

		if slot0_1.isLoading then
			return
		end

		if slot0_1.playHandle then
			slot0_1.playHandle()

			slot0_1.playHandle = nil
		end

		slot0_1:displayWindow(false)
		slot0_1:clearMovie()
	end)
	onButton(slot0_1, findTF(slot0_1.mvTf, "left"), function ()
		if slot2_0 and Time.realtimeSinceStartup - slot2_0 < 1 then
			return
		end

		slot2_0 = Time.realtimeSinceStartup

		if slot0_1.mvIndex > 1 and not slot0_1.isLoading then
			slot0_1.mvIndex = slot0_1.mvIndex - 1

			slot0_1:pageChange()
		end
	end)
	onButton(slot0_1, findTF(slot0_1.mvTf, "right"), function ()
		if slot2_0 and Time.realtimeSinceStartup - slot2_0 < 1 then
			return
		end

		slot2_0 = Time.realtimeSinceStartup

		if slot0_1.mvIndex < slot0_1.showItemNum and not slot0_1.isLoading then
			slot0_1.mvIndex = slot0_1.mvIndex + 1

			slot0_1:pageChange()
		end
	end)
	onButton(slot0_1, findTF(slot0_1._tf, "AD/chapter"), function ()
		slot0_1:displayWindow(true)
	end, SFX_PANEL)
	onButton(slot0_1, findTF(slot0_1._tf, "AD/left"), function ()
		if slot0_1.mvIndex > 1 and not slot0_1.isLoading then
			slot0_1.mvIndex = slot0_1.mvIndex - 1

			slot0_1:pageUpdate()
		end
	end)

	slot4 = function()
		if slot0_1.mvIndex < slot0_1.showItemNum and not slot0_1.isLoading then
			slot0_1.mvIndex = slot0_1.mvIndex + 1

			slot0_1:pageUpdate()
		end
	end

	onButton(slot0_1, findTF(slot0_1._tf, "AD/right"), slot4)

	for slot4 = 1, slot1_0 do
		local slot5_1
		slot5_1 = slot4

		onButton(slot0_1, findTF(slot0_1.mvTf, "page/" .. slot4), function ()
			if slot2_0 and Time.realtimeSinceStartup - slot2_0 < 1 then
				return
			end

			slot2_0 = Time.realtimeSinceStartup

			if slot0_1.nday < 6 then
				return
			end

			if slot0_1.mvIndex ~= slot5_1 and not slot0_1.isLoading then
				slot0_1.mvIndex = slot5_1

				slot0_1:pageUpdate()
			end
		end)
		setActive(findTF(slot0_1.mvTf, "page/" .. slot4), slot4 <= slot0_1.showItemNum)
	end

	setActive(slot0_1.mvTf, false)
end

slot0_0.UpdateTask = function(slot0_1, slot1, slot2)
	local slot4, slot5, slot7, slot9, slot10, slot11, slot12, slot13, slot14, slot15, slot16, slot19, slot6_1, slot8_1, slot20_1
	slot4 = slot2:Find("itemMask/item")
	slot5 = slot0_1.taskGroup[slot0_1.nday][slot1 + 1]
	slot6_1 = slot0_1.taskProxy:getTaskById(slot5)
	slot6_1 = slot6_1 or slot0_1.taskProxy:getFinishTaskById(slot5)

	assert(slot6_1, "without this task by id: " .. slot5)

	slot7 = slot6_1:getConfig("award_display")[1]
	slot8_1 = {
		type = slot7[1],
		id = slot7[2],
		count = slot7[3]
	}

	updateDrop(slot4, slot8_1)
	onButton(slot0_1, slot4, function ()
		slot0_1:emit(BaseUI.ON_DROP, slot8_1)
	end, SFX_PANEL)

	slot9 = slot6_1:getProgress()
	slot10 = slot6_1:getConfig("target_num")

	setText(slot2:Find("description"), slot6_1:getConfig("desc"))

	slot11, slot12 = slot0_1:GetProgressColor()

	setText(slot2:Find("progressText"), (slot11 and setColorStr(slot9, slot11) or slot9) .. (slot12 and setColorStr("/" .. slot10, slot12) or "/" .. slot10))
	setSlider(slot2:Find("progress"), 0, slot10, slot9)

	slot13 = slot2:Find("go_btn")
	slot14 = slot2:Find("get_btn")
	slot15 = slot2:Find("got_btn")
	slot16 = slot6_1:getTaskStatus()

	setActive(slot13, slot16 == 0)
	setActive(slot14, slot16 == 1)
	setActive(slot15, slot16 == 2)
	onButton(slot0_1, slot13, function ()
		slot0_1:emit(ActivityMediator.ON_TASK_GO, slot6_1)
	end, SFX_PANEL)
	onButton(slot0_1, slot14, function ()
		slot0_1:emit(ActivityMediator.ON_TASK_SUBMIT, slot6_1)
	end, SFX_PANEL)

	slot19 = slot0_1.taskGroup[slot0_1.nday][slot1 + 1]
	slot20_1 = slot0_1.taskProxy:getTaskById(slot19)
	slot20_1 = slot20_1 or slot0_1.taskProxy:getFinishTaskById(slot19)

	onButton(slot0_1, slot2:Find("get_btn"), function ()
		local slot0
		if slot0_1.nday <= slot1_0 then
			slot0_1.mvIndex = slot0_1.nday

			slot0_1:emit(ActivityMediator.ON_TASK_SUBMIT, slot20_1)
		else
			slot0 = slot0_1.activity:getConfig("config_client").story

			if checkExist(slot0, {
				slot0_1.nday
			}, {
				1
			}) then
				pg.NewStoryMgr.GetInstance():Play(slot0[slot0_1.nday][1], function ()
					slot0_1:emit(ActivityMediator.ON_TASK_SUBMIT, slot20_1)
				end)
			else
				slot0_1:emit(ActivityMediator.ON_TASK_SUBMIT, slot20_1)
			end
		end
	end, SFX_PANEL)
	onButton(slot0_1, slot2:Find("got_btn"), function ()
		slot0_1:displayWindow(true)
	end, SFX_PANEL)
end

slot0_0.pageChange = function(slot0)
	slot0:pageUpdate()
	slot0:loadMv()
end

slot0_0.pageUpdate = function(slot0)
	for slot4 = 1, slot1_0 do
		setActive(findTF(slot0.mvTf, "page/" .. slot4 .. "/selected"), slot0.mvIndex == slot4)
	end

	for slot4 = 1, slot1_0 do
		setActive(findTF(slot0._tf, "AD/page/" .. slot4 .. "/selected"), slot0.mvIndex == slot4)
	end

	for slot4 = 1, slot1_0 do
		setActive(findTF(slot0._tf, "AD/chapter/" .. slot4), slot0.mvIndex == slot4)
	end

	setActive(findTF(slot0._tf, "AD/right"), slot0.mvIndex ~= slot0.showItemNum)
	setActive(findTF(slot0._tf, "AD/left"), slot0.mvIndex ~= 1)
end

slot0_0.OnFirstFlush = function(slot0)
	slot0_0.super.OnFirstFlush(slot0)

	slot0.mvIndex = slot1_0 < slot0.activity.data3 and 1 or slot0.activity.data3

	slot0:initMv()
end

slot0_0.OnUpdateFlush = function(slot0)
	slot0.nday = slot0.activity.data3

	if slot0.dayTF then
		setText(slot0.dayTF, tostring(slot0.nday))
	end

	slot0.uilist:align(#slot0.taskGroup[slot0.nday])
end

slot0_0.updateMvUI = function(slot0)
	slot0.showItemNum = slot1_0

	if slot0.playHandle then
		setActive(findTF(slot0.mvTf, "left"), false)
		setActive(findTF(slot0.mvTf, "right"), false)
	else
		setActive(findTF(slot0.mvTf, "left"), slot0.showItemNum > 1)
		setActive(findTF(slot0.mvTf, "right"), slot0.showItemNum > 1)
	end

	for slot4 = 1, slot1_0 do
		setActive(findTF(slot0.mvTf, "page/" .. slot4 .. "/selected"), slot0.mvIndex == slot4)
		setActive(findTF(slot0.mvTf, "page/" .. slot4), slot4 <= slot0.showItemNum)
	end
end

slot0_0.displayWindow = function(slot0, slot1)
	if not slot1 and not slot0.blurFlag then
		return
	end

	if slot0.isLoading then
		return
	end

	if slot0.blurFlag == slot1 then
		return
	end

	if slot1 then
		setActive(slot0.mvTf, true)

		slot2 = Screen.width
		slot3 = Screen.height

		setSizeDelta(findTF(slot0.mvTf, "bottom"), Vector2(Screen.width, Screen.height))
		pg.UIMgr.GetInstance():BlurPanel(slot0.mvTf, {
			staticBlur = true
		})
		slot0:updateMvUI()
		slot0:loadMv()
	else
		pg.UIMgr.GetInstance():UnOverlayPanel(slot0.mvTf)
		setActive(slot0.mvTf, false)
	end

	slot0.blurFlag = slot1
end

slot0_0.OnDestroy = function(slot0)
	slot0_0.super.OnDestroy(slot0)

	slot0.isLoading = false

	slot0:displayWindow(false)
	slot0:clearMovie()
end

slot0_0.clearMovie = function(slot0)
	if slot0.mvGo then
		slot0.mvManaCpkUI:SetPlayEndHandler(nil)
		slot0.mvManaCpkUI:StopCpk()
		destroy(slot0.mvGo)

		slot0.mvManaCpkUI = nil
		slot0.mvGo = nil
		slot0.mvName = nil
	end
end

slot0_0.GetProgressColor = function(slot0)
	return "#FF6868", "#604D49"
end

slot0_0.loadMv = function(slot0_1)
	local slot2, slot1_1
	slot0_1:clearMovie()

	if slot0_1.isLoading then
		return
	end

	slot1_1 = "psplive_" .. slot0_1.mvIndex
	slot0_1.isLoading = true
	slot2 = slot0_1._loader

	slot2:GetPrefab("ui/" .. slot1_1, "", true, function (slot0)
		local slot1
		slot0_1.mvGo = slot0
		slot0_1.mvName = slot1_1
		slot0_1.mvManaCpkUI = GetComponent(findTF(slot0_1.mvGo, "video/cpk"), typeof(CriManaCpkUI))
		slot1 = slot0_1.mvManaCpkUI

		slot1:SetPlayEndHandler(System.Action(function ()
			slot0_1:mvComplete()

			if slot0_1.playHandle then
				slot0_1.playHandle()

				slot0_1.playHandle = nil
			end
		end))
		setActive(slot0_1.btnPlay, false)
		setActive(slot0_1.btnStop, true)
		setActive(slot0_1.btnRepeat, false)

		if slot0_1.isLoading == false then
			slot0_1:clearMovie()
		else
			slot0_1.isLoading = false

			setParent(slot0_1.mvGo, slot0_1.mvContent)
			setActive(slot0_1.mvGo, true)
		end

		slot0_1.mvCompleteFlag = false

		slot0_1.mvManaCpkUI:PlayCpk()
	end)
end

slot0_0.mvComplete = function(slot0)
	print("播放完成")

	slot0.mvCompleteFlag = true

	slot0:onPlayerEnd()

	if slot0.mvIndex == slot0.nday then
		-- Nothing
	end
end

slot0_0.onPlayerEnd = function(slot0)
	setActive(slot0.btnPlay, false)
	setActive(slot0.btnStop, false)
	setActive(slot0.btnRepeat, true)
end

slot0_0.onPlayerStop = function(slot0)
	setActive(slot0.btnPlay, true)
	setActive(slot0.btnStop, false)
	setActive(slot0.btnRepeat, false)
end

slot0_0.onPlayerStart = function(slot0)
	setActive(slot0.btnPlay, false)
	setActive(slot0.btnStop, true)
	setActive(slot0.btnRepeat, false)
end

return slot0_0
