local slot0_0
slot0_0 = class("SculpturePuzzlePage", import("view.base.BaseSubView"))

slot0_0.getUIName = function(slot0)
	return "SculpturePuzzleUI"
end

slot0_0.OnLoaded = function(slot0)
	slot0.backBtn = slot0._tf:Find("back")
	slot0.lineTr = slot0._tf:Find("frame/line")
	slot0.frameTr = slot0._tf:Find("frame")
	slot0.tipBtn = slot0._tf:Find("frame/tip")
	slot0.tipGrayBtn = slot0._tf:Find("frame/tip_gray")
	slot0.tipGrayBtnTxt = slot0.tipGrayBtn:Find("Text"):GetComponent(typeof(Text))

	setActive(slot0.tipGrayBtn, false)
	setText(slot0._tf:Find("frame/tip_text"), i18n("sculpture_puzzle_tip"))
end

slot0_0.OnInit = function(slot0)
	slot0.slots = {}
end

slot0_0.Show = function(slot0_1, slot1, slot2, slot3)
	slot0_0.super.Show(slot0_1)
	slot0_1:Clear()

	slot0_1.id = slot1
	slot0_1.activity = slot2

	if slot3 then
		slot3()
	end

	seriesAsync({
		function (slot0)
			slot0_1:LoadLine(slot0)
		end,
		function (slot0)
			slot0_1:LoadPuzzle(slot0)
		end
	}, function ()
		slot0_1:RegisterEvent()
	end)
	pg.BgmMgr.GetInstance():Push(slot0_1.__cname, "bar-soft")
end

slot0_0.LoadLine = function(slot0_1, slot1_1)
	local slot2, slot3
	slot2 = slot0_1.activity
	slot3 = ResourceMgr.Inst

	slot3:getAssetAsync("ui/" .. slot2:GetResorceName(slot0_1.id) .. "_puzzle_line", "", UnityEngine.Events.UnityAction_UnityEngine_Object(function (slot0)
		local slot1
		slot1 = Object.Instantiate(slot0, slot0_1.lineTr)

		eachChild(slot1, function (slot0)
			slot0_1.slots[slot0.gameObject.name] = {
				flag = false,
				tr = slot0
			}
		end)

		slot0_1.puzzleLine = slot1

		slot1_1()
	end), true, true)
end

Screen2Local = function(slot0, slot1)
	return LuaHelper.ScreenToLocal(slot0:GetComponent("RectTransform"), slot1, GameObject.Find("UICamera"):GetComponent("Camera"))
end

TrPosition2LocalPos = function(slot0, slot1, slot2)
	if slot0 == slot1 then
		return slot2
	else
		slot4 = slot1:InverseTransformPoint(slot0:TransformPoint(slot2))

		return Vector3(slot4.x, slot4.y, 0)
	end
end

slot0_0.HandlePuzzlePart = function(slot0_1, slot1)
	eachChild(slot1, function (slot0_2)
		local slot1_2, slot2_2, slot3_2
		slot1_2 = slot0_2:GetComponent(typeof(EventTriggerListener))
		slot2_2, slot3_2 = nil

		slot1_2:AddBeginDragFunc(function ()
			slot3_2 = slot0_2:GetSiblingIndex()

			slot0_2:SetAsLastSibling()

			slot2_2 = slot0_2.localPosition
		end)
		slot1_2:AddDragFunc(function (slot0, slot1)
			slot0_2.localPosition = Screen2Local(slot0_2.parent, slot1.position)
		end)
		slot1_2:AddDragEndFunc(function (slot0, slot1)
			local slot2, slot3
			slot2 = slot0_1.slots[slot0_2.gameObject.name].tr
			slot3 = TrPosition2LocalPos(slot2.parent, slot0_2.parent, slot2.localPosition)

			if Vector2.Distance(slot3, slot0_2.localPosition) < 50 then
				slot0_1.slots[slot0_2.gameObject.name].flag = true
				slot0_2.localPosition = slot3

				ClearEventTrigger(slot1_2)
				Object.Destroy(slot1_2)

				if slot0_1:IsFinishAll() then
					slot0_1:emit(SculptureMediator.ON_JOINT_SCULPTURE, slot0_1.id)
				end
			else
				slot0_2.localPosition = slot2_2
			end

			slot0_2:SetSiblingIndex(slot3_2)
		end)
	end)
end

slot0_0.IsFinishAll = function(slot0)
	for slot4, slot5 in pairs(slot0.slots) do
		if slot5.flag == false then
			return false
		end
	end

	return true
end

slot0_0.LoadPuzzle = function(slot0_1, slot1_1)
	local slot2, slot3
	slot2 = slot0_1.activity
	slot3 = ResourceMgr.Inst

	slot3:getAssetAsync("ui/" .. slot2:GetResorceName(slot0_1.id) .. "_puzzle", "", UnityEngine.Events.UnityAction_UnityEngine_Object(function (slot0)
		local slot1
		slot1 = Object.Instantiate(slot0, slot0_1.frameTr)

		slot0_1:HandlePuzzlePart(slot1.transform)

		slot0_1.puzzle = slot1

		slot1_1()
	end), true, true)
end

slot0_0.RegisterEvent = function(slot0_1)
	local slot1_1
	onButton(slot0_1, slot0_1.backBtn, function ()
		slot0_1.contextData.miniMsgBox:ExecuteAction("Show", {
			showNo = true,
			content = i18n("sculpture_drawline_exit"),
			onYes = function ()
				slot0_1:Hide()
			end
		})
	end, SFX_PANEL)

	slot1_1 = 0

	onButton(slot0_1, slot0_1.tipBtn, function ()
		local slot0, slot2
		if slot0_1:IsFinishAll() or slot1_1 > 0 then
			return
		end

		slot0 = {}

		for slot4, slot5 in pairs(slot0_1.slots) do
			if slot5.flag == false then
				table.insert(slot0, slot5.tr)
			end
		end

		if #slot0 == 0 then
			return
		end

		slot1_1 = 10
		slot2 = slot0_1

		slot2:BlinkSlots({
			slot0[math.random(1, #slot0)]
		})
		setActive(slot0_1.tipBtn, false)
		setActive(slot0_1.tipGrayBtn, true)

		slot2 = slot0_1

		slot2:AddTimer(function ()
			slot1_1 = 0

			setActive(slot0_1.tipBtn, true)
			setActive(slot0_1.tipGrayBtn, false)
		end)
	end, SFX_PANEL)
end

slot0_0.AddTimer = function(slot0_1, slot1_1)
	local slot2_1
	slot0_1:ClearTimer()

	slot2_1 = 11
	slot0_1.timer = Timer.New(function ()
		slot2_1 = slot2_1 - 1
		slot0_1.tipGrayBtnTxt.text = slot2_1 .. "s"

		if slot2_1 <= 0 then
			slot1_1()
		end
	end, 1, 10)

	slot0_1.timer.func()
	slot0_1.timer:Start()
end

slot0_0.ClearTimer = function(slot0)
	if slot0.timer then
		slot0.timer:Stop()

		slot0.timer = nil
	end
end

slot0_0.BlinkSlots = function(slot0, slot1, slot2)
	local slot3
	slot3 = {}

	for slot7, slot8_1 in ipairs(slot1) do
		local slot9_1, slot10_1
		slot9_1 = slot8_1:GetComponent(typeof(Image))
		slot10_1 = slot9_1.color

		table.insert(slot3, function (slot0_2)
			local slot1
			slot1 = LeanTween.value(slot8_1.gameObject, 0.5, 1, 0.3)
			slot1 = slot1:setLoopPingPong(3)
			slot1 = slot1:setOnUpdate(System.Action_float(function (slot0)
				slot9_1.color = Color.New(slot10_1.r, slot10_1.g, slot10_1.b, slot0)
			end))

			slot1:setOnComplete(System.Action(function ()
				slot9_1.color = Color.New(slot10_1.r, slot10_1.g, slot10_1.b, 0)

				slot0_2()
			end))
		end)
	end

	parallelAsync(slot3, slot2)
end

slot0_0.Clear = function(slot0)
	if slot0.puzzleLine then
		Object.Destroy(slot0.puzzleLine.gameObject)

		slot0.puzzleLine = nil
	end

	if slot0.puzzle then
		Object.Destroy(slot0.puzzle.gameObject)

		slot0.puzzle = nil
	end

	slot0.slots = {}
end

slot0_0.Hide = function(slot0)
	slot0_0.super.Hide(slot0)
	pg.BgmMgr.GetInstance():Pop(slot0.__cname)
end

slot0_0.OnDestroy = function(slot0)
	slot0:ClearTimer()

	for slot4, slot5 in pairs(slot0.slots) do
		if LeanTween.isTweening(slot5.tr.gameObject) then
			LeanTween.cancel(slot5.tr.gameObject)
		end
	end
end

return slot0_0
