local slot0, slot1_0, slot2_0
slot0 = class("AgoraDebugMap", import("Mod.Island.Core.View.IslandBaseOpView"))
slot1_0 = Color.New(1, 0, 0, 1)
slot2_0 = Color.New(0, 1, 0, 1)

slot0.GetUIName = function(slot0)
	return "IslandAgoraDebugUI"
end

slot0.OnInit = function(slot0, slot1)
	slot0._go = slot1

	setParent(slot1, pg.UIMgr.GetInstance().UIMain)

	slot0.tpl = slot1.transform:Find("Image")
	slot0.items = {}
	slot0.isInited = false

	slot0:GenMap(slot0.view.agora.map)
end

slot0.GenMap = function(slot0_1, slot1_1)
	local slot2, slot3_1
	slot2 = {}
	slot3_1 = 0

	for slot7_1, slot8 in pairs(slot1_1) do
		for slot12_1, slot13_1 in pairs(slot8) do
			table.insert(slot2, function (slot0)
				slot3_1 = slot3_1 + 1

				if slot0_1.exited then
					slot0()

					return
				end

				slot0_1:CreateItem({
					position = Vector2(slot7_1, slot12_1),
					flag = slot13_1
				})

				if slot3_1 % 50 == 0 then
					onNextTick(slot0)
				else
					slot0()
				end
			end)
		end
	end

	seriesAsync(slot2, function ()
		slot0_1.isInited = true

		slot0_1:FlushAll(slot1_1)
	end)
end

slot0.FlushAll = function(slot0, slot1)
	for slot5, slot6 in pairs(slot1) do
		for slot10, slot11 in pairs(slot6) do
			slot0:UpdateItem(Vector2(slot5, slot10), slot11)
		end
	end
end

slot0.CreateItem = function(slot0, slot1)
	local slot2
	slot2 = cloneTplTo(slot0.tpl, slot0.tpl.transform.parent)
	slot2.name = slot1.position.x .. "_" .. slot1.position.y
	slot3 = Vector3(10, 10, 0)
	slot2.transform.localPosition = Vector3(slot1.position.x * slot3.x, slot1.position.y * slot3.y, 0)

	if not slot0.items[slot1.position.x] then
		slot0.items[slot1.position.x] = {}
	end

	slot0.items[slot1.position.x][slot1.position.y] = slot2
end

slot0.UpdateItem = function(slot0, slot1, slot2)
	local slot4, slot5
	if not slot0.isInited then
		return
	end

	slot4 = slot0.items[slot1.x][slot1.y]:GetComponent(typeof(Image))
	slot5 = slot2 and slot2_0
	slot4.color = slot5 or slot1_0
end

slot0.OnDestroy = function(slot0)
	slot0.exited = true
end

return slot0
