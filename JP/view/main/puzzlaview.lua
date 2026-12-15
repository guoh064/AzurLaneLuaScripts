local slot0, slot1_0, slot2_0, slot3_0, slot4_0, slot5_0, slot6_0, slot7_0, slot8_0, slot9_0, slot10_0
slot0 = class("PuzzlaView")
slot1_0 = 0.3
slot2_0 = 0
slot3_0 = 5
slot4_0 = 4
slot5_0 = 4
slot6_0 = {
	3,
	3,
	2,
	4,
	2,
	4,
	2,
	3,
	1,
	3,
	2,
	4,
	1,
	4,
	1,
	3,
	2,
	2,
	3,
	1,
	4,
	1,
	1,
	3,
	3,
	2,
	4,
	4,
	2,
	2,
	3,
	1,
	4,
	1,
	1,
	3,
	2,
	4,
	2,
	4,
	2,
	3,
	3,
	3,
	1,
	4,
	2,
	3,
	1,
	4,
	1,
	3,
	1,
	4,
	2,
	2,
	3,
	1,
	1,
	4,
	2,
	4,
	2,
	3,
	3,
	1,
	4,
	2,
	2,
	3,
	1,
	4,
	4,
	2,
	4,
	1,
	1,
	1,
	3,
	3,
	3,
	2,
	4,
	4,
	2,
	2,
	4,
	1,
	1,
	1,
	3,
	3,
	2,
	4,
	4,
	1,
	3,
	2,
	2,
	2,
	1,
	1,
	1,
	4
}
slot7_0 = true
slot8_0 = {
	"BOTTOM",
	"TOP",
	"LEFT",
	"RIGHT"
}
slot9_0 = {
	TOP = 2,
	BOTTOM = 1,
	LEFT = 3,
	RIGHT = 4
}
slot10_0 = {
	BOTTOM = 2,
	TOP = 1,
	LEFT = 4,
	RIGHT = 3
}

slot0.Ctor = function(slot0, slot1, slot2)
	pg.DelegateInfo.New(slot0)

	slot0.showDesc = slot1.descs
	slot0.openlist = slot1.list
	slot0._go = slot1.go
	slot0._tf = tf(slot0._go)
	slot0.fetch = slot1.fetch

	slot0:load(slot1.bg, slot2)

	slot0.onFinish = nil
end

slot0.load = function(slot0, slot1, slot2)
	local slot3
	slot0.puzzlaHeight = 0
	slot0.puzzlaWidth = 0
	slot0.startPosition = Vector2(0, 0)
	slot0.totalCount = slot4_0 * slot5_0
	slot0.pics = {}

	for slot6 = 1, slot0.totalCount do
		slot0.pics[slot6] = GetSpriteFromAtlas("puzzla/" .. slot1, "pic_" .. slot6)
	end

	if #slot0.pics > 0 then
		slot3 = slot0.pics[1]
		slot0.puzzlaWidth = slot3.rect.width * slot4_0
		slot0.puzzlaHeight = slot3.rect.height * slot5_0
		slot0.startPosition = Vector2(slot0.puzzlaWidth / 2, slot0.puzzlaHeight / 2)

		slot0:init()
	end

	if slot2 then
		slot2()
	end
end

slot0.init = function(slot0)
	local slot1, slot6, slot11, slot12, slot13
	slot0.puzzlaItems = {}
	slot1 = 1

	for slot5 = 1, slot4_0 do
		slot6 = {}

		for slot10 = 1, slot5_0 do
			slot11 = table.contains(slot0.openlist, slot1)
			slot12 = nil

			if not slot11 and slot0.showDesc[slot1] then
				slot12 = slot0.showDesc[slot1]
			end

			slot13 = slot0:createItem(slot0.pics[slot1], Vector2(slot10, slot5), slot1, slot11, slot12)

			slot13:setLocalPosition(Vector2((slot10 - 1) * slot13.width - slot0.startPosition.x, slot0.startPosition.y + (slot5 - 1) * slot13.height * -1))
			table.insert(slot6, slot13)

			slot1 = slot1 + 1
		end

		table.insert(slot0.puzzlaItems, slot6)
	end

	if slot0.fetch then
		slot0.blockEvent = true

		slot0:getBlockItem():setHightLight()

		return
	end

	if slot7_0 and #slot6_0 > 0 then
		slot0:disorganizePuzzla(slot6_0)
	else
		slot0:disorganizePuzzla()
	end
end

slot0.createItem = function(slot0_1, slot1, slot2, slot3, slot4, slot5)
	local slot6, slot7_1
	slot6 = GameObject(slot2.x .. "-" .. slot2.y)

	slot6:AddComponent(typeof(Image))
	SetParent(slot6, slot0_1._tf)

	slot7_1 = PuzzlaItem.New(slot6, slot3, slot4, slot5)

	slot7_1:update(slot1, slot2, slot3 == slot0_1.totalCount)
	onButton(slot0_1, slot7_1._go, function ()
		if slot0_1.blockEvent then
			return
		end

		slot0_1:checkSurround(slot7_1)
	end, SFX_PANEL)

	return slot7_1
end

slot0.checkSurround = function(slot0, slot1)
	local slot3
	slot3 = slot0:getBlockItemByPositions(slot1:getSurroundPosition())

	if slot3 then
		slot0:swop(slot1, slot3)
	end
end

slot0.swop = function(slot0, slot1, slot2)
	local slot6, slot7, slot8
	slot3 = slot2:getPosition()
	slot4 = slot1:getPosition()
	slot6 = slot1:getCurrIndex()
	slot7 = slot2:getLocalPosition()
	slot8 = slot1:getLocalPosition()

	slot1:setPosition(slot3, slot2:getCurrIndex())
	slot2:setPosition(slot4, slot6)

	slot0.puzzlaItems[slot4.y][slot4.x] = slot2
	slot0.puzzlaItems[slot3.y][slot3.x] = slot1

	slot2:setLocalPosition(slot8)
	slot1:setLocalPosition(slot7)

	if slot0:isFinish() then
		slot0.blockEvent = true

		slot2:setHightLight()

		if slot0.onFinish then
			slot0.onFinish()
		end
	else
		slot2:setBlock()
	end
end

slot0.getBlockItemByPositions = function(slot0, slot1)
	slot2 = nil

	for slot6, slot7 in ipairs(slot1) do
		if slot0:isValidPosition(slot7) and slot0:isBlockItem(slot7) then
			slot2 = slot0:getItemByPosition(slot7)

			break
		end
	end

	return slot2
end

slot0.isBlockItem = function(slot0, slot1)
	return slot0:getItemByPosition(slot1):isBlock()
end

slot0.getItemByPosition = function(slot0, slot1)
	assert(slot0.puzzlaItems[slot1.y], "position y" .. slot1.y)

	return slot0.puzzlaItems[slot1.y][slot1.x]
end

slot0.isValidPosition = function(slot0, slot1)
	if slot1.x > 0 and slot1.y > 0 and slot1.x <= slot4_0 and slot1.y <= slot5_0 then
		return true
	end

	return false
end

slot0.printTable = function(slot0)
	local slot6
	for slot4, slot5 in ipairs(slot0.puzzlaItems) do
		slot6 = ""

		for slot10, slot11 in ipairs(slot5) do
			slot6 = slot6 .. slot4 .. "-" .. slot10 .. "-" .. slot11:getCurrIndex() .. " "
		end

		print(slot6)
	end
end

slot0.disorganizePuzzla = function(slot0_1, slot1)
	local slot7, slot2_1
	slot0_1.paths = {}

	slot2_1 = function()
	end

	if slot1 and #slot1 > 0 then
		slot0_1:orderDisorganize(slot1, slot2_0, function (slot0)
			slot0_1.paths = slot0

			slot2_1()
		end)
	else
		for slot6 = 1, slot3_0 do
			slot7 = slot0_1:disorganizeStep()

			table.insert(slot0_1.paths, slot7)

			slot0_1.prevDir = slot10_0[slot7]
		end

		slot2_1()
	end
end

slot0.disorganizeStep = function(slot0_1)
	local slot1, slot2, slot4, slot6
	slot1 = slot0_1:getBlockItem()

	slot2 = function(slot0)
		if slot0_1.prevDir then
			return slot0_1.prevDir == slot0
		end

		return false
	end

	slot4 = {}

	for slot8, slot9 in ipairs(slot1:getSurroundPosition()) do
		if slot0_1:isValidPosition(slot9) and not slot2(slot8) then
			table.insert(slot4, {
				pos = slot9,
				dir = slot8_0[slot8]
			})
		end
	end

	slot6 = slot4[math.random(1, #slot4)]

	slot0_1:swop(slot0_1:getItemByPosition(slot6.pos), slot1)

	return slot6.dir
end

slot0.printPaths = function(slot0)
	local slot1, slot2, slot3
	slot1 = ""
	slot2 = ipairs
	slot3 = slot0.paths or {}

	for slot5, slot6 in slot2(slot3) do
		slot1 = slot1 .. slot9_0[slot6] .. ","
	end

	print(slot1)
end

slot0.decodePuzzla = function(slot0, slot1)
	local slot2, slot3, slot4, slot9
	slot2 = {}
	slot3 = ipairs
	slot4 = slot1 or {}

	for slot6, slot7 in slot3(slot4) do
		slot9 = slot8_0[slot10_0[slot7]]

		table.insert(slot2, 1, {
			dir = slot9,
			index = slot9_0[slot9]
		})
	end

	return slot2
end

slot0.aotuDecode = function(slot0)
	local slot2
	slot2 = {}

	for slot6, slot7 in ipairs(slot0:decodePuzzla(slot0.paths)) do
		table.insert(slot2, slot7.index)
	end

	slot0:revertPuzzla(slot2)
end

slot0.printDecode = function(slot0)
	local slot2
	slot2 = ""

	for slot6, slot7 in ipairs(slot0:decodePuzzla(slot0.paths)) do
		slot2 = slot2 .. " - " .. slot7.dir
	end

	print(slot2)
end

slot0.revertPuzzla = function(slot0, slot1)
	slot0:orderDisorganize(slot1, slot1_0)
end

slot0.getBlockItem = function(slot0)
	slot1 = nil

	for slot5, slot6 in ipairs(slot0.puzzlaItems) do
		for slot10, slot11 in ipairs(slot6) do
			if slot11:isBlock() then
				slot1 = slot11

				break
			end
		end
	end

	return slot1
end

slot0.orderDisorganize = function(slot0_1, slot1, slot2_1, slot3_1)
	local slot6, slot4_1, slot5_1, slot7_1
	slot4_1 = {}
	slot0_1.blockEvent = true
	slot5_1 = slot0_1:getBlockItem()
	slot6 = {}

	slot7_1 = function(slot0)
		slot0_1:swop(slot0_1:getItemByPosition(slot5_1:getSurroundPosition()[slot0]), slot5_1)
		table.insert(slot4_1, slot8_0[slot0])
	end

	for slot11, slot12_1 in ipairs(slot1) do
		table.insert(slot6, function (slot0_2)
			if slot2_1 == 0 then
				slot7_1(slot12_1)
				slot0_2()
			else
				slot0_1:removeTimer()

				slot0_1.delayTimer = Timer.New(function ()
					slot0_1:removeTimer()
					slot7_1(slot12_1)
					slot0_2()
				end, slot2_1, 1)

				slot0_1.delayTimer:Start()
			end
		end)
	end

	seriesAsync(slot6, function ()
		slot0_1.blockEvent = nil

		if slot3_1 then
			slot3_1(slot4_1)
		end
	end)
end

slot0.isFinish = function(slot0)
	for slot4, slot5 in ipairs(slot0.puzzlaItems) do
		for slot9, slot10 in ipairs(slot5) do
			assert(isa(slot10, PuzzlaItem), "item should instance of PuzzlaItem")

			if not slot10:isRestoration() then
				return false
			end
		end
	end

	return true
end

slot0.removeTimer = function(slot0)
	if slot0.delayTimer then
		slot0.delayTimer:Stop()

		slot0.delayTimer = nil
	end
end

slot0.dispose = function(slot0)
	pg.DelegateInfo.Dispose(slot0)
	slot0:removeTimer()
end

return slot0
