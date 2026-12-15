local slot0_0
slot0_0 = class("CityRebuildBookLayer", import("view.base.BaseUI"))
slot0_0.Building = "building"
slot0_0.Chara = "chara"
slot0_0.Buff = "buff"

slot0_0.getUIName = function(slot0)
	return "CityRebuildBookUI"
end

slot0_0.init = function(slot0)
	slot0.bg = slot0._tf:Find("bg")
	slot0.closeBtn = slot0._tf:Find("panel/closeBtn")
	slot0.buildingTg = slot0._tf:Find("panel/switch/building")
	slot0.charaTg = slot0._tf:Find("panel/switch/chara")
	slot0.buffTg = slot0._tf:Find("panel/switch/buff")
	slot0.buildingPage = slot0._tf:Find("panel/subPages/buildingPage")
	slot0.charaPage = slot0._tf:Find("panel/subPages/charaPage")
	slot0.buffPage = slot0._tf:Find("panel/subPages/buffPage")

	setText(slot0.buildingPage:Find("left/buildingScroll/Viewport/Content/city/title/name"), i18n("ninja_game_citylevel") .. ":")
	setText(slot0.charaPage:Find("left/charaScroll/Viewport/Content/city/title/name"), i18n("ninja_game_citylevel") .. ":")
	setText(slot0.buildingPage:Find("right/consumeTitle/Text"), i18n("ninja_game_buildcost"))
	setText(slot0.charaPage:Find("right/consumeTitle/Text"), i18n("ninja_game_allycost"))
	setText(slot0.buffPage:Find("left/panel/buildingDPS"), i18n("ninja_game_citydmg"))
	setText(slot0.buffPage:Find("left/panel/charaDPS"), i18n("ninja_game_allydmg"))
	setText(slot0.buffPage:Find("left/panel/DPS"), i18n("ninja_game_dps"))
	setText(slot0.buffPage:Find("left/panel/time"), i18n("ninja_game_time"))
	setText(slot0.buffPage:Find("left/panel/pts"), i18n("ninja_game_income"))
	setText(slot0.buffPage:Find("left/panel/pt"), i18n("ninja_game_ptcount"))
	setText(slot0.buffPage:Find("right/buffScroll/Viewport/Content/buff/descTitle"), i18n("ninja_game_buffeffect"))
	setText(slot0.buffPage:Find("right/buffScroll/Viewport/Content/buff/nextLevelPt/title"), i18n("ninja_game_buffcost"))
	setText(slot0.buffPage:Find("right/buffScroll/Viewport/Content/buff/levelMax"), i18n("ninja_game_levelblock"))
	pg.UIMgr.GetInstance():BlurPanel(slot0._tf)
end

slot0_0.didEnter = function(slot0_1)
	slot0_1:InitData()
	onButton(slot0_1, slot0_1.bg, function ()
		slot0_1:closeView()
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1.closeBtn, function ()
		slot0_1:closeView()
	end, SFX_CANCEL)
	onToggle(slot0_1, slot0_1.buildingTg, function (slot0)
		setActive(slot0_1.buildingPage, slot0)
		setActive(slot0_1.charaPage, not slot0)
		setActive(slot0_1.buffPage, not slot0)

		if slot0 then
			if slot0_1.page ~= slot0_0.Building then
				triggerToggle(slot0_1.firstBuildingTg, true)
			end

			slot0_1.page = slot0_0.Building
		end
	end, SFX_PANEL)
	onToggle(slot0_1, slot0_1.charaTg, function (slot0)
		setActive(slot0_1.buildingPage, not slot0)
		setActive(slot0_1.charaPage, slot0)
		setActive(slot0_1.buffPage, not slot0)

		if slot0 then
			if slot0_1.page ~= slot0_0.Chara then
				triggerToggle(slot0_1.firstCharaTg, true)
			end

			slot0_1.page = slot0_0.Chara
		end
	end, SFX_PANEL)
	onToggle(slot0_1, slot0_1.buffTg, function (slot0)
		setActive(slot0_1.buildingPage, not slot0)
		setActive(slot0_1.charaPage, not slot0)
		setActive(slot0_1.buffPage, slot0)

		if slot0 then
			slot0_1.page = slot0_0.Buff
		end
	end, SFX_PANEL)
	slot0_1:Refresh()
end

slot0_0.InitData = function(slot0)
	slot0.activityId = ActivityConst.NINJA_CITY_ACT_ID
	slot0.cityRebuildProxy = getProxy(CityRebuildProxy)
	slot0.cityRebuildData = slot0.cityRebuildProxy:GetData(slot0.activityId)
	slot0.page = slot0.contextData.page or slot0_0.Building

	if slot0.page == slot0_0.Building then
		slot0.showBuildingId = slot0.contextData.showId
	elseif slot0.page == slot0_0.Chara then
		slot0.showCharaId = slot0.contextData.showId
	end

	if not slot0.showBuildingId then
		slot0.showBuildingId = slot0.cityRebuildData.Levelbuildings[1][1]
	end

	if not slot0.showCharaId then
		slot0.showCharaId = slot0.cityRebuildData.Levelcharas[1][1]
	end
end

slot0_0.Refresh = function(slot0)
	slot0.virtualBagActivity = getProxy(ActivityProxy):getActivityById(slot0.activityId)

	slot0:RemoveTimer()
	slot0:RemoveAllTimers()
	slot0:RefreshBuildingPage()
	slot0:RefreshCharaPage()
	slot0:RefreshBuffPage()
	triggerToggle(slot0._tf:Find("panel/switch/" .. slot0.page), true)
	setActive(slot0.charaTg:Find("tip"), slot0_0.ShouldShowTip())
end

slot0_0.RefreshBuildingPage = function(slot0_1)
	local slot1, slot2_1
	slot1 = UIItemList.New(slot0_1.buildingPage:Find("left/buildingScroll/Viewport/Content"), slot0_1.buildingPage:Find("left/buildingScroll/Viewport/Content/city"))
	slot2_1 = slot0_1.cityRebuildData.Levelbuildings

	slot1:make(function (slot0, slot1_2, slot2)
		local slot4, slot5
		if slot0 == UIItemList.EventUpdate then
			local slot3_2
			slot3_2 = slot2_1[slot1_2 + 1]
			slot4 = slot0_1.cityRebuildData.cityLevel >= slot1_2 + 1 and Color.New(1, 1, 1, 1)
			slot4 = slot4 or Color.New(0.8196078431372549, 0.8196078431372549, 0.8196078431372549, 1)
			slot2:Find("title/name"):GetComponent(typeof(Text)).color = slot4
			slot2:Find("title/name/Text"):GetComponent(typeof(Text)).color = slot4

			setText(slot2:Find("title/name/Text"), "Lv." .. slot1_2 + 1)
			setActive(slot2:Find("title/name/lock"), slot0_1.cityRebuildData.cityLevel < slot1_2 + 1)

			slot5 = UIItemList.New(slot2:Find("buildings"), slot2:Find("buildings/building"))

			slot5:make(function (slot0, slot1, slot2)
				if slot0 == UIItemList.EventUpdate then
					local slot3_3, slot4_3, slot5_3, slot6_3
					slot3_3 = pg.activity_ninja_building[slot3_2[slot1 + 1]]
					slot4_3 = table.contains(slot0_1.cityRebuildData.buildings, slot3_3.id)

					setActive(slot2:Find("iconBg/lock"), slot0_1.cityRebuildData.cityLevel < slot1_2 + 1)
					setActive(slot2:Find("iconBg/icon"), slot0_1.cityRebuildData.cityLevel >= slot1_2 + 1)

					slot5_3 = ""

					if slot0_1.cityRebuildData.cityLevel >= slot1_2 + 1 then
						slot5_3 = slot4_3 and slot3_3.handbook_pic[2] or slot3_3.handbook_pic[1]
					end

					if slot5_3 ~= "" then
						GetImageSpriteFromAtlasAsync(slot5_3, "", slot2:Find("iconBg/icon"))
					end

					slot2:Find("nameMask/name"):GetComponent(typeof(Text)).color = slot0_1.cityRebuildData.cityLevel >= slot1_2 + 1 and Color.New(0, 0, 0, 1) or Color.New(0.34509803921568627, 0.3843137254901961, 0.4, 1)

					if slot4_3 then
						slot6_3 = slot3_3.name[2]

						if not slot6_3 then
							slot6_3 = slot3_3.name[1]
						end
					end

					setScrollText(slot2:Find("nameMask/name"), slot6_3)
					setActive(slot2:Find("isRepaired"), slot4_3)

					if slot0_1.cityRebuildData.cityLevel >= slot1_2 + 1 then
						slot2:GetComponent(typeof(Toggle)).interactable = true

						onToggle(slot0_1, slot2, function (slot0)
							if slot0 then
								slot0_1.showBuildingId = slot3_3.id

								setText(slot0_1.buildingPage:Find("right/name"), slot6_3)
								GetImageSpriteFromAtlasAsync(slot5_3, "", slot0_1.buildingPage:Find("right/iconBg/icon"))
								setText(slot0_1.buildingPage:Find("right/desc"), slot4_3 and slot3_3.desc[2] or slot3_3.desc[1])
								setActive(slot0_1.buildingPage:Find("right/consumeTitle"), not slot4_3)
								setActive(slot0_1.buildingPage:Find("right/consume"), not slot4_3)
								setActive(slot0_1.buildingPage:Find("right/rebuildBtn"), not slot4_3)

								if not slot4_3 then
									local slot2_4, slot3_4, slot4_4
									slot2_4 = {
										type = slot3_3.cost[1],
										id = slot3_3.cost[2],
										count = slot3_3.cost[3]
									}

									updateDrop(slot0_1.buildingPage:Find("right/consume/cost/mask/item"), slot2_4)
									onButton(slot0_1, slot0_1.buildingPage:Find("right/consume/cost"), function ()
										slot0_1:emit(BaseUI.ON_DROP, slot2_4)
									end, SFX_PANEL)

									slot3_4 = slot0_1.virtualBagActivity:getVitemNumber(slot3_3.cost[2])
									slot0_1.buildingPage:Find("right/consume/cost/mask/item/icon_bg/count"):GetComponent(typeof(Text)).color = slot3_4 < slot3_3.cost[3] and Color.New(0.8352941176470589, 0.4627450980392157, 0.4627450980392157, 1) or Color.New(1, 1, 1, 1)
									slot4_4 = {
										type = slot3_3.pt_cost[1],
										id = slot3_3.pt_cost[2],
										count = slot3_3.pt_cost[3]
									}

									updateDrop(slot0_1.buildingPage:Find("right/consume/ptCost/mask/item"), slot4_4)
									onButton(slot0_1, slot0_1.buildingPage:Find("right/consume/ptCost"), function ()
										slot0_1:emit(BaseUI.ON_DROP, slot4_4)
									end, SFX_PANEL)

									slot0_1.buildingPage:Find("right/consume/ptCost/mask/item/icon_bg/count"):GetComponent(typeof(Text)).color = slot0_1.cityRebuildData.pt < slot3_3.pt_cost[3] and Color.New(0.8352941176470589, 0.4627450980392157, 0.4627450980392157, 1) or Color.New(1, 1, 1, 1)

									onButton(slot0_1, slot0_1.buildingPage:Find("right/rebuildBtn"), function ()
										if slot3_4 < slot3_3.cost[3] or slot0_1.cityRebuildData.pt < slot3_3.pt_cost[3] then
											pg.TipsMgr.GetInstance():ShowTips(i18n("ninja_game_update_failed"))

											return
										end

										slot0_1:emit(CityRebuildBookMediator.REBUILD_OR_START_RECRUIT, slot0_1.activityId, slot3_3.id, slot3_3.cost, slot3_3.pt_cost)
									end, SFX_PANEL)
								end
							end
						end, SFX_PANEL)

						if slot0_1.showBuildingId == slot3_3.id then
							triggerToggle(slot2, true)
						end
					else
						slot2:GetComponent(typeof(Toggle)).interactable = false
					end

					if slot1_2 == 0 and slot1 == 0 then
						slot0_1.firstBuildingTg = slot2
					end
				end
			end)
			slot5:align(#slot3_2)
		end
	end)
	slot1:align(#slot2_1)
end

slot0_0.RefreshCharaPage = function(slot0_1)
	local slot1, slot2_1
	slot1 = UIItemList.New(slot0_1.charaPage:Find("left/charaScroll/Viewport/Content"), slot0_1.charaPage:Find("left/charaScroll/Viewport/Content/city"))
	slot2_1 = slot0_1.cityRebuildData.Levelcharas

	slot1:make(function (slot0, slot1_2, slot2)
		local slot4, slot5
		if slot0 == UIItemList.EventUpdate then
			local slot3_2
			slot3_2 = slot2_1[slot1_2 + 1]

			setActive(slot2, #slot3_2 > 0)

			if #slot3_2 > 0 then
				slot4 = slot0_1.cityRebuildData.cityLevel >= slot1_2 + 1 and Color.New(1, 1, 1, 1)
				slot4 = slot4 or Color.New(0.8196078431372549, 0.8196078431372549, 0.8196078431372549, 1)
				slot2:Find("title/name"):GetComponent(typeof(Text)).color = slot4
				slot2:Find("title/name/Text"):GetComponent(typeof(Text)).color = slot4

				setText(slot2:Find("title/name/Text"), "Lv." .. slot1_2 + 1)
				setActive(slot2:Find("title/name/lock"), slot0_1.cityRebuildData.cityLevel < slot1_2 + 1)

				slot5 = UIItemList.New(slot2:Find("charas"), slot2:Find("charas/chara"))

				slot5:make(function (slot0, slot1, slot2_3)
					if slot0 == UIItemList.EventUpdate then
						local slot3_3, slot4_3, slot5_3, slot6_3, slot9_3, slot7_3, slot8_3
						slot3_3 = pg.activity_ninja_building[slot3_2[slot1 + 1]]
						slot4_3 = table.contains(slot0_1.cityRebuildData.roles, slot3_3.id)
						slot5_3 = slot0_1.cityRebuildData.recruiting[slot3_3.id] ~= nil
						slot6_3 = false

						if slot5_3 then
							slot6_3 = slot3_3.time <= pg.TimeMgr.GetInstance():GetServerTime() - slot0_1.cityRebuildData.recruiting[slot3_3.id]
						end

						slot9_3 = slot2_3

						setActive(slot2_3.Find(slot9_3, "iconBg/time"), slot5_3 and not slot6_3)

						slot7_3 = slot0_1.cityRebuildData.recruiting[slot3_3.id]

						if slot5_3 and not slot6_3 then
							slot0_1:StartTimers(function ()
								local slot0
								slot0 = pg.TimeMgr.GetInstance():GetServerTime() - slot7_3

								if slot0 < slot3_3.time then
									setText(slot2_3:Find("iconBg/time/Text"), slot0_1:DescCDTime(slot3_3.time - slot0))

									slot2_3:Find("iconBg/time"):GetComponent(typeof(Image)).fillAmount = (slot3_3.time - slot0) / slot3_3.time
								else
									setActive(slot2_3:Find("iconBg/time"), false)
									slot0_1.timerList[slot3_3.id]:Stop()

									slot0_1.timerList[slot3_3.id] = nil
								end
							end, slot3_3.id)
						end

						setActive(slot2_3:Find("iconBg/lock"), slot0_1.cityRebuildData.cityLevel < slot1_2 + 1)
						setActive(slot2_3:Find("iconBg/icon"), slot0_1.cityRebuildData.cityLevel >= slot1_2 + 1)

						slot8_3 = ""

						if slot0_1.cityRebuildData.cityLevel >= slot1_2 + 1 then
							slot8_3 = slot4_3 and slot3_3.handbook_pic[2] or slot3_3.handbook_pic[1]
						end

						if slot8_3 ~= "" then
							GetImageSpriteFromAtlasAsync(slot8_3, "", slot2_3:Find("iconBg/icon"))
						end

						slot2_3:Find("nameMask/name"):GetComponent(typeof(Text)).color = slot0_1.cityRebuildData.cityLevel >= slot1_2 + 1 and Color.New(0, 0, 0, 1) or Color.New(0.34509803921568627, 0.3843137254901961, 0.4, 1)

						if slot4_3 then
							slot9_3 = slot3_3.name[2]

							if not slot9_3 then
								slot9_3 = slot3_3.name[1]
							end
						end

						setScrollText(slot2_3:Find("nameMask/name"), slot9_3)
						setActive(slot2_3:Find("isRepaired"), slot4_3)

						if slot0_1.cityRebuildData.cityLevel >= slot1_2 + 1 then
							slot2_3:GetComponent(typeof(Toggle)).interactable = true

							onToggle(slot0_1, slot2_3, function (slot0)
								local slot4
								if slot0 then
									slot0_1.showCharaId = slot3_3.id

									slot0_1:RemoveTimer()
									setText(slot0_1.charaPage:Find("right/name"), slot9_3)
									GetImageSpriteFromAtlasAsync(slot8_3, "", slot0_1.charaPage:Find("right/iconBg/icon"))
									setText(slot0_1.charaPage:Find("right/desc"), slot4_3 and slot3_3.desc[2] or slot3_3.desc[1])
									setActive(slot0_1.charaPage:Find("right/consumeTitle"), not slot4_3 and not slot5_3)
									setActive(slot0_1.charaPage:Find("right/consume"), not slot4_3 and not slot5_3)
									setActive(slot0_1.charaPage:Find("right/recruitBtn"), not slot4_3 and not slot5_3)

									if not slot4_3 and not slot5_3 then
										local slot2_4, slot3_4, slot4_4
										slot2_4 = {
											type = slot3_3.cost[1],
											id = slot3_3.cost[2],
											count = slot3_3.cost[3]
										}

										updateDrop(slot0_1.charaPage:Find("right/consume/cost/mask/item"), slot2_4)
										onButton(slot0_1, slot0_1.charaPage:Find("right/consume/cost"), function ()
											slot0_1:emit(BaseUI.ON_DROP, slot2_4)
										end, SFX_PANEL)

										slot3_4 = slot0_1.virtualBagActivity:getVitemNumber(slot3_3.cost[2])
										slot0_1.charaPage:Find("right/consume/cost/mask/item/icon_bg/count"):GetComponent(typeof(Text)).color = slot3_4 < slot3_3.cost[3] and Color.New(0.8352941176470589, 0.4627450980392157, 0.4627450980392157, 1) or Color.New(1, 1, 1, 1)
										slot4_4 = {
											type = slot3_3.pt_cost[1],
											id = slot3_3.pt_cost[2],
											count = slot3_3.pt_cost[3]
										}

										updateDrop(slot0_1.charaPage:Find("right/consume/ptCost/mask/item"), slot4_4)
										onButton(slot0_1, slot0_1.charaPage:Find("right/consume/ptCost"), function ()
											slot0_1:emit(BaseUI.ON_DROP, slot4_4)
										end, SFX_PANEL)

										slot0_1.charaPage:Find("right/consume/ptCost/mask/item/icon_bg/count"):GetComponent(typeof(Text)).color = slot0_1.cityRebuildData.pt < slot3_3.pt_cost[3] and Color.New(0.8352941176470589, 0.4627450980392157, 0.4627450980392157, 1) or Color.New(1, 1, 1, 1)

										onButton(slot0_1, slot0_1.charaPage:Find("right/recruitBtn"), function ()
											if slot3_4 < slot3_3.cost[3] or slot0_1.cityRebuildData.pt < slot3_3.pt_cost[3] then
												pg.TipsMgr.GetInstance():ShowTips(i18n("ninja_game_update_failed"))

												return
											end

											slot0_1:emit(CityRebuildBookMediator.REBUILD_OR_START_RECRUIT, slot0_1.activityId, slot3_3.id, slot3_3.cost, slot3_3.pt_cost)
										end, SFX_PANEL)
									end

									if slot5_3 then
										slot6_3 = slot3_3.time <= pg.TimeMgr.GetInstance():GetServerTime() - slot0_1.cityRebuildData.recruiting[slot3_3.id]
									end

									slot4 = slot5_3

									setActive(slot0_1.charaPage:Find("right/recruiting"), slot4 and not slot6_3)

									slot4 = slot5_3

									setActive(slot0_1.charaPage:Find("right/endRecruitBtn"), slot4 and slot6_3)

									if slot5_3 then
										if slot6_3 then
											local slot2_4_1
											slot2_4_1 = {
												slot3_3.id
											}

											onButton(slot0_1, slot0_1.charaPage:Find("right/endRecruitBtn"), function ()
												slot0_1:emit(CityRebuildBookMediator.END_RECRUIT, slot0_1.activityId, slot2_4_1)
											end, SFX_PANEL)

											return
										end

										slot0_1:StartTimer(function ()
											local slot0
											slot0 = pg.TimeMgr.GetInstance():GetServerTime() - slot7_3

											if slot0 < slot3_3.time then
												setText(slot0_1.charaPage:Find("right/recruiting/Text"), slot0_1:DescCDTime(slot3_3.time - slot0))
											else
												local slot1_5
												setActive(slot0_1.charaPage:Find("right/recruiting"), false)
												setActive(slot0_1.charaPage:Find("right/endRecruitBtn"), true)

												slot1_5 = {
													slot3_3.id
												}

												onButton(slot0_1, slot0_1.charaPage:Find("right/endRecruitBtn"), function ()
													slot0_1:emit(CityRebuildBookMediator.END_RECRUIT, slot0_1.activityId, slot1_5)
												end, SFX_PANEL)
												slot0_1:RemoveTimer()
											end
										end)
									end
								end
							end, SFX_PANEL)

							if slot0_1.showCharaId == slot3_3.id then
								triggerToggle(slot2_3, true)
							end
						else
							slot2_3:GetComponent(typeof(Toggle)).interactable = false
						end

						if slot1_2 == 0 and slot1 == 0 then
							slot0_1.firstCharaTg = slot2_3
						end
					end
				end)
				slot5:align(#slot3_2)
			end
		end
	end)
	slot1:align(#slot2_1)
end

slot0_0.RefreshBuffPage = function(slot0_1)
	local slot4, slot1_1, slot2_1, slot3_1
	slot0_1:SetSummaryPanel()

	slot1_1 = slot0_1.cityRebuildData.buffs
	slot2_1 = slot0_1.cityRebuildData.buffLevels

	table.sort(slot1_1, CompareFuncs({
		function (slot0)
			return pg.activity_ninja_buff[slot0].group
		end
	}))

	slot3_1 = pg.activity_ninja_city[slot0_1.cityRebuildData.cityLevel].buff
	slot4 = UIItemList.New(slot0_1.buffPage:Find("right/buffScroll/Viewport/Content"), slot0_1.buffPage:Find("right/buffScroll/Viewport/Content/buff"))

	slot4:make(function (slot0, slot1_2, slot2)
		local slot6, slot9, slot10
		if slot0 == UIItemList.EventUpdate then
			local slot3_2, slot4_2, slot7_2
			slot3_2 = pg.activity_ninja_buff[slot1_1[slot1_2 + 1]]
			slot4_2 = pg.activity_ninja_buff.get_id_list_by_group[slot1_2 + 1]
			slot6 = pg.activity_ninja_buff[slot4_2[slot3_2.level + 1]]
			slot7_2 = slot3_1[slot1_2 + 1]

			GetImageSpriteFromAtlasAsync(slot3_2.icon, "", slot2:Find("icon"))
			setText(slot2:Find("name"), i18n(pg.activity_ninja_buff[slot4_2[1]].name))
			setText(slot2:Find("level"), "LV." .. slot3_2.level)

			slot9 = 0

			setText(slot2:Find("desc"), i18n("ninja_buff_effect" .. slot3_2.group, string.format("%.2f", switch(slot3_2.group, {
				function ()
					return slot0_1:GetParam(5)^(slot2_1[1] - 1)
				end,
				function ()
					return slot0_1:GetParam(6) * slot2_1[2]
				end,
				function ()
					return (1 - slot0_1:GetParam(11)^(slot2_1[3] - 1)) * 100
				end,
				function ()
					return slot0_1:GetParam(15)^slot2_1[4]
				end,
				function ()
					return slot2_1[5]
				end,
				function ()
					return slot0_1:GetParam(7) * slot2_1[6] * 100
				end,
				function ()
					return slot0_1:GetParam(4) * slot2_1[7]
				end,
				function ()
					return slot0_1:GetParam(1)^(slot2_1[8] - 1)
				end,
				function ()
					return slot0_1:GetParam(3)^(slot2_1[9] - 1)
				end,
				function ()
					return slot2_1[10]
				end
			}))))

			slot10 = slot3_2.level < slot7_2 and slot6

			setActive(slot2:Find("nextLevelPt"), slot10)
			setActive(slot2:Find("upgradeBtn"), slot10)
			setActive(slot2:Find("upgradeTenBtn"), slot10)
			setActive(slot2:Find("levelMax"), not slot10)

			if slot3_2.level == pg.activity_ninja_city[5].buff[slot1_2 + 1] then
				setActive(slot2:Find("levelMax"), false)
			end

			if slot10 then
				local slot11_2
				slot11_2 = math.ceil(slot6.basic_cost * slot6.cost^(slot6.level - 1) * (1 - slot0_1:GetParam(7) * slot2_1[6]))

				setText(slot2:Find("nextLevelPt/Text"), slot11_2)
				onButton(slot0_1, slot2:Find("upgradeBtn"), function ()
					if slot0_1.cityRebuildData.pt < slot11_2 then
						pg.TipsMgr.GetInstance():ShowTips(i18n("ninja_game_update_failed"))

						return
					end

					slot0_1:emit(CityRebuildBookMediator.UPGRADE_BUFF, slot0_1.activityId, slot1_2 + 1, 1, slot11_2)
				end, SFX_PANEL)
				onButton(slot0_1, slot2:Find("upgradeTenBtn"), function ()
					local slot0, slot1, slot6
					slot0 = 1
					slot1 = slot11_2

					for slot5 = 2, 10 do
						slot6 = pg.activity_ninja_buff[slot4_2[slot3_2.level + slot5]]

						if slot7_2 < slot3_2.level + slot5 or not slot6 then
							break
						end

						slot0 = slot0 + 1
						slot1 = slot1_2 + 1 == 6 and slot1 + math.ceil(slot6.basic_cost * slot6.cost^(slot6.level - 1) * (1 - slot0_1:GetParam(7) * (slot3_2.level + slot5 - 1))) or slot1 + math.ceil(slot6.basic_cost * slot6.cost^(slot6.level - 1) * (1 - slot0_1:GetParam(7) * slot2_1[6]))
					end

					if slot0_1.cityRebuildData.pt < slot1 then
						pg.TipsMgr.GetInstance():ShowTips(i18n("ninja_game_update_failed"))

						return
					end

					slot0_1:emit(CityRebuildBookMediator.UPGRADE_BUFF, slot0_1.activityId, slot1_2 + 1, slot0, slot1)
				end, SFX_PANEL)
			end
		end
	end)
	slot4:align(#slot1_1)
end

slot0_0.SetSummaryPanel = function(slot0)
	local slot3, slot4, slot5, slot7, slot12, slot14
	slot1 = slot0.cityRebuildData.buildings
	slot3 = slot0.cityRebuildData.buffLevels
	slot4 = slot0.cityRebuildData.curLevel
	slot5 = slot4 % 5 == 0
	slot6 = 0
	slot7 = pg.activity_ninja_enemy[slot4].basic
	slot9 = math.ceil((#slot1 + slot3[10] + (#slot1 + slot3[10]) * slot0:GetParam(1)^(slot3[8] - 1) / slot0:GetParam(2)) * slot0:GetParam(3)^(slot3[9] - 1) + slot0:GetParam(4) * slot3[7])
	slot10 = math.ceil((#slot0.cityRebuildData.roles + slot3[5]) * slot0:GetParam(5)^(slot3[1] - 1) + slot0:GetParam(6) * slot3[2])
	slot11 = slot9 + slot10
	slot12 = CityRebuildData.PtToShow(slot0.cityRebuildData.pt)
	slot13 = math.ceil(((slot4 >= 51 or math.ceil(slot7 * (slot4 - 1 + slot0:GetParam(9)^(slot4 - 1)) * (slot5 and slot0:GetParam(10) or 1) * slot0:GetParam(11)^(slot3[3] - 1))) and math.ceil(slot7 * (slot0:GetParam(16) + slot0:GetParam(9)^slot0:GetParam(16) * slot0:GetParam(13)^(slot4 - (slot0:GetParam(16) + 1))) * (slot5 and slot0:GetParam(10) or 1) * slot0:GetParam(11)^(slot3[3] - 1))) / slot11)
	slot14 = string.format("%.2f", math.ceil(slot0:GetParam(14)^slot4 * slot0:GetParam(15)^slot3[4]) / slot13)

	setText(slot0.buffPage:Find("left/panel/buildingDPS/Text"), slot9)
	setText(slot0.buffPage:Find("left/panel/charaDPS/Text"), slot10)
	setText(slot0.buffPage:Find("left/panel/DPS/Text"), slot11)
	setText(slot0.buffPage:Find("left/panel/time/Text"), slot13 .. "s")
	setText(slot0.buffPage:Find("left/panel/pts/Text"), "+" .. slot14 .. "/s")
	setText(slot0.buffPage:Find("left/panel/pt/Text"), slot12)
end

slot0_0.GetParam = function(slot0, slot1)
	local slot2
	slot2 = pg.gameset["ninja_Param" .. slot1]

	return slot2.key_value ~= 0 and slot2.key_value or tonumber(slot2.description)
end

slot0_0.StartTimer = function(slot0, slot1)
	slot0.timer = Timer.New(slot1, 1, -1)

	slot0.timer:Start()
end

slot0_0.RemoveTimer = function(slot0)
	if slot0.timer then
		slot0.timer:Stop()

		slot0.timer = nil
	end
end

slot0_0.StartTimers = function(slot0, slot1, slot2)
	if not slot0.timerList then
		slot0.timerList = {}
	end

	slot3 = Timer.New(slot1, 1, -1)

	slot3:Start()

	slot0.timerList[slot2] = slot3
end

slot0_0.RemoveAllTimers = function(slot0)
	if slot0.timerList then
		for slot4, slot5 in pairs(slot0.timerList) do
			slot5:Stop()
		end

		slot0.timerList = {}
	end
end

slot0_0.DescCDTime = function(slot0, slot1)
	return string.format("%02d:%02d", math.floor(slot1 / 60), slot1 % 60)
end

slot0_0.willExit = function(slot0)
	slot0:RemoveTimer()
	slot0:RemoveAllTimers()
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf)
end

slot0_0.ShouldShowTip = function()
	local slot0
	slot0 = getProxy(CityRebuildProxy):GetData(ActivityConst.NINJA_CITY_ACT_ID)

	if not slot0 then
		return false
	end

	for slot4, slot5 in pairs(slot0.recruiting) do
		if pg.activity_ninja_building[slot4].time <= pg.TimeMgr.GetInstance():GetServerTime() - slot5 then
			return true
		end
	end

	return false
end

return slot0_0
