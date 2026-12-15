local slot0_0, slot1_0, slot2_0, slot3_0
slot0_0 = class("WorldInPictureScene", import("...base.BaseUI"))
slot1_0 = 0
slot2_0 = 1

slot0_0.getUIName = function(slot0)
	return "WorldInPictureUI"
end

slot0_0.emit = function(slot0, ...)
	if slot0.inAniming then
		return
	end

	slot0_0.super.emit(slot0, ...)
end

slot0_0.OnOpenCellErro = function(slot0, slot1)
	if slot1 then
		slot0.onkeyTravelProcess = false

		slot0:UpdateTravelBtnState()
	end
end

slot0_0.OnOpenCell = function(slot0_1, slot1_1, slot2_1, slot3_1)
	local slot4_1
	slot0_1:CloseSelector(slot1_1, slot2_1)
	slot0_1:HideBox(slot1_1, slot2_1)

	slot0_1.inAniming = true
	slot4_1 = slot0_1.cells[slot1_1][slot2_1]

	slot0_1:DoAnimtion("picture_faguang", slot4_1.gameObject.transform.anchoredPosition, function ()
		local slot1
		slot4_1.alpha = 1

		if slot3_1 and slot0_1.data:ExistBox(slot1_1, slot2_1) then
			slot0_1:RpAnim(slot1_1, slot2_1)
		end

		slot0_1:HightLightOpenArea(slot1_1, slot2_1)
		slot0_1:UpdatePoints()
		slot0_1:UpdateSwitcherState()
		slot0_1:UpdateChar(Vector2(slot1_1, slot2_1), not slot0_1.data:IsFirstTravel())
		slot0_1:SaveCharPosition(slot1_1, slot2_1)

		slot0_1.inAniming = false
		slot0_1.forceStopTravelPorcess = false

		if slot3_1 then
			slot1 = slot0_1.onkeyTravelProcess
			slot0_1.onkeyTravelProcess = false

			slot0_1:UpdateTravelBtnState()

			if not slot1 or not slot0_1.data:FindNextTravelable() then
				slot0_1:emit(WorldInPictureMediator.RESULT_ONEKEY_AWARD)
			elseif slot1 == true then
				triggerButton(slot0_1.onekeyTravelBtn)
			end
		end
	end)
end

slot0_0.CloseSelector = function(slot0, slot1, slot2)
	local slot3
	if slot0.data:IsFirstTravel() then
		for slot6, slot7 in ipairs(slot0.selectors) do
			for slot11, slot12 in ipairs(slot7) do
				slot12.alpha = 0
			end
		end
	else
		slot3 = slot0.selectors[slot1][slot2]

		if slot3 and slot3.alpha ~= 0 then
			slot3.alpha = 0
		end
	end
end

slot0_0.HightLightOpenArea = function(slot0_1, slot1, slot2)
	_.each({
		Vector2(slot1 + 1, slot2),
		Vector2(slot1, slot2 + 1),
		Vector2(slot1 - 1, slot2),
		Vector2(slot1, slot2 - 1)
	}, function (slot0)
		if slot0_1.data:IsOpened(slot0.x, slot0.y) or slot0_1.data:OutSide(slot0.x, slot0.y) then
			return
		end

		if not slot0_1.selectors[slot0.x] or not slot0_1.selectors[slot0.x][slot0.y] then
			slot0_1:CreateSelector(slot0.x, slot0.y)
		else
			slot0_1.selectors[slot0.x][slot0.y].alpha = 1
		end
	end)
end

slot0_0.RpAnim = function(slot0_1, slot1, slot2)
	local slot5, slot3_1
	slot3_1 = slot0_1:GetRedPacket()
	slot3_1.anchoredPosition = slot0_1.cells[slot1][slot2].gameObject.transform.anchoredPosition + Vector2(48, 48)
	slot5 = LeanTween.value(slot3_1.gameObject, slot3_1.anchoredPosition.y, slot3_1.anchoredPosition.y + 35, 0.75)
	slot5 = slot5:setOnUpdate(System.Action_float(function (slot0)
		slot3_1.anchoredPosition = Vector2(slot3_1.anchoredPosition.x, slot0)
	end))

	slot5:setOnComplete(System.Action(function ()
		if slot0_1.exited then
			return
		end

		setActive(slot3_1, false)
		table.insert(slot0_1.redpackets, slot3_1)
	end))
end

slot0_0.HideBox = function(slot0, slot1, slot2)
	local slot3
	slot3 = nil

	if slot0.boxes[slot1] then
		slot3 = slot0.boxes[slot1][slot2]
	end

	if slot3 then
		slot3.alpha = 0
	end
end

slot0_0.OnDrawAreaErro = function(slot0, slot1)
	if slot1 then
		slot0.onkeyDrawPorcess = false

		slot0:UpdateDrawBtnState()
	end
end

slot0_0.OnDrawArea = function(slot0_1, slot1_1, slot2_1, slot3_1)
	slot0_1:HideDrawarea(slot1_1, slot2_1)

	slot0_1.inAniming = true

	slot0_1:CreateAnimal(slot1_1, slot2_1, false, function (slot0_2)
		local slot1, slot5
		slot1 = slot0_1.data
		slot1 = slot1:GetDrawAnimData(slot1_1, slot2_1)
		slot5 = slot0_1

		slot5:DoAnimtion("picture_bichu", Vector2(slot1[2] + slot0_2.sizeDelta.x * slot0_2.localScale.x * 0.5 + 90, slot1[3] - slot0_2.sizeDelta.y * slot0_2.localScale.y * 0.5), function ()
			local slot0
			LeanTween.value(slot0_2.gameObject, 0, 1, 0.5):setOnUpdate(System.Action_float(function (slot0)
				if slot0_1.exited then
					return
				end

				slot0_2:GetComponent(typeof(CanvasGroup)).alpha = slot0
			end))
			slot0_1:UpdatePoints()

			slot0_1.inAniming = false
			slot0_1.forceStopDrawPorcess = false

			if slot3_1 then
				slot0 = slot0_1.onkeyDrawPorcess
				slot0_1.onkeyDrawPorcess = false

				slot0_1:UpdateDrawBtnState()

				if not slot0 or not slot0_1.data:FindNextDrawableAreaHead() then
					slot0_1:emit(WorldInPictureMediator.RESULT_ONEKEY_AWARD)
				elseif slot3_1 and slot0 == true then
					triggerButton(slot0_1.onekeyDrawBtn)
				end
			end
		end)
	end)
end

slot0_0.HideDrawarea = function(slot0, slot1, slot2)
	local slot3
	slot3 = nil

	if slot0.drawableAare[slot1] then
		slot3 = slot0.drawableAare[slot1][slot2]
	end

	if slot3 then
		slot3.alpha = 0
	end
end

slot0_0.SetData = function(slot0, slot1)
	slot0.data = slot1
end

slot0_0.init = function(slot0)
	Input.multiTouchEnabled = false
	slot0.redpacket = slot0._tf:Find("redpackets/redpacket")
	slot0.lineHrzTpl = slot0._tf:Find("lines/line_hrz")
	slot0.lineVecTpl = slot0._tf:Find("lines/line_vec")
	slot0.animalTpl = slot0._tf:Find("animals/animal")
	slot0.areaTpl = slot0._tf:Find("drawablearea/area")
	slot0.boxTpl = slot0._tf:Find("boxes/box")
	slot0.selectorTpl = slot0._tf:Find("selectors/selector")
	slot0.tpl = slot0._tf:Find("grids/grid")
	slot0.backBtn = slot0._tf:Find("back")
	slot0.helpBtn = slot0._tf:Find("help")
	slot0.travelPointTxt = slot0._tf:Find("points/travel"):GetComponent(typeof(Text))
	slot0.drawPointTxt = slot0._tf:Find("points/draw"):GetComponent(typeof(Text))
	slot0.travelProgressTxt = slot0._tf:Find("progress/travel"):GetComponent(typeof(Text))
	slot0.drawProgressTxt = slot0._tf:Find("progress/draw"):GetComponent(typeof(Text))
	slot0.switchBtn = slot0._tf:Find("swticher")
	slot0.onDisable = slot0.switchBtn:Find("on_disable")
	slot0.btnOn = slot0.switchBtn:Find("on_enable/draw")
	slot0.btnOff = slot0.switchBtn:Find("on_enable/off")
	slot0.onekeyTravelBtn = slot0._tf:Find("onekey_travel")
	slot0.onekeyTravelingBtn = slot0._tf:Find("onekey_travel/Image")
	slot0.onekeyDrawBtn = slot0._tf:Find("onekey_draw")
	slot0.onekeyDrawingBtn = slot0._tf:Find("onekey_draw/Image")
	slot0.char = slot0._tf:Find("char/char")

	setActive(slot0.char, false)

	slot0.selectorContainer = slot0._tf:Find("selectors"):GetComponent(typeof(CanvasGroup))
	slot1 = slot0._tf:Find("drawablearea")
	slot0.drawableAreaContainer = slot1:GetComponent(typeof(CanvasGroup))
	slot0.startPos = slot0.tpl.anchoredPosition
	slot0.offset = Vector2(0.5, 0.5)
	slot0.width = slot0.tpl.sizeDelta.x
	slot0.height = slot0.tpl.sizeDelta.y
	slot0.cells = {}
	slot0.selectors = {}
	slot0.boxes = {}
	slot0.drawableAare = {}
	slot0.animals = {}
	slot0.redpackets = {
		slot0.redpacket
	}
end

slot0_0.didEnter = function(slot0_1)
	onButton(slot0_1, slot0_1.backBtn, function ()
		if slot0_1.opType == slot1_0 and slot0_1.onkeyTravelProcess then
			slot0_1.onkeyTravelProcess = false

			slot0_1:UpdateTravelBtnState()

			return
		elseif slot0_1.opType == slot2_0 and slot0_1.onkeyDrawPorcess then
			slot0_1.onkeyDrawPorcess = false

			slot0_1:UpdateDrawBtnState()

			return
		end

		slot0_1:emit(slot0_0.ON_BACK)
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1.helpBtn, function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = pg.gametip.worldinpicture_help.tip
		})
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.onekeyTravelBtn, function ()
		local slot0, slot1
		if slot0_1.forceStopTravelPorcess then
			return
		end

		if slot0_1.data:IsTravelAll() then
			return
		end

		if slot0_1.data:GetTravelPoint() <= 0 then
			pg.TipsMgr.GetInstance():ShowTips(i18n("worldinpicture_tavel_point_tip"))

			return
		end

		if slot0_1.onkeyTravelProcess then
			slot0_1.onkeyTravelProcess = false
			slot0_1.forceStopTravelPorcess = true

			slot0_1:UpdateTravelBtnState()

			return
		end

		slot0, slot1 = slot0_1.data:FindNextTravelable()

		if slot0 and slot1 then
			slot0_1.onkeyTravelProcess = true

			slot0_1:UpdateTravelBtnState()
			slot0_1:emit(WorldInPictureMediator.ON_AUTO_TRAVEL, slot0.x, slot0.y, slot1)
		end
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.onekeyDrawBtn, function ()
		local slot0, slot1
		if slot0_1.forceStopDrawPorcess then
			return
		end

		if slot0_1.data:IsDrawAll() then
			return
		end

		if slot0_1.data:GetDrawPoint() <= 0 then
			pg.TipsMgr.GetInstance():ShowTips(i18n("worldinpicture_draw_point_tip"))

			return
		end

		if slot0_1.onkeyDrawPorcess then
			slot0_1.onkeyDrawPorcess = false
			slot0_1.forceStopDrawPorcess = true

			slot0_1:UpdateDrawBtnState()

			return
		end

		slot0, slot1 = slot0_1.data:FindNextDrawableAreaHead()

		if slot0 and slot1 then
			slot0_1.onkeyDrawPorcess = true

			slot0_1:UpdateDrawBtnState()
			slot0_1:emit(WorldInPictureMediator.ON_AUTO_DRAW, slot0.x, slot0.y, slot1)
		end
	end, SFX_PANEL)

	slot0_1.opType = slot1_0

	onButton(slot0_1, slot0_1.onDisable, function ()
		pg.TipsMgr.GetInstance():ShowTips(i18n("worldinpicture_not_area_can_draw"))
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.btnOn, function ()
		if slot0_1.opType == slot1_0 and slot0_1.onkeyTravelProcess then
			slot0_1.onkeyTravelProcess = false

			slot0_1:UpdateTravelBtnState()

			return
		elseif slot0_1.opType == slot2_0 and slot0_1.onkeyDrawPorcess then
			slot0_1.onkeyDrawPorcess = false

			slot0_1:UpdateDrawBtnState()

			return
		end

		if slot0_1.inAniming then
			return
		end

		slot0_1.opType = slot2_0

		slot0_1:UpdateSwitcherState()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.btnOff, function ()
		if slot0_1.opType == slot1_0 and slot0_1.onkeyTravelProcess then
			slot0_1.onkeyTravelProcess = false

			slot0_1:UpdateTravelBtnState()

			return
		elseif slot0_1.opType == slot2_0 and slot0_1.onkeyDrawPorcess then
			slot0_1.onkeyDrawPorcess = false

			slot0_1:UpdateDrawBtnState()

			return
		end

		if slot0_1.inAniming then
			return
		end

		slot0_1.opType = slot1_0

		slot0_1:UpdateSwitcherState()
	end, SFX_PANEL)
	slot0_1:UpdateSwitcherState()
	slot0_1:InitView()
end

slot0_0.UpdateDrawBtnState = function(slot0)
	setActive(slot0.onekeyDrawingBtn, slot0.onkeyDrawPorcess)
end

slot0_0.UpdateTravelBtnState = function(slot0)
	setActive(slot0.onekeyTravelingBtn, slot0.onkeyTravelProcess)
end

slot0_0.GetRecordCharPos = function(slot0)
	slot3 = string.split(PlayerPrefs.GetString("WorldInPictureScene_1" .. getProxy(PlayerProxy):getRawData().id, "0#0"), "#")

	return Vector2(tonumber(slot3[1]), tonumber(slot3[2]))
end

slot0_0.SaveCharPosition = function(slot0, slot1, slot2)
	PlayerPrefs.SetString("WorldInPictureScene_1" .. getProxy(PlayerProxy):getRawData().id, slot1 .. "#" .. slot2)
	PlayerPrefs.Save()
end

slot0_0.moveChar = function(slot0_1, slot1_1, slot2_1, slot3_1)
	if LeanTween.isTweening(go(slot0_1.char)) then
		LeanTween.cancel(go(slot0_1.char))
	end

	if isActive(slot0_1.char) then
		slot0_1:hideChar(function ()
			slot0_1:showChar(slot1_1, slot2_1, slot3_1)
		end)
	else
		slot0_1:showChar(slot1_1, slot2_1, slot3_1)
	end
end

slot0_0.showChar = function(slot0_1, slot1, slot2, slot3_1)
	local slot4
	slot0_1.char.transform.localPosition = Vector3(slot1, slot2 + 50)

	setActive(slot0_1.char, true)

	slot4 = LeanTween.value(go(slot0_1.char), 0, 1, 0.2)

	slot4:setOnUpdate(System.Action_float(function (slot0)
		GetOrAddComponent(slot0_1.char, typeof(CanvasGroup)).alpha = slot0
	end))

	slot4 = LeanTween.moveLocal(go(slot0_1.char), Vector3(slot1, slot2, 0), 0.2)

	slot4:setOnComplete(System.Action(function ()
		if slot3_1 then
			slot3_1()
		end
	end))
end

slot0_0.hideChar = function(slot0_1, slot1_1)
	local slot2, slot3
	slot2 = LeanTween.value(go(slot0_1.char), 1, 0, 0.2)

	slot2:setOnUpdate(System.Action_float(function (slot0)
		GetOrAddComponent(slot0_1.char, typeof(CanvasGroup)).alpha = slot0
	end))

	slot2 = slot0_1.char.transform.localPosition
	slot3 = LeanTween.moveLocal(go(slot0_1.char), Vector3(slot2.x, slot2.y + 50, 0), 0.2)

	slot3:setOnComplete(System.Action(function ()
		setActive(slot0_1.char, false)

		if slot1_1 then
			slot1_1()
		end
	end))
end

slot0_0.UpdateChar = function(slot0, slot1, slot2)
	local slot6
	if slot1 == Vector2.zero then
		setActive(slot0.char, false)

		return
	end

	if LeanTween.isTweening(slot0.char) then
		LeanTween.cancel(slot0.char)
	end

	if slot0.data:IsTravelAll() then
		setActive(slot0.char, false)

		return
	end

	slot5 = slot0.cells[slot1.x][slot1.y].gameObject.transform.anchoredPosition
	slot6 = Vector2(slot5.x, slot5.y - 50)

	if slot2 then
		slot0:moveChar(slot6.x, slot6.y, function ()
		end)
	else
		slot0.char.transform.localPosition = slot6
	end
end

slot0_0.UpdateSwitcherState = function(slot0)
	local slot1, slot2
	slot1 = slot0.opType == slot2_0
	slot2 = slot0.data:AnyAreaCanDraw()

	setActive(slot0.btnOff, slot1)
	setActive(slot0.onDisable, not slot1 and not slot2)
	setActive(slot0.btnOn, not slot1 and slot2)
	setActive(slot0.onekeyTravelBtn, not slot1)
	setActive(slot0.onekeyDrawBtn, slot1)
	setActive(slot0.char, not slot1 and not slot0.data:IsTravelAll())

	slot0.selectorContainer.alpha = slot1 and 0 or 1
	slot0.drawableAreaContainer.alpha = slot1 and 1 or 0

	if slot1 then
		slot0:UpdateDrawableAreas()
	end
end

slot0_0.InitView = function(slot0_1)
	local slot1, slot3, slot2_1
	slot1, slot2_1 = slot0_1.data:GetMapRowAndColumn()
	slot3 = {}

	for slot7_1 = 1, slot1 do
		table.insert(slot3, function (slot0)
			for slot4 = slot2_1, 1, -1 do
				slot0_1:CreateCell(slot7_1, slot4, (slot7_1 - 1) * slot2_1 + slot4)
			end

			onNextTick(slot0)
		end)
	end

	seriesAsync(slot3, function ()
		slot0_1:InitLines()
		slot0_1:UpdateChar(slot0_1:GetRecordCharPos())
	end)
	slot0_1:UpdatePoints()
end

slot0_0.InitLines = function(slot0)
	local slot8, slot9
	slot1, slot2 = slot0.data:GetMapRowAndColumn()
	slot3 = slot0.tpl.sizeDelta.y * slot1 + 10

	for slot7 = 1, slot2 - 1 do
		slot8 = slot7 == 1 and slot0.lineVecTpl
		slot8 = slot8 or Object.Instantiate(slot0.lineVecTpl, slot0.lineVecTpl.parent)
		slot8.sizeDelta = Vector2(slot8.sizeDelta.x, slot3)
		slot9 = slot0.cells[1][slot7]
		slot8.anchoredPosition = Vector2(slot9.gameObject.transform.anchoredPosition.x + slot9.gameObject.transform.sizeDelta.x * 0.5 + slot0.offset.x, slot8.anchoredPosition.y)
	end

	slot4 = slot0.tpl.sizeDelta.x * slot2 + 20

	for slot8 = 1, slot1 - 1 do
		slot9 = slot8 == 1 and slot0.lineHrzTpl
		slot9 = slot9 or Object.Instantiate(slot0.lineHrzTpl, slot0.lineHrzTpl.parent)
		slot9.sizeDelta = Vector2(slot9.sizeDelta.x, slot4)
		slot10 = slot0.cells[slot8][1]
		slot9.anchoredPosition = Vector2(slot9.anchoredPosition.x, slot10.gameObject.transform.anchoredPosition.y - slot10.gameObject.transform.sizeDelta.y * 0.5 + slot0.offset.y)
	end
end

slot0_0.CreateCell = function(slot0_1, slot1_1, slot2_1, slot3_1)
	local slot7, slot4_1, slot5_1, slot6_1
	if slot0_1.exited then
		return
	end

	if slot2_1 == 1 and slot1_1 == 1 then
		slot4_1 = slot0_1.tpl

		if not slot4_1 then
			slot4_1 = Object.Instantiate(slot0_1.tpl, slot0_1.tpl.parent).transform
		end
	end

	slot5_1 = slot0_1.startPos.x + (slot2_1 - 1) * (slot0_1.width + slot0_1.offset.x)
	slot6_1 = slot0_1.startPos.y - (slot1_1 - 1) * (slot0_1.height + slot0_1.offset.y)

	LoadSpriteAtlasAsync("ui/WorldInPicture_atlas", "view_" .. slot3_1 - 1, function (slot0)
		local slot1
		if slot0_1.exited then
			return
		end

		slot1 = slot4_1:GetComponent(typeof(Image))
		slot1.sprite = slot0

		slot1:SetNativeSize()

		slot4_1.anchoredPosition = Vector2(slot5_1, slot6_1)

		slot0_1:CreateSelector(slot1_1, slot2_1)
		slot0_1:CreateBox(slot1_1, slot2_1)
		slot0_1:CreateDrawableArea(slot1_1, slot2_1)
		slot0_1:CreateAnimal(slot1_1, slot2_1, true)
	end)

	if not slot0_1.cells[slot1_1] then
		slot0_1.cells[slot1_1] = {}
	end

	onButton(slot0_1, slot4_1, function ()
		local slot0, slot1, slot2
		if slot0_1.opType == slot1_0 then
			if slot0_1.onkeyTravelProcess then
				slot0_1.onkeyTravelProcess = false

				slot0_1:UpdateTravelBtnState()

				return
			end

			if slot0_1.data:IsTravelAll() then
				return
			end

			if slot0_1.data:GetTravelPoint() <= 0 then
				pg.TipsMgr.GetInstance():ShowTips(i18n("worldinpicture_tavel_point_tip"))

				return
			end

			if slot0_1.data:CanSelect(slot1_1, slot2_1) then
				slot0_1:emit(WorldInPictureMediator.ON_TRAVEL, slot1_1, slot2_1, slot3_1)
			end
		elseif slot0_1.opType == slot2_0 then
			if slot0_1.onkeyDrawPorcess then
				slot0_1.onkeyDrawPorcess = false

				slot0_1:UpdateDrawBtnState()

				return
			end

			if slot0_1.data:IsDrawAll() then
				return
			end

			if slot0_1.data:GetDrawPoint() <= 0 then
				pg.TipsMgr.GetInstance():ShowTips(i18n("worldinpicture_draw_point_tip"))

				return
			end

			if slot0_1.data:CanDraw(slot1_1, slot2_1) then
				slot0, slot1, slot2 = slot0_1.data:Convert2DrawAreaHead(slot1_1, slot2_1)

				slot0_1:emit(WorldInPictureMediator.ON_DRAW, slot0, slot1, slot2)
			end
		end
	end, SFX_PANEL)

	slot7 = slot4_1:GetComponent(typeof(CanvasGroup))
	slot7.alpha = slot0_1.data:IsOpened(slot1_1, slot2_1) and 1 or 0
	slot0_1.cells[slot1_1][slot2_1] = slot7
end

slot0_0.CreateSelector = function(slot0, slot1, slot2)
	local slot4, slot6
	if not slot0.data:CanSelect(slot1, slot2) then
		return
	end

	slot4 = table.getCount(slot0.selectors) == 0 and slot0.selectorTpl
	slot4 = slot4 or Object.Instantiate(slot0.selectorTpl, slot0.selectorTpl.parent).transform
	slot4.anchoredPosition = slot0.cells[slot1][slot2].gameObject.transform.anchoredPosition + Vector2(-5, -4.8)
	slot6 = slot4:GetComponent(typeof(CanvasGroup))
	slot6.alpha = 1

	if not slot0.selectors[slot1] then
		slot0.selectors[slot1] = {}
	end

	slot0.selectors[slot1][slot2] = slot6
end

slot0_0.CreateBox = function(slot0, slot1, slot2)
	local slot4, slot5
	if not slot0.data:ExistBox(slot1, slot2) or slot0.data:IsOpened(slot1, slot2) then
		return
	end

	slot4 = table.getCount(slot0.boxes) == 0 and slot0.boxTpl
	slot4 = slot4 or Object.Instantiate(slot0.boxTpl, slot0.boxTpl.parent).transform
	slot5 = slot4:GetComponent(typeof(CanvasGroup))
	slot5.alpha = 1
	slot4.anchoredPosition = slot0.cells[slot1][slot2].gameObject.transform.anchoredPosition

	if not slot0.boxes[slot1] then
		slot0.boxes[slot1] = {}
	end

	slot0.boxes[slot1][slot2] = slot5
end

slot0_0.CreateDrawableArea = function(slot0, slot1, slot2)
	local slot3, slot4, slot8
	slot3 = slot0.data:GetDrawableArea(slot1, slot2)

	if not slot3 or slot0.data:IsDrawed(slot1, slot2) then
		return
	end

	slot4 = table.getCount(slot0.drawableAare) == 0 and slot0.areaTpl
	slot4 = slot4 or Object.Instantiate(slot0.areaTpl, slot0.areaTpl.parent).transform
	slot5 = slot3[#slot3] - slot3[1] + Vector2(1, 1)
	slot7 = slot0.tpl.sizeDelta * 0.5
	slot4.anchoredPosition = slot0.cells[slot1][slot2].gameObject.transform.anchoredPosition - Vector2(slot7.x, -slot7.y)
	slot8 = slot4:GetComponent(typeof(CanvasGroup))
	slot8.alpha = 1

	if not slot0.drawableAare[slot1] then
		slot0.drawableAare[slot1] = {}
	end

	slot0.drawableAare[slot1][slot2] = slot8
end

slot0_0.UpdateDrawableAreas = function(slot0)
	local slot7
	for slot5, slot6 in ipairs(slot0.data:GetDrawableAreasState()) do
		slot7 = slot6.position

		if slot0.drawableAare[slot7.x] and slot0.drawableAare[slot7.x][slot7.y] then
			slot0.drawableAare[slot7.x][slot7.y].alpha = slot6.open and 1 or 0
		end
	end
end

slot0_0.CreateAnimal = function(slot0_1, slot1, slot2, slot3, slot4_1)
	local slot8, slot9, slot6_1, slot7_1
	if not slot0_1.data:GetDrawableArea(slot1, slot2) or not slot0_1.data:IsDrawed(slot1, slot2) then
		return
	end

	if table.getCount(slot0_1.animals) == 0 then
		slot6_1 = slot0_1.animalTpl

		if not slot6_1 then
			slot6_1 = Object.Instantiate(slot0_1.animalTpl, slot0_1.animalTpl.parent).transform
		end
	end

	slot7_1 = slot0_1.data
	slot7_1 = slot7_1:GetDrawAnimData(slot1, slot2)
	slot8 = Vector2(slot7_1[2], slot7_1[3])

	LoadSpriteAtlasAsync("ui/WorldInPicture_atlas", slot7_1[1], function (slot0)
		local slot1
		if slot0_1.exited then
			return
		end

		slot1 = slot6_1:GetComponent(typeof(Image))
		slot1.sprite = slot0

		slot1:SetNativeSize()

		slot6_1.localScale = Vector3(slot7_1[4] or 1, slot7_1[4] or 1, 1)

		if slot4_1 then
			slot4_1(slot6_1)
		end
	end)

	slot6_1.localScale = Vector3.zero
	slot6_1.localPosition = slot8

	if not slot0_1.animals[slot1] then
		slot0_1.animals[slot1] = {}
	end

	slot9 = slot6_1:GetComponent(typeof(CanvasGroup))
	slot9.alpha = slot3 and 1 or 0
	slot0_1.animals[slot1][slot2] = slot9
end

slot3_0 = function(slot0, slot1)
	return "<color=#DAC6B3>" .. slot0 .. "</color><color=#A38052>/" .. slot1 .. "</color>"
end

slot0_0.UpdatePoints = function(slot0)
	slot0.travelPointTxt.text = slot0.data:GetTravelPoint()
	slot0.drawPointTxt.text = slot0.data:GetDrawPoint()
	slot0.travelProgressTxt.text = slot3_0(slot0.data:GetTravelProgress(), slot0.data:GetMaxTravelCnt())
	slot0.drawProgressTxt.text = slot3_0(slot0.data:GetDrawProgress(), slot0.data:GetMaxDrawCnt())
end

slot0_0.DoAnimtion = function(slot0_1, slot1_1, slot2_1, slot3_1)
	local slot4, slot5
	if slot0_1.timer then
		slot0_1.timer:Stop()

		slot0_1.timer = nil
	end

	slot4 = function(slot0_2)
		slot0_1[slot1_1] = slot0_2
		slot0_2.anchoredPosition = slot2_1

		setActive(slot0_2, true)

		slot0_1.timer = Timer.New(function ()
			setActive(slot0_2, false)
			slot0_1.timer:Stop()

			slot0_1.timer = nil

			slot3_1()
		end, 0.6, 1)

		slot0_1.timer:Start()
	end

	slot5 = slot0_1[slot1_1]

	if not slot5 then
		slot0_1:LoadEffect(slot1_1, slot4)
	else
		slot4(slot5)
	end
end

slot0_0.GetRedPacket = function(slot0)
	if #slot0.redpackets <= 0 then
		table.insert(slot0.redpackets, Object.Instantiate(slot0.redpacket, slot0.redpacket.parent).transform)
	end

	slot1 = table.remove(slot0.redpackets, 1)

	setActive(slot1, true)

	return slot1
end

slot0_0.LoadEffect = function(slot0_1, slot1, slot2_1)
	local slot3
	slot3 = ResourceMgr.Inst

	slot3:getAssetAsync("UI/" .. slot1, "", UnityEngine.Events.UnityAction_UnityEngine_Object(function (slot0)
		if slot0_1.exited then
			return
		end

		slot2_1(Object.Instantiate(slot0, slot0_1._tf).transform)
	end), true, true)
end

slot0_0.willExit = function(slot0)
	for slot4, slot5 in ipairs(slot0.redpackets) do
		if LeanTween.isTweening(slot5.gameObject) then
			LeanTween.cancel(slot5)
		end
	end

	if LeanTween.isTweening(slot0.char) then
		LeanTween.cancel(slot0.char)
	end

	if slot0.timer then
		slot0.timer:Stop()

		slot0.timer = nil
	end

	Input.multiTouchEnabled = true
end

return slot0_0
