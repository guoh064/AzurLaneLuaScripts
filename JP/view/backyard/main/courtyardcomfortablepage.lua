local slot0_0, slot1_0
slot0_0 = class("CourtYardComfortablePage", import("view.base.BaseSubView"))

slot0_0.getUIName = function(slot0)
	return "CourtYardComfortablePanel"
end

slot0_0.OnLoaded = function(slot0)
	slot0.closeBtn = slot0._tf:Find("frame/close")
	slot0.subTitleTxt = slot0._tf:Find("frame/view/subtitle2/Text"):GetComponent(typeof(Text))

	setText(slot0._tf:Find("frame/view/subtitle1/Text"), i18n("backyard_backyardScene_comforChatContent1"))

	slot0.expressionTxt = slot0._tf:Find("frame/view/express/Text"):GetComponent(typeof(Text))
	slot0.comfortableImg = slot0._tf:Find("frame/view/express/icon"):GetComponent(typeof(Image))
	slot0.comfortableBg = slot0._tf:Find("frame/view/express"):GetComponent(typeof(Image))
	slot0.uiItemList = UIItemList.New(slot0._tf:Find("frame/view/list/content"), slot0._tf:Find("frame/view/list/content/tpl"))
	slot0.animation = slot0._tf:Find("frame/view"):GetComponent(typeof(Animation))
	slot0.dftAniEvent = slot0._tf:Find("frame/view"):GetComponent(typeof(DftAniEvent))
	slot0.foldBtn = slot0._tf:Find("frame/view/fold")
	slot0.arr = slot0._tf:Find("frame/view/fold/up")
	slot0.subTitle = slot0._tf:Find("frame/view/subtitle2")
	slot0.expAdditionTxt = slot0._tf:Find("frame/exp/Text"):GetComponent(typeof(Text))

	setText(slot0._tf:Find("frame/exp"), i18n("courtyard_label_comfortable_addition"))
	setText(slot0._tf:Find("frame/title"), i18n("word_comfort_level"))
end

slot0_0.OnInit = function(slot0_1)
	local slot1_1
	onButton(slot0_1, slot0_1._tf, function ()
		slot0_1:Hide()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.closeBtn, function ()
		slot0_1:Hide()
	end, SFX_PANEL)

	slot1_1 = false

	onButton(slot0_1, slot0_1.foldBtn, function ()
		slot1_1 = not slot1_1

		if slot1_1 then
			setActive(slot0_1.subTitle, true)
		end

		slot0_1.dftAniEvent:SetEndEvent(function ()
			slot0_1.dftAniEvent:SetEndEvent(nil)
			setActive(slot0_1.subTitle, false)
		end)
		slot0_1.animation:Play(slot1_1 and "anim_courtyard_comfortable_viewin" or "anim_courtyard_comfortable_viewhide")
	end, SFX_PANEL)
end

slot0_0.Show = function(slot0, slot1)
	local slot2
	slot0_0.super.Show(slot0)

	slot0.dorm = slot1
	slot2 = slot1:getComfortable()

	slot0:FlushSubTitle()
	slot0:FlushExpression(slot2)
	slot0:FlushList()
	slot0:FlushAddition(slot2)
end

slot0_0.FlushSubTitle = function(slot0)
	slot0.subTitleTxt.text = i18n("backyard_backyardScene_comforChatContent2", slot0.dorm.level - 1)
end

slot0_0.FlushExpression = function(slot0_1, slot1)
	local slot2
	slot2 = slot0_1.dorm:GetComfortableLevel(slot1)
	slot0_1.expressionTxt.text = i18n("backyard_backyardScene_expression_label_" .. slot2)

	LoadSpriteAtlasAsync("ui/CourtyardUI_atlas", "express_" .. slot2, function (slot0)
		if slot0_1.exited then
			return
		end

		slot0_1.comfortableImg.sprite = slot0

		slot0_1.comfortableImg:SetNativeSize()
	end)

	slot0_1.comfortableBg.color = slot0_1.dorm:GetComfortableColor(slot2)
end

slot1_0 = {
	i18n("word_wallpaper"),
	i18n("word_furniture"),
	i18n("word_decorate"),
	i18n("word_floorpaper"),
	i18n("word_mat"),
	i18n("word_wall"),
	i18n("word_collection")
}

slot0_0.FlushList = function(slot0_1)
	local slot1_1
	slot1_1 = slot0_1.dorm:getConfig("comfortable_count")

	slot0_1.uiItemList:make(function (slot0, slot1, slot2_2)
		local slot3, slot4
		if slot0 == UIItemList.EventUpdate then
			slot3 = slot1 + 1

			LoadSpriteAtlasAsync("ui/CourtyardUI_atlas", "icon_" .. slot3, function (slot0)
				local slot1
				if slot0_1.exited then
					return
				end

				slot1 = slot2_2:Find("icon"):GetComponent(typeof(Image))
				slot1.sprite = slot0

				slot1:SetNativeSize()
			end)
			setText(slot2_2:Find("name"), slot1_0[slot3])
			setText(slot2_2:Find("Text"), "X" .. slot1_1[slot3][2])

			slot4 = slot3 % 2 ~= 0

			setActive(slot2_2:Find("line"), slot4)
			setActive(slot2_2:Find("bg"), slot4)
		end
	end)
	slot0_1.uiItemList:align(7)
end

slot0_0.FlushAddition = function(slot0, slot1)
	local slot2
	slot2 = pg.gameset.dorm_exp_ratio_comfort_degree.key_value
	slot3 = 0

	if slot2 + slot1 ~= 0 then
		slot3 = slot1 / (slot2 + slot1) * 100
	end

	slot0.expAdditionTxt.text = string.format("%d", slot3) .. "%"
end

slot0_0.OnDestroy = function(slot0)
	slot0.dftAniEvent:SetTriggerEvent(nil)

	slot0.exited = true
end

return slot0_0
