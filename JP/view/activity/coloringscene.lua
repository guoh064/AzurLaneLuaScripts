local slot0_0, slot1_0, slot2_0, slot3_0, slot4_0, slot5_0
slot0_0 = class("ColoringScene", import("view.base.BaseUI"))
slot1_0 = 387
slot2_0 = 467
slot3_0 = 812.5
slot4_0 = 1200
slot5_0 = Vector2(49, -436.12)

slot0_0.getUIName = function(slot0)
	local slot1, slot2
	slot1 = getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_COLORING_ALPHA)

	if slot1 then
		slot2 = AcessWithinNull(slot1:getConfig("config_client"), "ui")

		if slot2 then
			return slot2
		end
	end

	assert(false, "Not Set PixelDraw Activity config_client ID: " .. (slot1 and slot1.id or 0))
end

slot0_0.setActivity = function(slot0, slot1)
	slot0.activity = slot1
end

slot0_0.setColorItems = function(slot0, slot1)
	slot0.colorItems = slot1
end

slot0_0.setColorGroups = function(slot0, slot1)
	slot0.colorGroups = slot1
end

slot0_0.init = function(slot0)
	slot0.topPanel = slot0.rtAdapt:Find("top")
	slot0.btnBack = slot0.rtAdapt:Find("top/btnBack")
	slot0.title = slot0.rtAdapt:Find("center/title_bar/text")
	slot0.bg = slot0.rtAdapt:Find("center/board/container/bg")
	slot0.painting = slot0.rtAdapt:Find("center/painting")
	slot0.paintingCompleted = slot0.rtAdapt:Find("center/painting_completed")
	slot0.zoom = slot0.bg:GetComponent("Zoom")
	slot0.zoom.maxZoom = 3
	slot0.cells = slot0.bg:Find("cells")
	slot0.cell = slot0.bg:Find("cell")
	slot0.lines = slot0.bg:Find("lines")
	slot0.line = slot0.bg:Find("line")
	slot0.btnHelp = slot0.rtAdapt:Find("top/btnHelp")
	slot0.btnShare = slot0.rtAdapt:Find("top/btnShare")
	slot0.colorgroupfront = slot0.rtAdapt:Find("center/colorgroupfront")
	slot0.scrollColor = slot0.rtAdapt:Find("color_bar/scroll")
	slot0.barExtra = slot0.rtAdapt:Find("color_bar/extra")
	slot0.toggleEraser = slot0.barExtra:Find("eraser")
	slot0.btnEraserAll = slot0.barExtra:Find("eraser_all")
	slot0.arrowDown = slot0.barExtra:Find("arrow")

	setActive(slot0.cell, false)
	setActive(slot0.line, false)
	setActive(slot0.barExtra, false)
end

slot0_0.DidMediatorRegisterDone = function(slot0_1)
	slot0_1.colorPlates = CustomIndexLayer.Clone2Full(slot0_1.scrollColor:Find("content"), #slot0_1.colorGroups[1]:getConfig("color_id_list"))
	slot0_1.coloringUIGroupName = "ColoringUIGroupSize" .. #slot0_1.colorGroups

	PoolMgr.GetInstance():GetUI(slot0_1.coloringUIGroupName, false, function (slot0)
		local slot3, slot4
		slot3 = slot0_1.rtAdapt
		slot4 = slot3

		setParent(slot0, slot3.Find(slot4, "center"))
		setAnchoredPosition(slot0, slot5_0)
		tf(slot0):SetSiblingIndex(1)
		setActive(slot0, true)

		slot0_1.colorgroupbehind = tf(slot0)
		slot0_1.paintsgroup = {}

		for slot4 = slot0_1.colorgroupbehind.childCount - 1, 0, -1 do
			table.insert(slot0_1.paintsgroup, slot0_1.colorgroupbehind:GetChild(slot4))
		end
	end)
	setActive(slot0_1.btnShare, not COLORING_ACTIVITY_CUSTOMIZED_BANNED and _.any(slot0_1.colorGroups, function (slot0)
		return slot0:canBeCustomised()
	end))
end

slot0_0.didEnter = function(slot0_1)
	onButton(slot0_1, slot0_1.btnBack, function ()
		if slot0_1.exited then
			return
		end

		slot0_1:uiExitAnimating()
		slot0_1:emit(slot0_0.ON_BACK, nil, 0.3)
	end, SOUND_BACK)
	onButton(slot0_1, slot0_1.btnHelp, function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = i18n("coloring_help_tip")
		})
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.btnShare, function ()
		pg.ShareMgr.GetInstance():Share(pg.ShareMgr.TypeColoring)
	end, SFX_PANEL)
	onNextTick(function ()
		if slot0_1.exited then
			return
		end

		slot0_1:uiStartAnimating()
	end)
	slot0_1:initColoring()
	slot0_1:updatePage()
end

slot0_0.uiStartAnimating = function(slot0)
	slot0.topPanel.anchoredPosition = Vector2(0, slot0.topPanel.rect.height)

	shiftPanel(slot0.topPanel, nil, 0, 0.3, 0, true, true, nil)
end

slot0_0.uiExitAnimating = function(slot0)
	shiftPanel(slot0.topPanel, nil, slot0.topPanel.rect.height, 0.3, 0, true, true, nil)
end

slot0_0.initColoring = function(slot0_1)
	local slot1, slot5
	onButton(slot0_1, slot0_1.btnEraserAll, function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			content = i18n("coloring_erase_all_warning"),
			onYes = function ()
				local slot0
				slot0 = slot0_1.colorGroups[slot0_1.selectedIndex]

				if slot0:canBeCustomised() then
					slot0_1:emit(ColoringMediator.EVENT_COLORING_CLEAR, {
						activityId = slot0_1.activity.id,
						id = slot0.id
					})
				end
			end
		})
	end, SFX_PANEL)

	slot5 = SFX_PANEL

	onButton(slot0_1, slot0_1.arrowDown, function ()
		slot0_1.scrollColor:GetComponent(typeof(ScrollRect)).verticalNormalizedPosition = 0
	end, slot5)

	slot1 = 1

	for slot5 = 1, #slot0_1.colorGroups do
		if slot0_1.colorGroups[slot5]:getState() == ColorGroup.StateColoring then
			slot1 = slot5

			break
		end
	end

	slot1 = Mathf.Min(slot1, #slot0_1.paintsgroup)

	slot0_1:initInteractive()

	slot0_1.selectedIndex = 0
	slot0_1.selectedColorIndex = 0

	triggerButton(slot0_1.paintsgroup[slot1])
end

slot0_0.initInteractive = function(slot0_1)
	for slot4, slot5_1 in pairs(slot0_1.paintsgroup) do
		local slot6_1, slot7_1
		slot6_1 = slot4
		slot7_1 = slot0_1.colorGroups[slot6_1]

		onButton(slot0_1, slot5_1, function ()
			local slot0, slot1
			slot0 = slot7_1:getState()

			if slot0_1.selectedIndex ~= slot6_1 and slot0 ~= ColorGroup.StateLock then
				slot1 = slot0_1.paintsgroup[slot0_1.selectedIndex]

				if slot1 then
					slot1:SetParent(slot0_1.colorgroupbehind)
				end

				slot0_1.selectedIndex = slot6_1

				slot5_1:SetParent(slot0_1.colorgroupfront)
				slot0_1:SelectColoBar(0)
				slot0_1:updateSelectedColoring()
			elseif slot0 == ColorGroup.StateLock then
				pg.TipsMgr.GetInstance():ShowTips(i18n("coloring_lock"))
			end

			slot0_1:updatePage()
		end, SFX_PANEL)
	end

	for slot4_1 = 0, #slot0_1.colorPlates - 1 do
		onButton(slot0_1, slot0_1.colorPlates[slot4_1 + 1], function ()
			local slot0, slot2, slot3
			slot0_1:SelectColoBar(slot4_1 + 1)

			slot0 = slot0_1.colorGroups[slot0_1.selectedIndex]

			if slot0:getState() == ColorGroup.StateColoring and not slot0:canBeCustomised() then
				slot2 = slot0_1.colorItems[slot0:getConfig("color_id_list")[slot0_1.selectedColorIndex]]
				slot2 = slot2 or 0

				if slot2 ~= 0 then
					slot3 = slot0_1:SearchValidDiagonalColoringCells(slot0, slot0_1.selectedColorIndex, slot2)

					if slot3 and #slot3 > 0 then
						slot0_1:emit(ColoringMediator.EVENT_COLORING_CELL, {
							activityId = slot0_1.activity.id,
							id = slot0.id,
							cells = slot3
						})
					end
				elseif not slot0:isAllFill(slot0_1.selectedColorIndex) then
					pg.TipsMgr.GetInstance():ShowTips(i18n("coloring_color_not_enough"))
				end
			end
		end, SFX_PANEL)
	end

	onButton(slot0_1, slot0_1.toggleEraser, function ()
		slot0_1:SelectColoBar(0)
	end, SFX_PANEL)
end

slot0_0.SelectColoBar = function(slot0, slot1)
	local slot3, slot4
	if slot0.selectedColorIndex ~= 0 and slot0.selectedColorIndex ~= slot1 then
		slot3 = slot0.colorPlates[slot0.selectedColorIndex]:Find("icon")
		slot4 = slot3.sizeDelta
		slot4.x = slot1_0
		slot3.sizeDelta = slot4
	end

	slot0.selectedColorIndex = slot1

	if slot0.selectedColorIndex ~= 0 then
		slot3 = slot0.colorPlates[slot0.selectedColorIndex]:Find("icon")
		slot4 = slot3.sizeDelta
		slot4.x = slot2_0
		slot3.sizeDelta = slot4
	end
end

slot0_0.updatePage = function(slot0)
	local slot1, slot7
	for slot4, slot5 in ipairs(slot0.paintsgroup) do
		slot7 = slot0.colorGroups[slot4]:getState()

		setActive(slot5:Find("lock"), slot7 == ColorGroup.StateLock)
		setActive(slot5:Find("get"), slot7 == ColorGroup.StateAchieved)
	end

	slot1 = #slot0.paintsgroup
	slot2 = 0

	for slot6 = slot1, 1, -1 do
		if slot6 ~= slot0.selectedIndex then
			slot0.paintsgroup[slot6]:SetSiblingIndex(slot2)

			slot2 = slot2 + 1
		end
	end

	if getProxy(ColoringProxy):IsALLAchieve() and not IsNil(slot0.paintingCompleted) then
		setActive(slot0.painting, false)
		setActive(slot0.paintingCompleted, true)
	end

	slot0:TryPlayStory()
end

slot0_0.updateSelectedColoring = function(slot0)
	local slot1, slot2, slot3, slot4, slot5
	slot1 = slot0.colorGroups[slot0.selectedIndex]
	slot2 = slot1:getConfig("color_id_list")

	for slot6 = 1, #slot0.colorPlates do
		setText(slot0.colorPlates[slot6]:Find("icon/x/nums"), slot0.colorItems[slot2[slot6]] or 0)
	end

	slot3 = slot1:getConfig("name")

	setText(slot0.title, slot3)
	setActive(slot0.title.parent, slot3 ~= nil)
	setActive(slot0.barExtra, slot1:canBeCustomised())

	slot4 = slot0.scrollColor.sizeDelta
	slot5 = slot1:canBeCustomised() and slot3_0
	slot4.y = slot5 or slot4_0
	slot0.scrollColor.sizeDelta = slot4
	slot0.scrollColor:GetComponent(typeof(ScrollRect)).verticalNormalizedPosition = 1

	setActive(slot0.scrollColor, false)
	setActive(slot0.scrollColor, true)

	slot0.cellSize = slot0:calcCellSize()

	slot0:updateCells()
	slot0:updateLines()
	getProxy(ColoringProxy):SetViewedPage(slot0.selectedIndex or 1)
end

slot0_0.updateCells = function(slot0_1)
	local slot2, slot3, slot4, slot1_1, slot5_1, slot6_1
	slot1_1 = slot0_1.colorGroups[slot0_1.selectedIndex]
	slot2, slot3 = unpack(slot1_1:getConfig("theme"))

	for slot7 = 0, slot2 do
		for slot11 = 0, slot3 do
			slot0_1:updateCell(slot7, slot11)
		end
	end

	slot4 = slot0_1.bg
	slot4 = slot4:GetComponent("EventTriggerListener")

	slot4:RemovePointClickFunc()
	slot4:RemoveBeginDragFunc()
	slot4:RemoveDragFunc()
	slot4:RemoveDragEndFunc()

	slot5_1 = false

	slot4:AddPointClickFunc(function (slot0, slot1)
		local slot2, slot5, slot3_2, slot4_2
		if not slot1_1:canBeCustomised() then
			return
		end

		if slot5_1 then
			return
		end

		slot2 = LuaHelper.ScreenToLocal(slot0_1.bg, slot1.position, GameObject.Find("UICamera"):GetComponent(typeof(Camera)))
		slot3_2 = math.floor(-slot2.y / slot0_1.cellSize.y)
		slot4_2 = math.floor(slot2.x / slot0_1.cellSize.x)

		if slot1_1:getState() == ColorGroup.StateColoring then
			slot5 = function()
				slot0_1:emit(ColoringMediator.EVENT_COLORING_CELL, {
					activityId = slot0_1.activity.id,
					id = slot1_1.id,
					cells = slot0_1:searchColoringCells(slot1_1, slot3_2, slot4_2, slot0_1.selectedColorIndex)
				})
			end

			if not slot1_1:canBeCustomised() then
				return
			elseif slot0_1.selectedColorIndex == 0 and not slot1_1:hasFill(slot3_2, slot4_2) then
				return
			end

			slot5()
		end
	end)
	slot4:AddBeginDragFunc(function ()
		slot5_1 = false
	end)

	slot6_1 = Vector2.New(slot0_1.bg.rect.width / UnityEngine.Screen.width, slot0_1.bg.rect.height / UnityEngine.Screen.height)

	slot4:AddDragFunc(function (slot0, slot1)
		local slot2
		slot5_1 = true

		if not IsUnityEditor then
			slot0_1.zoom.enabled = Input.touchCount == 2
		end

		if IsUnityEditor or not slot0_1.zoom.enabled then
			slot2 = slot0_1.bg.anchoredPosition
			slot2.x = slot2.x + slot1.delta.x * slot6_1.x
			slot2.x = math.clamp(slot2.x, -slot0_1.bg.rect.width * (slot0_1.bg.localScale.x - 1), 0)
			slot2.y = slot2.y + slot1.delta.y * slot6_1.y
			slot2.y = math.clamp(slot2.y, 0, slot0_1.bg.rect.height * (slot0_1.bg.localScale.y - 1))
			slot0_1.bg.anchoredPosition = slot2
		end
	end)
	slot4:AddDragEndFunc(function ()
		slot5_1 = false
	end)
end

slot0_0.updateCell = function(slot0, slot1, slot2)
	local slot3, slot4, slot6, slot7, slot8, slot9, slot10
	slot3 = slot0.colorGroups[slot0.selectedIndex]
	slot4 = slot3:getCell(slot1, slot2)
	slot5 = slot3:getFill(slot1, slot2)
	slot6 = slot3:getState()

	if slot6 == ColorGroup.StateFinish or slot6 == ColorGroup.StateAchieved then
		slot5 = slot4
	end

	slot7 = slot1 .. "_" .. slot2
	slot8 = slot0.cells:Find(slot7)

	if slot4 or slot5 then
		slot8 = slot8 or cloneTplTo(slot0.cell, slot0.cells, slot7)
		slot8.sizeDelta = slot0.cellSize
		slot8.anchoredPosition = Vector2((slot5 or slot4).column * slot0.cellSize.x, -((slot5 or slot4).row * slot0.cellSize.y))
		slot9 = slot8:Find("image")
		slot10 = slot8:Find("text")

		if slot5 then
			setImageColor(slot9, slot3.colors[slot5.type])
		else
			setText(slot10, string.char(string.byte("A") + slot4.type - 1))
		end

		setActive(slot9, slot5)
		setActive(slot10, not slot5)
		setActive(slot8, true)
	elseif slot8 then
		setActive(slot8, false)
	end
end

slot0_0.calcCellSize = function(slot0)
	slot2, slot3 = unpack(slot0.colorGroups[slot0.selectedIndex]:getConfig("theme"))
	slot4 = slot0.bg.rect

	return Vector2.New(slot4.width / slot3, slot4.height / slot2)
end

slot0_0.updateLines = function(slot0)
	local slot8, slot9
	slot2, slot3 = unpack(slot0.colorGroups[slot0.selectedIndex]:getConfig("theme"))

	for slot7 = 1, slot3 - 1 do
		slot8 = "column_" .. slot7
		slot9 = slot0.lines:Find(slot8)
		slot9 = slot9 or cloneTplTo(slot0.line, slot0.lines, slot8)
		slot9.sizeDelta = Vector2.New(1, slot0.lines.rect.height)
		slot9.anchoredPosition = Vector2.New(slot7 * slot0.cellSize.x - 0.5, 0)
	end

	for slot7 = 1, slot2 - 1 do
		slot8 = "row_" .. slot7
		slot9 = slot0.lines:Find(slot8)
		slot9 = slot9 or cloneTplTo(slot0.line, slot0.lines, slot8)
		slot9.sizeDelta = Vector2.New(slot0.lines.rect.width, 1)
		slot9.anchoredPosition = Vector2.New(0, -(slot7 * slot0.cellSize.y - 0.5))
	end
end

slot0_0.searchColoringCells = function(slot0, slot1_1, slot2, slot3, slot4)
	local slot5, slot7, slot8, slot11
	slot5 = {
		row = slot2,
		column = slot3,
		color = slot4
	}

	if slot1_1:canBeCustomised() then
		return {
			slot5
		}
	else
		local slot9_1, slot10_1
		slot7 = slot0.colorItems[slot1_1:getConfig("color_id_list")[slot4]]
		slot8 = {}
		slot9_1 = {}
		slot10_1 = {
			slot5
		}
		slot11 = {
			{
				row = -1,
				column = 0
			},
			{
				row = 1,
				column = 0
			},
			{
				row = 0,
				column = -1
			},
			{
				row = 0,
				column = 1
			},
			{
				row = -1,
				column = -1
			},
			{
				row = -1,
				column = 1
			},
			{
				row = 1,
				column = -1
			},
			{
				row = 1,
				column = 1
			}
		}

		while #slot10_1 > 0 and slot7 > 0 do
			local slot12_1
			slot12_1 = table.remove(slot10_1, 1)

			if not slot1_1:hasFill(slot12_1.row, slot12_1.column) and slot12_1.color == slot4 then
				table.insert(slot8, slot12_1)

				slot7 = slot7 - 1

				_.each(slot11, function (slot0)
					local slot1_2
					slot1_2 = slot1_1:getCell(slot0.row + slot12_1.row, slot0.column + slot12_1.column)

					if slot1_2 and not (_.any(slot10_1, function (slot0)
						return slot0.row == slot1_2.row and slot0.column == slot1_2.column
					end) or _.any(slot9_1, function (slot0)
						return slot0.row == slot1_2.row and slot0.column == slot1_2.column
					end)) then
						table.insert(slot10_1, {
							row = slot1_2.row,
							column = slot1_2.column,
							color = slot1_2.type
						})
					end
				end)
			end

			table.insert(slot9_1, slot12_1)
		end

		return slot8
	end
end

slot0_0.SearchValidDiagonalColoringCells = function(slot0, slot1_1, slot2_1, slot3_1)
	local slot6, slot4_1
	assert(slot1_1)

	slot4_1 = {}

	if slot1_1:getState() ~= ColorGroup.StateColoring or slot1_1:canBeCustomised() or slot3_1 == 0 then
		return slot4_1
	else
		local slot5_1, slot7_1, slot8_1
		slot5_1, slot6 = slot1_1:GetAABB()
		slot7_1 = slot6.x - slot5_1.x
		slot8_1 = slot6.y - slot5_1.y;

		(function ()
			local slot0, slot9, slot10, slot11, slot12, slot13
			slot0 = slot7_1 + slot8_1

			for slot4 = 0, slot0 do
				for slot8 = 0, slot4 do
					slot9 = slot4 - slot8
					slot10 = slot8

					if slot9 <= slot7_1 and slot10 <= slot8_1 then
						slot11 = slot10 + slot5_1.y
						slot12 = slot9 + slot5_1.x
						slot13 = slot1_1:getCell(slot11, slot12)

						if slot13 and slot13.type == slot2_1 and not slot1_1:getFill(slot11, slot12) then
							table.insert(slot4_1, {
								row = slot11,
								column = slot12,
								color = slot2_1
							})

							if slot3_1 <= #slot4_1 then
								return
							end
						end
					end
				end
			end
		end)()

		return slot4_1
	end
end

slot0_0.TryPlayStory = function(slot0)
	local slot2_1
	slot2_1 = slot0.selectedIndex

	table.SerialIpairsAsync({}, function (slot0, slot1, slot2)
		if slot0 <= slot2_1 and slot1 then
			pg.NewStoryMgr.GetInstance():Play(slot1, slot2)
		else
			slot2()
		end
	end)
end

slot0_0.onBackPressed = function(slot0)
	pg.CriMgr.GetInstance():PlaySoundEffect_V3(SFX_CANCEL)
	triggerButton(slot0.btnBack)
end

slot0_0.willExit = function(slot0)
	PoolMgr.GetInstance():ReturnUI(slot0.coloringUIGroupName, slot0.colorgroupbehind)
end

return slot0_0
