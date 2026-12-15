local slot0_0
slot0_0 = class("MainWordView", import("...base.MainBaseView"))
slot0_0.START_ANIMATION = "MainWordView:ON_ANIMATION"
slot0_0.STOP_ANIMATION = "MainWordView:STOP_ANIMATION"
slot0_0.SET_CONTENT = "MainWordView:SET_CONTENT"

slot0_0.Ctor = function(slot0, slot1, slot2)
	slot0_0.super.Ctor(slot0, slot1, slot2)

	slot0.chatTf = slot1
	slot0.chatPos = slot0.chatTf.anchoredPosition
	slot0.chatTxt = slot0.chatTf:Find("Text"):GetComponent(typeof(Text))
	slot0.chatTextBg = slot0.chatTf:Find("chatbgtop")
	slot0.initChatBgH = slot0.chatTextBg.sizeDelta.y
	slot0.stopChatFlag = false

	slot0:Register()
end

slot0_0.Register = function(slot0_1)
	slot0_1:bind(slot0_0.START_ANIMATION, function (slot0, slot1, slot2)
		slot0_1:StartAnimation(slot1, slot2)
	end)
	slot0_1:bind(slot0_0.STOP_ANIMATION, function (slot0, slot1, slot2)
		slot0_1:StopAnimation(slot1, slot2)
	end)
	slot0_1:bind(slot0_0.SET_CONTENT, function (slot0, slot1, slot2)
		slot0_1:AdjustChatPosition(slot1, slot2)
	end)
	slot0_1:bind(GAME.LOAD_LAYERS, function (slot0, slot1)
		local slot2
		slot2 = slot1.context

		if slot2.mediator == CommissionInfoMediator or slot2.mediator == NotificationMediator then
			slot0_1:StopAnimation()

			slot0_1.stopChatFlag = true
		end
	end)
	slot0_1:bind(GAME.WILL_LOGOUT, function ()
		slot0_1.stopChatFlag = false
	end)
	slot0_1:bind(GAME.REMOVE_LAYERS, function (slot0, slot1)
		local slot2
		slot2 = slot1.context

		if slot2.mediator == CommissionInfoMediator or slot2.mediator == NotificationMediator then
			slot0_1.stopChatFlag = false
		end
	end)
	slot0_1:bind(NewMainScene.ENTER_SILENT_VIEW, function ()
		slot0_1:StopAnimation()

		slot0_1.stopChatFlag = true
	end)
	slot0_1:bind(NewMainScene.EXIT_SILENT_VIEW, function ()
		slot0_1.stopChatFlag = false
	end)
end

slot0_0.Fold = function(slot0_1, slot1, slot2)
	LeanTween.cancel(go(slot0_1.chatTf))

	if not slot1 then
		slot0_1.chatTf.anchoredPosition = slot0_1.chatPos
	elseif slot2 > 0 then
		LeanTween.value(go(slot0_1.chatTf), slot0_1.chatTf.anchoredPosition.x, 0, slot2):setOnUpdate(System.Action_float(function (slot0)
			setAnchoredPosition(slot0_1.chatTf, {
				x = slot0
			})
		end)):setEase(LeanTweenType.easeInOutExpo)
	end

	slot0_1.isFoldState = slot1
end

slot0_0.Refresh = function(slot0)
	slot0.stopChatFlag = false

	setActive(slot0.chatTxt.gameObject, false)
	setActive(slot0.chatTxt.gameObject, true)
end

slot0_0.Disable = function(slot0)
	slot0.stopChatFlag = false

	slot0:StopAnimation()
end

slot0_0.StartAnimation = function(slot0_1, slot1_1, slot2_1)
	local slot3
	if slot0_1.stopChatFlag == true then
		return
	end

	if LeanTween.isTweening(slot0_1.chatTf.gameObject) then
		LeanTween.cancel(slot0_1.chatTf.gameObject)
	end

	slot3 = getProxy(SettingsProxy):ShouldShipMainSceneWord() and 1 or 0

	LeanTween.scale(rtf(slot0_1.chatTf.gameObject), Vector3.New(slot3, slot3, 1), slot1_1):setEase(LeanTweenType.easeOutBack):setOnComplete(System.Action(function ()
		LeanTween.scale(rtf(slot0_1.chatTf.gameObject), Vector3.New(0, 0, 1), slot1_1):setEase(LeanTweenType.easeInBack):setDelay(slot1_1 + slot2_1)
	end))
end

slot0_0.StopAnimation = function(slot0)
	if LeanTween.isTweening(slot0.chatTf.gameObject) then
		LeanTween.cancel(slot0.chatTf.gameObject)
	end

	slot0.chatTf.localScale = Vector3.zero
end

slot0_0.AdjustChatPosition = function(slot0, slot1, slot2)
	local slot3, slot4
	slot3 = slot0.chatTxt

	if CHAT_POP_STR_LEN < #slot2 then
		slot3.alignment = TextAnchor.MiddleLeft
	else
		slot3.alignment = TextAnchor.MiddleCenter
	end

	slot4 = slot3.preferredHeight + 26

	if slot0.initChatBgH < slot4 then
		slot0.chatTextBg.sizeDelta = Vector2.New(slot0.chatTextBg.sizeDelta.x, slot4)
	else
		slot0.chatTextBg.sizeDelta = Vector2.New(slot0.chatTextBg.sizeDelta.x, slot0.initChatBgH)
	end

	if PLATFORM_CODE == PLATFORM_US then
		setTextEN(slot0.chatTxt, slot2)
	else
		setText(slot0.chatTxt, SwitchSpecialChar(slot2))
	end

	slot0:RegisterBtn(slot1)
end

slot0_0.RegisterBtn = function(slot0, slot1_1)
	removeOnButton(slot0.chatTf)
	onButton(slot0, slot0.chatTf, function ()
		if slot1_1 == "mission_complete" or slot1_1 == "mission" then
			pg.m02:sendNotification(GAME.GO_SCENE, SCENE.TASK)
		elseif slot1_1 == "collection" then
			pg.m02:sendNotification(GAME.GO_SCENE, SCENE.EVENT)
		elseif slot1_1 == "event_complete" then
			pg.m02:sendNotification(GAME.GO_SCENE, SCENE.EVENT)
		end
	end)
end

slot0_0.Dispose = function(slot0)
	slot0_0.super.Dispose(slot0)
	LeanTween.cancel(slot0.chatTf.gameObject)
end

return slot0_0
