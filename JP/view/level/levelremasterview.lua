local slot0_0
slot0_0 = class("LevelRemasterView", import("..base.BaseSubView"))

slot0_0.getUIName = function(slot0)
	return "LevelRemasterView"
end

slot0_0.getResource = function(slot0)
	local slot1_1, slot2_1, slot3_1, slot4_1, slot5_1
	slot1_1 = {}

	slot2_1 = function(slot0, slot1)
		local slot3
		slot3 = Drop.New({
			type = slot0,
			id = slot1
		}):getIcon()

		if noEmptyStr(slot3) then
			table.insert(slot1_1, slot3)
		end
	end

	slot3_1 = function(slot0, slot1)
		if slot0 ~= DROP_TYPE_SHIP then
			return
		end

		table.insertto(slot1_1, ResPathSupport.GetPaintingSquareIconListByPaintingName(Ship.getPaintingName(slot1)))
	end

	slot4_1 = function(slot0)
		if slot0 == nil then
			return
		end

		table.insert(slot1_1, ResPathSupport.ConstPath.LevelMap .. "/" .. slot0)
	end

	slot5_1 = function(slot0)
		if slot0 == nil then
			return
		end

		table.insert(slot1_1, "ui/" .. slot0)
	end

	_.each(pg.re_map_template.all, function (slot0)
		local slot1, slot2
		slot1 = pg.re_map_template[slot0]

		if slot1 and noEmptyStr(slot1.bg) then
			slot2 = ResPathSupport.CombinePath(ResPathSupport.ConstPath.UI.ActivityBanner, slot1.bg)

			table.insert(slot1_1, slot2)

			if HXSet.isHx() then
				table.insert(slot1_1, slot2 .. "_hx")
			end
		end

		_.each(slot1.drop_gain or {}, function (slot0)
			if #slot0 > 0 then
				slot2_1(slot0[2], slot0[3])
				slot3_1(slot0[2], slot0[3])
			end
		end)
		_.each(slot1.drop_display or {}, function (slot0)
			if slot0[1] then
				slot2_1(slot0[1][1], slot0[1][2])
				slot3_1(slot0[1][1], slot0[1][2])
			end
		end)
		_.each(slot1.drop_display_sp or {}, function (slot0)
			if slot0[1] then
				slot2_1(slot0[1][1], slot0[1][2])
				slot3_1(slot0[1][1], slot0[1][2])
			end
		end)
		_.each(slot1.config_data, function (slot0)
			local slot1, slot2
			slot1 = pg.chapter_template[slot0]

			if slot1 then
				slot2 = pg.expedition_data_by_map[slot1.map]

				if slot2 then
					slot4_1(slot2.bg)
					slot5_1(slot2.ani_name)
				end
			end
		end)
	end)

	return ResPathSupport.UniqueLuaArr(table.insertto(slot1_1, slot0_0.super.getResource(slot0)))
end

slot0_0.OnInit = function(slot0_1)
	local slot3, slot1_1, slot2_1
	slot1_1 = slot0_1._tf
	slot0_1.content = slot1_1:Find("list/content")
	slot1_1 = slot0_1.content
	slot0_1.item = slot1_1:Find("item")
	slot1_1 = slot0_1._tf
	slot0_1.numsTxt = slot1_1:Find("nums/text")
	slot1_1 = slot0_1._tf
	slot0_1.helpBtn = slot1_1:Find("help")

	setActive(slot0_1.item, false)

	slot1_1 = slot0_1._tf
	slot0_1.getRemasterTF = slot1_1:Find("getBtn/state_before")
	slot1_1 = slot0_1._tf
	slot0_1.gotRemasterTF = slot1_1:Find("getBtn/state_after")
	slot1_1 = slot0_1._tf
	slot0_1.exToggle = slot1_1:Find("toggles/EX")
	slot1_1 = slot0_1._tf
	slot0_1.spToggle = slot1_1:Find("toggles/SP")

	slot0_1:bind(LevelUIConst.FLUSH_REMASTER_INFO, function (slot0)
		if not slot0_1:isShowing() then
			return
		end

		slot0_1:flushOnly()
	end)
	slot0_1:bind(LevelUIConst.FLUSH_REMASTER_TICKET, function (slot0)
		if not slot0_1:isShowing() then
			return
		end

		slot0_1:updateTicketDisplay()
	end)

	slot1_1 = getProxy(ChapterProxy)
	slot2_1 = pg.TimeMgr.GetInstance()
	slot0_1.itemList = UIItemList.New(slot0_1.content, slot0_1.item)
	slot3 = slot0_1.itemList

	slot3:make(function (slot0, slot1, slot2)
		local slot4, slot5, slot6, slot7, slot8, slot10, slot11, slot12, slot18, slot21, slot22
		slot1 = slot1 + 1

		if slot0 == UIItemList.EventUpdate then
			local slot3_2
			slot3_2 = slot0_1.temp[slot1]

			setActive(slot2:Find("right"), slot1 % 2 > 0)

			slot4 = slot2:Find("bg/icon")
			slot5 = slot2:Find("bg/lock")
			slot6 = slot2:Find("bg/wait")
			slot7 = slot2:Find("bg/tip")

			setActive(slot4, false)
			setActive(slot5, false)
			setActive(slot6, false)
			setActive(slot7, false)

			if not slot3_2 then
				setActive(slot6, true)
				onButton(slot0_1, slot6, function ()
					pg.TipsMgr.GetInstance():ShowTips(i18n("levelScene_remaster_do_not_open"))
				end, SFX_PANEL)
			elseif not slot2_1:inTime(slot3_2.time) then
				setActive(slot5, true)
				onButton(slot0_1, slot5, function ()
					pg.TipsMgr.GetInstance():ShowTips(i18n("levelScene_remaster_do_not_open"))
				end, SFX_PANEL)
			else
				setActive(slot4, true)
				GetImageSpriteFromAtlasAsync("activitybanner/" .. slot3_2.bg, "", slot4)

				slot8 = slot4:Find("info")

				setText(slot8:Find("dec1/index"), slot1 < 10 and "0" .. slot1 or slot1)
				setText(slot8:Find("progress/Text"), BossRushChapterRemasterHelper.GetProgress(slot3_2.id) .. "%")
				onButton(slot0_1, slot4, function ()
					local slot0
					if BossRushChapterRemasterHelper.IsRemasterByActivity(slot3_2.id) then
						slot0_1:HandleActTypeRemaster(slot3_2)

						return
					end

					slot0 = (function ()
						local slot0, slot4, slot5
						slot0 = pg.chapter_template[slot3_2.config_data[1]].map
						slot4 = "remaster_lastmap_" .. slot3_2.id
						slot5 = slot0

						for slot4, slot5 in ipairs({
							PlayerPrefs.GetInt(slot4, slot5),
							slot0
						}) do
							if slot1_1:getMapById(slot5):isUnlock() then
								return slot5
							end
						end
					end)()

					if slot0 then
						slot0_1.onSelectMap(slot0)
						slot0_1:Hide()
					end
				end, SFX_PANEL)

				slot10 = BossRushChapterRemasterHelper.ChapterAwardInfo(slot3_2.id)
				slot11 = underscore.to_array(slot3_2.drop_display)

				if slot10 then
					table.insert(slot11, 1, slot10)
				elseif #slot3_2.drop_display_sp > 0 then
					slot11 = table.mergeArray(slot3_2.drop_display_sp, slot11)
				end

				slot12 = slot8:Find("content")

				eachChild(slot12, function (slot0)
					setActive(slot0, false)
				end)

				for slot16, slot17_2 in ipairs(slot11) do
					slot18 = slot12.childCount < slot16 and cloneTplTo(slot12:GetChild(0), slot12)
					slot18 = slot18 or slot12:GetChild(slot16 - 1)

					setActive(slot18, true)

					if slot10 and slot16 == 1 then
						local slot19_2, slot20_2, slot23_2, slot24_2, slot25_2, slot26_2
						slot19_2 = slot10[1]
						slot20_2, slot21, slot22, slot23_2, slot24_2 = unpack(slot10[2])
						slot24_2 = slot10[3]
						slot25_2 = slot1_1:getRemasterInfo(slot24_2, slot20_2, slot19_2)

						setActive(slot7, slot23_2 <= slot25_2.count)
						setActive(slot18:Find("mark"), slot25_2.count < slot23_2)
						setActive(slot18:Find("Slider"), slot25_2.count < slot23_2)
						setActive(slot18:Find("achieve"), slot23_2 <= slot25_2.count)
						setSlider(slot18:Find("Slider"), 0, slot23_2, slot25_2.count)

						slot26_2 = {
							type = slot21,
							id = slot22
						}

						updateDrop(slot18:Find("IconTpl"), slot26_2)
						onButton(slot0_1, slot18:Find("IconTpl"), function ()
							local slot0, slot1
							slot0 = BossRushChapterRemasterHelper.GetAwardName(slot24_2, slot20_2)
							slot1 = pg.MsgboxMgr.GetInstance()

							slot1:ShowMsgBox({
								hideYes = true,
								hideNo = true,
								type = MSGBOX_TYPE_SINGLE_ITEM,
								drop = slot26_2,
								remaster = {
									word = i18n("level_remaster_tip4", slot0),
									number = slot25_2.count .. "/" .. slot23_2,
									btn_text = i18n(slot25_2.count < slot23_2 and "level_remaster_tip2" or "level_remaster_tip3"),
									btn_call = function ()
										local slot0, slot1, slot2
										if slot25_2.count < slot23_2 then
											if slot24_2 and slot24_2 > 0 then
												slot0_1:emit(LevelMediator2.ON_BOSSRUSH_REMASTER_ACTIVITY, slot24_2)
												slot0_1:Hide()

												return
											end

											slot0 = pg.chapter_template[slot20_2].map
											slot1, slot2 = slot1_1:getMapById(slot0):isUnlock()

											if not slot1 then
												pg.TipsMgr.GetInstance():ShowTips(slot2)
											else
												slot0_1.onSelectMap(slot0)
												slot0_1:Hide()
											end
										else
											slot0_1:emit(LevelMediator2.ON_CHAPTER_REMASTER_AWARD, slot20_2, slot19_2, slot24_2)
										end
									end
								}
							})
						end, SFX_PANEL)
					else
						local slot19_2_1
						slot19_2_1 = {
							type = slot17_2[1][1],
							id = slot17_2[1][2]
						}

						updateDrop(slot18:Find("IconTpl"), slot19_2_1)
						onButton(slot0_1, slot18:Find("IconTpl"), function ()
							local slot0
							slot0 = pg.MsgboxMgr.GetInstance()

							slot0:ShowMsgBox({
								hideYes = true,
								hideNo = true,
								type = MSGBOX_TYPE_SINGLE_ITEM,
								drop = slot19_2_1,
								remaster = {
									word = i18n("level_remaster_tip1") .. slot17_2[2],
									btn_text = i18n("text_confirm")
								}
							})
						end, SFX_PANEL)
						setActive(slot18:Find("mark"), false)
						setActive(slot18:Find("Slider"), false)
						setActive(slot18:Find("achieve"), false)
					end
				end
			end
		end
	end)
	onButton(slot0_1, slot0_1.getRemasterTF, function ()
		if pg.gameset.reactivity_ticket_max.key_value < slot1_1.remasterTickets + pg.gameset.reactivity_ticket_daily.key_value then
			pg.MsgboxMgr.GetInstance():ShowMsgBox({
				content = i18n("tack_tickets_max_warning", math.max(pg.gameset.reactivity_ticket_max.key_value - slot1_1.remasterTickets, 0)),
				onYes = function ()
					slot0_1:emit(LevelMediator2.ON_CLICK_RECEIVE_REMASTER_TICKETS_BTN)
				end
			})

			return
		end

		slot0_1:emit(LevelMediator2.ON_CLICK_RECEIVE_REMASTER_TICKETS_BTN)
	end, SFX_PANEL)
end

slot0_0.HandleActTypeRemaster = function(slot0_1, slot1)
	local slot3, slot4, slot7, slot8, slot2_1, slot5_1, slot6_1
	slot2_1 = slot1.activity_id
	slot3 = getProxy(ActivityPermanentProxy)
	slot5_1 = slot3
	slot4 = slot3.GetActivityTypeById(slot5_1, slot2_1)
	slot5_1 = slot4 and slot3:getDoingActivityId(slot4)

	slot6_1 = function()
		slot0_1:emit(LevelMediator2.ON_BOSSRUSH_REMASTER_ACTIVITY, slot2_1)
	end

	slot7 = function()
		seriesAsync({
			function (slot0)
				local slot1
				slot1 = BossRushChapterRemasterHelper.GetRemasterByActivityId(slot5_1)

				assert(slot1, "oldTempplate is nil, activityId: " .. slot5_1)
				slot0_1:emit(LevelMediator2.RECORD_ACTIVITY_PERMANENT_PROGRESS, slot1.id, slot0)
			end
		}, slot6_1)
	end

	if slot5_1 and slot5_1 ~= slot2_1 then
		slot8 = pg.MsgboxMgr.GetInstance()

		slot8:ShowMsgBox({
			content = i18n("bossrush_act_remaster_close_prev_one_tip"),
			onYes = slot7
		})

		return
	end

	slot6_1()
end

slot0_0.OnDestroy = function(slot0)
	slot0.onItem = nil

	if slot0:isShowing() then
		slot0:Hide()
	end
end

slot0_0.Show = function(slot0)
	slot0_0.super.Show(slot0)
	pg.UIMgr.GetInstance():BlurPanel(slot0._tf)
end

slot0_0.Hide = function(slot0)
	slot0_0.super.Hide(slot0)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf, slot0._parentTf)
end

slot0_0.set = function(slot0, slot1, slot2)
	slot0.templates = {}

	for slot6, slot7 in ipairs(pg.re_map_template.all) do
		table.insert(slot0.templates, pg.re_map_template[slot7])
	end

	slot0.onSelectMap = slot1

	slot0:flush(slot2)
end

slot0_0.flush = function(slot0_1, slot1)
	local slot2, slot3
	onButton(slot0_1, slot0_1._tf:Find("bg"), function ()
		slot0_1:Hide()
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1.helpBtn, function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = i18n("levelScene_remaster_help_tip")
		})
	end, SFX_PANEL)
	slot0_1:updateTicketDisplay()

	slot2 = {
		slot0_1.exToggle,
		slot0_1.spToggle
	}
	slot3 = getProxy(ChapterProxy)

	for slot7_1, slot8 in ipairs(slot2) do
		onToggle(slot0_1, slot8, function (slot0)
			if slot0 then
				local slot1_2
				slot0_1.temp = underscore.filter(slot0_1.templates, function (slot0)
					return BossRushChapterRemasterHelper.GetExOrSp4Filter(slot0.activity_type) == slot7_1
				end)
				slot1_2 = {}

				for slot5, slot6 in ipairs(slot0_1.temp) do
					slot1_2[slot6.id] = BossRushChapterRemasterHelper.ExistCanGetAward(slot6.id) and 0 or 1
				end

				table.sort(slot0_1.temp, CompareFuncs({
					function (slot0)
						return slot1_2[slot0.id] or 1
					end,
					function (slot0)
						return slot0.order
					end
				}))
				slot0_1.itemList:align(math.max(math.ceil(#slot0_1.temp / 2) * 2, 4))
			end
		end, SFX_PANEL)
	end

	triggerToggle(slot2[slot1 and 2 or 1], true)
end

slot0_0.MatchType = function(slot0, slot1, slot2)
	return slot1 == slot2
end

slot0_0.flushOnly = function(slot0)
	slot0.itemList:align(math.max(math.ceil(#slot0.temp / 2) * 2, 4))
end

slot0_0.updateTicketDisplay = function(slot0)
	local slot1, slot2
	slot1 = getProxy(ChapterProxy)
	slot2 = slot1.remasterDailyCount > 0

	SetActive(slot0.getRemasterTF, not slot2)
	SetActive(slot0.gotRemasterTF, slot2)
	setText(slot0.numsTxt, slot1.remasterTickets .. "/" .. pg.gameset.reactivity_ticket_max.key_value)
end

return slot0_0
