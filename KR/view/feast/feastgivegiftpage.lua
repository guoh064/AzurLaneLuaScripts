local slot0_0, slot1_0
slot0_0 = class("FeastGiveGiftPage", import("view.base.BaseSubView"))

slot0_0.getUIName = function(slot0)
	return "FeastGiveGiftPage"
end

slot0_0.OnLoaded = function(slot0)
	slot0.mask = slot0._tf:Find("mask")
	slot0.back = slot0._tf:Find("back")
	slot0.charContainer = slot0._tf:Find("char")
	slot0.charRect = slot0._tf:Find("char/rect")
	slot0.nameTxt = slot0._tf:Find("dialogue/name/Text"):GetComponent(typeof(Text))
	slot0.dialogueTxt = slot0._tf:Find("dialogue/Text"):GetComponent(typeof(Text))
	slot0.typer = slot0._tf:Find("dialogue/Text"):GetComponent(typeof(Typewriter))
	slot0.giftTr = slot0._tf:Find("dialogue/item/icon")
	slot0.effectTr = slot0._tf:Find("char/effect")
	slot0.giftTrPos = slot0.giftTr.localPosition
	slot0.tipTr = slot0._tf:Find("dialogue/tip"):GetComponent(typeof(Text))
end

slot0_0.BindEvents = function(slot0_1)
	slot0_1.eventId = slot0_1:bind(FeastScene.ON_GOT_GIFT, function (slot0, slot1)
		slot0_1:OnGotGift(slot1)
	end)
end

slot0_0.ClearBindEvents = function(slot0)
	if slot0.eventId then
		slot0:disconnect(slot0.eventId)

		slot0.eventId = nil
	end
end

slot0_0.OnGotGift = function(slot0_1, slot1_1)
	if slot0_1.feastShip then
		slot0_1:BlockEvents()
		setActive(slot0_1.effectTr, true)
		seriesAsync({
			function (slot0)
				slot0_1:UpdateGiftState(slot0_1.feastShip, slot0)
			end,
			function (slot0_2)
				onButton(slot0_1, slot0_1.mask, function ()
					slot0_1:UnBlockEvents()
					slot0_2()
				end, SFX_PANEL)
			end,
			function (slot0)
				slot0_1:emit(BaseUI.ON_ACHIEVE, slot1_1, slot0)
			end,
			function (slot0)
				pg.NewStoryMgr.GetInstance():Play(slot0_1.feastShip:GetGiftStory(), slot0)
			end
		}, function ()
			setActive(slot0_1.effectTr, false)
			slot0_1:emit(FeastScene.ON_BACK_FEAST)
		end)
	end
end

slot0_0.Show = function(slot0_1, slot1_1)
	slot0_0.super.Show(slot0_1)
	slot0_1:UnBlockEvents()
	setActive(slot0_1.effectTr, false)

	slot0_1.feastShip = slot1_1

	slot0_1:SetTipContent()
	seriesAsync({
		function (slot0)
			slot0_1:LoadChar(slot1_1, slot0)
		end,
		function (slot0)
			slot0_1.giftTr.localPosition = slot0_1.giftTrPos

			slot0_1:LoadItem(slot1_1, slot0)
		end
	}, function ()
		slot0_1:BindEvents()
		slot0_1:UpdateShipName(slot1_1)
		slot0_1:UpdateGiftState(slot1_1)
		slot0_1:RegisterEvent()
	end)
end

slot0_0.SetTipContent = function(slot0)
	slot0.tipTr.text = i18n("feast_drag_gift_tip")
end

slot0_0.CanInterAction = function(slot0)
	return not isActive(slot0.mask)
end

slot0_0.BlockEvents = function(slot0)
	setActive(slot0.mask, true)
end

slot0_0.UnBlockEvents = function(slot0)
	setActive(slot0.mask, false)
	removeOnButton(slot0.mask)
end

slot0_0.RegisterEvent = function(slot0_1)
	onButton(slot0_1, slot0_1.back, function ()
		slot0_1:Hide()
	end, SFX_PANEL)
end

slot1_0 = function(slot0, slot1)
	return LuaHelper.ScreenToLocal(slot0:GetComponent("RectTransform"), slot1, pg.UIMgr.GetInstance().overlayCameraComp)
end

slot0_0.LoadChar = function(slot0_1, slot1, slot2_1)
	local slot4, slot3_1
	slot3_1 = slot1:GetPrefab()
	slot4 = PoolMgr.GetInstance()

	slot4:GetPrefab("feastChar/" .. slot3_1, slot3_1, true, function (slot0)
		if slot0_1.exited then
			PoolMgr.GetInstance():ReturnPrefab("feastChar/" .. slot3_1, slot3_1, slot0)

			return
		end

		slot0.transform:SetParent(slot0_1.charContainer)

		slot0.transform.localScale = Vector3(1, 1, 0)
		slot0.transform.localPosition = Vector3(0, 0, 0)
		slot0_1.loadedChar = {
			spineAnimUI = slot0:GetComponent(typeof(SpineAnimUI)),
			name = slot3_1
		}

		if slot2_1 then
			slot2_1()
		end
	end)
end

slot0_0.LoadItem = function(slot0_1, slot1, slot2_1)
	LoadSpriteAsync("FeastCharGift/" .. slot1:GetPrefab(), function (slot0)
		local slot1
		slot1 = slot0_1.giftTr:GetComponent(typeof(Image))
		slot1.sprite = slot0

		slot1:SetNativeSize()
		slot2_1()
	end)
end

slot0_0.UpdateShipName = function(slot0, slot1)
	slot0.nameTxt.text = slot1:GetShipName()
end

slot0_0.UpdateGiftState = function(slot0_1, slot1_1, slot2_1)
	slot0_1:ClearGiftEvent()
	parallelAsync({
		function (slot0)
			slot0_1:UpdateContent(slot1_1:GetDialogueForGift(), 4, slot0)
		end,
		function (slot0_2)
			local slot1_2
			slot1_2 = slot0_1.loadedChar.spineAnimUI

			if not slot1_1:GotGift() then
				setActive(slot0_1.giftTr, true)
				slot0_1:AddGiftEvent()
				slot1_2:SetAction("activity_wait", 0)
			else
				setActive(slot0_1.giftTr, false)
				slot1_2:SetActionCallBack(function (slot0)
					if slot0 == "finish" then
						slot1_2:SetActionCallBack(nil)
						slot1_2:SetAction("activity_wait", 0)
						slot0_2()
					end
				end)
				slot1_2:SetAction("activity_getgift", 0)
			end
		end
	}, function ()
		if slot2_1 then
			slot2_1()
		end
	end)
end

slot0_0.UpdateContent = function(slot0, slot1, slot2, slot3_1)
	slot0.typer:setSpeed(99999)

	slot0.dialogueTxt.text = slot1

	slot0.typer:setSpeed(slot2 / System.String.New(slot1).Length)

	slot0.typer.endFunc = function()
		if slot3_1 then
			slot3_1()
		end
	end

	slot0.typer:Play()
end

slot0_0.AddGiftEvent = function(slot0_1)
	local slot2, slot1_1, slot3_1
	slot1_1 = slot0_1.giftTr
	slot2 = GetOrAddComponent(slot1_1, typeof(EventTriggerListener))
	slot3_1 = nil

	slot2:AddBeginDragFunc(function ()
		slot1_1:SetAsLastSibling()

		slot3_1 = slot1_1.localPosition
	end)
	slot2:AddDragFunc(function (slot0, slot1)
		slot1_1.localPosition = slot1_0(slot1_1.parent, slot1.position)
	end)
	slot2:AddDragEndFunc(function (slot0, slot1)
		if getBounds(slot0_1.charRect):Intersects(getBounds(slot1_1)) then
			slot0_1:Send()
		else
			slot1_1.localPosition = slot0_1.giftTrPos
		end
	end)
end

slot0_0.ClearGiftEvent = function(slot0)
	slot2 = GetOrAddComponent(slot0.giftTr, typeof(EventTriggerListener))

	slot2:AddBeginDragFunc(nil)
	slot2:AddDragFunc(nil)
	slot2:AddDragEndFunc(nil)
	slot2:RemoveBeginDragFunc()
	slot2:RemoveDragFunc()
	slot2:RemoveDragEndFunc()
end

slot0_0.Send = function(slot0)
	slot0:emit(FeastMediator.GIVE_GIFT, slot0.feastShip.tid)
end

slot0_0.Hide = function(slot0)
	slot0_0.super.Hide(slot0)
	slot0:ClearBindEvents()

	if slot0.loadedChar then
		slot0.loadedChar.spineAnimUI:SetActionCallBack(nil)
		PoolMgr.GetInstance():ReturnPrefab("feastChar/" .. slot0.loadedChar.name, slot0.loadedChar.name, slot0.loadedChar.spineAnimUI.gameObject)

		slot0.loadedChar = nil
	end

	slot0:ClearGiftEvent()
end

slot0_0.OnDestroy = function(slot0)
end

return slot0_0
