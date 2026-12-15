local slot0, slot1_0
slot0 = class("ShopPaintingView")

slot0.Ctor = function(slot0, slot1, slot2)
	slot0._painting = slot1
	slot0._paintingInitPos = slot0._painting.anchoredPosition
	slot0._paintingOffsetMin = Vector2(slot0._painting.offsetMin.x, slot0._painting.offsetMin.y)
	slot0._paintingOffsetMax = Vector2(slot0._painting.offsetMax.x, slot0._painting.offsetMax.y)
	slot0.touch = slot0._painting:Find("paint_touch")
	slot0.chat = slot2
	slot0.chatText = slot0.chat:Find("Text")
	slot0.name = nil
	slot0.chatting = false
	slot0.chatTrOffset = Vector3(118, -276, 0)

	pg.DelegateInfo.New(slot0)
end

slot0.InitChatPosition = function(slot0)
end

slot0.Init = function(slot0, slot1, slot2, slot3, slot4, slot5_1)
	if not slot0.isInitChatPosition then
		slot0.isInitChatPosition = true

		slot0:InitChatPosition()
	end

	slot0:UnLoad()

	slot0.name = slot1

	if slot2 and slot0.secretaryTf then
		slot0._painting.anchoredPosition = slot0.secretaryTf.anchoredPosition
		slot0._painting.offsetMin = slot0.secretaryTf.offsetMin
		slot0._painting.offsetMax = slot0.secretaryTf.offsetMax
	else
		slot0._painting.anchoredPosition = slot0._paintingInitPos
		slot0._painting.offsetMin = slot0._paintingOffsetMin
		slot0._painting.offsetMax = slot0._paintingOffsetMax
	end

	slot0:Load(slot3, slot4)

	if slot5_1 then
		onButton(slot0, slot0.touch, function ()
			slot5_1()
		end, SFX_PANEL)
	end
end

slot0.Load = function(slot0, slot1, slot2)
	local slot3
	slot3 = nil
	slot3 = (slot0.name ~= "mingshi_live2d" or ShopMingShiPainting.New(slot0._painting)) and ShopMeshPainting.New(slot0._painting)
	slot0.iShopPainting = slot3

	slot3:Load(slot0.name, slot1, slot2)
end

slot0.setSecretaryPos = function(slot0, slot1)
	if slot1 then
		slot0.secretaryTf = slot1
	end
end

slot0.Chat = function(slot0_1, slot1_1, slot2, slot3_1, slot4)
	local slot5, slot6_1
	slot5 = 1

	if type(slot1_1) == "table" then
		slot5 = math.random(1, #slot1_1)
		slot1_1 = slot1_1[slot5]
	end

	if type(slot2) == "table" then
		slot2 = slot2[slot5]
	end

	if type(slot3_1) == "table" then
		slot3_1 = slot3_1[slot5]
	end

	slot6_1 = function()
		if slot1_1 then
			slot0_1:ShowShipWord(slot1_1)
		end

		if slot3_1 and slot0_1.iShopPainting then
			slot0_1.iShopPainting:Action(slot3_1)
		end
	end

	if not slot0_1.chatting or slot4 then
		slot0_1:StopChat()

		if slot2 then
			slot0_1:PlayCV(slot2, function (slot0)
				if slot0 then
					slot0_1._cueInfo = slot0.cueInfo
				end

				slot6_1()
			end)
		else
			slot6_1()
		end
	end
end

slot0.ShowShipWord = function(slot0_1, slot1)
	local slot4, slot2_1, slot3_1
	slot0_1.chatting = true

	if LeanTween.isTweening(go(slot0_1.chat)) then
		LeanTween.cancel(go(slot0_1.chat))
	end

	slot2_1 = 0.3
	slot3_1 = 3

	if slot0_1._cueInfo then
		slot4 = long2int(slot0_1._cueInfo.length) / 1000

		if slot3_1 < slot4 then
			slot3_1 = slot4
		end
	end

	setActive(slot0_1.chat, true)
	setText(slot0_1.chatText, slot1)

	slot4 = LeanTween.scale(slot0_1.chat.gameObject, Vector3.New(1, 1, 1), slot2_1)
	slot4 = slot4:setFrom(Vector3.New(0, 0, 0))
	slot4 = slot4:setEase(LeanTweenType.easeOutBack)

	slot4:setOnComplete(System.Action(function ()
		local slot0
		if IsNil(slot0_1.chat) then
			return
		end

		slot0 = LeanTween.scale(slot0_1.chat.gameObject, Vector3.New(0, 0, 1), slot2_1)
		slot0 = slot0:setFrom(Vector3.New(1, 1, 1))
		slot0 = slot0:setEase(LeanTweenType.easeInBack)
		slot0 = slot0:setDelay(slot3_1)

		slot0:setOnComplete(System.Action(function ()
			if IsNil(slot0_1.chat) then
				return
			end

			slot0_1:StopChat()
		end))
	end))
end

slot0.StopChat = function(slot0)
	slot0.chatting = nil

	if LeanTween.isTweening(go(slot0.chat)) then
		LeanTween.cancel(go(slot0.chat))
	end

	setActive(slot0.chat, false)
	slot0:StopCV()
end

slot1_0 = function(slot0, slot1)
	slot2, slot3 = nil

	if string.find(slot1, "/") then
		slot4 = string.split(slot1, "/")
		slot2 = slot4[1]
		slot3 = slot4[2]
	elseif slot0.name == "mingshi_live2d" then
		slot2 = "cv-chargeShop"
		slot3 = slot1
	elseif string.find(slot1, "ryza_shop") then
		slot2 = "cv-1090002"
		slot3 = slot1
	elseif string.find(slot1, "atelier_yumia_shop") then
		slot2 = "cv-1130002"
		slot3 = slot1
	elseif string.find(slot1, "dal_shop") then
		slot2 = "cv-1150006"
		slot3 = slot1
	else
		slot2 = "cv-shop"
		slot3 = slot1
	end

	return slot2, slot3
end

slot0.PlayCV = function(slot0, slot1, slot2)
	local slot3, slot4
	slot3, slot4 = slot1_0(slot0, slot1)

	slot0:StopCV()
	pg.CriMgr.GetInstance():PlayCV_V3(slot3, slot4, slot2)

	slot0._currentVoice = slot3
end

slot0.StopCV = function(slot0)
	if slot0._currentVoice then
		pg.CriMgr.GetInstance():UnloadSoundEffect_V3(slot0._currentVoice)
	end

	slot0._currentVoice = nil
	slot0._cueInfo = nil
end

slot0.UnLoad = function(slot0)
	if slot0.iShopPainting and slot0.name then
		slot0.iShopPainting:UnLoad(slot0.name)

		slot0.name = nil
		slot0.iShopPainting = nil
	end
end

slot0.Show = function(slot0, slot1)
	if slot1 then
		setActive(slot0._painting, true)
	else
		setActive(slot0._painting, false)

		slot0.name = nil

		slot0:StopCV()
	end
end

slot0.Dispose = function(slot0)
	pg.DelegateInfo.Dispose(slot0)
	slot0:UnLoad()
	slot0:StopCV()
end

return slot0
