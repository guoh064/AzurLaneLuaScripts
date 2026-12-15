local slot0_0
slot0_0 = class("ActivityRemasterLoginPage", import("view.activity.CorePage.templatePage.CoreLoginSignTemplatePage"))

slot0_0.OnInit = function(slot0)
	slot0_0.super.OnInit(slot0)

	slot0.bgImg = slot0.bg:GetComponent(typeof(Image))
	slot0.startTm = slot0.bg:Find("time"):GetComponent(typeof(Text))
	slot0.endTm = slot0.bg:Find("time/Text"):GetComponent(typeof(Text))
	slot0.timeLabel = slot0.bg:Find("time/label"):GetComponent(typeof(Text))
end

slot0_0.OnFirstFlush = function(slot0_1)
	setActive(slot0_1.item, false)
	slot0_1.itemList:make(function (slot0, slot1, slot2)
		local slot3
		if slot0 == UIItemList.EventInit then
			local slot4_2
			slot4_2 = Drop.Create(slot0_1.config.front_drops[slot1 + 1])

			updateDrop(slot2:Find("item"), slot4_2)
			onButton(slot0_1, slot2, function ()
				slot0_1:emit(BaseUI.ON_DROP, slot4_2)
			end, SFX_PANEL)
			GetImageSpriteFromAtlasAsync("ui/share/light_login_atlas", "DAY" .. slot1 + 1, slot2:Find("day"), true)

			return
		end

		if slot0 == UIItemList.EventUpdate then
			slot3 = slot1 < slot0_1.nday

			setActive(slot2:Find("got"), slot3)
			setActive(slot2:Find("get"), slot3)
			setActive(slot2:Find("bg"), not slot3)
		end
	end)
	slot0_1:UpdateBg()
	slot0_1:UpdateTime()
end

slot0_0.UpdateBg = function(slot0)
	slot0.bgImg.sprite = LoadSprite("ActRemasterBg/" .. (slot0.activity:getConfig("config_client").bg or "1"))
end

slot0_0.UpdateTime = function(slot0)
	slot1, slot2 = getProxy(ActivityRemasterProxy):InActTime()

	if not slot1 then
		return
	end

	slot3 = pg.activity_re_timer[slot2]
	slot4 = slot3.timer[2][1][1]
	slot7 = slot3.timer[3][1][1]
	slot0.startTm.text = slot3.timer[2][1][2] .. "." .. slot3.timer[2][1][3]
	slot0.endTm.text = slot3.timer[3][1][2] .. "." .. slot3.timer[3][1][3]
	slot0.timeLabel.text = i18n("act_remaster_tip_2", "")
end

return slot0_0
