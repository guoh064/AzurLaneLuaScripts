local slot0_0, slot1_0, slot2_0, slot3_0, slot4_0, slot5_0, slot6_0
slot0_0 = class("ShipDetailLogicPanel", import("...base.BasePanel"))
slot1_0 = {
	durability = AttributeType.Durability,
	armor = AttributeType.Armor,
	reload = AttributeType.Reload,
	cannon = AttributeType.Cannon,
	torpedo = AttributeType.Torpedo,
	motion = AttributeType.Dodge,
	antiaircraft = AttributeType.AntiAircraft,
	air = AttributeType.Air,
	hit = AttributeType.Hit,
	antisub = AttributeType.AntiSub,
	oxy_max = AttributeType.OxyMax,
	ammo = AttributeType.Ammo,
	hunting_range = AttributeType.HuntingRange,
	luck = AttributeType.Luck,
	consume = AttributeType.Expend,
	speed = AttributeType.Speed
}
slot2_0 = {
	us = {
		prop_ignore = {
			luck = {
				134,
				-260,
				134,
				-260
			},
			consume = {
				417,
				-260,
				431,
				-260
			},
			hunting_range = {
				622,
				-260,
				639,
				-260
			}
		},
		sort_index = {
			"durability",
			"armor",
			"reload",
			"cannon",
			"torpedo",
			"motion",
			"antiaircraft",
			"air",
			"hit",
			"consume",
			"antisub",
			"oxy_max",
			"ammo",
			"speed",
			"hunting_range",
			"luck"
		},
		hide = {}
	},
	jp = {
		prop_ignore = {
			luck = {
				137,
				-260,
				151,
				-260
			},
			consume = {
				417,
				-260,
				431,
				-260
			},
			hunting_range = {
				622,
				-260,
				639,
				-260
			}
		},
		sort_index = {
			"durability",
			"armor",
			"reload",
			"cannon",
			"torpedo",
			"motion",
			"antiaircraft",
			"air",
			"hit",
			"consume",
			"antisub",
			"oxy_max",
			"ammo",
			"speed",
			"hunting_range",
			"luck"
		},
		hide = {}
	},
	kr = {
		prop_ignore = {
			luck = {
				137,
				-260,
				151,
				-260
			},
			consume = {
				417,
				-260,
				431,
				-260
			},
			hunting_range = {
				622,
				-260,
				639,
				-260
			}
		},
		sort_index = {
			"durability",
			"armor",
			"reload",
			"cannon",
			"torpedo",
			"motion",
			"antiaircraft",
			"air",
			"hit",
			"consume",
			"antisub",
			"oxy_max",
			"ammo",
			"speed",
			"hunting_range",
			"luck"
		},
		hide = {}
	},
	defaut = {
		prop_ignore = {
			luck = {
				137,
				-260,
				151,
				-260
			},
			consume = {
				417,
				-260,
				431,
				-260
			},
			hunting_range = {
				622,
				-260,
				639,
				-260
			}
		},
		sort_index = {
			"durability",
			"armor",
			"reload",
			"cannon",
			"torpedo",
			"motion",
			"antiaircraft",
			"air",
			"hit",
			"antisub",
			"oxy_max",
			"ammo",
			"speed",
			"hunting_range",
			"luck",
			"consume"
		},
		hide = {}
	}
}
slot3_0 = nil
slot4_0 = 0.5
slot5_0 = Vector3(1, 1, 1)
slot6_0 = Vector3(1.3, 1.3, 1.3)
slot0_0.EQUIPMENT_ADDITION = 0
slot0_0.TECHNOLOGY_ADDITION = 1
slot0_0.CORE_ADDITION = 2

slot0_0.Ctor = function(slot0, slot1)
	local slot2, slot3, slot7, slot8, slot9, slot10, slot11
	slot0_0.super.Ctor(slot0, slot1.gameObject)

	slot0.skillContainer = findTF(slot0._tf, "skills/content")
	slot0.skillContainerHz = slot0.skillContainer:GetComponent(typeof(HorizontalLayoutGroup))
	slot0.skillTpl = findTF(slot0.skillContainer, "skill_tpl")
	slot0.attrs = findTF(slot0._tf, "attrs/property")
	slot0.powerTxt = findTF(slot0.attrs, "power/value")
	slot0.levelTxt = findTF(slot0.attrs, "level_bg/level_label/Text")
	slot0.levelSlider = findTF(slot0.attrs, "level_bg/exp")
	slot0.expInfo = findTF(slot0.attrs, "level_bg/exp_info")
	slot0.outline = findTF(slot0.attrs, "level_bg/outline")
	slot0.levelTip = findTF(slot0.attrs, "level_bg/tip")
	slot0.levelBg = findTF(slot0.attrs, "level_bg")
	slot0.expTip = findTF(slot0.attrs, "level_bg/exp_tip")
	slot0.armorNameTxt = slot0.attrs:Find("icons"):GetChild(1):Find("name")

	if PLATFORM_CODE == PLATFORM_JP then
		slot3_0 = slot2_0.jp
	elseif PLATFORM_CODE == PLATFORM_KR then
		slot3_0 = slot2_0.kr
	elseif PLATFORM_CODE == PLATFORM_US then
		slot3_0 = slot2_0.us
	else
		slot3_0 = slot2_0.defaut
	end

	slot2 = slot3_0.sort_index

	for slot6 = 1, #slot2 do
		slot7 = slot2[slot6]
		slot8 = findTF(slot0.attrs, "props/" .. slot7)
		slot9 = findTF(slot0.attrs, "icons/" .. slot7)
		slot10 = pg.gametip["attr_" .. slot7].tip

		if slot10 and string.len(slot10) > 0 and slot7 ~= "armor" then
			setText(findTF(slot9, "name"), slot10)
		end

		slot8:SetSiblingIndex(slot6 - 1)
		slot9:SetSiblingIndex(slot6 - 1)
	end

	slot3 = slot3_0.hide

	for slot7 = 1, #slot3 do
		slot8 = slot3[slot7]
		slot10 = findTF(slot0.attrs, "icons/" .. slot8)

		setActive(findTF(slot0.attrs, "props/" .. slot8), false)
		setActive(slot10, false)
	end

	for slot8, slot9 in pairs(slot3_0.prop_ignore) do
		slot10 = findTF(slot0.attrs, "props/" .. slot8)
		slot11 = findTF(slot0.attrs, "icons/" .. slot8)
		GetOrAddComponent(slot10, typeof(LayoutElement)).ignoreLayout = true
		GetOrAddComponent(slot11, typeof(LayoutElement)).ignoreLayout = true
		slot10.anchorMax = Vector2(0, 1)
		slot10.anchorMin = Vector2(0, 1)
		slot11.anchorMax = Vector2(0, 1)
		slot11.anchorMin = Vector2(0, 1)
		slot10.anchoredPosition = Vector2(slot9[3], slot9[4])
		slot11.anchoredPosition = Vector2(slot9[1], slot9[2])
	end
end

slot0_0.attach = function(slot0_1, slot1)
	local slot2
	slot0_0.super.attach(slot0_1, slot1)

	slot2 = slot0_1.attrs
	slot0_1.evalueToggle = slot2:Find("evalue_toggle")
	slot0_1.evalueIndex = slot0_0.EQUIPMENT_ADDITION

	onToggle(slot0_1.viewComponent, slot0_1.evalueToggle, function ()
		slot0_1.evalueIndex = 1 - slot0_1.evalueIndex

		slot0_1:updateEvalues()
	end)
end

slot0_0.enableEvent = function(slot0, slot1)
	slot0:emit(ShipViewConst.SET_CLICK_ENABLE, slot1)
end

slot0_0.flush = function(slot0, slot1)
	local slot2
	assert(slot1, "shipVO can not be nil")

	slot0.shipDataTemplate = pg.ship_data_template[slot1.configId]
	slot0.shipVO = slot1

	slot0:updateShipAttrs()
	slot0:updateSKills()
	slot0:updateLevelInfo()

	slot2 = slot1:isMaxStar()

	if not slot2 and slot0.evalueIndex == slot0_0.TECHNOLOGY_ADDITION then
		triggerToggle(slot0.evalueToggle, false)
	end

	setActive(slot0.evalueToggle, slot2)
end

slot0_0.updateEvalues = function(slot0)
	local slot1, slot7, slot8, slot9
	if not slot0.additionValues then
		return
	end

	slot1 = table.contains(ShipType.SubShipType, slot0.shipVO:getShipType())

	for slot5, slot6 in pairs(slot0.additionValues.transforms) do
		if slot5 == AttributeType.Armor or slot5 == AttributeType.Expend or slot5 == AttributeType.HuntingRange and slot1 then
			setText(slot6, "")
			setActive(slot6, false)
		else
			slot7 = slot0.additionValues[slot0.evalueIndex][slot5]
			slot7 = slot7 or 0
			slot8 = slot0.shipVO:getTechNationMaxAddition(slot5)
			slot9 = slot0.evalueIndex == slot0_0.EQUIPMENT_ADDITION and COLOR_GREEN or COLOR_YELLOW

			if slot0.evalueIndex == slot0_0.TECHNOLOGY_ADDITION and slot7 ~= slot8 then
				slot9 = "#B4BFD5FF"
			end

			setText(slot6, slot7 == 0 and "" or setColorStr(" +" .. slot7, slot9))
			setActive(slot6, slot7 ~= 0)
		end
	end
end

slot0_0.updateShipAttrs = function(slot0)
	local slot1, slot2, slot3, slot4, slot5, slot12, slot13, slot14, slot15, slot16
	slot0.additionValues = {
		[slot0_0.EQUIPMENT_ADDITION] = {},
		[slot0_0.TECHNOLOGY_ADDITION] = {},
		transforms = {}
	}
	slot1 = slot0.shipVO
	slot2 = table.contains(ShipType.SubShipType, slot1:getShipType())
	slot3 = intProperties(slot1:isBluePrintShip() and slot1:getBluePrint():getShipProperties(slot1) or slot1:getShipProperties())
	slot4, slot5 = slot1:getEquipmentProperties()
	slot4 = intProperties(slot4)
	slot5 = intProperties(slot5)

	FormationUI.tweenNumText(slot0.powerTxt, slot1:getShipCombatPower())

	for slot10, slot11 in pairs(slot1_0) do
		slot12 = findTF(slot0.attrs, "props/" .. slot10)
		slot13 = findTF(slot0.attrs, "icons/" .. slot10)
		slot14 = findTF(slot12, "value")
		slot15 = findTF(slot12, "add")
		slot16 = slot3[slot11]
		slot16 = slot16 or 0

		setText(slot14, slot16)

		slot0.additionValues.transforms[slot11] = slot15
		slot0.additionValues[0][slot11] = calcFloor(((slot4[slot11] or 0) + slot16) * (slot5[slot11] or 1)) - slot16
		slot0.additionValues[1][slot11] = slot1:getTechNationAddition(slot11)

		if slot11 == AttributeType.Armor then
			setActive(slot14, false)
			setActive(slot15, false)
			setText(slot0.armorNameTxt, slot1:getShipArmorName())
		elseif slot11 == AttributeType.Expend then
			setText(findTF(slot12, "value"), slot1:getBattleTotalExpend())
			setActive(slot15, false)
		elseif slot11 == AttributeType.HuntingRange then
			setActive(slot13, slot2)
			setActive(slot12, slot2)

			if slot2 then
				setActive(slot14, false)
				setActive(slot15, false)
			end
		elseif slot11 == AttributeType.AntiSub then
			setActive(slot13, not slot2)
			setActive(slot12, not slot2)
		elseif slot11 == AttributeType.OxyMax or slot11 == AttributeType.Ammo then
			setActive(slot13, slot2)
			setActive(slot12, slot2)

			if slot11 == AttributeType.Ammo then
				setText(slot14, slot1:getShipAmmo())
			end
		end
	end

	slot0:updateEvalues()
end

slot0_0.updateSKills = function(slot0_1)
	local slot3, slot1_1, slot2_1
	slot1_1 = slot0_1.shipVO
	slot2_1 = Clone(slot0_1.shipDataTemplate.buff_list_display)

	for slot6 = #slot2_1 + 1, 3 do
		table.insert(slot2_1, false)
	end

	setActive(slot0_1.skillTpl, false)

	slot3 = UIItemList.New(slot0_1.skillContainer, slot0_1.skillTpl)

	slot3:make(function (slot0, slot1_2, slot2)
		local slot3
		if slot0 == UIItemList.EventUpdate then
			slot3 = slot2_1[slot1_2 + 1]

			if slot3 then
				local slot4_2, slot5_2
				slot3 = slot1_1:fateSkillChange(slot3)
				slot4_2 = getSkillConfig(slot1_1:RemapSkillId(slot3))
				slot5_2 = slot1_1.skills[slot3]

				if slot5_2 and slot5_2.id == 11720 and not slot1_1.transforms[3612] then
					slot5_2 = nil
				end

				if slot5_2 and slot5_2.id == 14900 and not slot1_1.transforms[16412] then
					slot5_2 = nil
				end

				slot0_1:updateSkillTF(slot2, slot4_2, slot5_2)
				onButton(slot0_1, slot2, function ()
					slot0_1:emit(ShipMainMediator.ON_SKILL, slot4_2.id, slot5_2, slot1_2 + 1)
				end, SFX_PANEL)

				return
			end

			slot0_1:updateSkillTF(slot2)
			RemoveComponent(slot2, "Button")
		end
	end)
	slot3:align(#slot2_1)
end

slot0_0.updateSkillTF = function(slot0, slot1, slot2, slot3)
	local slot4, slot5, slot6
	slot4 = findTF(slot1, "skill")
	slot5 = findTF(slot1, "lock")
	slot6 = findTF(slot1, "unknown")

	if slot2 then
		setActive(slot4, true)
		setActive(slot6, false)
		setActive(slot5, not slot3)
		LoadImageSpriteAsync("skillicon/" .. slot2.icon, "", findTF(slot4, "icon"))

		findTF(slot4, "mask/name").anchoredPosition = Vector2(0, 0)

		setScrollText(findTF(slot4, "mask/name"), getSkillName(slot2.id))
		setText(findTF(slot4, "level"), "LEVEL: " .. (slot3 and slot3.level or "??"))
	else
		setActive(slot4, false)
		setActive(slot6, true)
		setActive(slot5, false)
	end
end

slot0_0.updateLevelInfo = function(slot0)
	local slot1
	slot1 = slot0.shipVO

	setText(slot0.levelTxt, slot1.level)

	slot2 = slot1:getLevelExpConfig()

	if slot1.level ~= slot1:getMaxLevel() then
		setSlider(slot0.levelSlider, 0, slot2.exp_interval, slot1.exp)
		setText(slot0.expInfo, slot1.exp .. "/" .. slot2.exp_interval)
	else
		setSlider(slot0.levelSlider, 0, 1, 1)
		setText(slot0.expInfo, slot1.exp .. "/Max")
	end

	slot0:updateMaxLevel(slot1)
	slot0:UpdateExpTip(slot1)
end

slot0_0.UpdateExpTip = function(slot0_1, slot1_1)
	setActive(slot0_1.expTip, not slot1_1:isReachNextMaxLevel() and not (slot1_1.maxLevel <= slot1_1.level))
	onButton(slot0_1, slot0_1.expTip, function ()
		local slot0
		slot0 = {}

		if slot1_1:isActivityNpc() then
			table.insert(slot0, function (slot0)
				local slot1
				slot1 = pg.MsgboxMgr.GetInstance()

				slot1:ShowMsgBox({
					content = i18n("coures_exp_npc_tip"),
					onYes = slot0
				})
			end)
		end

		seriesAsync(slot0, function ()
			slot0_1:emit(ShipViewConst.SHOW_EXP_ITEM_USAGE, slot1_1)
		end)
	end, SFX_PANEL)
end

slot0_0.updateMaxLevel = function(slot0_1, slot1_1)
	if slot1_1:isReachNextMaxLevel() then
		local slot3_1, slot4_1, slot5_1
		SetActive(slot0_1.outline, true)
		setActive(slot0_1.levelTip, true)

		slot3_1 = blinkAni(slot0_1.outline, 1.5, -1, 0.1)

		slot3_1:setFrom(1)

		slot3_1 = blinkAni(slot0_1.levelTip, 1.5, -1, 0.1)

		slot3_1:setFrom(1)

		slot3_1 = slot1_1:getNextMaxLevelConsume()
		slot4_1 = slot1_1:getMaxLevel()
		slot5_1 = slot1_1:getNextMaxLevel()

		onButton(slot0_1, slot0_1.levelBg, function ()
			if slot1_1:isActivityNpc() then
				pg.TipsMgr.GetInstance():ShowTips(i18n("npc_upgrade_max_level"))

				return
			end

			slot0_1:emit(ShipViewConst.SHOW_CUSTOM_MSG, {
				content = i18n("upgrade_to_next_maxlevel_tip"),
				content1 = slot4_1 .. "->" .. slot5_1,
				items = slot3_1,
				onYes = function ()
					local slot0, slot1
					slot0, slot1 = slot1_1:canUpgradeMaxLevel()

					if slot0 then
						slot0_1:emit(ShipViewConst.HIDE_CUSTOM_MSG)
						slot0_1:emit(ShipMainMediator.ON_UPGRADE_MAX_LEVEL, slot1_1.id)
					else
						pg.TipsMgr.GetInstance():ShowTips(slot1)
					end
				end
			})
		end, SFX_PANEL)

		return
	end

	slot0_1:removeLevelUpTip()
end

slot0_0.removeLevelUpTip = function(slot0)
	SetActive(slot0.outline, false)
	setActive(slot0.levelTip, false)

	if LeanTween.isTweening(go(slot0.outline)) then
		LeanTween.cancel(go(slot0.outline))
	end

	if LeanTween.isTweening(go(slot0.levelTip)) then
		LeanTween.cancel(go(slot0.levelTip))
	end

	removeOnButton(slot0.levelBg)
end

slot0_0.doLeveUpAnim = function(slot0_1, slot1_1, slot2_1, slot3_1)
	local slot4, slot5
	slot0_1:removeLevelUpTip()
	slot0_1:enableEvent(false)

	slot4 = {}

	if slot1_1.level < slot2_1.level then
		local slot6_1
		slot5 = slot2_1.level - slot1_1.level
		slot6_1 = slot1_1:getLevelExpConfig()

		for slot10 = 1, slot5 do
			table.insert(slot4, function (slot0_2)
				TweenValue(slot0_1.levelSlider, 0, slot6_1.exp_interval, slot4_0, 0, function (slot0)
					setSlider(slot0_1.levelSlider, 0, slot6_1.exp_interval, slot0)
					setText(slot0_1.expInfo, math.floor(slot0) .. "/" .. slot6_1.exp_interval)
				end, function ()
					local slot1, slot0_3
					slot0_3 = Clone(slot1_1)
					slot1_1.level = slot1_1.level + 1
					slot1 = slot1_1
					slot6_1 = slot1:getLevelExpConfig()
					slot1 = slot0_1

					slot1:scaleAnim(slot0_1.levelTxt, slot5_0, slot6_0, slot4_0 / 2, function ()
						local slot0
						if slot1_1.level == slot2_1.level then
							slot0 = slot0_1

							slot0:doAttrAnim(slot0_3, slot2_1, function ()
								TweenValue(slot0_1.levelSlider, 0, slot2_1.exp, slot4_0, 0, function (slot0)
									setSlider(slot0_1.levelSlider, 0, slot6_1.exp_interval, slot0)
									setText(slot0_1.expInfo, math.floor(slot0) .. "/" .. slot6_1.exp_interval)
								end, slot0_2)
							end)
						else
							slot0_1:doAttrAnim(slot0_3, slot1_1, slot0_2)
						end
					end, function ()
						setText(slot0_1.levelTxt, slot1_1.level)
					end)
				end)
			end)
		end
	else
		local slot5_1
		slot5_1 = slot2_1:getLevelExpConfig()

		if slot1_1.exp < slot2_1.exp then
			table.insert(slot4, function (slot0)
				TweenValue(slot0_1.levelSlider, slot1_1.exp, slot2_1.exp, slot4_0, 0, function (slot0)
					setSlider(slot0_1.levelSlider, 0, slot5_1.exp_interval, slot0)
					setText(slot0_1.expInfo, math.floor(slot0) .. "/" .. slot5_1.exp_interval)
				end, slot0)
			end)
		end
	end

	seriesAsync(slot4, function ()
		if slot3_1 then
			slot3_1()
		end

		slot0_1:enableEvent(true)
	end)
end

slot0_0.doAttrAnim = function(slot0_1, slot1, slot2, slot3_1)
	local slot4, slot5, slot6, slot7, slot8, slot9, slot10, slot18, slot19, slot23, slot25, slot28, slot29, slot30, slot11_1, slot12_1
	slot4 = intProperties(slot1:getShipProperties())
	slot5, slot6 = slot1:getEquipmentProperties()
	slot7 = intProperties(slot2:getShipProperties())
	slot8, slot9 = slot2:getEquipmentProperties()
	slot5 = intProperties(slot5)
	slot6 = intProperties(slot6)
	slot8 = intProperties(slot8)
	slot9 = intProperties(slot9)
	slot10 = {}
	slot11_1 = slot2:getShipCombatPower()
	slot12_1 = slot1:getShipCombatPower()

	if slot12_1 ~= slot11_1 then
		table.insert(slot10, function (slot0)
			TweenValue(slot0_1.powerTxt, slot12_1, slot11_1, slot4_0, 0, function (slot0)
				setText(slot0_1.powerTxt, math.floor(slot0))
			end, slot0)
		end)
	end

	for slot16, slot17 in pairs(slot1_0) do
		local slot20_1, slot21_1, slot22_1, slot24_1, slot26_1, slot27_1
		slot18 = findTF(slot0_1.attrs, "props/" .. slot16)
		slot18 = slot18 or findTF(slot0_1.attrs, "prop_" .. slot16)
		slot19 = findTF(slot0_1.attrs, "icons/" .. slot16) or findTF(slot0_1.attrs, "icon_" .. slot16)
		slot20_1 = findTF(slot18, "value")
		slot21_1 = findTF(slot18, "add")
		slot22_1 = slot4[slot17]
		slot22_1 = slot22_1 or 0
		slot23 = slot6[slot17] or 1
		slot24_1 = slot7[slot17]
		slot24_1 = slot24_1 or 0
		slot25 = slot9[slot17] or 1
		slot26_1, slot27_1 = nil

		if slot0_1.evalueIndex == slot0_0.EQUIPMENT_ADDITION then
			slot26_1 = calcFloor(((slot5[slot17] or 0) + slot22_1) * slot23) - slot22_1
			slot27_1 = calcFloor(((slot8[slot17] or 0) + slot24_1) * slot25) - slot24_1
		elseif slot0_1.evalueIndex == slot0_0.TECHNOLOGY_ADDITION then
			slot26_1 = slot1:getTechNationAddition(slot17)
			slot27_1 = slot2:getTechNationAddition(slot17)
		end

		if slot22_1 ~= 0 then
			table.insert(slot10, function (slot0)
				TweenValue(slot20_1, slot22_1, slot24_1, slot4_0, 0, function (slot0)
					setText(slot20_1, math.floor(slot0))
				end, slot0)
				slot0_1:scaleAnim(slot20_1, slot5_0, slot6_0, slot4_0 / 2)
			end)
		end

		if slot26_1 < slot27_1 then
			local slot28_1
			slot28_1 = slot0_1.evalueIndex == slot0_0.EQUIPMENT_ADDITION and COLOR_GREEN or COLOR_YELLOW

			table.insert(slot10, function (slot0)
				TweenValue(slot21_1, slot26_1, slot27_1, slot4_0, 0, function (slot0)
					setText(slot21_1, setColorStr("+" .. math.floor(slot0), slot28_1))
				end, slot0)
				slot0_1:scaleAnim(slot21_1, slot5_0, slot6_0, slot4_0 / 2)
			end)
		end

		setActive(slot21_1, slot27_1 ~= 0)

		if slot17 == AttributeType.Armor then
			setActive(slot20_1, false)
			setActive(slot21_1, false)
			setText(slot0_1.armorNameTxt, slot2:getShipArmorName())
		elseif slot17 == AttributeType.Expend then
			local slot28_1_1, slot29_1, slot30_1
			slot28_1_1 = slot2:getBattleTotalExpend()
			slot29_1 = slot1:getBattleTotalExpend()
			slot30_1 = findTF(slot18, "value")

			if slot29_1 ~= slot28_1_1 then
				table.insert(slot10, function (slot0)
					TweenValue(slot30_1, slot29_1, slot28_1_1, slot4_0, 0, function (slot0)
						setText(slot30_1, math.floor(slot0))
					end, slot0)
					slot0_1:scaleAnim(slot30_1, slot5_0, slot6_0, slot4_0 / 2)
				end)
			end

			setActive(slot21_1, false)
		elseif slot17 == AttributeType.OxyMax or slot17 == AttributeType.Tactics then
			slot28 = table.contains(ShipType.SubShipType, slot2:getShipType())

			setActive(slot19, slot28)
			setActive(slot18, slot28)

			if slot28 and slot17 == AttributeType.Tactics then
				slot29, slot30 = slot2:getTactics()

				setActive(slot20_1, false)
				setActive(slot21_1, true)
				setText(slot21_1, i18n(slot30))
			end
		end
	end

	parallelAsync(slot10, function ()
		if slot3_1 then
			slot3_1()
		end
	end)
end

slot0_0.scaleAnim = function(slot0, slot1_1, slot2_1, slot3_1, slot4_1, slot5_1, slot6_1)
	local slot7
	slot7 = LeanTween.scale(go(slot1_1), slot3_1, slot4_1)
	slot7 = slot7:setFrom(slot2_1)

	slot7:setOnComplete(System.Action(function ()
		if slot6_1 then
			slot6_1()
		end

		LeanTween.scale(go(slot1_1), slot2_1, slot4_1):setFrom(slot3_1):setOnComplete(System.Action(slot5_1))
	end))
end

slot0_0.clear = function(slot0)
	triggerToggle(slot0.evalueToggle, false)

	if LeanTween.isTweening(go(slot0.levelSlider)) then
		LeanTween.cancel(go(slot0.levelSlider))
	end

	if LeanTween.isTweening(go(slot0.powerTxt)) then
		LeanTween.cancel(go(slot0.powerTxt))
	end

	if LeanTween.isTweening(go(slot0.expInfo)) then
		LeanTween.cancel(go(slot0.expInfo))
	end

	slot0:removeLevelUpTip()

	slot0.additionValues = nil
end

return slot0_0
