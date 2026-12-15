local slot0_0
slot0_0 = class("IslandTechTreePanel", import("view.base.BaseSubView"))
slot0_0.VIEW_PADDING = 200
slot0_0.ELEMENT_SIZE = {
	x = 410,
	y = 180
}
slot0_0.LINE_TYPE = {
	C2 = 3,
	S = 1,
	C1 = 2
}
slot0_0.DEFAULT_MAX_Y = 10
slot0_0.EDGE_X = 2
slot0_0.EDGE_Y = 1
slot0_0.FocusPriorities = {
	IslandTechnology.STATUS.RECEIVE,
	IslandTechnology.STATUS.STUDYING,
	IslandTechnology.STATUS.NORMAL,
	IslandTechnology.STATUS.LOCK,
	IslandTechnology.STATUS.FINISHED
}

slot0_0.getUIName = function(slot0)
	return "IslandTechTreePanel"
end

slot0_0.OnLoaded = function(slot0)
	local slot1
	slot0.treeView = slot0._tf:Find("view")
	slot0.showContent = slot0.treeView:Find("content")
	slot0.debugContainer = slot0.showContent:Find("debug")
	slot0.itemUIList = UIItemList.New(slot0.showContent:Find("items"), slot0.showContent:Find("items/tpl"))
	slot1 = slot0.showContent
	slot0.lineContainer = slot1:Find("lines")
	slot0.lineTpls = {
		[slot0_0.LINE_TYPE.S] = slot0._tf:Find("line_tpls/s"),
		[slot0_0.LINE_TYPE.C1] = slot0._tf:Find("line_tpls/c1"),
		[slot0_0.LINE_TYPE.C2] = slot0._tf:Find("line_tpls/c2")
	}
end

slot0_0.OnInit = function(slot0_1)
	local slot1, slot6
	slot1 = slot0_1.itemUIList

	slot1:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			slot0_1:UpdateItem(slot1, slot2)
		end
	end)

	slot0_1.lineDatas = {}
	slot0_1.displays = pg.island_technology_template.get_id_list_by_tech_belong[slot0_1.contextData.type]
	slot0_1.maxY = 0
	slot0_1.maxX = 0

	for slot4, slot5 in ipairs(slot0_1.displays) do
		slot6 = pg.island_technology_template[slot5].axis
		slot0_1.maxX = math.max(slot0_1.maxX, slot6[1])
		slot0_1.maxY = math.max(slot0_1.maxY, slot6[2])
	end

	slot0_1.maxX = slot0_1.maxX + slot0_0.EDGE_X
	slot0_1.maxY = math.max(slot0_0.DEFAULT_MAX_Y, slot0_1.maxY + slot0_0.EDGE_Y)
end

slot0_0.UpdateItem = function(slot0_1, slot1, slot2_1)
	local slot3, slot6, slot4_1, slot5_1
	slot3 = slot0_1.displays[slot1 + 1]
	slot2_1.name = slot3
	slot4_1 = slot0_1.techAgency:GetTechnology(slot3)

	setAnchoredPosition(slot2_1, slot0_1:GetPositionById(slot4_1.id))
	setActive(slot2_1:Find("selected"), false)
	slot0_0.SetTechName(slot2_1:Find("name"), slot4_1:getConfig("tech_name"))

	slot5_1 = slot4_1:GetStatus()
	slot6 = slot5_1 == IslandTechnology.STATUS.FINISHED

	setTextColor(slot2_1:Find("name/Text"), Color.NewHex(slot6 and "1b3650" or "ffffff"))
	setTextColor(slot2_1:Find("name/ScrollText"), Color.NewHex(slot6 and "1b3650" or "ffffff"))
	LoadImageSpriteAsync("island/IslandTechnology/" .. slot4_1:getConfig("tech_icon"), "", slot2_1:Find("icon"), true)
	setImageColor(slot2_1:Find("icon"), Color.NewHex(slot6 and "455a81" or "ffffff"))
	setActive(slot2_1:Find("icon"), slot5_1 ~= IslandTechnology.STATUS.STUDYING and slot5_1 ~= IslandTechnology.STATUS.RECEIVE)
	eachChild(slot2_1:Find("back"), function (slot0)
		setActive(slot0, slot0.name == slot5_1)
	end)
	setActive(slot2_1:Find("back/normal"), not slot6 and slot5_1 ~= IslandTechnology.STATUS.STUDYING)
	eachChild(slot2_1:Find("front"), function (slot0)
		setActive(slot0, slot0.name == slot5_1)
	end)
	onButton(slot0_1, slot2_1, function ()
		existCall(slot0_1.contextData.onItemClick, slot4_1.id, slot0_1._tf:InverseTransformPoint(slot2_1.position))
	end, SFX_PANEL)
end

slot0_0.Show = function(slot0)
	slot0.super.Show(slot0)
	slot0:Flush()
	slot0:AutoFocus()
end

slot0_0.Flush = function(slot0)
	slot0.techAgency = getProxy(IslandProxy):GetIsland():GetTechnologyAgency()

	if not slot0.idx2pos then
		slot0:InitTreeCS(slot0.maxX, slot0.maxY)
	end

	slot0.itemUIList:align(#slot0.displays)
end

slot0_0.InitTreeCS = function(slot0, slot1, slot2)
	local slot6, slot7
	slot0.gridSize = {
		x = slot0_0.ELEMENT_SIZE.x / 2,
		y = slot0_0.ELEMENT_SIZE.y / 2
	}
	slot7 = slot0_0.VIEW_PADDING
	slot6 = slot0.gridSize.y * slot2

	setSizeDelta(slot0.showContent, {
		x = slot0.gridSize.x * slot1 + slot7,
		y = slot6
	})

	slot0.idx2pos = {}

	for slot6, slot7 in pairs(slot0:GetTechTreeLineData()) do
		for slot11, slot12 in ipairs(slot7) do
			slot0:UpdateLineTpl(slot6, slot12)
		end
	end
end

slot0_0.GetPositionById = function(slot0, slot1)
	slot2 = pg.island_technology_template[slot1].axis

	return {
		x = slot0.gridSize.x * slot2[1],
		y = -slot0.gridSize.y * slot2[2]
	}
end

slot0_0.UpdateLineTpl = function(slot0, slot1, slot2)
	local slot3, slot4, slot5, slot6, slot7, slot9
	slot3 = slot0:GetPositionById(slot1)
	slot4 = slot0:GetPositionById(slot2)
	slot5 = slot0:GetLineOutPutPos(slot3)
	slot6 = slot0:GetLineInPutPos(slot4)

	if slot3.y == slot4.y then
		slot7 = cloneTplTo(slot0.lineTpls[slot0_0.LINE_TYPE.S], slot0.lineContainer)

		setLocalPosition(slot7, slot5)
		setSizeDelta(slot7, {
			x = slot6.x - slot5.x,
			y = slot7.sizeDelta.y
		})
	else
		slot7 = math.abs(slot6.y - slot5.y)
		slot9 = cloneTplTo(slot0.lineTpls[slot7 <= slot0_0.ELEMENT_SIZE.y / 2 and slot0_0.LINE_TYPE.C1 or slot0_0.LINE_TYPE.C2], slot0.lineContainer)

		setLocalScale(slot9, {
			y = slot3.y < slot4.y and -1 or 1
		})
		setLocalPosition(slot9, slot5)
		setSizeDelta(slot9, {
			x = slot6.x - slot5.x,
			y = slot7 + 6
		})
	end
end

slot0_0.GetLineOutPutPos = function(slot0, slot1)
	return {
		x = slot1.x + 205,
		y = slot1.y
	}
end

slot0_0.GetLineInPutPos = function(slot0, slot1)
	return {
		x = slot1.x - 210,
		y = slot1.y
	}
end

slot0_0.GetTechTreeLineData = function(slot0)
	local slot1, slot2, slot9
	slot1 = pg.island_technology_template
	slot2 = {}

	for slot6, slot7 in ipairs(slot1.get_id_list_by_tech_belong[slot0.contextData.type]) do
		slot9 = {}

		for slot13, slot14 in ipairs(slot1[slot7].sys_unlock) do
			if slot14[1] == IslandTechnology.UNLOCK_TYPE.FINISH_TECHNOLOGY then
				table.insert(slot9, slot14[2])
			end
		end

		for slot13, slot14 in ipairs(slot9) do
			assert(slot1[slot14], slot7 .. "科研配置了不存在的前置科研id: " .. slot14)

			if slot1[slot14].tech_belong == slot0.contextData.type then
				if not slot2[slot14] then
					slot2[slot14] = {}
				end

				if not table.contains(slot2[slot14], slot7) then
					table.insert(slot2[slot14], slot7)
				end
			end
		end
	end

	return slot2
end

slot0_0.AutoFocus = function(slot0)
	scrollTo(slot0.treeView, math.max(slot0:GetPositionById(slot0:GetFocusTechId()).x - slot0_0.ELEMENT_SIZE.x / 2, 0) / slot0.showContent.rect.width, 0)
end

slot0_0.GetFocusTechId = function(slot0_1)
	local slot1, slot7
	slot1 = {}

	for slot5, slot6 in ipairs(slot0_1.displays) do
		slot7 = slot0_1.techAgency:GetTechnology(slot6):GetStatus()

		if not slot1[slot7] then
			slot1[slot7] = {}
		end

		table.insert(slot1[slot7], slot6)
	end

	for slot5, slot6 in ipairs(slot0_0.FocusPriorities) do
		slot7 = slot1[slot6]

		if slot7 and #slot7 > 0 then
			table.sort(slot7, CompareFuncs({
				function (slot0)
					return slot0_1:GetPositionById(slot0).x
				end,
				function (slot0)
					return slot0
				end
			}))

			return slot7[1]
		end
	end

	return slot0_1.displays[1]
end

slot0_0.OnDestroy = function(slot0)
end

slot0_0.SetTechName = function(slot0, slot1)
	local slot2
	slot2 = GetPerceptualSize(slot1)
	GetComponent(slot0:Find("Text"), typeof(Text)).fontSize = slot2 > 8 and 28 or 32

	setActive(slot0:Find("Text"), slot2 <= 10)
	setActive(slot0:Find("ScrollText"), slot2 > 10)

	if slot2 > 10 then
		setScrollText(slot0:Find("ScrollText"), slot1)
	else
		setText(slot0:Find("Text"), slot1)
	end
end

return slot0_0
