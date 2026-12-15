slot0 = class("CityRebuildStoryLayer", import("view.base.BaseUI"))

slot0.getUIName = function(slot0)
	return "CityRebuildStoryUI"
end

slot0.init = function(slot0)
	slot0.bg = slot0._tf:Find("bg")
	slot0.closeBtn = slot0._tf:Find("panel/closeBtn")
	slot0.storyList = UIItemList.New(slot0._tf:Find("panel/storyScroll/Viewport/Content"), slot0._tf:Find("panel/storyScroll/Viewport/Content/story"))

	setText(slot0._tf:Find("panel/desc"), i18n("ninja_game_storydialog"))
	pg.UIMgr.GetInstance():BlurPanel(slot0._tf)
end

slot0.didEnter = function(slot0_1)
	slot0_1:InitData()
	onButton(slot0_1, slot0_1.bg, function ()
		slot0_1:closeView()
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1.closeBtn, function ()
		slot0_1:closeView()
	end, SFX_CANCEL)
	slot0_1:Refresh()
end

slot0.InitData = function(slot0)
	local slot6
	slot0.activityId = ActivityConst.NINJA_CITY_ACT_ID
	slot0.cityRebuildProxy = getProxy(CityRebuildProxy)
	slot0.cityRebuildData = slot0.cityRebuildProxy:GetData(slot0.activityId)
	slot0.ids = {}
	slot0.storyCfgs = {}

	for slot4, slot5 in ipairs(pg.activity_ninja_building.all) do
		slot6 = pg.activity_ninja_building[slot5]

		if slot6.story ~= "" then
			table.insert(slot0.ids, slot5)
			table.insert(slot0.storyCfgs, slot6.story)
		end
	end
end

slot0.Refresh = function(slot0_1)
	slot0_1.storyList:make(function (slot0, slot1, slot2)
		local slot5
		if slot0 == UIItemList.EventUpdate then
			local slot4_2
			slot4_2 = slot0_1.storyCfgs[slot1 + 1]
			slot5 = slot0_1.cityRebuildData:IsRepairedOrRecruited(slot0_1.ids[slot1 + 1])

			setActive(slot2:Find("normal"), slot5)
			setActive(slot2:Find("lock"), not slot5)

			if slot5 then
				GetImageSpriteFromAtlasAsync(slot4_2[6], "", slot2:Find("normal/mask/pic"))
				setScrollText(slot2:Find("normal/nameBg/name"), slot4_2[5])
				onButton(slot0_1, slot2, function ()
					pg.NewStoryMgr.GetInstance():Play(slot4_2[1], nil, true)
				end, SFX_PANEL)
			else
				setScrollText(slot2:Find("lock/mask/Text"), slot4_2[4])
			end
		end
	end)
	slot0_1.storyList:align(#slot0_1.storyCfgs)
end

slot0.willExit = function(slot0)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf)
end

return slot0
