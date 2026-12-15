slot0 = class("FormationSuggestionShipInfoScene", import("view.base.BaseUI"))

slot0.getUIName = function(slot0)
	return "FormationSuggestionShipInfoUI"
end

slot0.init = function(slot0_1)
	setText(slot0_1.uiTitleText, i18n("formation_suggestion_info_title"))
	setText(slot0_1.uiLockText, i18n("formation_suggestion_info_not_get"))
	setText(slot0_1.uiUnLockText, i18n("formation_suggestion_info_got"))
	setText(slot0_1.uiGoDockText, i18n("formation_suggestion_info_go_dock"))
	setText(slot0_1.uiEquipTitleText1, i18n("formation_suggestion_info_equip_recommend"))
	setText(slot0_1.uiEquipTitleText2, i18n("formation_suggestion_info_equip_transitional"))
	setText(slot0_1.uiEquipTipText, i18n("formation_suggestion_info_equip_tip"))
	setText(slot0_1.uiBackText, i18n("formation_suggestion_info_back"))

	slot0_1.shipView = FormationSuggestionShipItem.New(tf(slot0_1.uiShipItem), slot0_1)
	slot0_1.equipView1 = FormationSuggestionShipEquipPanel.New(tf(slot0_1.uiEquipPanel1), slot0_1)
	slot0_1.equipView2 = FormationSuggestionShipEquipPanel.New(tf(slot0_1.uiEquipPanel2), slot0_1, true)

	onButton(slot0_1, slot0_1.uiGoDockBtn, function ()
		slot0_1:emit(BaseUI.ON_GO_SCENE, SCENE.DOCKYARD, {
			mode = DockyardScene.MODE_OVERVIEW
		})
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.uiBackBtn, function ()
		slot0_1:closeView()
	end, SOUND_BACK)

	slot0_1.skillList = UIItemList.New(slot0_1.uiSkillParent, slot0_1.uiSkillItem)
	slot0_1.obtainList = UIItemList.New(slot0_1.uiObtainParent, slot0_1.uiObtainItem)
end

slot0.didEnter = function(slot0_1)
	local slot6, slot1_1, slot2_1, slot3_1, slot4_1, slot5_1, slot8_1
	slot0_1:OverlayPanel(slot0_1._tf, {
		pbList = {
			slot0_1.uiBlurTf
		}
	})

	slot0_1.id = slot0_1.contextData.id
	slot1_1 = pg.chapter_suggestion_char[slot0_1.id]

	slot0_1.shipView:SetData(slot0_1.id)
	slot0_1.equipView1:SetData(slot1_1.wepaon)
	slot0_1.equipView2:SetData(slot1_1.wepaon_2)

	slot2_1 = Ship.New({
		id = slot0_1.id,
		configId = slot1_1.char_id,
		level = slot1_1.char_lv
	})

	setText(slot0_1.uiNameText, slot2_1:GetColorName())

	slot3_1 = pg.ship_data_template[slot1_1.char_id].group_type
	slot4_1 = getProxy(BayProxy):findShipsByGroup(slot3_1)

	for slot8_1 = #slot4_1, 1, -1 do
		if slot1_1.remoulded == 1 and not slot4_1[slot8_1]:isRemoulded() then
			table.remove(slot4_1, slot8_1)
		end
	end

	slot5_1 = #slot4_1 > 0

	setActive(slot0_1.uiUnLockGo, slot5_1)
	setActive(slot0_1.uiLockGo, not slot5_1)
	setActive(slot0_1.uiLvGo, slot5_1)

	slot6 = 1

	for slot10, slot11 in ipairs(slot4_1) do
		if slot6 < slot11.level then
			slot6 = slot11.level or slot6
		end
	end

	setText(slot0_1.uiLevelText, i18n("formation_suggestion_info_level", slot6))
	slot0_1.skillList:make(function (slot0, slot1, slot2)
		local slot3, slot4, slot5, slot6, slot7, slot13, slot14, slot15
		if slot0 == UIItemList.EventUpdate then
			slot3 = slot1_1.skill_lv[slot1 + 1]
			slot4 = slot3[1]
			slot5 = findTF(slot2, "level")

			if slot5_1 then
				slot7 = 1

				if slot2_1:isBluePrintShip() and getProxy(TechnologyProxy):getBluePrintVOByGroupID(slot3_1) then
					for slot11, slot12 in ipairs(slot4_1) do
						slot13 = slot12:fateSkillChange(slot4)

						if slot13 ~= slot4 then
							slot4 = slot13

							break
						end
					end
				end

				for slot11, slot12 in ipairs(slot4_1) do
					if slot1_1.remoulded == 0 then
						slot14 = pg.ship_data_template[slot12.configId].buff_list_display[table.keyof(pg.ship_data_template[slot2_1.configId].buff_list_display, slot4)]

						if slot12.skills[slot14] then
							slot15 = slot12.skills[slot14].level

							if slot7 < slot15 then
								slot7 = slot15 or slot7
							end
						end
					end

					if slot12.skills[slot4] then
						slot13 = slot12.skills[slot4].level

						if slot7 < slot13 then
							slot7 = slot13 or slot7
						end
					end
				end

				if slot3[2] <= slot7 then
					setText(slot5, i18n("formation_suggestion_info_level_recommend", string.format("<color=#ffffff>Lv.%s</color>/%s", slot7, slot3[2])))
				else
					setText(slot5, i18n("formation_suggestion_info_level_recommend", string.format("<color=#d53333>Lv.%s</color>/%s", slot7, slot3[2])))
				end
			else
				setText(slot5, i18n("formation_suggestion_info_level_recommend", string.format("Lv.%s", slot3[2])))
			end

			slot6 = getSkillConfig(slot4)

			LoadImageSpriteAsync("skillicon/" .. slot6.icon, "", findTF(slot2, "icon"))
			setScrollText(findTF(slot2, "mask/name"), getSkillName(slot6.id))
		end
	end)
	slot0_1.skillList:align(#slot1_1.skill_lv)

	slot8_1 = pg.ship_data_group[pg.ship_data_group.get_id_list_by_group_type[slot2_1:getGroupId()][1]].description

	slot0_1.obtainList:make(function (slot0, slot1, slot2)
		local slot4, slot5
		if slot0 == UIItemList.EventUpdate then
			local slot3_2
			slot3_2 = slot8_1[slot1 + 1]

			setScrollText(findTF(slot2, "text/text"), i18n("formation_suggestion_info_obtain", HXSet.hxLan(slot3_2[1])))

			slot4 = findTF(slot2, "goBtn")
			slot5 = slot3_2[2][1] == ""

			setGray(slot4, slot5)

			if not slot5 then
				onButton(slot0_1, slot4, function ()
					if slot3_2[2][1] == "" then
						return
					end

					slot0_1:emit(FormationSuggestionShipInfoMediator.JUMP_TO_SCENE, {
						sceneData = slot3_2[2],
						activityID = slot3_2[3]
					})
				end, SFX_PANEL)
			end
		end
	end)
	slot0_1.obtainList:align(#slot8_1)
end

slot0.willExit = function(slot0)
	slot0:UnOverlayPanel(slot0._tf)
	slot0.shipView:willExit()

	slot0.shipView = nil

	slot0.skillList:Dispose()

	slot0.skillList = nil

	slot0.obtainList:Dispose()

	slot0.obtainList = nil

	slot0.equipView1:willExit()

	slot0.equipView1 = nil

	slot0.equipView2:willExit()

	slot0.equipView2 = nil

	pg.m02:sendNotification(GAME.FORMATION_SUGGESTION_EXIT_SHIP_INFO)
end

return slot0
