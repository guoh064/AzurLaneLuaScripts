slot0 = class("ManualsMapActCard")

slot0.Ctor = function(slot0, slot1)
	pg.DelegateInfo.New(slot0)

	slot0._go = slot1
	slot0._tf = slot1.transform
	slot0.goBtn = slot0._tf:Find("go")
	slot0.gotTF = slot0._tf:Find("got")
	slot0.maskTF = slot0._tf:Find("mask")
	slot0.bannerTF = slot0._tf:Find("banner")
	slot0.limitTF = slot0._tf:Find("limit")
	slot0.permanentTF = slot0._tf:Find("permanent")
	slot0.awardsTF = slot0._tf:Find("award")
	slot0.bannerPrefab = nil
	slot0.bannerPrefabName = nil
	slot0.bannerVersion = 0

	setText(slot0.awardsTF:Find("Text"), i18n("word_reward_preview"))
end

slot0.ReturnBannerPrefab = function(slot0)
	if not slot0.bannerPrefab then
		return
	end

	setActive(tf(slot0.bannerPrefab):Find("Text"), true)
	pg.PoolMgr.GetInstance():ReturnPrefab("MainUIBanner/" .. slot0.bannerPrefabName, "", slot0.bannerPrefab)

	slot0.bannerPrefab = nil
	slot0.bannerPrefabName = nil
end

slot0.LoadBannerPrefab = function(slot0_1, slot1)
	local slot2, slot5, slot3_1, slot4_1
	slot2 = pg.activity_banner[slot1]

	if not slot2 then
		return
	end

	slot3_1 = slot2.pic

	if HXSet.isHx() and checkABExist(slot3_1 .. "_hx") then
		slot3_1 = slot3_1 .. "_hx"
	end

	slot0_1.bannerVersion = slot0_1.bannerVersion + 1
	slot4_1 = slot0_1.bannerVersion
	slot5 = pg.PoolMgr.GetInstance()

	slot5:GetPrefab("MainUIBanner/" .. slot3_1, "", true, function (slot0)
		if slot0_1.disposed or slot4_1 ~= slot0_1.bannerVersion then
			pg.PoolMgr.GetInstance():ReturnPrefab("MainUIBanner/" .. slot3_1, "", slot0)

			return
		end

		slot0_1:ReturnBannerPrefab()
		setParent(slot0.transform, slot0_1.bannerTF)

		slot0.transform.localScale = Vector3(1, 1, 1)
		slot0.transform.anchorMin = Vector2.zero
		slot0.transform.anchorMax = Vector2.one
		slot0.transform.offsetMin = Vector2.zero
		slot0.transform.offsetMax = Vector2.zero
		slot0_1.bannerPrefab = slot0
		slot0_1.bannerPrefabName = slot3_1

		setActive(tf(slot0_1.bannerPrefab):Find("Text"), false)
	end)
end

slot0.SetAwardClickFunc = function(slot0, slot1)
	slot0.onAwardClick = slot1
end

slot0.Update = function(slot0_1, slot1)
	local slot2, slot3_1
	slot0_1.data = slot1
	slot0_1.type = slot1.type
	slot0_1.config = slot1.config
	slot2 = slot0_1.data.isFinished

	setActive(slot0_1.gotTF, slot2)
	setActive(slot0_1.maskTF, slot2)
	setActive(slot0_1.goBtn, not slot2)
	setActive(slot0_1.limitTF:Find("Image"), not slot2)
	setActive(slot0_1.permanentTF:Find("Image"), not slot2)
	setActive(slot0_1.limitTF, slot0_1.type == RefluxSummaryView.TYPE.LIMIT_TIME)
	setActive(slot0_1.permanentTF, slot0_1.type == RefluxSummaryView.TYPE.RE_MAP)

	if slot0_1.type == RefluxSummaryView.TYPE.LIMIT_TIME then
		setText(slot0_1.limitTF:Find("title/Image/Text"), getProxy(ActivityProxy):getActivityById(slot0_1.config.active_teamplate_id):GetActivityTimeStr())
		slot0_1:LoadBannerPrefab(slot0_1.config.banner)
	elseif slot0_1.type == RefluxSummaryView.TYPE.RE_MAP then
		slot0_1.bannerVersion = slot0_1.bannerVersion + 1

		slot0_1:ReturnBannerPrefab()
		setText(slot0_1.permanentTF:Find("title/Image/Text"), slot0_1.config.name)
		GetImageSpriteFromAtlasAsync("activitybanner/" .. slot0_1.config.bg, "", slot0_1.bannerTF)
	end

	slot3_1 = slot1.drops

	setActive(slot0_1.awardsTF, #slot3_1 > 0)
	UIItemList.StaticAlign(slot0_1.awardsTF:Find("view/list"), slot0_1.awardsTF:Find("view/list/tpl"), #slot3_1, function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			local slot3_2
			slot3_2 = slot3_1[slot1 + 1]

			updateDrop(slot2:Find("IconTpl"), slot3_2)
			onButton(slot0_1, slot2, function ()
				existCall(slot0_1.onAwardClick(slot3_2))
			end, SFX_PANEL)
			setActive(slot2:Find("Mask"), RefluxSummaryView.ExistDrop(slot3_2))
		end
	end)
end

slot0.Dispose = function(slot0)
	slot0.disposed = true
	slot0.bannerVersion = slot0.bannerVersion + 1

	slot0:ReturnBannerPrefab()
	pg.DelegateInfo.Dispose(slot0)
end

return slot0
