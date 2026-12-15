local slot0, slot1_0, slot2_0
slot0 = class("RefluxAnimationPlayer", import("view.base.BaseSubView"))

slot0.getUIName = function(slot0)
	return "RefluxAnimationUI"
end

slot0.OnLoaded = function(slot0)
	slot0.s1SpineAnim = slot0._tf:Find("s1/spine"):GetComponent(typeof(SpineAnimUI))
	slot0.s2SpineAnim = slot0._tf:Find("s2/spine"):GetComponent(typeof(SpineAnimUI))
	slot0.s3SpineAnim = slot0._tf:Find("a4/Bg/spine/s3/spine"):GetComponent(typeof(SpineAnimUI))
	slot0.a1Animation = slot0._tf:Find("s1"):GetComponent(typeof(Animation))
	slot0.a1AnimationDft = slot0._tf:Find("s1"):GetComponent(typeof(DftAniEvent))
	slot0.a1AnimationEffect = slot0._tf:Find("s1/a1/VX_glow")
	slot0.a2Animation = slot0._tf:Find("a2"):GetComponent(typeof(Animation))
	slot0.a2AnimationDft = slot0._tf:Find("a2"):GetComponent(typeof(DftAniEvent))
	slot0.a3Animation = slot0._tf:Find("a3"):GetComponent(typeof(Animation))
	slot0.a3AnimationDft = slot0._tf:Find("a3"):GetComponent(typeof(DftAniEvent))
	slot0.a4Animation = slot0._tf:Find("a4"):GetComponent(typeof(Animation))
	slot0.a4AnimationDft = slot0._tf:Find("a4"):GetComponent(typeof(DftAniEvent))
	slot0.a5Animation = slot0._tf:Find("a5"):GetComponent(typeof(Animator))
	slot0.a5AnimationDft = slot0._tf:Find("a5"):GetComponent(typeof(DftAniEvent))
	slot0.cGContainer = slot0._tf:Find("a5/Bg/CG")
	slot0.cgTpl = slot0._tf:Find("a5/Bg/tpl")
	slot0.s1ClickBtn = slot0._tf:Find("s1/a1/click")
	slot0.a3ReviewBtn = slot0._tf:Find("a3/Bg/btn")
	slot0.backBtn = slot0._tf:Find("a3/Bg/bg")
	slot0.a5bgAlpha = slot0._tf:Find("a5/Bg"):GetComponent(typeof(CanvasGroup))
	slot0.yearText = slot0._tf:Find("a3/Bg/xinfen/bg_3/billboard/year")
	slot0.monthText = slot0._tf:Find("a3/Bg/xinfen/bg_3/billboard/month")
	slot0.dateText = slot0._tf:Find("a3/Bg/xinfen/bg_3/billboard/date")
	slot0.daysText = slot0._tf:Find("a3/Bg/xinfen/bg_3/billboard/days")
	slot0.countText = slot0._tf:Find("a3/Bg/xinfen/bg_3/billboard/count")

	slot0:updateUI()
end

slot0.updateUI = function(slot0)
	slot1 = getProxy(RefluxProxy)
	slot2 = pg.TimeMgr.GetInstance()
	slot3 = slot1.returnLastTimestamp
	slot5 = slot2:STimeDescS(slot3, "*t")

	setText(slot0.yearText, slot5.year % 100)
	setText(slot0.monthText, slot5.month)
	setText(slot0.dateText, slot5.day)
	setText(slot0.daysText, slot2:DiffDay(slot3, slot1.returnTimestamp))
	setText(slot0.countText, slot1.returnShipNum)
end

slot0.Play = function(slot0_1, slot1, slot2)
	slot0_1.bgs = slot1

	seriesAsync({
		function (slot0)
			slot0_1:OnStart()
			slot0_1:EnterAnimation(slot0)
		end,
		function (slot0)
			slot0_1:EnterClickAnimation(slot0)
		end,
		function (slot0)
			slot0_1:RegiserOpenClick(slot0)
		end,
		function (slot0)
			slot0_1:OpenAnimation(slot0)
		end,
		function (slot0)
			slot0_1:OpenDisplayAnimation(slot0)
		end,
		function (slot0)
			slot0_1:ReigerReviewClick(slot0)
			slot0_1:ReigerBackClick(slot0)
		end
	}, slot2)
end

slot0.Play4Review = function(slot0_1, slot1, slot2)
	slot0_1:Show()

	slot0_1.bgs = slot1

	seriesAsync({
		function (slot0)
			slot0_1:OnStart()
			slot0_1:OpenDisplayAnimation(slot0)
		end,
		function (slot0)
			slot0_1:ReigerReviewClick(slot0)
			slot0_1:ReigerBackClick(slot0)
		end
	}, slot2)
end

slot0.PlayNextStage = function(slot0_1, slot1_1)
	slot0_1.a5bgAlpha.alpha = 1

	removeAllChildren(slot0_1.cGContainer)
	seriesAsync({
		function (slot0)
			slot0_1:EnterCGAnimation(slot0)
		end,
		function (slot0)
			slot0_1:StartCGAnimation(slot0)
		end,
		function (slot0)
			slot0_1:PlayCGLoop(slot0_1.bgs, slot0)
		end,
		function (slot0)
			slot0_1:EndCGAnimation(slot0)
		end,
		function (slot0)
			slot0_1:ExitCGAnimation(slot0)
		end,
		function (slot0)
			slot0_1:OpenDisplayAnimation(slot0)
		end,
		function (slot0)
			slot0_1:ReigerBackClick(slot1_1)
			slot0_1:ReigerReviewClick(slot1_1)
		end
	})
end

slot0.OnStart = function(slot0)
	removeAllOnButton(slot0.a3ReviewBtn)
	removeAllOnButton(slot0.s1ClickBtn)
	eachChild(slot0._tf, function (slot0)
		if slot0.name ~= "bg_low" then
			setActive(slot0, false)
		end
	end)
	setActive(slot0.a3ReviewBtn, #slot0.bgs > 0)
end

slot0.EnterAnimation = function(slot0_1, slot1_1)
	slot0_1.s1SpineAnim:SetActionCallBack(nil)
	setActive(slot0_1.s1SpineAnim.gameObject.transform.parent, true)
	slot0_1.s1SpineAnim:SetActionCallBack(function (slot0)
		if slot0 == "finish" then
			slot0_1.s1SpineAnim:SetActionCallBack(nil)
			slot0_1.s1SpineAnim:SetAction("normal", 0)
			slot1_1()
		end
	end)
	slot0_1.s1SpineAnim:SetAction("action", 0)
end

slot0.EnterClickAnimation = function(slot0_1, slot1_1)
	setActive(slot0_1.a1AnimationEffect, false)
	setActive(go(slot0_1.a1Animation).transform.parent, true)
	slot0_1.a1AnimationDft:SetEndEvent(nil)
	slot0_1.a1AnimationDft:SetEndEvent(function ()
		slot0_1.a1AnimationDft:SetEndEvent(nil)
		setActive(slot0_1.a1AnimationEffect, true)
		slot1_1()
	end)
	slot0_1.a1Animation:Play("ShadowCityFramePage_in")
end

slot0.RegiserOpenClick = function(slot0_1, slot1_1)
	onButton(slot0_1, slot0_1.s1ClickBtn, function ()
		removeAllOnButton(slot0_1.s1ClickBtn)
		slot1_1()
	end, SFX_PANEL)
end

slot0.ReigerBackClick = function(slot0_1, slot1_1)
	onButton(slot0_1, slot0_1.backBtn, function ()
		removeAllOnButton(slot0_1.a3ReviewBtn)
		removeAllOnButton(slot0_1.backBtn)
		slot1_1()
	end, SFX_PANEL)
end

slot0.ReigerReviewClick = function(slot0_1, slot1_1)
	onButton(slot0_1, slot0_1.a3ReviewBtn, function ()
		removeAllOnButton(slot0_1.a3ReviewBtn)
		removeAllOnButton(slot0_1.backBtn)
		slot0_1:PlayNextStage(slot1_1)
	end, SFX_PANEL)
end

slot0.OpenAnimation = function(slot0_1, slot1)
	setActive(slot0_1.s1SpineAnim.gameObject.transform.parent, false)
	setActive(tf(slot0_1.a1Animation), false)
	parallelAsync({
		function (slot0)
			slot0_1:PlayOpenAnimation(slot0)
		end,
		function (slot0)
			slot0_1:PlayOpenSpineAnimation(slot0)
		end
	}, slot1)
end

slot0.PlayOpenAnimation = function(slot0_1, slot1_1)
	setActive(slot0_1.a2Animation.gameObject, true)
	slot0_1.a2AnimationDft:SetEndEvent(nil)
	slot0_1.a2AnimationDft:SetEndEvent(function ()
		slot0_1.a2AnimationDft:SetEndEvent(nil)
		slot1_1()
	end)
	slot0_1.a2Animation:Play("ShadowCityFramePage_2_in")
end

slot0.PlayOpenSpineAnimation = function(slot0_1, slot1_1)
	slot0_1.s2SpineAnim:SetActionCallBack(nil)
	setActive(slot0_1.s2SpineAnim.gameObject.transform.parent, true)
	slot0_1.s2SpineAnim:SetActionCallBack(function (slot0)
		if slot0 == "finish" then
			slot0_1.s2SpineAnim:SetActionCallBack(nil)
			slot0_1.s2SpineAnim:SetAction("action2", 0)
			slot1_1()
		end
	end)
	slot0_1.s2SpineAnim:SetAction("action", 0)
end

slot0.OpenDisplayAnimation = function(slot0_1, slot1_1)
	setActive(slot0_1.s2SpineAnim.gameObject.transform.parent, false)
	setActive(slot0_1.a3Animation.gameObject, true)
	setActive(slot0_1.a4Animation.gameObject, false)
	slot0_1.a3AnimationDft:SetEndEvent(nil)
	slot0_1.a3AnimationDft:SetEndEvent(function ()
		slot0_1.a3AnimationDft:SetEndEvent(nil)
		slot1_1()
	end)
	slot0_1.a3AnimationDft:SetTriggerEvent(nil)
	slot0_1.a3AnimationDft:SetTriggerEvent(function ()
		setActive(slot0_1.a2Animation.gameObject, false)
	end)
	slot0_1.a3Animation:Play("ShadowCityFramePage_3_in")
end

slot0.EnterCGAnimation = function(slot0_1, slot1)
	setActive(slot0_1.a3Animation.gameObject, false)
	seriesAsync({
		function (slot0)
			slot0_1:PlayEnterCGAnimation(slot0)
		end,
		function (slot0)
			slot0_1:PlayEnterCGSpineAnimation(slot0)
		end
	}, slot1)
end

slot0.PlayEnterCGAnimation = function(slot0_1, slot1_1)
	setActive(slot0_1.a4Animation.gameObject, true)
	slot0_1.a4AnimationDft:SetEndEvent(nil)
	slot0_1.a4AnimationDft:SetEndEvent(function ()
		slot0_1.a4AnimationDft:SetEndEvent(nil)
		slot1_1()
	end)
	slot0_1.a4Animation:Play("ShadowCityFramePage_4_in")
	slot0_1.s3SpineAnim:SetActionCallBack(nil)
	slot0_1.s3SpineAnim:SetAction("normal1", 0)
end

slot0.PlayEnterCGSpineAnimation = function(slot0_1, slot1_1)
	slot0_1.s3SpineAnim:SetActionCallBack(nil)
	setActive(slot0_1.s3SpineAnim.gameObject.transform.parent, true)
	slot0_1.s3SpineAnim:SetActionCallBack(function (slot0)
		if slot0 == "finish" then
			slot0_1.s3SpineAnim:SetActionCallBack(nil)
			slot0_1.s3SpineAnim:SetAction("normal2", 0)
			slot1_1()
		end
	end)
	slot0_1.s3SpineAnim:SetAction("action1", 0)
end

slot0.ExitCGAnimation = function(slot0_1, slot1)
	setActive(slot0_1.a3Animation.gameObject, false)
	seriesAsync({
		function (slot0)
			slot0_1:PlayExitCGAnimation(slot0)
		end,
		function (slot0)
			slot0_1:PlayExitCGSpineAnimation(slot0)
		end
	}, slot1)
end

slot0.PlayExitCGAnimation = function(slot0_1, slot1_1)
	setActive(slot0_1.a4Animation.gameObject, true)
	slot0_1.a4AnimationDft:SetEndEvent(nil)
	slot0_1.a4AnimationDft:SetEndEvent(function ()
		slot0_1.a4AnimationDft:SetEndEvent(nil)
		slot1_1()
	end)
	slot0_1.a4Animation:Play("ShadowCityFramePage_4_out")
	slot0_1.s3SpineAnim:SetActionCallBack(nil)
	slot0_1.s3SpineAnim:SetAction("normal2", 0)
end

slot0.PlayExitCGSpineAnimation = function(slot0_1, slot1_1)
	slot0_1.s3SpineAnim:SetActionCallBack(nil)
	setActive(slot0_1.s3SpineAnim.gameObject.transform.parent, true)
	slot0_1.s3SpineAnim:SetActionCallBack(function (slot0)
		if slot0 == "finish" then
			slot0_1.s3SpineAnim:SetActionCallBack(nil)
			slot0_1.s3SpineAnim:SetAction("normal1", 0)
			slot1_1()
		end
	end)
	slot0_1.s3SpineAnim:SetAction("action2", 0)
end

slot0.StartCGAnimation = function(slot0_1, slot1_1)
	setActive(slot0_1.a5Animation.gameObject, true)
	slot0_1.a5AnimationDft:SetEndEvent(nil)
	slot0_1.a5AnimationDft:SetEndEvent(function ()
		slot0_1.a5AnimationDft:SetEndEvent(nil)
		slot1_1()
	end)
	slot0_1.a5AnimationDft:SetTriggerEvent(nil)
	slot0_1.a5AnimationDft:SetTriggerEvent(function ()
		slot0_1.a5AnimationDft:SetTriggerEvent(nil)
		setActive(slot0_1.a4Animation.gameObject, false)
	end)
	slot0_1.a5Animation:SetTrigger("in")
end

slot1_0 = function(slot0, slot1, slot2, slot3_1)
	local slot5, slot7, slot8_1
	slot5 = slot0:Find("root/cg")

	setImageSprite(slot5, LoadSprite("bg/" .. slot2), false)
	setLocalPosition(slot5, Vector3(-10000, -10000, 0))

	slot5.sizeDelta = Vector3(1920, 1080)

	setActive(slot0, true)

	slot7 = slot0:Find("root"):GetComponent(typeof(Animation))
	slot8_1 = slot0:Find("root"):GetComponent(typeof(DftAniEvent))

	slot8_1:SetEndEvent(nil)
	slot8_1:SetEndEvent(function ()
		slot8_1:SetEndEvent(nil)
		slot3_1()
	end)
	slot7:Play("ShadowCityFramePage_photo_" .. slot1)
end

slot2_0 = function(slot0, slot1, slot2_1)
	local slot4, slot6, slot7_1
	slot4 = slot0:Find("root/cg")

	setImageSprite(slot4, LoadSprite("bg/" .. slot1), false)

	slot4.sizeDelta = Vector3(1920, 1080)

	setLocalPosition(slot4, Vector3(-10000, -10000, 0))

	slot4.sizeDelta = Vector3(1920, 1080)

	setActive(slot0, true)

	slot6 = slot0:Find("root"):GetComponent(typeof(Animation))
	slot7_1 = slot0:Find("root"):GetComponent(typeof(DftAniEvent))

	slot7_1:SetEndEvent(nil)
	slot7_1:SetEndEvent(function ()
		slot7_1:SetEndEvent(nil)
		slot2_1()
	end)
	slot6:Play("ShadowCityFramePage_photo")
end

slot0.PlayCGLoop = function(slot0, slot1_1, slot2)
	local slot3, slot5, slot9, slot4_1
	slot3 = {}

	removeAllChildren(slot0.cGContainer)

	slot4_1 = cloneTplTo(slot0.cgTpl, slot0.cGContainer)

	for slot8 = 2, #slot1_1 do
		local slot10_1
		slot9 = cloneTplTo(slot0.cgTpl, slot0.cGContainer)

		setActive(slot9, false)

		slot10_1 = table.insert

		slot10_1(slot3, slot9)
	end

	slot5 = {}

	table.insert(slot5, function (slot0)
		slot2_0(slot4_1, slot1_1[1], slot0)
	end)

	for slot9, slot10_1 in ipairs(slot3) do
		local slot11_1, slot12_1
		slot11_1 = slot9 % 4

		if slot11_1 == 0 then
			slot11_1 = 4
		end

		slot12_1 = slot1_1[slot9 + 1]

		table.insert(slot5, function (slot0)
			slot1_0(slot10_1, slot11_1, slot12_1, slot0)
		end)
	end

	seriesAsync(slot5, slot2)
end

slot0.EndCGAnimation = function(slot0_1, slot1_1)
	setActive(slot0_1.a4Animation.gameObject, true)
	slot0_1.a5AnimationDft:SetEndEvent(nil)
	slot0_1.a5AnimationDft:SetEndEvent(function ()
		slot0_1.a5AnimationDft:SetEndEvent(nil)
		setActive(slot0_1.a5Animation.gameObject, false)
		slot1_1()
	end)
	slot0_1.a5Animation:SetTrigger("out")
end

slot0.OnDestroy = function(slot0)
	slot0.a1AnimationDft:SetEndEvent(nil)
	slot0.a2AnimationDft:SetEndEvent(nil)
	slot0.a3AnimationDft:SetEndEvent(nil)
	slot0.a4AnimationDft:SetEndEvent(nil)
	slot0.a5AnimationDft:SetEndEvent(nil)
	slot0.a5AnimationDft:SetTriggerEvent(nil)
end

return slot0
