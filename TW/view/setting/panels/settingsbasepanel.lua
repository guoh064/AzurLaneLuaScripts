local slot0, slot1_0, slot2_0, slot3_0
slot0 = class("SettingsBasePanel")
slot1_0 = 0
slot2_0 = 1
slot3_0 = 2

slot0.Ctor = function(slot0, slot1)
	slot0.parentTF = slot1

	pg.DelegateInfo.New(slot0)

	slot0.state = slot1_0
end

slot0.GetLoader = function(slot0)
	return pg.AutoLoaderMgr.GetInstance():GetBaseLoader()
end

slot0.Init = function(slot0, slot1)
	if slot0.state == slot1_0 then
		slot0:Load(slot1)
	else
		slot1()
	end
end

slot0.IsLoaded = function(slot0)
	return slot0.state == slot3_0
end

slot0.Load = function(slot0_1, slot1)
	slot0_1.state = slot2_0

	seriesAsync({
		function (slot0)
			SplitPackConst.DownloadByLuaArr(slot0_1:getResource(), slot0)
		end,
		function (slot0_2)
			local slot2, slot5
			slot2 = slot0_1
			slot2 = slot2:GetLoader()
			slot5 = slot0_1
			slot0_1.requestUI = slot2:GetPrefab("ui/" .. slot5:GetUIName(), "", true, function (slot0)
				slot0_1.state = slot3_0
				slot0_1._go = slot0
				slot0_1._tf = slot0.transform

				setParent(slot0_1._tf, slot0_1.parentTF)
				slot0_1:InitTitle()
				slot0_1:OnInit()
				slot0_1:OnUpdate()
				setActive(slot0_1._tf, true)
				slot0_2()
			end)
		end
	}, slot1)
end

slot0.InitTitle = function(slot0)
	setText(slot0._tf:Find("title"), slot0:GetTitle())
	setText(slot0._tf:Find("title/title_text"), slot0:GetTitleEn())
end

slot0.Dispose = function(slot0)
	slot0.exited = true

	pg.DelegateInfo.Dispose(slot0)

	if slot0.requestUI then
		slot0:GetLoader():CancelRequest(slot0.requestUI)

		slot0.requestUI = nil
	end
end

slot0.GetUIName = function(slot0)
	assert(false, "overwrite me !!!")
end

slot0.getResource = function(slot0)
	return {
		"ui/" .. slot0:GetUIName()
	}
end

slot0.GetTitle = function(slot0)
	assert(false, "overwrite me !!!")
end

slot0.GetTitleEn = function(slot0)
	assert(false, "overwrite me !!!")
end

slot0.OnInit = function(slot0)
end

slot0.OnUpdate = function(slot0)
end

return slot0
