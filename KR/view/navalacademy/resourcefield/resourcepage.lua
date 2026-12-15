local slot0_0
slot0_0 = class("ResourcePage", import("...base.BaseSubView"))

slot0_0.getUIName = function(slot0)
	return "ResourcePage"
end

slot0_0.OnLoaded = function(slot0)
	slot0.titleTxt = slot0._tf:Find("frame/title/text"):GetComponent(typeof(Text))
	slot0.iconImg = slot0._tf:Find("frame/title/icon"):GetComponent(typeof(Image))
	slot0.closeBtn = slot0._tf:Find("frame/btnBack")
	slot0.descTxt = slot0._tf:Find("frame/content/describe/class"):GetComponent(typeof(Text))
	slot0.levelTxt = slot0._tf:Find("frame/title/icon/current"):GetComponent(typeof(Text))
	slot0.currentLevelTxt = slot0._tf:Find("frame/content/info/level/curr"):GetComponent(typeof(Text))
	slot0.nextLevelTxt = slot0._tf:Find("frame/content/info/level/next"):GetComponent(typeof(Text))
	slot0.costTxt = slot0._tf:Find("frame/content/upgrade_btn/cost"):GetComponent(typeof(Text))
	slot0.spendTimeTxt = slot0._tf:Find("frame/upgrade_duration/Text"):GetComponent(typeof(Text))
	slot0.upgradeBtn = slot0._tf:Find("frame/content/upgrade_btn")
	slot0.upgradingBtn = slot0._tf:Find("frame/content/upgrading_block")
	slot0.attrUIlist = UIItemList.New(slot0._tf:Find("frame/content/info/conent"), slot0._tf:Find("frame/content/info/conent/tpl"))

	setText(slot0.upgradeBtn:Find("Image"), i18n("word_levelup"))
	setText(slot0.upgradingBtn:Find("Image"), i18n("class_label_upgrading"))
	setText(slot0._tf:Find("frame/content/upgrade_btn/costback/label"), i18n("text_consume"))
	setText(slot0._tf:Find("frame/upgrade_duration/Image/Text"), i18n("class_label_upgradetime"))
end

slot0_0.OnInit = function(slot0_1)
	local slot1
	onButton(slot0_1, slot0_1.closeBtn, function ()
		slot0_1:Hide()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1._tf, function ()
		slot0_1:Hide()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.upgradeBtn, function ()
		if slot0_1:CheckUpgrade() then
			slot0_1:OnUpgrade()
		end
	end, SFX_PANEL)

	slot1 = slot0_1.attrUIlist

	slot1:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			slot0_1:UpdateResourceFieldAttr(slot0_1.attrs[slot1 + 1], slot2)
		end
	end)
end

slot0_0.Flush = function(slot0, slot1)
	slot0:Update(slot1)
	slot0:Show()
end

slot0_0.Update = function(slot0, slot1)
	slot0.resourceField = slot1

	slot0:Refresh()
end

slot0_0.CheckUpgrade = function(slot0)
	local slot4
	if not slot0.resourceField:CanUpgrade() then
		if slot0.resourceField:IsMaxLevel() then
			pg.TipsMgr.GetInstance():ShowTips(i18n("class_res_maxlevel_tip"))
		elseif not slot0.resourceField:IsReachLevel() then
			pg.TipsMgr.GetInstance():ShowTips(i18n("common_limit_level", slot0.resourceField:GetTargetLevel()))
		elseif not slot0.resourceField:IsReachRes() then
			slot1 = slot0.resourceField:GetTargetRes()
			slot4 = i18n("switch_to_shop_tip_2", i18n("word_gold"))

			GoShoppingMsgBox(slot4, ChargeScene.TYPE_ITEM, {
				{
					59001,
					slot1 - getProxy(PlayerProxy):getRawData().gold,
					slot1
				}
			})
		end

		return false
	end

	return true
end

slot0_0.OnUpgrade = function(slot0)
	slot0:emit(NavalAcademyMediator.UPGRADE_FIELD, slot0.resourceField:GetUpgradeType())
end

slot0_0.Refresh = function(slot0)
	local slot3, slot4, slot5
	slot1 = slot0.resourceField
	slot0.iconImg.sprite = GetSpriteFromAtlas("ui/ResourceFieldUI_atlas", slot1:GetKeyWord())
	slot0.titleTxt.text = slot1:GetName()
	slot3 = slot0.resourceField
	slot0.descTxt.text = slot3:GetDesc()
	slot4 = "Lv." .. slot3:GetLevel()
	slot0.levelTxt.text = slot4
	slot5 = slot3:IsMaxLevel()
	slot0.currentLevelTxt.text = slot4
	slot0.nextLevelTxt.text = slot5 and "Lv.Max" or "Lv." .. slot3:GetLevel() + 1
	slot0.costTxt.text = "<color=" .. (slot3:IsReachRes() and COLOR_WHITE or COLOR_RED) .. ">" .. (slot5 and "-" or slot3:GetCost().count) .. "</color>"

	slot0:FlushState()
end

slot0_0.FlushState = function(slot0)
	local slot1, slot2
	slot1 = slot0.resourceField
	slot2 = slot1:IsMaxLevel()
	slot3 = slot1:IsStarting()

	setActive(slot0.upgradeBtn, not slot3)
	setActive(slot0.upgradingBtn, slot3)
	setGray(slot0.upgradeBtn, slot2, true)
	slot0:RemoveTimer()

	if slot3 then
		slot0:AddTimer()
	else
		slot0.spendTimeTxt.text = slot2 and "-" or pg.TimeMgr.GetInstance():DescCDTime(slot1:GetSpendTime())
	end

	slot0:UpdateResourceFieldAttrs()
end

slot0_0.UpdateResourceFieldAttrs = function(slot0)
	slot0.attrs = slot0.resourceField:GetEffectAttrs()

	slot0.attrUIlist:align(#slot0.attrs)
end

slot0_0.UpdateResourceFieldAttr = function(slot0, slot1, slot2)
	local slot4
	setText(slot2:Find("label"), slot1:GetName())
	setText(slot2:Find("advance"), "[+" .. slot1:GetAdditionDesc() .. "]")

	slot4 = slot1:GetNextValue()
	slot5 = slot1:GetMaxValue()

	setFillAmount(slot2:Find("curr"), slot1:GetValue() / slot5)
	setFillAmount(slot2:Find("prev"), slot4 / slot5)
	LeanTween.cancel(go(slot2:Find("prev")))
	blinkAni(slot2:Find("prev"), 0.8, -1, 0.3):setFrom(1)
	setText(slot2:Find("current"), slot1:GetProgressDesc())
end

slot0_0.AddTimer = function(slot0_1)
	local slot2_1
	slot2_1 = slot0_1.resourceField:GetUpgradeTimeStamp()

	if pg.TimeMgr.GetInstance():GetServerTime() < slot2_1 then
		slot0_1.timer = Timer.New(function ()
			local slot0
			slot0 = slot2_1 - pg.TimeMgr.GetInstance():GetServerTime()

			if slot0 <= 0 then
				slot0_1:RemoveTimer()
			end

			slot0_1.spendTimeTxt.text = pg.TimeMgr.GetInstance():DescCDTime(slot0)
		end, 1, -1)

		slot0_1.timer:Start()
		slot0_1.timer.func()
	end
end

slot0_0.RemoveTimer = function(slot0)
	if slot0.timer then
		slot0.timer:Stop()

		slot0.timer = nil
	end
end

slot0_0.Show = function(slot0)
	if not slot0.isOpen then
		slot0_0.super.Show(slot0)
		pg.UIMgr.GetInstance():BlurPanel(slot0._tf)

		slot0.isOpen = true
	end
end

slot0_0.Hide = function(slot0)
	if slot0.isOpen then
		slot0.isOpen = false

		slot0_0.super.Hide(slot0)
		pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf, slot0._parentTf)
	end
end

slot0_0.OnDestroy = function(slot0)
	slot0:Hide()
	slot0:RemoveTimer()
end

return slot0_0
