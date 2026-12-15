local slot0_0, slot1_0, slot2_0, slot3_0, slot4_0, slot5_0
slot0_0 = class("ShipExpressionHelper")
slot1_0 = pg.ship_skin_expression
slot2_0 = pg.ship_skin_expression_ex
slot3_0 = false

slot4_0 = function(...)
	if slot3_0 and IsUnityEditor then
		print(...)
	end
end

slot5_0 = function(slot0, slot1_1, slot2_1, slot3_1)
	local slot7, slot8, slot4_1, slot5_1, slot6_1
	slot4_1 = slot2_0[slot0]

	slot5_1 = function()
		local slot0, slot1
		slot0 = slot1_1 and slot4_1[slot1_1]
		slot0 = slot0 or nil
		slot1 = nil

		if slot0 and slot0 ~= "" then
			for slot5, slot6 in ipairs(slot0) do
				if slot6[1] <= slot2_1 then
					slot1 = slot6[2]
				end
			end
		end

		return slot1
	end

	slot6_1 = function(slot0)
		local slot1, slot2
		slot1 = slot4_1.main_ex

		if slot1 and slot1 ~= "" then
			slot2 = nil

			for slot6, slot7 in ipairs(slot1) do
				if slot7[1] <= slot2_1 then
					slot2 = slot7[2]
				end
			end

			if slot2 then
				return string.split(slot2, "|")[slot0]
			end
		end

		return nil
	end

	slot7 = function()
		local slot1, slot3
		slot1 = string.split(slot1_1, "_")[2]

		if not slot1 then
			return nil
		end

		slot3 = tonumber(slot1) - ShipWordHelper.GetMainSceneWordCnt(slot3_1)

		if slot3 > 0 then
			return slot6_1(slot3)
		else
			return slot5_1()
		end
	end

	slot8 = nil

	if slot4_1 then
		slot8 = (not slot3_1 or not string.find(slot1_1, "main") or slot7()) and slot5_1()
	end

	return slot8
end

slot0_0.GetExpression = function(slot0, slot1, slot2, slot3)
	local slot4, slot5, slot6
	slot4_0("name:", slot0, " - kind:", slot1, " - favor:", slot2)

	slot4 = slot1_0[slot0]

	if not slot4 then
		return nil
	end

	slot5 = slot1 and slot4[slot1]
	slot5 = slot5 or nil

	if slot2 then
		slot6 = slot5_0(slot0, slot1, slot2, slot3)

		if slot6 then
			slot4_0("get expression form ex:", slot6)

			slot5 = slot6
		end
	end

	if not slot5 or slot5 == "" then
		slot5 = slot4.default

		slot4_0("get expression form default:", slot5)
	end

	slot4_0("get express :", slot5)

	return slot5
end

slot0_0.SetExpression = function(slot0, slot1, slot2, slot3, slot4)
	return slot0_0.UpdateExpression(slot0, slot1, slot0_0.GetExpression(slot1, slot2, slot3, slot4))
end

slot0_0.UpdateExpression = function(slot0, slot1, slot2)
	local slot3, slot4
	slot3 = tf(slot0):Find("face")

	if not slot3 then
		return false, nil
	end

	slot4 = slot1

	if not slot2 or slot2 == "" then
		slot4 = string.gsub(slot1, "_n", "")

		if slot0_0.DefaultFaceless(slot4) then
			slot2 = slot0_0.GetDefaultFace(slot4)
		end
	end

	if not slot2 or slot2 == "" then
		setActive(slot3, false)

		return false, nil
	end

	slot0_0._UpdateExpression(slot3, slot4, slot2)

	return true, slot2
end

slot0_0._UpdateExpression = function(slot0, slot1, slot2)
	local slot4, slot5
	setImageSprite(slot0, GetSpriteFromAtlas("paintingface/" .. slot1, slot2))
	setActive(slot0, true)

	slot4 = findTF(slot0, "face_sub")

	if slot4 then
		slot5 = GetSpriteFromAtlas("paintingface/" .. slot1, slot2 .. "_sub")

		setActive(slot4, slot5)

		if slot5 then
			setImageSprite(slot4, slot5)
		end
	end
end

slot0_0.DefaultFaceless = function(slot0)
	local slot1
	slot1 = slot1_0[slot0]

	return slot1 and slot1.default ~= ""
end

slot0_0.GetDefaultFace = function(slot0)
	return slot1_0[slot0].default
end

return slot0_0
