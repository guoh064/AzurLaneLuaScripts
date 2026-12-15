local slot0_0, slot1_0, slot2_0, slot3_0, slot4_0, slot5_0, slot6_0, slot7_0, slot8_0, slot9_0
slot0_0 = class("PropertyPanel")
slot1_0 = 24.5
slot2_0 = {
	"cannon",
	"torpedo",
	"air",
	"dodge",
	"antiaircraft",
	"durability"
}
slot3_0 = {
	E = 1,
	C = 3,
	A = 5,
	D = 2,
	S = 6,
	B = 4
}
slot4_0 = {
	{
		0,
		70.8
	},
	{
		-169.6,
		37.7
	},
	{
		-210.4,
		-49.8
	},
	{
		-0.9,
		-111.1
	},
	{
		210.1,
		-49.6
	},
	{
		169.9,
		38.4
	}
}
slot5_0 = 1
slot6_0 = 3
slot7_0 = 4
slot8_0 = 2
slot9_0 = 5
slot0_0.TypeRotation = 1
slot0_0.TypeFlat = 2

slot0_0.Ctor = function(slot0, slot1, slot2)
	slot1_0 = slot2 or slot1_0
	slot0.tf = slot1
	slot0.propertyTFs = findTF(slot0.tf, "property")
	slot0.drawTF = findTF(slot0.tf, "property/draw")
	slot0.drawPolygon = slot0.drawTF:GetComponent("DrawPolygon")
	slot0.drawTF2 = findTF(slot0.tf, "property/draw_2")

	if slot0.drawTF2 then
		slot0.drawPolygon2 = slot0.drawTF2:GetComponent("DrawPolygon")
	end
end

slot0_0.initProperty = function(slot0, slot1, slot2)
	slot0.type = slot2 or slot0_0.TypeRotation

	slot0:initRadar(ShipGroup.GetGroupConfig(Ship.getGroupIdByConfigId(slot1)).property_hexagon)
end

slot0_0.initRadar = function(slot0, slot1)
	local slot2, slot3, slot7, slot8, slot9, slot10
	slot2 = {}
	slot3 = {}
	slot7 = 0
	slot8 = 0

	table.insert(slot2, Vector3(slot7, slot8, 0))

	for slot7, slot8 in ipairs(slot2_0) do
		slot9 = slot0.propertyTFs:Find(slot8 .. "_grade")
		slot10 = slot1[slot7]

		slot0:setSpriteTo("resources/" .. slot10, slot9:Find("grade"), true)

		if slot0.type == slot0_0.TypeRotation then
			table.insert(slot2, slot0:getGradeCoordinate(slot10, slot7))
		elseif slot0.type == slot0_0.TypeFlat then
			table.insert(slot2, slot0:getGradeCoordinate1(slot10, slot7))
		end

		table.insert(slot3, 0)
		table.insert(slot3, slot7)

		if slot7 + 1 > #slot2_0 then
			table.insert(slot3, 1)
		else
			table.insert(slot3, slot7 + 1)
		end

		if findTF(slot9, "Text") and findTF(slot9, "Text"):GetComponent(typeof(Text)) then
			setText(findTF(slot9, "Text"), i18n("word_attr_" .. slot8))
		end
	end

	slot0.drawPolygon:draw(slot2, slot3)

	if slot0.drawPolygon2 then
		slot0.drawPolygon2:draw(slot2, slot3)
	end
end

slot0_0.getGradeCoordinate = function(slot0, slot1, slot2)
	return Vector3(0.163 * slot3_0[slot1] * slot4_0[slot2][1], 0.163 * slot3_0[slot1] * slot4_0[slot2][2], 0)
end

slot0_0.getGradeCoordinate1 = function(slot0, slot1, slot2)
	local slot3, slot4, slot5, slot6, slot7
	slot3 = 0.66 * slot3_0[slot1]

	if slot2 == slot8_0 then
		return Vector3(-slot3 * slot1_0, 0, 0)
	elseif slot2 == slot9_0 then
		return Vector3(slot3 * slot1_0, 0, 0)
	else
		slot4 = 60
		slot5 = slot3 * slot1_0
		slot6 = math.sin(math.rad(slot4)) * slot5
		slot7 = math.cos(math.rad(slot4)) * slot5

		if slot2 == slot5_0 then
			slot7 = -slot7
		elseif slot2 == slot6_0 then
			slot7 = -slot7
			slot6 = -slot6
		elseif slot2 == slot7_0 then
			slot6 = -slot6
		end

		return Vector3(slot7, slot6, 0)
	end
end

slot0_0.setSpriteTo = function(slot0, slot1, slot2, slot3)
	local slot4
	slot4 = slot2:GetComponent(typeof(Image))
	slot4.sprite = findTF(slot0.tf, slot1):GetComponent(typeof(Image)).sprite

	if slot3 then
		slot4:SetNativeSize()
	end
end

return slot0_0
