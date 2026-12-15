slot0 = class("NavalAcademyShipsView")

slot0.Ctor = function(slot0, slot1)
	slot0.parent = slot1
	slot0.academyStudents = {}
	slot0._map = slot1._tf:Find("academyMap/map")
	slot0._shipTpl = slot0._map:Find("ship")
	slot0._fountain = slot0._map:Find("fountain")
	slot0.academyGraphPath = GraphPath.New(AcademyGraph)
end

slot0.BindBuildings = function(slot0, slot1)
	slot0.buildings = _.map(slot1, function (slot0)
		return slot0._tf
	end)
end

slot0.Refresh = function(slot0_1)
	local slot10, slot1_1, slot2_1
	slot1_1, slot2_1 = slot0_1:getStudents()

	_.each(_.keys(slot0_1.academyStudents), function (slot0)
		local slot1, slot2, slot3
		slot1 = slot1_1[slot0]
		slot2 = slot2_1[slot0]
		slot3 = slot0_1.academyStudents[slot0]

		if slot1 then
			slot3:updateStudent(slot1, slot2)
		else
			slot3:detach()
		end
	end)

	for slot6, slot7_1 in pairs(slot1_1) do
		if not slot0_1.academyStudents[slot6] then
			local slot8_1
			slot8_1 = slot2_1[slot6]
			slot10 = NavalAcademyStudent.New(cloneTplTo(slot0_1._shipTpl, slot0_1._map).gameObject)

			slot10:attach()
			slot10:setPathFinder(slot0_1.academyGraphPath)
			slot10:setCallBack(function (slot0)
				slot0_1:onStateChange(slot7_1, slot0)
			end, function (slot0, slot1)
				slot0_1:onTask(slot7_1, slot8_1)
			end)
			slot10:updateStudent(slot7_1, slot8_1)

			slot0_1.academyStudents[slot6] = slot10
		end
	end

	slot0_1:sortStudents()
end

slot0.Init = function(slot0)
	slot0:Refresh()
end

slot0.onStateChange = function(slot0_1, slot1, slot2)
	if slot0_1.sortTimer then
		slot0_1.sortTimer:Stop()

		slot0_1.sortTimer = nil
	end

	if slot2 == NavalAcademyStudent.ShipState.Walk then
		slot0_1.sortTimer = Timer.New(function ()
			slot0_1:sortStudents()
		end, 0.2, -1)

		slot0_1.sortTimer:Start()
	end
end

slot0.sortStudents = function(slot0)
	local slot1
	slot1 = {}

	table.insertto(slot1, slot0.buildings)

	for slot5, slot6 in pairs(slot0.academyStudents) do
		table.insert(slot1, slot6._tf)
	end

	table.sort(slot1, function (slot0, slot1)
		return slot1.anchoredPosition.y < slot0.anchoredPosition.y
	end)

	slot2 = 0

	for slot6, slot7 in ipairs(slot1) do
		slot7:SetSiblingIndex(slot2)

		slot2 = slot2 + 1
	end
end

slot0.onTask = function(slot0, slot1_1, slot2)
	local slot3, slot4, slot6, slot8, slot9, slot10
	slot3 = getProxy(TaskProxy)
	slot4 = getProxy(ActivityProxy)
	slot6 = _.detect(slot4:getActivitiesByType(ActivityConst.ACTIVITY_TYPE_TASK_LIST), function (slot0)
		local slot1, slot2
		slot2 = slot0
		slot1 = slot0.getTaskShip(slot2)

		return slot1 and slot1.groupId == slot1_1.groupId
	end)

	if slot6 and not slot6:isEnd() then
		if slot6.id == ActivityConst.JYHZ_ACTIVITY_ID and slot2.acceptTaskId then
			local slot7_1
			slot7_1 = slot3:getAcademyTask(slot1_1.groupId)
			slot8 = slot4:getActivityByType(ActivityConst.ACTIVITY_TYPE_ZPROJECT)

			if slot8 then
				slot10 = _.detect(slot8:getConfig("config_data"), function (slot0)
					return _.any(pg.chapter_template[slot0].npc_data, function (slot0)
						return pg.npc_squad_template[slot0].task_id == slot7_1
					end)
				end)

				if slot10 and getProxy(ChapterProxy):getChapterById(slot10).active then
					pg.TipsMgr.GetInstance():ShowTips(i18n("task_target_chapter_in_progress"))

					return
				end
			end
		end

		if slot2.type then
			if slot2.type == 1 then
				Application.OpenURL(slot2.param)
			elseif slot2.type == 2 then
				slot0:emit(NavalAcademyMediator.GO_SCENE, slot2.param)
			elseif slot2.type == 3 then
				slot0:emit(NavalAcademyMediator.OPEN_ACTIVITY_PANEL, tonumber(slot2.param))
			elseif slot2.type == 4 then
				slot0:emit(NavalAcademyMediator.OPEN_ACTIVITY_SHOP)
			elseif slot2.type == 5 then
				slot0:emit(NavalAcademyMediator.OPEN_SCROLL, tonumber(slot2.param))
			end
		elseif not slot2.currentTask and slot2.acceptTaskId then
			slot9 = pg.task_data_template[slot2.acceptTaskId]

			if getProxy(PlayerProxy):getRawData().level < slot9.level then
				pg.TipsMgr.GetInstance():ShowTips(i18n("task_level_notenough", slot9.level))

				return
			end

			slot0:emit(NavalAcademyMediator.ACTIVITY_OP, {
				cmd = 1,
				activity_id = slot6.id,
				arg1 = slot2.acceptTaskId
			})
		elseif slot2.currentTask then
			if not slot2.currentTask:isFinish() and slot2.currentTask:getConfig("sub_type") == 29 then
				slot0:emit(NavalAcademyMediator.TASK_GO, {
					taskVO = slot2.currentTask
				})
			elseif not slot2.currentTask:isReceive() then
				slot0:emit(NavalAcademyMediator.GO_TASK_SCENE, {
					page = "activity"
				})
			end
		else
			pg.TipsMgr.GetInstance():ShowTips(i18n("main_navalAcademyScene_work_done"))
		end
	end
end

slot0.emit = function(slot0, ...)
	slot0.parent:emit(...)
end

slot0.clearStudents = function(slot0)
	if slot0.sortTimer then
		slot0.sortTimer:Stop()

		slot0.sortTimer = nil
	end

	for slot4, slot5 in pairs(slot0.academyStudents) do
		slot5:detach()
		Destroy(slot5._go)
	end

	slot0.academyStudents = {}
end

slot0.Dispose = function(slot0)
	slot0:clearStudents()
end

slot0.getStudents = function(slot0)
	local slot3, slot1_1, slot2_1, slot6_1
	slot1_1 = {}
	slot2_1 = {}
	slot3 = getProxy(TaskProxy)

	slot6_1 = function(slot0)
		local slot1, slot3, slot4, slot5, slot11, slot12, slot13
		slot1 = slot0:getConfig("config_client")
		slot3 = _.flatten(slot0:getConfig("config_data"))
		slot4, slot5 = nil

		if type(slot1) == "table" then
			for slot9, slot10 in ipairs(slot1) do
				slot1_1[slot10.id] = Ship.New(slot10)

				if slot9 == 1 then
					slot1_1[slot10.id].withShipFace = true
					slot11 = {}

					if slot10.type then
						slot11.type = slot10.type
						slot11.param = slot10.param
					end

					slot12, slot13 = getActivityTask(slot0, true)
					slot11.showTips = slot12 and not slot13 or slot13 and slot13:isFinish() and not slot13:isReceive()
					slot11.acceptTaskId = slot12
					slot11.currentTask = slot13
					slot2_1[slot10.id] = slot11
					slot4 = slot11.acceptTaskId
					slot5 = slot11.currentTask
				end

				slot11 = slot10.tasks

				if slot11 then
					slot1_1[slot10.id].hide = true
					slot12 = slot5 and table.indexof(slot3, slot5.id) or table.indexof(slot3, slot4)

					for slot16, slot17 in ipairs(slot11) do
						if slot17 == slot12 then
							slot1_1[slot10.id].hide = false

							break
						end
					end
				end
			end
		end
	end

	_.each(getProxy(ActivityProxy):getActivitiesByType(ActivityConst.ACTIVITY_TYPE_TASK_LIST), function (slot0)
		if not slot0:isEnd() then
			slot6_1(slot0)
		end
	end)

	slot1_1 = getProxy(NavalAcademyProxy):fillStudens(slot1_1)

	return slot1_1, slot2_1
end

slot0.GetCharResList = function()
	local slot0, slot2, slot1_1, slot5_1
	slot0 = {}
	slot1_1 = {}
	slot2 = getProxy(TaskProxy)

	slot5_1 = function(slot0)
		local slot1, slot3, slot4, slot5, slot11, slot12
		slot1 = slot0:getConfig("config_client")
		slot3 = _.flatten(slot0:getConfig("config_data"))
		slot4, slot5 = nil

		if type(slot1) == "table" then
			for slot9, slot10 in ipairs(slot1) do
				slot1_1[slot10.id] = Ship.New(slot10)

				if slot9 == 1 then
					slot4, slot5 = getActivityTask(slot0, true)
				end

				slot11 = slot10.tasks

				if slot11 then
					slot1_1[slot10.id].hide = true
					slot12 = slot5 and table.indexof(slot3, slot5.id) or table.indexof(slot3, slot4)

					for slot16, slot17 in ipairs(slot11) do
						if slot17 == slot12 then
							slot1_1[slot10.id].hide = false

							break
						end
					end
				end
			end
		end
	end

	_.each(getProxy(ActivityProxy):getActivitiesByType(ActivityConst.ACTIVITY_TYPE_TASK_LIST), function (slot0)
		if not slot0:isEnd() then
			slot5_1(slot0)
		end
	end)

	slot1_1 = getProxy(NavalAcademyProxy):fillStudens(slot1_1)

	for slot9, slot10 in pairs(slot1_1) do
		if slot10 and not slot10.hide then
			table.insertto(slot0, ResPathSupport.GetSpineCharListByPrefabName(slot10:getPrefab()))
		end
	end

	return slot0
end

return slot0
