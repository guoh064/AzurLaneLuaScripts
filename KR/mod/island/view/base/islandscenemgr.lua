local slot0_0, slot1_0, slot2_0, slot3_0
slot0_0 = class("IslandSceneMgr")
slot1_0 = false
slot2_0 = 1
slot3_0 = 2
slot0_0.NEED_LONDING_PAGE_LIST = {
	"IslandCheaterTavernPrepareMainPage"
}

slot0_0.Ctor = function(slot0, slot1)
	slot0.scene = slot1
	slot0.capacity = 2
	slot0.stack = {}
	slot0.noStatePages = {}
	slot0.pages = {}
	slot0.subPages = {}
	slot0.state = slot2_0
	slot0.gcCnt = 0
end

slot0_0.OpenPage = function(slot0_1, slot1, slot2_1, ...)
	local slot4, slot5, slot6, slot3_1
	slot3_1 = packEx(...)

	if slot0_1:IsSceneType(slot1) then
		local slot4_1
		slot4_1 = slot0_1:CreateScenePage(slot2_1)

		slot0_1:CheckOverflowAndDestory(slot4_1)

		if slot0_1:IsNeedLoadingPage(slot2_1) then
			slot5 = pg.SceneAnimMgr.GetInstance()

			slot5:CommonSceneChange("Dorm3DLoading", function (slot0_2)
				local slot1
				slot1 = slot0_1

				slot1:ClosePrevScenePage(function ()
					slot0_1:Record(IslandSceneContext.New(slot2_1, unpackEx(slot3_1)), true)
					slot0_1:StartPage(slot4_1, slot3_1)
					slot0_2()
				end)
			end)
		else
			slot0_1:ClosePrevScenePage(function ()
				slot0_1:Record(IslandSceneContext.New(slot2_1, unpackEx(slot3_1)), true)
				slot0_1:StartPage(slot4_1, slot3_1)
			end)
		end

		return slot4_1
	else
		slot4 = slot0_1:CreateSubPage(slot1, slot2_1)
		slot5, slot6 = slot0_1:GetContext(slot1)

		assert(slot5, slot1.__cname)
		slot5:AddSubPage(slot2_1, slot6, slot1.__cname, ...)
		slot0_1:StartPage(slot4, slot3_1)
		slot0_1.scene:emit(ISLAND_EVT.SUB_PAGE_OPEN, slot2_1.__cname)

		return slot4
	end
end

slot0_0.IsNeedLoadingPage = function(slot0, slot1)
	return table.keyof(slot0_0.NEED_LONDING_PAGE_LIST, slot1.__cname)
end

slot0_0.GetContext = function(slot0, slot1_1)
	local slot7
	for slot5, slot6 in ipairs(slot0.stack) do
		if slot6.class.__cname == slot1_1.__cname then
			return slot6, #slot6:GetSubPages()
		end
	end

	for slot5, slot6 in ipairs(slot0.stack) do
		slot7 = _.detect(slot6:GetSubPages(), function (slot0)
			return slot0.class.__cname == slot1_1.__cname
		end)

		if slot7 then
			return slot6, slot7:GetLevel()
		end
	end

	return nil
end

slot0_0.GetPage = function(slot0, slot1_1)
	return _.detect(slot0.pages, function (slot0)
		return slot0.__cname == slot1_1.__cname
	end) or _.detect(slot0.noStatePages, function (slot0)
		return slot0.__cname == slot1_1.__cname
	end)
end

slot0_0.GetSubPage = function(slot0, slot1_1)
	return _.detect(slot0.subPages, function (slot0)
		return slot0.__cname == slot1_1.__cname
	end)
end

slot0_0.StartPage = function(slot0, slot1_1, slot2_1)
	seriesAsync({
		function (slot0)
			slot1_1:Preload(slot0, unpackEx(slot2_1))
		end
	}, function ()
		slot1_1:ExecuteAction("Show", unpackEx(slot2_1))
	end)
end

slot0_0.CreateScenePage = function(slot0, slot1_1)
	local slot2, slot3
	slot3 = slot0.pages
	slot2 = _.detect(slot3, function (slot0)
		return slot0.__cname == slot1_1.__cname
	end)

	if slot2 then
		slot3 = table.removebyvalue

		slot3(slot0.pages, slot2)
	end

	slot3 = slot2 or slot1_1.New(slot0.scene, slot0.scene.uiContainer)

	table.insert(slot3:NeedCache() and slot0.pages or slot0.noStatePages, slot3)

	return slot3
end

slot0_0.CreateSubPage = function(slot0, slot1, slot2_1)
	local slot3, slot4
	slot4 = slot0.subPages
	slot3 = _.detect(slot4, function (slot0)
		return slot0.__cname == slot2_1.__cname
	end)

	if slot3 then
		slot4 = table.removebyvalue

		slot4(slot0.subPages, slot3)
	end

	slot4 = slot3 or slot2_1.New(slot0.scene, slot0.scene.pageContainer)

	table.insert(slot0.subPages, slot4)

	return slot4
end

slot0_0.ClosePrevScenePage = function(slot0, slot1)
	local slot2, slot3, slot9
	slot2 = slot0.stack[#slot0.stack]

	if slot2 then
		slot3 = slot0:GetPage(slot2.class)

		if slot3 and slot3:GetLoaded() and slot3:isShowing() then
			slot3:Disable(slot1)

			for slot7, slot8 in ipairs(slot2:GetSubPages()) do
				slot9 = slot0:GetSubPage(slot8.class)

				if slot9 and slot9:GetLoaded() then
					slot9:Disable()
				end
			end
		else
			slot1()
		end
	else
		slot1()
	end
end

slot0_0.CheckOverflowAndDestory = function(slot0, slot1)
	local slot2, slot3
	if slot0.capacity < #slot0.pages then
		slot2 = slot0:GetLongestNoUsePage(slot1)
		slot3 = slot0:GetContext(slot2.class)

		if slot3 then
			slot3:DisabelDelRecordWhenClose()
		end

		slot0:DestroyPage(slot2, nil, true)

		slot0.gcCnt = slot0.gcCnt + 1

		if slot0.gcCnt % 5 == 0 then
			gcAll(false)

			slot0.gcCnt = 0
		end
	end
end

slot0_0.GetLongestNoUsePage = function(slot0_1, slot1)
	local slot2, slot3
	slot2 = function(slot0)
		return slot0_1:GetContext(slot0.class) ~= nil
	end

	slot3 = 0

	for slot7, slot8 in ipairs(slot0_1.pages) do
		if slot1 ~= slot8 and not slot2(slot8) then
			slot3 = slot7

			break
		end
	end

	return slot0_1.pages[math.max(slot3, 1)]
end

slot0_0.ClosePage = function(slot0, slot1)
	if not (slot0:CheckAndCloseSubPage(slot1) or slot0:CheckAndCloseNoStatePage(slot1)) then
		slot0:CheckAndCloseScenePage(slot1)
	end

	slot0:Debug()
end

slot0_0.DestorySubPage = function(slot0, slot1)
	local slot2, slot8
	slot2 = slot0:GetContext(slot1)

	if not slot2 then
		return
	end

	for slot6, slot7 in ipairs(slot2:GetSubPages()) do
		slot8 = slot0:GetSubPage(slot7.class)

		if slot8 and slot8:GetLoaded() then
			slot7.__visible = false

			table.removebyvalue(slot0.subPages, slot8)
			slot8:Destroy()
		end
	end
end

slot0_0.CheckAndCloseScenePage = function(slot0, slot1)
	local slot2, slot3, slot11
	slot2 = slot0:GetContext(slot1)

	if slot2 then
		slot3 = slot0:GetPage(slot2.class)

		if slot3 and slot3:GetLoaded() and slot3:isShowing() then
			slot4 = slot2:GetOpenPrevWhenClose()

			if slot2:GetDelRecordWhenClose() then
				slot0:DelRecord(slot2)
			end

			slot3:Disable()

			for slot9, slot10 in ipairs(slot2:GetSubPages()) do
				slot11 = slot0:GetSubPage(slot10.class)

				if slot11 and slot11:GetLoaded() then
					slot11:Destroy()
					table.removebyvalue(slot0.subPages, slot11)
				end
			end

			if slot4 then
				slot0:OpenPrevScenePage()
			end
		end

		return slot3 ~= nil
	end

	return false
end

slot0_0.OpenPrevScenePage = function(slot0)
	local slot1, slot2, slot8
	if slot0:IsDestroyed() then
		return
	end

	slot1 = slot0.stack[#slot0.stack]

	if slot1 then
		slot2 = slot0:GetPage(slot1.class)

		if slot2 and slot2:GetLoaded() and slot2:isShowing() then
			slot0:Record(slot1)
			slot2:Enable()

			for slot6, slot7 in ipairs(slot1:GetSubPages()) do
				if slot7.__visible then
					slot8 = slot0:GetSubPage(slot7.class)

					if slot8:GetLoaded() then
						slot8:Disable()
					end
				end
			end
		else
			slot0:DelRecord(slot1)

			slot7 = unpackEx
			slot8 = slot1.GetData
			slot3 = slot0:OpenPage(slot0.scene, slot1.class, slot7(slot8(slot1)))

			for slot7, slot8 in ipairs(slot1:GetSubPages()) do
				if slot8.__visible then
					slot0:OpenPage(slot3, slot8.class, unpackEx(slot8:GetData()))
				end
			end
		end
	end
end

slot0_0.CheckAndCloseSubPage = function(slot0, slot1)
	local slot2, slot3, slot9
	slot2 = slot0:GetContext(slot1)

	if slot2 then
		slot3 = -1

		for slot7, slot8 in ipairs(slot2:GetSubPages()) do
			if slot8.class.__cname == slot1.__cname then
				slot3 = slot8:GetLevel()

				break
			end
		end

		if slot3 >= 0 then
			for slot7, slot8 in ipairs(slot2:GetSubPages()) do
				if slot3 == slot8:GetLevel() and (slot8:GetSubPageParentName() == slot1.__cname or slot8.class.__cname == slot1.__cname) then
					slot9 = slot0:GetSubPage(slot8.class)

					if slot9 and slot9:GetLoaded() then
						slot8.__visible = false

						slot0.scene:emit(ISLAND_EVT.SUB_PAGE_CLOSE, slot9.class.__cname)
						slot9:Disable()
					end
				end
			end

			return true
		end
	end

	return false
end

slot0_0.CheckAndCloseNoStatePage = function(slot0, slot1_1)
	local slot2, slot3, slot4
	slot2 = slot0:GetContext(slot1_1)
	slot3 = false

	if slot2 then
		slot4 = _.detect(slot0.noStatePages, function (slot0)
			return slot0.__cname == slot1_1.__cname
		end)

		if slot4 then
			slot0:DelRecord(slot2)
			slot0:DestroyPage(slot4, slot2)
			slot0:OpenPrevScenePage()

			slot3 = true
		end
	end

	return slot3
end

slot0_0.DestroyPage = function(slot0, slot1, slot2, slot3)
	local slot9
	slot2 = slot2 or slot0:GetContext(slot1.class)

	if slot2 then
		slot2:DisabelOpenPrevWhenClose()

		for slot7, slot8 in ipairs(slot2:GetSubPages()) do
			slot9 = slot0:GetSubPage(slot8.class)

			if slot9 and slot9:GetLoaded() then
				slot9:Destroy()
				table.removebyvalue(slot0.subPages, slot1)
			end
		end
	end

	if slot1:GetLoaded() then
		slot1:Destroy(slot3)

		if slot1:NeedCache() then
			table.removebyvalue(slot0.pages, slot1)
		else
			table.removebyvalue(slot0.noStatePages, slot1)
		end
	end
end

slot0_0.Record = function(slot0, slot1_1, slot2)
	local slot3
	if slot0:IsDestroyed() then
		return
	end

	slot3 = _.detect(slot0.stack, function (slot0)
		return slot0.class == slot1_1.class
	end)

	if slot3 then
		table.removebyvalue(slot0.stack, slot3)
		table.insert(slot0.stack, slot1_1)

		return
	end

	table.insert(slot0.stack, slot1_1)

	if #slot0.stack == 1 then
		slot0:OnAnyPageOpen(slot1_1.class)
	end
end

slot0_0.DelRecord = function(slot0, slot1)
	if slot0:IsDestroyed() then
		return
	end

	table.removebyvalue(slot0.stack, slot1)

	if #slot0.stack == 0 then
		slot0:OnAllPageClose()
	end
end

slot0_0.OnAnyPageOpen = function(slot0, slot1)
	slot0.scene:emitCore(ISLAND_EVT.ANY_PAGE_OPENED, slot1)
	slot0.scene:TryDisVisible()
end

slot0_0.OnAllPageClose = function(slot0)
	slot0.scene:emitCore(ISLAND_EVT.ALL_PAGE_CLOSED)
	slot0.scene:TryVisible()
end

slot0_0.IsAllPageClose = function(slot0)
	return #slot0.stack == 0
end

slot0_0.IsSceneType = function(slot0, slot1)
	return slot1.__cname == slot0.scene.__cname
end

slot0_0.OnBackPressed = function(slot0)
	local slot1, slot2
	slot1 = slot0.stack[#slot0.stack]

	if slot1 then
		slot2 = slot0:GetPage(slot1.class)

		if slot2 and slot2:CanEsc() then
			slot2:Hide()
		end

		return true
	end

	return false
end

slot0_0.IsDestroyed = function(slot0)
	return slot0.state == slot3_0
end

slot0_0.Dispose = function(slot0)
	local slot5
	slot0.state = slot3_0

	for slot4 = #slot0.pages, 1, -1 do
		slot5 = slot0.pages[slot4]

		slot5:ActiveOrDisactive(false)
		slot0:DestroyPage(slot5)
	end

	for slot4 = #slot0.noStatePages, 1, -1 do
		slot5 = slot0.noStatePages[slot4]

		slot5:ActiveOrDisactive(false)
		slot0:DestroyPage(slot5)
	end

	slot0.stack = nil
	slot0.noStatePages = nil
	slot0.pages = nil
	slot0.subPages = nil
end

slot0_0.Debug = function(slot0)
	local slot1_1
	if not slot1_0 then
		return
	end

	slot1_1 = function(slot0)
		return table.concat(_.map(slot0:GetSubPages(), function (slot0)
			return slot0.class.__cname
		end), ",")
	end

	print("\n" .. table.concat(_.map(slot0.stack, function (slot0)
		return slot0.class.__cname .. ":[" .. slot1_1(slot0) .. "]"
	end), "\n"))
end

return slot0_0
