local slot0_0
slot0_0 = class("CoreActivityPage", import("view.base.BaseSubView"))

slot0_0.SetShareData = function(slot0, slot1)
	slot0.shareData = slot1
end

slot0_0.SetCoreActivityUI = function(slot0, slot1)
	slot0.coreActivityUI = slot1
end

slot0_0.SetUIName = function(slot0, slot1)
	slot0._uiName = slot1
end

slot0_0.getUIName = function(slot0)
	return slot0._uiName
end

slot0_0.Init = function(slot0)
	local slot1, slot2, slot3
	slot0_0.super.Init(slot0)

	slot1, slot2, slot3 = slot0:GetBgParams()

	if slot1 then
		GetImageSpriteFromAtlasAsync(slot2, slot3, slot1)
	end
end

slot0_0.Flush = function(slot0, slot1)
	slot0.activity = slot1

	if slot0:OnDataSetting() then
		return
	end

	if defaultValue(slot0.isFirst, true) then
		slot0.isFirst = false

		slot0:BindPageLink()
		slot0:OnFirstFlush()
	end

	slot0:OnUpdateFlush()
end

slot0_0.GetAwardPreviewPos = function(slot0)
	if not slot0.activity then
		return nil
	end

	return slot0.activity:getConfig("config_client").AwardPreviewPos
end

slot0_0.ShowOrHide = function(slot0, slot1)
	local slot2
	SetActive(slot0._go, slot1)

	if slot1 then
		slot2 = {}

		slot0:emit(ActivityMainScene.GET_PAGE_BGM, slot0.__cname, slot2)

		if slot2.bgm then
			pg.BgmMgr.GetInstance():Push(ActivityMainScene.__cname, slot2.bgm)
		end

		slot0:OnShowFlush()
	else
		slot0:OnHideFlush()
	end
end

slot0_0.BindPageLink = function(slot0)
	for slot4, slot5 in ipairs(slot0:GetPageLink()) do
		ActivityConst.PageIdLink[slot5] = slot0.activity.id
	end
end

slot0_0.SwitchOut = function(slot0, slot1)
	slot1()
end

slot0_0.OnInit = function(slot0)
end

slot0_0.OnDataSetting = function(slot0)
end

slot0_0.GetPageLink = function(slot0)
	return {}
end

slot0_0.OnFirstFlush = function(slot0)
end

slot0_0.OnUpdateFlush = function(slot0)
end

slot0_0.OnHideFlush = function(slot0)
end

slot0_0.OnShowFlush = function(slot0)
end

slot0_0.OnDestroy = function(slot0)
end

slot0_0.UseSecondPage = function(slot0, slot1)
	return false
end

slot0_0.IsShowingPopWindow = function(slot0)
	return false
end

slot0_0.ClosePopWindow = function(slot0)
end

slot0_0.IsShowReminder = function(slot0)
	return nil
end

slot0_0.GetBgParams = function(slot0)
	return nil, nil, nil
end

return slot0_0
