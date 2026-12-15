local slot0_0, slot1_0
slot0_0 = class("TowerClimbBgMgr")
slot1_0 = {
	{
		"1",
		"2",
		"3"
	},
	{
		"4",
		"5",
		"6"
	},
	{
		"7",
		"8",
		"9"
	}
}
slot0_0.effects = {
	{
		{
			"pata_jiandan",
			{
				0,
				-179.5
			}
		}
	},
	{
		{
			"pata_jiandan",
			{
				0,
				46
			}
		}
	},
	{
		{
			"pata_jiandan",
			{
				0,
				61.5
			}
		}
	},
	{
		{
			"pata_jiandan",
			{
				0,
				-179.5
			}
		}
	},
	{
		{
			"pata_jiandan",
			{
				0,
				46
			}
		}
	},
	{
		{
			"pata_jiandan",
			{
				0,
				61.5
			}
		}
	},
	{
		{
			"pata_kunan",
			{
				0,
				-834.5
			}
		},
		{
			"pata_shandian01",
			{
				370,
				-47.5
			}
		},
		{
			"pata_shandian02",
			{
				370,
				601.5
			}
		}
	},
	{
		{
			"pata_shandian03",
			{
				-210,
				-764
			}
		},
		{
			"pata_shandian04",
			{
				220,
				-259
			}
		},
		{
			"pata_shandian03",
			{
				-210,
				252
			}
		},
		{
			"pata_shandian04",
			{
				252,
				639
			}
		}
	},
	{
		{
			"pata_shandian03",
			{
				-299,
				-99.50002
			}
		},
		{
			"pata_shandian04",
			{
				324,
				174.5
			}
		},
		{
			"pata_kunan",
			{
				0,
				52.5
			}
		}
	}
}

slot0_0.Ctor = function(slot0, slot1)
	slot0.tr = slot1
end

slot0_0.Init = function(slot0_1, slot1, slot2_1)
	local slot3
	slot0_0.bgMaps = slot1_0[slot1]

	assert(slot0_0.bgMaps, slot1)

	slot0_1.list = {
		slot0_1.tr:Find("Image1"),
		slot0_1.tr:Find("Image2"),
		slot0_1.tr:Find("Image3")
	}
	slot0_1.names = {}
	slot3 = {}

	for slot7_1 = 1, 2 do
		setActive(slot0_1.list[slot7_1], false)
		table.insert(slot3, function (slot0_2)
			local slot1
			slot1 = slot0_1:GetBg(slot7_1)

			slot0_1:LoadImage(slot1, function (slot0)
				setActive(slot0_1.list[slot7_1], true)

				slot0_1.list[slot7_1]:GetComponent(typeof(Image)).sprite = slot0

				slot0_1.list[slot7_1]:GetComponent(typeof(Image)):SetNativeSize()
				slot0_2()
			end)

			slot0_1.names[slot0_1.list[slot7_1]] = slot1

			slot0_1:LoadEffect(slot1, slot0_1.list[slot7_1])
		end)
	end

	seriesAsync(slot3, function ()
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

		slot2_1()
	end)
end

slot0_0.DoMove = function(slot0_1, slot1_1, slot2_1)
	local slot3, slot4_1
	slot3 = {}
	slot4_1 = nil

	for slot8, slot9_1 in ipairs(slot0_1.list) do
		if slot9_1 then
			slot4_1 = slot4_1 or slot8

			table.insert(slot3, function (slot0)
				LeanTween.value(slot9_1.gameObject, slot9_1.anchoredPosition.y, getAnchoredPosition(slot9_1).y - slot1_1 * 0.8, 0.2):setOnUpdate(System.Action_float(function (slot0)
					setAnchoredPosition(slot9_1, {
						y = slot0
					})
				end)):setEase(LeanTweenType.easeOutQuad):setOnComplete(System.Action(slot0))
			end)
		end
	end

	parallelAsync(slot3, function ()
		slot0_1:DoCheck(slot4_1)
		slot2_1()
	end)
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
	LoadSpriteAtlasAsync("clutter/towerclimbing_bg" .. slot1, nil, function (slot0)
		slot2_1(slot0)
	end)
end

slot0_0.LoadEffect = function(slot0_1, slot1, slot2_1)
	local slot3, slot11
	slot3 = slot0_0.effects[tonumber(slot1)]

	if slot3 then
		for slot7, slot8 in ipairs(slot3) do
			local slot9_1, slot10_1
			slot9_1 = slot8[1]
			slot10_1 = slot8[2]
			slot11 = PoolMgr.GetInstance()

			slot11:GetUI(slot9_1, true, function (slot0)
				if not slot0_1.list then
					PoolMgr.GetInstance():ReturnUI(slot9_1, slot0)
				else
					slot0.name = slot9_1

					SetParent(slot0, slot2_1)

					slot0.transform.anchoredPosition3D = Vector3(slot10_1[1], slot10_1[2], -200)

					setActive(slot0, true)
				end
			end)
		end
	end
end

slot0_0.ReturnEffect = function(slot0, slot1)
	local slot2
	slot2 = slot1.childCount

	if slot2 > 0 then
		for slot6 = 1, slot2 do
			slot7 = slot1:GetChild(slot6 - 1)

			PoolMgr.GetInstance():ReturnUI(slot7.name, slot7.gameObject)
		end
	end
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
