local slot0_0, slot1_0, slot2_0, slot3_0, slot4_0, slot5_0, slot6_0, slot7_0
slot0_0 = {}
slot1_0, slot2_0, slot3_0, slot4_0, slot5_0 = nil

slot1_0 = function(slot0, slot1)
	local slot3, slot4, slot2_1
	slot2_1 = slot0:Find("base")

	if IsNil(slot2_1) then
		return
	end

	slot3 = slot1.name
	slot4 = slot1.value

	setActive(slot2_1, slot4)

	if not slot4 then
		return
	end

	setText(slot2_1:Find("name"), slot3)
	Canvas.ForceUpdateCanvases()

	if not IsNil(slot2_1:Find("value")) then
		setActive(slot2_1:Find("value"), slot4)
		changeToScrollText(slot2_1:Find("value/Text"), slot4)
	end

	if not IsNil(slot2_1:Find("effect")) then
		setActive(slot2_1:Find("effect"), false)
	end

	setActive(slot2_1:Find("value/up"), slot1.compare and slot1.compare > 0)
	setActive(slot2_1:Find("value/down"), slot1.compare and slot1.compare < 0)

	if not slot1.lock_open and slot1.sub and #slot1.sub > 0 then
		onToggle(nil, slot2_1, function (slot0)
			setActive(slot2_1:Find("sub"), slot0)
		end, SFX_PANEL)
		triggerToggle(slot2_1, slot1.lock_open)

		GetComponent(slot2_1, typeof(Toggle)).enabled = true
	else
		if slot1.descTrigger ~= nil then
			local slot5_1
			slot5_1 = slot0:Find("desc")

			onToggle(nil, slot2_1, function (slot0)
				setActive(slot5_1, slot0)
			end, SFX_PANEL)
			onButton(nil, slot5_1, function ()
				triggerToggle(slot2_1, false)
			end, SFX_PANEL)
			triggerToggle(slot2_1, slot1.descTrigger)

			GetComponent(slot2_1, typeof(Toggle)).enabled = true

			return
		end

		setActive(slot2_1:Find("name/close"), false)
		setActive(slot2_1:Find("name/open"), false)
		removeOnToggle(slot2_1)

		GetComponent(slot2_1, typeof(Toggle)).enabled = false
	end
end

slot3_0 = function(slot0, slot1)
	local slot2
	slot2 = slot0:Find("desc")

	if IsNil(slot2) then
		return
	end

	if slot1.descTrigger == nil then
		setActive(slot2, slot1.desc)
	end

	if not slot1.desc then
		return
	end

	setText(slot2:Find("Text"), slot1.desc)
end

slot2_0 = function(slot0, slot1)
	slot1_0(slot0, slot1)
	slot3_0(slot0, slot1)
end

slot4_0 = function(slot0, slot1, slot2)
	removeAllChildren(slot0)
	slot5_0(slot0, slot1, slot2)
end

slot5_0 = function(slot0, slot1, slot2)
	for slot6, slot7 in ipairs(slot2) do
		slot2_0(cloneTplTo(slot1, slot0), slot7)
	end
end

updateSpWeaponInfo = function(slot0, slot1, slot2)
	local slot3, slot4, slot5, slot6, slot7, slot10_1, slot8_1, slot9_1
	slot3 = slot0:Find("attr_tpl")

	slot4_0(slot0:Find("attrs"), slot3, slot1.attrs)

	slot4 = {}

	if slot2[1].skillId > 0 then
		slot5 = getSkillDesc(slot2[1].skillId, slot2[1].lv)

		if not slot2[1].unlock then
			slot5 = setColorStr(i18n("spweapon_tip_skill_locked") .. slot5, "#a2a2a2")
		end

		table.insert(slot4, {
			name = i18n("spweapon_attr_effect"),
			value = setColorStr(getSkillName(slot2[1].skillId), slot2[1].unlock and "#FFDE00FF" or "#A2A2A2"),
			desc = slot5,
			descTrigger = defaultValue(slot2[1].descTrigger, slot2[1].unlock)
		})
	end

	for slot8_1, slot9_1 in ipairs(slot2[2]) do
		slot10_1 = getSkillDesc(slot9_1.skillId, slot9_1.lv)

		if not slot9_1.unlock then
			slot10_1 = setColorStr(i18n("spweapon_tip_skill_locked") .. slot10_1, "#a2a2a2")
		end

		table.insert(slot4, {
			name = i18n("spweapon_attr_skillupgrade"),
			value = setColorStr(getSkillName(slot9_1.skillId), slot9_1.unlock and "#FFDE00FF" or "#A2A2A2"),
			desc = slot10_1,
			descTrigger = defaultValue(slot9_1.descTrigger, slot9_1.unlock)
		})
	end

	slot5_0(slot0:Find("attrs"), slot3, slot4)

	slot5 = cloneTplTo(slot3, slot0:Find("part"))

	slot5:SetSiblingIndex(0)
	slot2_0(slot5, {
		value = "",
		name = i18n("equip_info_23")
	})

	slot6 = slot0:Find("part/value")
	slot7 = slot6:Find("label")
	slot8_1 = {}
	slot9_1 = {}

	if #slot1.part[1] == 0 and #slot1.part[2] == 0 then
		setmetatable(slot8_1, {
			__index = function (slot0, slot1)
				return true
			end
		})
		setmetatable(slot9_1, {
			__index = function (slot0, slot1)
				return true
			end
		})
	else
		for slot13, slot14 in ipairs(slot1.part[1]) do
			slot8_1[slot14] = true
		end

		for slot13, slot14 in ipairs(slot1.part[2]) do
			slot9_1[slot14] = true
		end
	end

	slot10_1 = ShipType.MergeFengFanType(ShipType.FilterOverQuZhuType(ShipType.AllShipType), slot8_1, slot9_1)

	UIItemList.StaticAlign(slot6, slot7, #slot10_1, function (slot0, slot1, slot2)
		local slot3
		slot1 = slot1 + 1

		if slot0 == UIItemList.EventUpdate then
			slot3 = slot10_1[slot1]

			GetImageSpriteFromAtlasAsync("shiptype", ShipType.Type2CNLabel(slot3), slot2)
			setActive(slot2:Find("main"), slot8_1[slot3] and not slot9_1[slot3])
			setActive(slot2:Find("sub"), slot9_1[slot3] and not slot8_1[slot3])
			setImageAlpha(slot2, not slot8_1[slot3] and not slot9_1[slot3] and 0.3 or 1)
		end
	end)
	setActive(slot3, false)
end

slot0_0.AlignAttrs = function(slot0, slot1)
	for slot5 = 1, #slot0 do
		if not slot1[slot5] or slot0[slot5].type ~= slot1[slot5].type then
			slot6 = false

			for slot10 = slot5 + 1, #slot1 do
				if slot1[slot5].type == slot1[slot10].type then
					table.insert(slot1, slot5, table.remove(slot1, slot10))

					slot6 = true

					break
				end
			end

			if not slot6 then
				table.insert(slot1, slot5, {
					type = slot0[slot5].type
				})

				slot1[slot5].empty = true
			end
		end
	end

	for slot5 = #slot0 + 1, #slot1 do
		table.insert(slot0, {
			type = slot1[slot5].type
		})

		slot0[slot5].empty = true
	end
end

slot0_0.CompareInfo = function(slot0, slot1)
	slot1.compare = (slot1.empty and 0 or slot1.configAttr + slot1.baseAttr) - (slot0.empty and 0 or slot0.configAttr + slot0.baseAttr)
end

slot0_0.InsertAttrsCompare = function(slot0, slot1)
	slot0_0.AlignAttrs(slot0, slot1)

	for slot5 = 1, #slot0 do
		slot0_0.CompareInfo(slot0[slot5], slot1[slot5])
	end
end

slot6_0 = function(slot0)
	slot1 = slot0:GetConfigAttributes()
	slot2 = slot0:GetBaseAttributes()

	return {
		{
			type = slot0:getConfig("attribute_1"),
			configAttr = slot1[1],
			baseAttr = slot2[1]
		},
		{
			type = slot0:getConfig("attribute_2"),
			configAttr = slot1[2],
			baseAttr = slot2[2]
		}
	}
end

slot7_0 = function(slot0, slot1)
	local slot2, slot7
	slot2 = {
		attrs = {}
	}

	for slot6 = 1, #slot0 do
		slot7 = slot0[slot6]
		slot8 = AttributeType.Type2Name(slot7.type)
		slot9 = nil

		if not slot7.empty then
			slot9 = slot7.configAttr .. " + " .. slot7.baseAttr

			if not slot1:IsReal() then
				slot9 = slot9 .. "~" .. slot1:GetAttributesRange()[slot6]
			end
		else
			slot9 = 0
		end

		table.insert(slot2.attrs, {
			name = slot8,
			value = slot9,
			compare = slot7.compare
		})
	end

	slot3 = slot1:GetWearableShipTypes()
	slot2.part = {
		slot3,
		slot3
	}

	return slot2
end

slot0_0.TransformNormalInfo = function(slot0)
	return slot7_0(slot6_0(slot0), slot0)
end

slot0_0.CompareNormalInfo = function(slot0, slot1)
	local slot2, slot3
	slot2 = slot6_0(slot0)
	slot3 = slot6_0(slot1)

	slot0_0.InsertAttrsCompare(slot2, slot3)

	return slot7_0(slot2, slot0), slot7_0(slot3, slot1)
end

slot0_0.TransformCompositeInfo = function(slot0)
	local slot1
	slot1 = {}
	slot2 = {
		slot0:getConfig("attribute_1"),
		slot0:getConfig("attribute_2")
	}
	slot3 = slot0:GetConfigAttributes()
	slot4 = slot0:GetAttributesRange()

	for slot8 = 1, 2 do
		table.insert(slot1, {
			name = AttributeType.Type2Name(slot2[slot8]),
			value = slot3[slot8] .. " + 0~" .. slot4[slot8]
		})
	end

	return slot1
end

slot0_0.TransformUpgradeInfo = function(slot0, slot1)
	local slot2, slot4
	slot2 = {}
	slot3 = {
		slot0:getConfig("attribute_1"),
		slot0:getConfig("attribute_2")
	}
	slot4 = slot0:GetConfigAttributes()
	slot5 = slot1:GetConfigAttributes()
	slot6 = slot0:GetBaseAttributes()

	for slot10 = 1, 2 do
		slot11 = AttributeType.Type2Name(slot3[slot10])
		slot12 = slot5[slot10] .. " + " .. slot6[slot10]

		if slot4[slot10] ~= slot5[slot10] then
			slot12 = slot4[slot10] .. "   >   " .. slot12
		end

		table.insert(slot2, {
			name = slot11,
			value = slot12
		})
	end

	return slot2
end

return slot0_0
