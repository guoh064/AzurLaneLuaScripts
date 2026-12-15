slot0 = class("AnimeMidtermLoginPage", import(".TemplatePage.LoginTemplatePage"))

slot0.OnInit = function(slot0_1)
	local slot1
	slot1 = slot0_1._tf
	slot0_1.dayProgressImg = slot1:Find("DayProgress")
	slot1 = slot0_1._tf
	slot0_1.awardImg = slot1:Find("Award")
	slot1 = slot0_1.awardImg
	slot0_1.maskImg = slot1:Find("Mask")

	addSlip(SLIP_TYPE_HRZ, slot0_1.awardImg, function ()
		if slot0_1.curShowDay > 1 then
			triggerButton(slot0_1.arrowLeft)
		end
	end, function ()
		if slot0_1.curShowDay < slot0_1.allDaycount then
			triggerButton(slot0_1.arrowRight)
		end
	end)

	slot1 = slot0_1._tf
	slot0_1.arrowLeft = slot1:Find("ArrowLeft")
	slot1 = slot0_1._tf
	slot0_1.arrowRight = slot1:Find("ArrowRight")

	onButton(slot0_1, slot0_1.arrowLeft, function ()
		slot0_1.curShowDay = slot0_1.curShowDay - 1

		slot0_1:updateAwardInfo(slot0_1.curShowDay)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.arrowRight, function ()
		slot0_1.curShowDay = slot0_1.curShowDay + 1

		slot0_1:updateAwardInfo(slot0_1.curShowDay)
	end, SFX_PANEL)

	slot1 = slot0_1._tf
	slot0_1.pointTpl = slot1:Find("Point")
	slot1 = slot0_1._tf
	slot0_1.pointContainer = slot1:Find("PointList")
	slot0_1.pointUIItemList = UIItemList.New(slot0_1.pointContainer, slot0_1.pointTpl)
	slot1 = slot0_1.pointUIItemList

	slot1:make(function (slot0, slot1, slot2)
		local slot3
		if slot0 == UIItemList.EventUpdate then
			slot1 = slot1 + 1
			slot3 = slot2:Find("Selected")

			if slot1 <= slot0_1.nday then
				setImageAlpha(slot2, 1)
			else
				setImageAlpha(slot2, 0.3)
			end

			setActive(slot3, slot1 == slot0_1.curShowDay)
		end
	end)

	slot0_1.loader = AutoLoader.New()
end

slot0.OnDataSetting = function(slot0)
	slot0.config = pg.activity_7_day_sign[slot0.activity:getConfig("config_id")]
	slot0.allDaycount = #slot0.config.front_drops
	slot0.nday = slot0.activity.data1
	slot0.curShowDay = slot0.nday
end

slot0.OnFirstFlush = function(slot0)
end

slot0.OnUpdateFlush = function(slot0)
	slot0.nday = slot0.activity.data1
	slot0.curShowDay = slot0.nday

	slot0:updateAwardInfo(slot0.curShowDay)
end

slot0.OnDestroy = function(slot0)
	slot0.loader:Clear()
end

slot0.updateAwardInfo = function(slot0, slot1)
	slot1 = math.max(slot1, 1)

	slot0.loader:GetOffSpriteRequest(slot0.dayProgressImg)
	slot0.loader:GetOffSpriteRequest(slot0.awardImg)
	slot0.loader:GetSprite("ui/activityuipage/animelogin_atlas", "tianshu_" .. slot1, slot0.dayProgressImg, true)
	slot0.loader:GetSprite("ui/activityuipage/animemidtermloginpage_atlas", "icon_" .. slot1, slot0.awardImg, true)
	setActive(slot0.maskImg, slot1 <= slot0.nday)
	setActive(slot0.arrowLeft, slot1 ~= 1)
	setActive(slot0.arrowRight, slot1 ~= slot0.allDaycount)
	slot0.pointUIItemList:align(slot0.allDaycount)
end

return slot0
