local slot0_0
slot0_0 = class("WorldSwitchPlanningLayer", import("view.base.BaseUI"))
slot0_0.MODE_DIFFICULT = 0
slot0_0.MODE_SAFE = 1
slot0_0.MODE_TREASURE = 2
slot0_0.modeToggleDic = {
	[0] = {
		boss = true,
		wait_2 = true,
		wait = true,
		base = true,
		consume = true
	},
	{
		safe = true,
		wait_2 = true,
		wait = true,
		boss = true,
		consume = true
	},
	{
		treasure = true,
		consume = true,
		wait = true,
		boss = true
	}
}

slot0_0.getUIName = function(slot0)
	return "WorldSwitchPlanningUI"
end

slot0_0.init = function(slot0_1)
	local slot1, slot2, slot4, slot8, slot10, slot11, slot14, slot15, slot5_1
	pg.UIMgr.GetInstance():BlurPanel(slot0_1._tf)

	slot0_1.rtBg = slot0_1._tf:Find("bg")

	onButton(slot0_1, slot0_1.rtBg, function ()
		slot0_1:closeView()
	end, SFX_CANCEL)

	slot0_1.rtWindow = slot0_1._tf:Find("window")
	slot0_1.btnBack = slot0_1.rtWindow:Find("top/btnBack")

	onButton(slot0_1, slot0_1.btnBack, function ()
		slot0_1:closeView()
	end, SFX_CANCEL)

	slot0_1.btnCancel = slot0_1.rtWindow:Find("button_container/custom_button_2")

	setText(slot0_1.btnCancel:Find("pic"), i18n("text_cancel"))
	onButton(slot0_1, slot0_1.btnCancel, function ()
		slot0_1:closeView()
	end, SFX_CANCEL)

	slot0_1.btnConfirm = slot0_1.rtWindow:Find("button_container/custom_button_1")

	setText(slot0_1.btnConfirm:Find("pic"), i18n("text_confirm"))
	onButton(slot0_1, slot0_1.btnConfirm, function ()
		slot0_1:emit(WorldSwitchPlanningMediator.OnConfirm)
		slot0_1:closeView()
	end, SFX_CONFIRM)

	slot0_1.btnMove = slot0_1.rtWindow:Find("button_container/custom_button_3")

	setText(slot0_1.btnMove:Find("pic"), i18n("text_goto"))
	onButton(slot0_1, slot0_1.btnMove, function ()
		local slot0
		slot0 = nowWorld()

		if slot0:GetInventoryProxy():GetItemCount(WorldConst.SwitchPlainingItemId) > 0 then
			slot0_1:emit(WorldSwitchPlanningMediator.OnMove, {
				inMap = true,
				context = Context.New({
					mediator = WorldInventoryMediator,
					viewComponent = WorldInventoryLayer
				})
			})
		elseif not slot0:IsSystemOpen(WorldConst.SystemResetShop) then
			pg.TipsMgr.GetInstance():ShowTips(i18n("world_automode_treasure_3"))
		else
			slot0_1:emit(WorldSwitchPlanningMediator.OnMove, {
				inMap = false,
				context = Context.New({
					mediator = WorldShopMediator,
					viewComponent = WorldShopLayer
				})
			})
		end

		slot0_1:closeView()
	end, SFX_CONFIRM)

	slot0_1.rtContent = slot0_1.rtWindow:Find("content")

	onToggle(slot0_1, slot0_1.rtContent:Find("toggles/toggle_base"), function (slot0)
		if slot0 then
			slot0_1:updateView(slot0_0.MODE_DIFFICULT)
			scrollTo(slot0_1.rtView:Find("content"), nil, 1)
		end
	end, SFX_PANEL)
	onToggle(slot0_1, slot0_1.rtContent:Find("toggles/toggle_safe"), function (slot0)
		if slot0 then
			slot0_1:updateView(slot0_0.MODE_SAFE)
			scrollTo(slot0_1.rtView:Find("content"), nil, 1)
		end
	end, SFX_PANEL)

	slot4 = function(slot0)
		if slot0 then
			slot0_1:updateView(slot0_0.MODE_TREASURE)
			scrollTo(slot0_1.rtView:Find("content"), nil, 1)
		end
	end

	slot5_1 = SFX_PANEL

	onToggle(slot0_1, slot0_1.rtContent:Find("toggles/toggle_treasure"), slot4, slot5_1)

	slot0_1.rtView = slot0_1.rtContent:Find("view")

	for slot4, slot5_1 in ipairs({
		"base",
		"treasure"
	}) do
		local slot6_1, slot7_1, slot8_1, slot9_1, slot10_1
		slot6_1 = slot0_1.rtView
		slot6_1 = slot6_1:Find("content/" .. slot5_1 .. "/toggles")
		slot7_1 = slot6_1:Find("all")
		slot8_1 = {}
		slot9_1 = 0
		slot10_1 = slot6_1.childCount

		eachChild(slot6_1, function (slot0_2)
			onToggle(slot0_1, slot0_2, function (slot0)
				local slot2_3
				slot8_1[slot0_2.name] = slot0 and 1 or 0
				slot9_1 = slot9_1 + (slot0 and 1 or 0) - defaultValue(slot8_1[slot0_2.name], 0)
				slot2_3 = true

				if slot0_2 == slot7_1 and slot0 then
					eachChild(slot6_1, function (slot0)
						if slot0 ~= slot0_2 and GetComponent(slot0, typeof(Toggle)).isOn == true then
							triggerToggle(slot0, false)

							slot2_3 = false
						end
					end)
				elseif slot9_1 == 0 or slot9_1 >= slot10_1 - 1 then
					triggerToggle(slot7_1, true)

					slot2_3 = false
				elseif slot9_1 > 1 and GetComponent(slot7_1, typeof(Toggle)).isOn == true then
					triggerToggle(slot7_1, false)

					slot2_3 = false
				end

				if slot2_3 then
					slot0_1:saveConfig(slot5_1)
				end
			end, SFX_PANEL)
		end)
	end

	slot1 = pg.gameset.joint_boss_ticket.description
	slot2 = slot1[1] + slot1[2]
	slot4 = {}

	table.insert(slot4, "")
	table.insert(slot4, slot1[1] .. "&" .. slot2)
	table.insert(slot4, tostring(slot2))

	slot8 = slot4[3]
	slot0_1.togglesList = {
		safe = {
			getFlag = function ()
				return PlayerPrefs.GetString("auto_switch_difficult_safe", "all")
			end,
			setFlag = function (slot0)
				PlayerPrefs.SetString("auto_switch_difficult_safe", slot0)
				PlayerPrefs.Save()
			end,
			info = {
				all = "all",
				only = "only"
			}
		},
		wait = {
			getFlag = function ()
				return PlayerPrefs.GetInt("auto_switch_wait", 0)
			end,
			setFlag = function (slot0)
				PlayerPrefs.SetInt("auto_switch_wait", slot0)
				PlayerPrefs.Save()
			end,
			info = {
				yes = 1,
				no = 0
			}
		},
		wait_2 = {
			getFlag = function ()
				return PlayerPrefs.GetInt("auto_switch_wait_2", 0)
			end,
			setFlag = function (slot0)
				PlayerPrefs.SetInt("auto_switch_wait_2", slot0)
				PlayerPrefs.Save()
			end,
			info = {
				yes = 1,
				no = 0
			}
		},
		boss = {
			getFlag = function ()
				return getProxy(SettingsProxy):GetWorldBossProgressTipFlag()
			end,
			setFlag = function (slot0)
				getProxy(SettingsProxy):WorldBossProgressTipFlag(slot0)
			end,
			info = {
				no = slot4[1],
				["100"] = slot4[2],
				["200"] = slot8
			}
		},
		consume = {
			getFlag = function ()
				return getProxy(SettingsProxy):GetWorldFlag("consume_item")
			end,
			setFlag = function (slot0)
				getProxy(SettingsProxy):SetWorldFlag("consume_item", slot0)
			end,
			info = {
				yes = true,
				no = false
			}
		}
	}

	for slot8, slot9_1 in pairs(slot0_1.togglesList) do
		slot14 = "/toggles"
		slot10 = slot0_1.rtView:Find("content/" .. slot8 .. slot14)

		for slot14, slot15_1 in pairs(slot9_1.info) do
			onToggle(slot0_1, slot10:Find(slot14), function (slot0)
				if slot0 then
					slot9_1.setFlag(slot15_1)
				end
			end, SFX_PANEL)
		end
	end

	for slot9, slot10 in pairs({
		base = {
			text = "world_automode_setting_1",
			info = {
				["5"] = "world_automode_setting_1_2",
				until_4 = "world_automode_setting_1_1",
				["6"] = "world_automode_setting_1_3",
				all = "world_automode_setting_1_4"
			}
		},
		safe = {
			text = "world_automode_setting_2",
			info = {
				all = "world_automode_setting_2_2",
				only = "world_automode_setting_2_1"
			}
		},
		treasure = {
			text = "world_automode_setting_new_1",
			info = {
				all = "world_automode_setting_new_1_5",
				["6"] = "world_automode_setting_new_1_4",
				["5"] = "world_automode_setting_new_1_3",
				until_3 = "world_automode_setting_new_1_1",
				["4"] = "world_automode_setting_new_1_2"
			}
		},
		wait = {
			text = "world_automode_setting_all_1",
			info = {
				yes = "world_automode_setting_all_1_1",
				no = "world_automode_setting_all_1_2"
			}
		},
		wait_2 = {
			text = "world_automode_setting_all_4",
			info = {
				yes = "world_automode_setting_all_4_1",
				no = "world_automode_setting_all_4_2"
			}
		},
		boss = {
			text = "world_automode_setting_all_2",
			info = {
				["200"] = "world_automode_setting_all_2_3",
				["100"] = "world_automode_setting_all_2_2",
				no = "world_automode_setting_all_2_1"
			}
		},
		consume = {
			text = "world_automode_setting_all_3",
			info = {
				yes = "world_automode_setting_all_3_2",
				no = "world_automode_setting_all_3_1"
			}
		}
	}) do
		slot11 = slot0_1.rtView:Find("content/" .. slot9)
		slot15 = slot10.text

		setText(slot11:Find("Text"), i18n(slot15))

		for slot15, slot16 in pairs(slot10.info) do
			setText(slot11:Find("toggles/" .. slot15 .. "/Text"), i18n(slot16))
		end
	end

	setText(slot0_1.rtWindow:Find("top/bg/title"), i18n("world_automode_title_1"))
	setText(slot0_1.rtWindow:Find("top/bg/title/title_en"), i18n("world_automode_title_2"))
	setText(slot0_1.rtContent:Find("toggles/toggle_base/Text"), i18n("area_putong"))
	setText(slot0_1.rtContent:Find("toggles/toggle_safe/Text"), i18n("area_anquan"))
	setText(slot0_1.rtContent:Find("toggles/toggle_treasure/Text"), i18n("area_yinmi"))
end

slot0_0.didEnter = function(slot0)
	triggerToggle(slot0.rtContent:Find("toggles"):GetChild(PlayerPrefs.GetInt("auto_switch_mode", 0)), true)
end

slot0_0.willExit = function(slot0)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf)
end

slot0_0.initToggle = function(slot0, slot1)
	slot2 = slot0.togglesList[slot1]
	slot3 = slot2.getFlag()

	for slot7, slot8 in pairs(slot2.info) do
		if slot8 == slot3 then
			triggerToggle(slot0.rtView:Find("content/" .. slot1 .. "/toggles/" .. slot7), true)

			break
		end
	end
end

slot0_0.updateView = function(slot0_1, slot1_1)
	local slot2, slot3, slot5
	PlayerPrefs.SetInt("auto_switch_mode", slot1_1)
	PlayerPrefs.Save()

	slot2 = nowWorld()
	slot3 = slot1_1 == slot0_0.MODE_TREASURE and not slot2:GetGobalFlag("treasure_flag")

	setActive(slot0_1.rtView:Find("content"), not slot3)
	setActive(slot0_1.rtContent:Find("scrollbar"), not slot3)
	setActive(slot0_1.rtView:Find("tip"), slot3)
	setActive(slot0_1.btnConfirm, not slot3)
	setActive(slot0_1.btnMove, slot3)

	if slot3 then
		if slot2:GetInventoryProxy():GetItemCount(WorldConst.SwitchPlainingItemId) > 0 then
			setText(slot0_1.rtView:Find("tip/Text"), i18n("world_automode_treasure_2"))
		else
			setText(slot0_1.rtView:Find("tip/Text"), i18n("world_automode_treasure_1"))
		end
	end

	slot5 = slot0_1.rtView

	eachChild(slot5:Find("content"), function (slot0_2)
		setActive(slot0_2, slot0_0.modeToggleDic[slot1_1][slot0_2.name])

		if slot0_0.modeToggleDic[slot1_1] then
			switch(slot0_2.name, {
				base = function ()
					local slot2, slot4, slot5, slot0_3
					slot0_3 = {}
					slot4 = "auto_switch_difficult_base"
					slot5 = "all"

					for slot4, slot5 in ipairs(slot0_0.paresingToggleString(PlayerPrefs.GetString(slot4, slot5))) do
						slot0_3[slot5] = true
					end

					slot2 = slot0_1.rtView

					eachChild(slot2:Find("content/base/toggles"), function (slot0)
						triggerToggle(slot0, slot0_3[slot0.name])
					end)
				end,
				treasure = function ()
					local slot2, slot4, slot5, slot0_3
					slot0_3 = {}
					slot4 = "auto_switch_difficult_treasure"
					slot5 = "all"

					for slot4, slot5 in ipairs(slot0_0.paresingToggleString(PlayerPrefs.GetString(slot4, slot5))) do
						slot0_3[slot5] = true
					end

					slot2 = slot0_1.rtView

					eachChild(slot2:Find("content/treasure/toggles"), function (slot0)
						triggerToggle(slot0, slot0_3[slot0.name])
					end)
				end
			}, function ()
				slot0_1:initToggle(slot0_2.name)
			end)
		end
	end)
end

slot0_0.saveConfig = function(slot0, slot1)
	local slot4, slot2_1
	slot2_1 = {}
	slot4 = slot0.rtView

	eachChild(slot4:Find("content/" .. slot1 .. "/toggles"), function (slot0)
		if GetComponent(slot0, typeof(Toggle)).isOn then
			table.insert(slot2_1, slot0.name)
		end
	end)
	PlayerPrefs.SetString("auto_switch_difficult_" .. slot1, table.concat(slot2_1, "&"))
	PlayerPrefs.Save()
end

slot0_0.paresingToggleString = function(slot0)
	if not slot0 or slot0 == "" then
		return {}
	end

	return string.split(slot0, "&")
end

slot0_0.checkDifficultValid = function(slot0, slot1)
	for slot6, slot7 in ipairs(slot0_0.paresingToggleString(slot0)) do
		if slot7 == "all" then
			return true
		elseif string.sub(slot7, 1, 6) == "until_" then
			if slot1 <= tonumber(string.sub(slot7, 7)) then
				return true
			end
		elseif slot1 == tonumber(slot7) then
			return true
		end
	end

	return false
end

return slot0_0
