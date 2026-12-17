local slot0, slot1_0
pg = pg or {}
slot0 = singletonClass("IslandVisitorNotificationMgr")
pg.IslandVisitorNotificationMgr = slot0
slot1_0 = 5

slot0.Init = function(slot0_1, slot1_1)
	slot0_1.schedule = {}

	LoadAnyAsync("ui/IslandVisitorNotificationUI", "", typeof(GameObject), function (slot0)
		slot0_1.UIOverlay = GameObject.Find("Overlay/UIOverlay")

		slot0.transform:SetParent(slot0_1.UIOverlay.transform, false)

		slot0_1._tf = slot0.transform
		slot0_1.contentTxt = slot0.transform:Find("Text"):GetComponent(typeof(Text))

		setActive(slot0, false)
		slot1_1()
	end, true, true)
end

slot0.Enqueue = function(slot0, slot1)
	if not SettingsConst.GetConfigSettingsActivate(SettingsConst.NotificationIslandVisiter) then
		return
	end

	table.insert(slot0.schedule, slot1)

	if #slot0.schedule == 1 then
		slot0:StartTask()
	end
end

slot0.StartTask = function(slot0_1)
	slot0_1:ShowContent(slot0_1.schedule[1], function ()
		table.remove(slot0_1.schedule, 1)

		if #slot0_1.schedule > 0 then
			slot0_1:StartTask()
		end
	end)
end

slot0.ShowContent = function(slot0_1, slot1, slot2_1)
	local slot3
	setActive(slot0_1._tf, true)

	slot0_1.contentTxt.text = slot1:BuildWhitoutTime()

	slot0_1:RemoveTimer()

	slot3 = Timer.New(function ()
		slot0_1:RemoveTimer()
		slot0_1:HideContent()
		slot2_1()
	end, slot1_0, 1)

	slot3:Start()

	slot0_1.timer = slot3
end

slot0.HideContent = function(slot0)
	slot0.contentTxt.text = ""

	setActive(slot0._tf, false)
end

slot0.RemoveTimer = function(slot0)
	if slot0.timer then
		slot0.timer:Stop()

		slot0.timer = nil
	end
end

slot0.Quit = function(slot0)
	slot0:RemoveTimer()
	slot0:HideContent()

	slot0.schedule = {}
end
