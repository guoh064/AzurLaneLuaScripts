local slot0_0
slot0_0 = class("MallStoryLineLayer", import("view.base.BaseUI"))
slot0_0.Placeindex = 0
slot0_0.roleindex = 0
slot0_0.num = {
	Role = 3,
	Story = 1,
	Skin = 2,
	Place = 4
}

slot0_0.getUIName = function(slot0)
	return "MallStoryLineUI"
end

slot0_0.init = function(slot0_1)
	local slot1, slot9, slot2_1
	setText(slot0_1._tf:Find("tip"), i18n("word_click_to_close"))

	slot0_1.adapt = slot0_1._tf:Find("adapt")
	slot0_1.tabs = slot0_1.adapt:Find("tabs")
	slot0_1.tabsListCount = slot0_1.tabs.transform.childCount
	slot0_1.decorate1ListCount = slot0_1.adapt:Find("decorate1").transform.childCount
	slot0_1.page_listCount = slot0_1.adapt:Find("page_list").transform.childCount
	slot0_1.StoryList = {}
	slot0_1.SkinList = {}
	slot0_1.RoleList = {}
	slot0_1.PlaceList = {}
	slot1 = _.map(pg.activity_mall_story.all, function (slot0)
		return pg.activity_mall_story[slot0]
	end)
	slot0_1.TriggeredPointIds = getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_MALL):GetTriggeredPointIds()
	slot0_1.OrderDataList = getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_MALL):GetOrderData():GetFinishedList()

	for slot5, slot6_1 in pairs(slot1) do
		if slot6_1.type == slot0_1.num.Skin then
			table.insert(slot0_1.StoryList, slot6_1)
		elseif slot6_1.type == slot0_1.num.Place then
			table.insert(slot0_1.SkinList, slot6_1)
		elseif slot6_1.type == slot0_1.num.Role then
			table.insert(slot0_1.RoleList, slot6_1)
		elseif slot6_1.type == slot0_1.num.Story then
			table.insert(slot0_1.PlaceList, slot6_1)
		end
	end

	slot0_1.type2List = {
		[slot0_1.num.Story] = slot0_1.StoryList,
		[slot0_1.num.Skin] = slot0_1.SkinList,
		[slot0_1.num.Role] = slot0_1.RoleList,
		[slot0_1.num.Place] = slot0_1.PlaceList
	}
	slot2_1 = -1

	for slot6_1 = 0, slot0_1.tabsListCount - 1 do
		slot9 = slot0_1.tabs

		onToggle(slot0_1, slot9:GetChild(slot6_1), function (slot0)
			if slot0 then
				if slot2_1 ~= slot6_1 then
					slot0_1:OnUpdata(slot6_1 + 1)
				end

				slot2_1 = slot6_1
			end
		end, SFX_PANEL)
	end

	slot0_1:OnUpdata(1)
end

slot0_0.UpdataToggle = function(slot0, slot1)
	local slot2, slot3
	slot2 = slot0.type2List[slot1]
	slot3 = slot1 ~= slot0_0.num.Skin and slot0:OnTask(slot2)
	slot3 = slot3 or slot0:GetSkinFinishNum(slot2)

	setText(slot0.adapt:Find("tabs/" .. slot1 .. "/name"), slot3 .. "/" .. #slot2)
	setText(slot0.adapt:Find("tabs/" .. slot1 .. "/on/name"), slot3 .. "/" .. #slot2)
end

slot0_0.OnUpdata = function(slot0, slot1)
	for slot5 = 0, slot0.decorate1ListCount - 1 do
		SetActive(slot0.adapt:Find("decorate1/" .. slot5 + 1), slot5 + 1 == slot1)
	end

	for slot5 = 0, slot0.page_listCount - 1 do
		SetActive(slot0.adapt:Find("page_list/" .. slot5 + 1), slot5 + 1 == slot1)
	end

	slot0:UpdataToggle(slot1)

	if slot1 == slot0.num.Story then
		slot0:OnStoryPage(slot1)
	elseif slot1 == slot0.num.Skin then
		slot0:OnSkinPage(slot1)
	elseif slot1 == slot0.num.Role then
		slot0:OnRolePage(slot1)
	elseif slot1 == slot0.num.Place then
		slot0:OnPlacePage(slot1)
	end
end

slot0_0.OnTask = function(slot0, slot1)
	local slot2
	slot2 = 0

	for slot6, slot7 in pairs(slot1) do
		if table.contains(slot0.TriggeredPointIds, slot7.id) then
			slot2 = slot2 + 1
		end
	end

	return slot2
end

slot0_0.GetSkinFinishNum = function(slot0, slot1)
	local slot2
	slot2 = 0

	for slot6, slot7 in pairs(slot1) do
		if table.contains(slot0.OrderDataList, tonumber(slot7.desc)) then
			slot2 = slot2 + 1
		end
	end

	return slot2
end

slot0_0.OnStoryPage = function(slot0, slot1)
	slot2 = slot0.adapt:Find("page_list/" .. slot1)

	for slot6 = 1, #slot0.StoryList do
		slot0:OnStoryUPdata(slot2:Find("bg/" .. slot6), slot0.StoryList[slot6])
	end
end

slot0_0.OnStoryUPdata = function(slot0, slot1, slot2)
	local slot3_1, slot6_1
	slot3_1 = table.contains(slot0.TriggeredPointIds, slot2.id)
	slot6_1 = slot2.lua

	setActive(slot1:Find("on"), slot3_1)
	setActive(slot1:Find("off"), not slot3_1)
	setText(slot1:Find("on/bg/name"), slot2.name)
	setText(slot1:Find("off/bg/lockname"), slot2.desc)
	onButton(slot0, slot1, function ()
		local slot0
		if not slot3_1 then
			return
		end

		slot0 = pg.NewStoryMgr.GetInstance()

		slot0:Play(slot6_1, function ()
		end, true)
	end, SFX_PANEL)
end

slot0_0.OnSkinPage = function(slot0_1, slot1)
	local slot2_1
	slot2_1 = slot0_1.adapt
	slot2_1 = slot2_1:Find("page_list/" .. slot1)

	slot0_1:OnSkin(slot2_1:Find("skin/" .. slot0_1.roleindex).transform.childCount, slot2_1)
	onButton(slot0_1, slot2_1:Find("left"), function ()
		slot0_1.roleindex = slot0_1.roleindex - 1

		slot0_1:OnSkin(slot2_1:Find("skin/" .. slot0_1.roleindex).transform.childCount, slot2_1)
	end, SFX_PANEL)
	onButton(slot0_1, slot2_1:Find("right"), function ()
		slot0_1.roleindex = slot0_1.roleindex + 1

		slot0_1:OnSkin(slot2_1:Find("skin/" .. slot0_1.roleindex).transform.childCount, slot2_1)
	end, SFX_PANEL)
end

slot0_0.OnSkin = function(slot0, slot1, slot2)
	slot3 = slot2:Find("skin").transform.childCount

	setActive(slot2:Find("left"), slot0.roleindex == 1)
	setActive(slot2:Find("right"), slot0.roleindex == 0)
	setText(slot2:Find("Text"), slot0.roleindex + 1 .. "/" .. #slot0.SkinList / 5)

	for slot7 = 0, slot3 - 1 do
		SetActive(slot2:Find("skin/" .. slot7), slot7 == slot0.roleindex)
	end

	for slot7 = 0, slot1 - 1 do
		slot0:OnSkinUpdata(slot2:Find("skin/" .. slot0.roleindex .. "/" .. slot7 + 1), slot0.SkinList[slot0.roleindex * 5 + slot7 + 1])
	end
end

slot0_0.OnSkinUpdata = function(slot0, slot1, slot2)
	local slot5, slot3_1, slot6_1
	slot3_1 = table.contains(slot0.OrderDataList, tonumber(slot2.desc))
	slot5 = i18n("mall_char_lock")
	slot6_1 = slot2.lua

	SetActive(slot1:Find("on"), slot3_1)
	SetActive(slot1:Find("off"), not slot3_1)
	setText(slot1:Find("on/name"), slot2.name)
	setText(slot1:Find("off/lockname"), slot5)
	setImageSprite(slot1:Find("on/bg"), LoadSprite("ui/mallstorylineui_atlas", slot2.icon))
	onButton(slot0, slot1, function ()
		local slot0
		if not slot3_1 then
			return
		end

		slot0 = pg.NewStoryMgr.GetInstance()

		slot0:Play(slot6_1, function ()
		end, true)
	end, SFX_PANEL)
	onButton(slot0, slot1:Find("on/bg"), function ()
		local slot0
		if not slot3_1 then
			return
		end

		slot0 = pg.NewStoryMgr.GetInstance()

		slot0:Play(slot6_1, function ()
		end, true)
	end, SFX_PANEL)
end

slot0_0.OnRolePage = function(slot0, slot1)
	slot2 = slot0.adapt:Find("page_list/" .. slot1)

	for slot6 = 1, #slot0.RoleList do
		slot0:OnRoleUPdata(slot2:Find("" .. slot6), slot0.RoleList[slot6])
	end
end

slot0_0.OnRoleUPdata = function(slot0, slot1, slot2)
	local slot4, slot5, slot8, slot3_1, slot6_1
	slot3_1 = table.contains(slot0.TriggeredPointIds, slot2.id)
	slot4 = slot2.name
	slot5 = i18n("mall_title_lock")
	slot6_1 = slot2.lua

	setActive(slot1:Find("on"), slot3_1)
	setActive(slot1:Find("off"), not slot3_1)
	setText(slot1:Find("on/name_s/name"), slot4)
	setScrollText(slot1:Find("on/name_l/mask/name"), slot4)

	slot8 = GetPerceptualSize(slot4) > 7

	setActive(slot1:Find("on/name_s"), not slot8)
	setActive(slot1:Find("on/name_l"), slot8)
	setText(slot1:Find("off/lock/lockname"), slot5)
	setImageSprite(slot1:Find("on/icon"), LoadSprite("ui/mallstorylineui_atlas", slot2.icon))
	onButton(slot0, slot1:Find("on"), function ()
		if not slot3_1 then
			return
		end

		pg.NewStoryMgr.GetInstance():Play(slot6_1, function ()
		end, true)
	end, SFX_PANEL)
	onButton(slot0, slot1:Find("off"), function ()
	end, SFX_PANEL)
end

slot0_0.OnPlacePage = function(slot0_1, slot1_1)
	slot0_1.Place = slot0_1.adapt:Find("page_list/" .. slot1_1)

	for slot6 = 0, slot0_1.Place:Find("table").transform.childCount - 1 do
		SetActive(slot0_1.Place:Find("table/" .. slot6 + 1), slot0_1.Placeindex == slot6 + 1)
	end

	slot0_1:OnPlaceList(#slot0_1.PlaceList - (slot0_1.Placeindex + 1) * 6 > 0 and 6 or (slot0_1.Placeindex + 1) * 6 - #slot0_1.PlaceList, slot0_1.Place)
	addSlip(SLIP_TYPE_HRZ, slot0_1.adapt:Find("page_list/" .. slot1_1 .. "/table"), function ()
		if slot0_1.Placeindex > 0 then
			slot0_1.Placeindex = slot0_1.Placeindex - 1

			slot0_1:OnPlaceList(#slot0_1.PlaceList - (slot0_1.Placeindex + 1) * 6 > 0 and 6 or (slot0_1.Placeindex + 1) * 6 - #slot0_1.PlaceList, slot0_1.adapt:Find("page_list/" .. slot1_1))
		end
	end, function ()
		if slot0_1.Placeindex < 2 then
			slot0_1.Placeindex = slot0_1.Placeindex + 1

			slot0_1:OnPlaceList(#slot0_1.PlaceList - (slot0_1.Placeindex + 1) * 6 > 0 and 6 or (slot0_1.Placeindex + 1) * 6 - #slot0_1.PlaceList, slot0_1.adapt:Find("page_list/" .. slot1_1))
		end
	end)
	onButton(slot0_1, slot0_1.Place:Find("left"), function ()
		slot0_1.Placeindex = slot0_1.Placeindex - 1

		slot0_1:OnPlaceList(#slot0_1.PlaceList - (slot0_1.Placeindex + 1) * 6 > 0 and 6 or (slot0_1.Placeindex + 1) * 6 - #slot0_1.PlaceList, slot0_1.adapt:Find("page_list/" .. slot1_1))
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.Place:Find("right"), function ()
		slot0_1.Placeindex = slot0_1.Placeindex + 1

		slot0_1:OnPlaceList(#slot0_1.PlaceList - (slot0_1.Placeindex + 1) * 6 > 0 and 6 or (slot0_1.Placeindex + 1) * 6 - #slot0_1.PlaceList, slot0_1.adapt:Find("page_list/" .. slot1_1))
	end, SFX_PANEL)
end

slot0_0.OnPlaceList = function(slot0, slot1, slot2)
	setActive(slot0.Place:Find("left"), slot0.Placeindex ~= 0)
	setActive(slot0.Place:Find("right"), slot0.Placeindex < 2)
	setActive(slot0.Place:Find("table/0"), slot0.Placeindex == 0)
	setActive(slot0.Place:Find("table/1"), slot0.Placeindex == 1)
	setActive(slot0.Place:Find("table/2"), slot0.Placeindex == 2)
	setText(slot2:Find("Text"), slot0.Placeindex + 1 .. "/" .. #slot0.PlaceList / 5)

	for slot6 = 1, slot1 do
		slot0:OnPlaceUPdata(slot2:Find("table/" .. slot0.Placeindex .. "/" .. slot6), slot0.PlaceList[slot0.Placeindex * 6 + slot6], slot0.Placeindex * 6 + slot6)
	end
end

slot0_0.OnPlaceUPdata = function(slot0, slot1, slot2, slot3)
	slot4 = table.contains(slot0.TriggeredPointIds, slot2.id)
	slot5 = i18n("mall_continue_to_unlock")
	slot6 = slot2.icon
	slot7 = slot2.name
	slot8 = slot2.desc
	slot9 = slot2.lua

	SetActive(slot1:Find("lock"), not slot4)

	if slot4 then
		setText(slot1:Find("name_bg/name"), slot7)
		setText(slot1:Find("desc/Text"), slot8)
		setImageSprite(slot1:Find("icon"), LoadSprite("ui/mallstorylineui_atlas", slot6))
	end

	setText(slot1:Find("lock/lockname"), slot5)
end

slot0_0.didEnter = function(slot0_1)
	local slot3, slot4, slot5
	slot3 = slot0_1._tf

	slot4 = function()
		slot0_1:closeView()
	end

	slot5 = SFX_PANEL

	onButton(slot0_1, slot3:Find("bg"), slot4, slot5)

	for slot4, slot5 in pairs(slot0_1.type2List) do
		slot0_1:UpdataToggle(slot4)
	end

	pg.UIMgr.GetInstance():BlurPanel(slot0_1._tf)
end

slot0_0.willExit = function(slot0)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf)
end

return slot0_0
