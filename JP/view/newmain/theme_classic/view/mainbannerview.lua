local slot0_0, slot1_0
slot0_0 = class("MainBannerView", import("...base.MainBaseView"))

slot0_0.Ctor = function(slot0, slot1, slot2)
	slot0_0.super.Ctor(slot0, slot1, slot2)

	slot0.scrollSnap = BannerScrollRect.New(findTF(slot1, "mask/content"), findTF(slot1, "dots"))
	slot0.downloadmgr = BulletinBoardMgr.Inst
	slot0.rawImages = {}
	slot0.prefabCaches = {}
	slot0.imageTrs = {}
end

slot0_0.Init = function(slot0)
	slot1 = getProxy(ActivityProxy):getBannerDisplays()

	slot0:UpdateItems(slot1)

	slot0.banners = slot1 or {}
end

slot0_0.Refresh = function(slot0_1)
	local slot1
	if not slot0_1.banners then
		return
	end

	slot1 = getProxy(ActivityProxy):getBannerDisplays()

	if #slot0_1.banners ~= #slot1 or _.any(slot1, function (slot0)
		return not table.contains(slot0_1.banners, slot0)
	end) then
		slot0_1:Clear()
		slot0_1:Init()
	else
		slot0_1.scrollSnap:Resume()
	end
end

slot0_0.UpdateItems = function(slot0_1, slot1)
	local slot7
	for slot5 = 0, #slot1 - 1 do
		local slot6_1
		slot6_1 = slot1[slot5 + 1]
		slot7 = slot0_1.scrollSnap:AddChild()

		slot0_1:UpdateItemImage(slot6_1, slot7)
		setActive(findTF(slot7, "red"), slot6_1.type == 3 and tonumber(slot6_1.param) == nil and getProxy(ActivityProxy):readyToAchieveByType(ActivityConst.ACTIVITY_TYPE_LEVELAWARD))
		onButton(slot0_1, slot7, function ()
			slot0_1:Tracking(slot6_1.id)
			MainBaseActivityBtn.Skip(slot0_1, slot6_1)
		end, SFX_MAIN)
	end

	slot0_1.scrollSnap:SetUp()
end

slot0_0.GetItemPicPath = function(slot0, slot1)
	local slot3, slot4
	if PLATFORM_CODE == PLATFORM_CH and HXSet.isHx() then
		local slot2_1
		slot2_1 = pg.SdkMgr.GetInstance():GetChannelUIDIncludeHarmony()
		slot3 = slot1.pic_hx
		slot3 = slot3 or {}

		if #slot3 <= 0 then
			return slot1.pic
		end

		slot4 = _.detect(slot3, function (slot0)
			return slot0[1] == slot2_1
		end)

		if not slot4 then
			return slot1.pic
		end

		return slot4[2] or slot1.pic
	else
		return slot1.pic
	end
end

slot0_0.UpdateItemImage = function(slot0_1, slot1_1, slot2)
	local slot6, slot7, slot3_1, slot4_1, slot5_1
	slot3_1 = slot2:Find("texture")
	slot4_1 = slot2:Find("image")
	slot5_1 = slot0_1:GetItemPicPath(slot1_1)
	slot6 = StringStartsWith(slot5_1, "https://") or StringStartsWith(slot5_1, "http://")

	setActive(slot3_1, slot6)
	setActive(slot4_1, not slot6)

	if slot6 then
		slot7 = slot0_1.downloadmgr

		slot7:GetTexture("main_banner", "1", slot5_1, UnityEngine.Events.UnityAction_UnityEngine_Texture(function (slot0)
			local slot1
			if slot0_1.exited or IsNil(slot3_1) then
				return
			end

			slot1 = slot3_1:GetComponent(typeof(RawImage))
			slot1.texture = slot0

			table.insert(slot0_1.rawImages, slot1)
		end))
	else
		slot0_1:ReturnItemPrefabCache(slot4_1)

		if HXSet.isHx() and checkABExist(slot5_1 .. "_hx") then
			slot5_1 = slot5_1 .. "_hx"
		end

		slot7 = pg.PoolMgr.GetInstance()

		slot7:GetPrefab("MainUIBanner/" .. slot5_1, "", true, function (slot0_2)
			local slot1
			setParent(slot0_2.transform, slot4_1)
			onNextTick(function ()
				slot0_1:LayoutBannerItem(slot0_2)
			end)

			slot1 = slot0_2.transform:Find("Text")

			setText(slot1, slot0_1:GetBannerShowTimeStr(slot1_1, slot0_1:IsImpactFont(slot1)))

			slot0_1.prefabCaches[slot0_2] = slot5_1
		end)
	end

	slot0_1.imageTrs[slot4_1] = true
end

slot0_0.IsImpactFont = function(slot0, slot1)
	return slot1:GetComponent(typeof(Text)).font.name == pg.FontMgr.FONT_NAME_IMPACT
end

slot0_0.LayoutBannerItem = function(slot0, slot1)
	slot1.transform.localScale = Vector3(1, 1, 1)
	slot1.transform.anchorMin = Vector2.zero
	slot1.transform.anchorMax = Vector2.one
	slot1.transform.offsetMin = Vector2.zero
	slot1.transform.offsetMax = Vector2.zero
end

slot0_0.WhenRecycleBanner = function(slot0, slot1)
end

slot0_0.ReturnItemPrefabCache = function(slot0_1, slot1)
	if IsNil(slot1) then
		return
	end

	eachChild(slot1, function (slot0)
		local slot1
		slot1 = slot0_1.prefabCaches[slot0.gameObject]

		if slot1 then
			slot0_1:WhenRecycleBanner(slot0.gameObject)
			pg.PoolMgr.GetInstance():ReturnPrefab("MainUIBanner/" .. slot1, "", slot0.gameObject)

			slot0_1.prefabCaches[slot0.gameObject] = nil
		else
			Destroy(slot0.gameObject)
		end
	end)
end

slot1_0 = function(slot0)
	if slot0.time == "stop" then
		return true
	end

	if slot0.param[1] == "scene get boat" and slot0.param[2].projectName == "new" then
		return true
	end

	if slot0.param[1] == "scene charge" and slot0.param[2].wrap == 2 then
		return true
	end

	if slot0.param[1] == "scene shop" and slot0.param[2].wrap == "shopstreet" then
		return true
	end

	return false
end

slot0_0.GetBannerShowTimeStr = function(slot0, slot1, slot2)
	local slot3, slot4
	slot3 = ""

	if slot1_0(slot1) then
		slot4 = getProxy(ActivityRemasterProxy):GetActivaingReamsterData()

		if slot4 then
			slot3 = slot4:GetActivityTimeDescByBanner(slot1.id, slot2)
		end
	end

	return slot3
end

slot0_0.Tracking = function(slot0, slot1)
	pg.GameTrackerMgr.GetInstance():Record(GameTrackerBuilder.BuildTouchBanner(slot1))
end

slot0_0.GetDirection = function(slot0)
	return Vector2(1, 0)
end

slot0_0.Disable = function(slot0)
	slot0.scrollSnap:Pause()
end

slot0_0.Clear = function(slot0)
	slot0.scrollSnap:Reset()
end

slot0_0.Dispose = function(slot0)
	slot0_0.super.Dispose(slot0)

	for slot4, slot5 in ipairs(slot0.rawImages) do
		slot5.texture = nil
	end

	slot0.rawImages = nil

	for slot4, slot5 in pairs(slot0.imageTrs) do
		slot0:ReturnItemPrefabCache(slot4)
	end

	slot0.imageTrs = nil

	slot0:Clear()
	slot0.scrollSnap:Dispose()

	slot0.scrollSnap = nil
	slot0.exited = true
	slot0.downloadmgr = nil
end

return slot0_0
