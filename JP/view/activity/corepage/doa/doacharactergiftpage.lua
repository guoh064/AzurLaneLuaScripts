local slot0_0, slot1_0
slot0_0 = class("DOACharacterGiftPage", import("view.activity.CorePage.CorePtTemplatePage"))
slot1_0 = 7

slot0_0.OnInit = function(slot0)
	slot0.AD = slot0._tf:Find("AD")
	slot0.task = slot0.AD:Find("task")
	slot0.awardTF = slot0.task:Find("award")
	slot0.slider = slot0.task:Find("slider")
	slot0.friendText = slot0.task:Find("friendText")
	slot0.targetText = slot0.task:Find("targetText")
	slot0.displayBtn = slot0.AD:Find("display_btn")
	slot0.getAwardTxt = slot0.displayBtn:Find("Text")
	slot0.hearts = UIItemList.New(slot0.AD:Find("heart"), slot0.AD:Find("heart/1"))
	slot0.btnGroup = slot0.AD:Find("btnGroup")
	slot0.battleBtn = slot0.btnGroup:Find("battle_btn")
	slot0.getBtn = slot0.btnGroup:Find("get_btn")
	slot0.gotBtn = slot0.btnGroup:Find("got_btn")
end

slot0_0.OnFirstFlush = function(slot0_1)
	slot0_0.super.OnFirstFlush(slot0_1)
	slot0_1:InitLocal()
	onButton(slot0_1, slot0_1.battleBtn, function ()
		slot0_1:emit(ActivityMediator.SPECIAL_BATTLE_OPERA)
	end, SFX_PANEL)
end

slot0_0.InitLocal = function(slot0)
	slot0.imgHeart = GetSpriteFromAtlas("ui/DOACharacterGiftPage_atlas", "heart")
	slot0.imgHeratGreay = GetSpriteFromAtlas("ui/DOACharacterGiftPage_atlas", "heart_greay")

	setText(slot0.friendText, i18n("doa3_activityPageUI_7"))
	setText(slot0.getAwardTxt, i18n("doa3_activityPageUI_6"))
end

slot0_0.OnUpdateFlush = function(slot0)
	slot0:UpdateSlider()
	slot0:UpdateBtnGroup()
	slot0:UpdateAward()
	slot0:UpdateHearts()
end

slot0_0.UpdateSlider = function(slot0)
	slot1, slot2, slot3 = slot0.ptData:GetResProgress()

	setText(slot0.targetText, "<color=#353c70>" .. slot1 .. "</color>" .. "/" .. "<color=#AEB7D0>" .. slot2 .. "</color>")
	setSlider(slot0.slider, 0, 1, slot3)
end

slot0_0.UpdateBtnGroup = function(slot0)
	local slot1, slot2
	slot1 = slot0.ptData:CanGetAward()
	slot2 = slot0.ptData:CanGetNextAward()

	setActive(slot0.battleBtn, slot0.ptData:CanGetMorePt() and not slot1 and slot2)
	setActive(slot0.getBtn, slot1)
	setActive(slot0.gotBtn, not slot2)
end

slot0_0.UpdateHearts = function(slot0_1)
	slot0_1.hearts:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			if slot1 < slot0_1.ptData.level then
				setImageSprite(slot2, slot0_1.imgHeart)
			else
				setImageSprite(slot2, slot0_1.imgHeratGreay)
			end
		end
	end)
	slot0_1.hearts:align(slot1_0)
end

slot0_0.UpdateAward = function(slot0_1)
	local slot1_1
	slot1_1 = slot0_1.ptData
	slot1_1 = slot1_1:GetAward()

	updateDrop(slot0_1.awardTF, slot1_1)
	onButton(slot0_1, slot0_1.awardTF, function ()
		slot0_1:emit(BaseUI.ON_DROP, slot1_1)
	end, SFX_PANEL)
end

return slot0_0
