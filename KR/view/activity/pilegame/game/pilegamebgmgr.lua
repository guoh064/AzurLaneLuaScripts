local slot0_0
slot0_0 = class("PileGameBgMgr")
slot0_0.bgMaps = {
	"1",
	"2",
	"3",
	"4",
	"5",
	"6",
	"7",
	"8",
	"9",
	"10",
	"11",
	"12"
}
slot0_0.effects = {
	nil,
	"diediele_1yanhua",
	nil,
	"diediele_2liuxin",
	"diediele_2liuxin",
	[12.0] = "diediele_3xinxin"
}

slot0_0.Ctor = function(slot0, slot1)
	slot0.tr = slot1
end

slot0_0.GetLoader = function(slot0)
	return pg.AutoLoaderMgr.GetInstance():GetBaseLoader()
end

slot0_0.Init = function(slot0_1, slot1_1)
	local slot2
	slot0_1.list = {
		slot0_1.tr:Find("Image1"),
		slot0_1.tr:Find("Image2"),
		slot0_1.tr:Find("Image3")
	}
	slot0_1.names = {}
	slot0_1.requestDic = {}
	slot2 = {}

	for slot6_1 = 1, 2 do
		setActive(slot0_1.list[slot6_1], false)
		table.insert(slot2, function (slot0_2)
			local slot1
			slot1 = slot0_1:GetBg(slot6_1)

			slot0_1:LoadImage(slot1, function (slot0)
				setActive(slot0_1.list[slot6_1], true)

				slot0_1.list[slot6_1]:GetComponent(typeof(Image)).sprite = slot0

				slot0_2()
			end)

			slot0_1.names[slot0_1.list[slot6_1]] = slot1

			slot0_1:LoadEffect(slot1, slot0_1.list[slot6_1])
		end)
	end

	seriesAsync(slot2, function ()
		local slot0, slot6
		slot0 = 0

		for slot4, slot5 in ipairs(slot0_1.list) do
			slot6 = slot0_1.list[slot4 - 1]

			if slot6 then
				slot0 = slot0 + slot6.rect.height
			end

			setAnchoredPosition(slot5, {
				z = 0,
				x = 0,
				y = slot0
			})
		end

		slot1_1()
	end)
end

slot0_0.DoMove = function(slot0, slot1)
	local slot2
	slot2 = nil

	for slot6, slot7 in ipairs(slot0.list) do
		if slot7 then
			slot2 = slot2 or slot6

			setAnchoredPosition(slot7, {
				y = getAnchoredPosition(slot7).y - slot1
			})
		end
	end

	slot0:DoCheck(slot2)
end

slot0_0.DoCheck = function(slot0, slot1)
	local slot2, slot4, slot7, slot3_1
	slot2 = slot0.list[slot1]
	slot3_1 = slot0.list[slot1 + 2]
	slot4 = getAnchoredPosition(slot2)

	if slot4.y + slot2.rect.height + slot0.list[slot1 + 1].rect.height - slot0.tr.rect.height >= 50 then
		local slot6_1
		slot6_1 = slot3_1:GetComponent(typeof(Image))
		slot7 = slot0:GetBg(slot1 + 2)

		if slot0.names[slot3_1] ~= slot7 then
			slot0:LoadImage(slot7, function (slot0)
				setActive(slot3_1, true)

				slot6_1.sprite = slot0

				slot6_1:SetNativeSize()
			end)
			slot0:LoadEffect(slot7, slot3_1)

			slot0.names[slot3_1] = slot7
		end
	end

	if slot2.rect.height <= math.abs(slot4.y) then
		slot2:GetComponent(typeof(Image)).sprite = nil
		slot0.names[slot2] = nil

		slot2:SetAsFirstSibling()

		slot0.list[slot1 + 3] = slot2
		slot0.list[slot1] = false

		setAnchoredPosition(slot2, {
			y = getAnchoredPosition(slot3_1).y + slot3_1.rect.height
		})
		slot0:ReturnEffect(slot2)
	end
end

slot0_0.GetBg = function(slot0, slot1)
	return slot0_0.bgMaps[slot1] or slot0_0.bgMaps[#slot0_0.bgMaps]
end

slot0_0.LoadImage = function(slot0, slot1, slot2_1)
	LoadSpriteAsync("clutter/bg" .. slot1, nil, function (slot0)
		slot2_1(slot0)
	end)
end

slot0_0.LoadEffect = function(slot0, slot1, slot2_1)
	local slot4, slot7, slot3_1
	slot3_1 = slot0_0.effects[tonumber(slot1)]

	if slot3_1 then
		if slot0.requestDic[slot3_1] then
			slot0:GetLoader():CancelRequest(slot0.requestDic[slot3_1])

			slot0.requestDic[slot3_1] = nil
		end

		slot4 = slot0:GetLoader()

		slot4:RemoveInst(slot2_1)

		slot4 = slot0:GetLoader()
		slot7 = slot0:GetLoader()

		slot4:RegisterInst(slot2_1, slot7:GetPrefab("ui/" .. slot3_1, "", true, function (slot0)
			slot0.name = slot3_1

			SetParent(slot0, slot2_1)
			setActive(slot0, true)
		end))
	end
end

slot0_0.ReturnEffect = function(slot0, slot1)
	slot0:GetLoader():RemoveInst(slot1)
end

slot0_0.Clear = function(slot0_1)
	eachChild(slot0_1.tr, function (slot0)
		slot0:GetComponent(typeof(Image)).sprite = nil

		slot0_1:ReturnEffect(slot0)
	end)

	slot0_1.list = nil
	slot0_1.names = nil
end

return slot0_0
