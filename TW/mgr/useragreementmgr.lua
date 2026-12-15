local slot0, slot1_0, slot2_0, slot3_0, slot4_0
pg = pg or {}
pg.UserAgreementMgr = singletonClass("UserAgreementMgr")
slot0 = pg.UserAgreementMgr
slot1_0 = "UserAgreementUI"
slot2_0 = 0
slot3_0 = 1
slot4_0 = 2

slot0.Init = function(slot0, slot1)
	slot0.state = slot2_0

	if slot1 then
		slot1()
	end
end

slot0.GetLoader = function(slot0)
	return pg.AutoLoaderMgr.GetInstance():GetBaseLoader()
end

slot0.Show = function(slot0, slot1)
	slot0.onClose = slot1.onClose
	slot0.content = slot1.content
	slot0.forceRead = slot1.forceRead
	slot0.title = slot1.title

	if slot0.state == slot2_0 then
		slot0:LoadUI()
	elseif slot0.state == slot4_0 then
		slot0:Flush()
	elseif slot0.state == slot3_0 then
		-- Nothing
	end
end

slot0.LoadUI = function(slot0_1)
	slot0_1.state = slot3_0

	pg.UIMgr.GetInstance():LoadingOn()

	slot0_1.requestUI = slot0_1:GetLoader():GetPrefab("ui/" .. slot1_0, "", true, function (slot0)
		slot0_1.state = slot4_0

		pg.UIMgr.GetInstance():LoadingOff()

		slot0_1._go = slot0

		slot0_1:OnLoaded()
		slot0_1:Flush()
		setActive(slot0_1._go, true)
		pg.UIMgr.GetInstance():BlurPanel(slot0_1._go.transform)
	end)
end

slot0.OnLoaded = function(slot0)
	slot0.contentTxt = slot0._go.transform:Find("window/container/scrollrect/content/Text"):GetComponent(typeof(Text))
	slot0.acceptBtn = slot0._go.transform:Find("window/accept_btn")
	slot0.acceptBtnTxt = slot0.acceptBtn:Find("Text"):GetComponent(typeof(Text))
	slot0.scrollrect = slot0._go.transform:Find("window/container/scrollrect"):GetComponent(typeof(ScrollRect))
	slot0.titleTxt = slot0._go.transform:Find("window/title"):GetComponent(typeof(Text))
	slot0.msgboxTitleTxt = slot0._go.transform:Find("window/title1/Text"):GetComponent(typeof(Text))
end

slot0.Flush = function(slot0_1)
	local slot1_1
	slot0_1.msgboxTitleTxt.text = i18n("title_info")
	slot0_1.contentTxt.text = slot0_1.content
	slot0_1.acceptBtnTxt.text = i18n("word_back")
	slot0_1.titleTxt.text = slot0_1.title
	slot1_1 = not slot0_1.forceRead

	onButton(nil, slot0_1.acceptBtn, function ()
		if slot1_1 then
			slot0_1:Hide()
		else
			pg.TipsMgr.GetInstance():ShowTips(i18n("read_the_user_agreement"))
		end
	end)
	onScroll(nil, slot0_1.scrollrect.gameObject, function (slot0)
		if slot0.y <= 0.01 and not slot1_1 then
			slot1_1 = true

			setButtonEnabled(slot0_1.acceptBtn, slot1_1)
		end
	end)
	setButtonEnabled(slot0_1.acceptBtn, slot1_1)
	scrollTo(slot0_1.scrollrect.gameObject, 0, 1)
end

slot0.Hide = function(slot0)
	if slot0.onClose then
		slot0.onClose()
	end

	if slot0.acceptBtn then
		removeOnButton(slot0.acceptBtn)
	end

	if slot0.scrollrect then
		slot0.scrollrect.onValueChanged:RemoveAllListeners()
	end

	slot0.onClose = nil
	slot0.content = nil
	slot0.forceRead = nil
	slot0.title = nil

	if slot0._go then
		pg.UIMgr.GetInstance():UnOverlayPanel(slot0._go.transform, pg.UIMgr.GetInstance().UIMain)

		slot0._go = nil
	end

	if slot0.requestUI then
		slot0:GetLoader():CancelRequest(slot0.requestUI)

		slot0.requestUI = nil
	end

	slot0.state = slot2_0
end

slot0.ShowForBiliPrivate = function(slot0)
	slot1 = require("GameCfg.useragreems.BiliPrivate")

	slot0:Show({
		content = slot1.content,
		title = slot1.title
	})
end

slot0.ShowForBiliLicence = function(slot0)
	slot1 = require("GameCfg.useragreems.BiliLicence")

	slot0:Show({
		content = slot1.content,
		title = slot1.title
	})
end

slot0.ShowChtPrivate = function(slot0)
	slot1 = require("GameCfg.useragreems.ChtPrivate")

	slot0:Show({
		content = slot1.content,
		title = slot1.title
	})
end

slot0.ShowChtLicence = function(slot0)
	slot1 = require("GameCfg.useragreems.ChtLicence")

	slot0:Show({
		content = slot1.content,
		title = slot1.title
	})
end
