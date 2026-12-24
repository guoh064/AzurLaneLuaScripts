local slot0, slot1_0, slot2_0, slot3_0
pg = pg or {}
slot0 = pg
slot0.FontMgr = singletonClass("FontMgr")
slot1_0 = slot0.FontMgr
slot1_0.FONT_NAME_IMPACT = "impact"

slot1_0.Init = function(slot0, slot1_1)
	local slot2
	print("initializing font manager...")

	slot2 = {}

	for slot6, slot7_1 in pairs({
		weijichuanFont = "weijichuanFont",
		remfont = "remfont",
		chuanjiadanFont = "chuanjiadanFont",
		heitibold = "ZhunYuan_Bold",
		crifont = "crifont",
		heiti = "zhunyuan",
		explofont = "explofont",
		impact = "impact",
		countnumber = "countnumber",
		weaponcountfont = "weaponcountfont",
		missfont = "missfont",
		treatfont = "treatfont",
		MStiffHei = "MStiffHei",
		lvnumber = "lvnumber",
		number = "number",
		sourcehanserifcn = "sourcehanserifcn-bold_0",
		bankgthd = "bankgthd"
	}) do
		table.insert(slot2, function (slot0_2)
			AssetBundleHelper.StoreAssetBundle("font/" .. slot7_1, true, false, function (slot0)
				slot0_2()
			end)
		end)
	end

	parallelAsync(slot2, function (slot0)
		slot1_1(slot0)
	end)
end

slot2_0 = {
	ZhunYuan_Bold = true,
	ZhunYuan = true,
	["SourceHanSerifCN-Bold_0"] = true,
	MStiffHei = true
}
slot3_0 = nil

slot1_0.GetDefaultFont = function()
	if not slot3_0 or IsNil(slot3_0) then
		slot3_0 = LoadAny("font/zhunyuan", "", typeof(UnityEngine.Font))
	end

	return slot3_0
end

slot1_0.IsHanCheckExempt = function(slot0)
	return slot2_0[slot0] == true
end

slot1_0.FindFirstHanPosition = function(slot0)
	local slot1, slot3, slot4, slot7, slot8
	slot1 = 1
	slot2 = #slot0
	slot3 = string.byte

	while slot1 <= slot2 do
		slot4 = slot3(slot0, slot1)

		if slot4 < 192 then
			slot1 = slot1 + 1
		elseif slot4 < 224 then
			slot1 = slot1 + 2
		elseif slot4 < 240 then
			slot5, slot6 = slot3(slot0, slot1 + 1, slot1 + 2)

			if slot5 and slot6 and slot5 >= 128 and slot5 <= 191 and slot6 >= 128 and slot6 <= 191 then
				slot7 = slot4 % 16 * 4096 + slot5 % 64 * 64 + slot6 % 64

				if slot7 >= 19968 and slot7 <= 40959 or slot7 >= 13312 and slot7 <= 19903 or slot7 >= 63744 and slot7 <= 64255 then
					return slot1
				end
			end

			slot1 = slot1 + 3
		else
			slot5, slot6, slot7 = slot3(slot0, slot1 + 1, slot1 + 3)

			if slot4 <= 244 and slot5 and slot6 and slot7 and slot5 >= 128 and slot5 <= 191 and slot6 >= 128 and slot6 <= 191 and slot7 >= 128 and slot7 <= 191 then
				slot8 = slot4 % 8 * 262144 + slot5 % 64 * 4096 + slot6 % 64 * 64 + slot7 % 64

				if slot8 >= 131072 and slot8 <= 192095 or slot8 >= 194560 and slot8 <= 195103 or slot8 >= 196608 and slot8 <= 210047 then
					return slot1
				end
			end

			slot1 = slot1 + 4
		end
	end

	return nil
end

slot1_0.SplitTextAtFirstHan = function(slot0)
	local slot1
	slot1 = slot1_0.FindFirstHanPosition(slot0)

	if not slot1 then
		return slot0, "", nil
	end

	return string.sub(slot0, 1, slot1 - 1), string.sub(slot0, slot1), slot1
end

slot1_0.SplitTextFontRuns = function(slot0, slot1, slot2)
	local slot7, slot8, slot9, slot10, slot11, slot12, slot13, slot14, slot15, slot16, slot17, slot18, slot3_1, slot4_1, slot5_1, slot6_1
	slot3_1 = {}
	slot4_1 = {}
	slot5_1, slot6_1 = nil
	slot7 = {
		i = true,
		color = true,
		size = true,
		material = true,
		b = true
	}

	slot8 = function()
		if not slot5_1 then
			return
		end

		for slot3 = #slot4_1, 1, -1 do
			slot5_1[#slot5_1 + 1] = "</" .. slot4_1[slot3].name .. ">"
		end

		slot3_1[#slot3_1 + 1] = {
			text = table.concat(slot5_1),
			useHanFont = slot6_1
		}
		slot5_1 = nil
	end

	slot9 = 1
	slot10 = #slot0

	while slot9 <= slot10 do
		slot11, slot12, slot13, slot14 = nil

		if slot1 and string.byte(slot0, slot9) == 60 then
			slot15, slot16, slot17, slot18 = string.find(slot0, "<(/?)(%a+)[^>]*>", slot9)

			if slot15 == slot9 and slot7[slot18] then
				slot13 = slot18
				slot12 = slot17 == "/"
				slot11 = slot16
				slot14 = string.sub(slot0, slot9, slot16)
			end
		end

		if slot11 then
			if slot5_1 then
				slot5_1[#slot5_1 + 1] = slot14
			end

			if slot12 then
				if slot4_1[#slot4_1] and slot4_1[#slot4_1].name == slot13 then
					slot4_1[#slot4_1] = nil
				end
			else
				slot4_1[#slot4_1 + 1] = {
					name = slot13,
					token = slot14
				}
			end

			slot9 = slot11 + 1
		else
			slot15 = string.byte(slot0, slot9)
			slot16 = slot15 < 192 and 1 or slot15 < 224 and 2 or slot15 < 240 and 3 or 4
			slot17 = string.sub(slot0, slot9, slot9 + slot16 - 1)
			slot18 = slot15 >= 128 and (not slot2 or slot1_0.FindFirstHanPosition(slot17) ~= nil)

			if slot5_1 and slot6_1 ~= slot18 then
				slot8()
			end

			if not slot5_1 then
				slot6_1 = slot18
				slot5_1 = {}

				for slot22, slot23 in ipairs(slot4_1) do
					slot5_1[#slot5_1 + 1] = slot23.token
				end
			end

			slot5_1[#slot5_1 + 1] = slot17
			slot9 = slot9 + slot16
		end
	end

	slot8()

	return slot3_1
end

slot1_0.CheckTextFontHaveHan = function(slot0, slot1)
	local slot2
	if not slot0 or slot1_0.IsHanCheckExempt(slot0.name) then
		return false, nil
	end

	slot2 = slot1_0.FindFirstHanPosition(slot1)

	return slot2 ~= nil, slot2
end
