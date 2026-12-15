slot0 = class("FeastGiveTicketPage", import(".FeastGiveGiftPage"))

slot0.BindEvents = function(slot0_1)
	slot0_1.eventId = slot0_1:bind(FeastScene.ON_GOT_TICKET, function (slot0, slot1)
		slot0_1:OnGotGift(slot1)
	end)
end

slot0.OnGotGift = function(slot0_1, slot1_1)
	if slot0_1.feastShip then
		slot0_1:BlockEvents()
		seriesAsync({
			function (slot0)
				slot0_1:UpdateGiftState(slot0_1.feastShip, slot0)
			end,
			function (slot0)
				slot0_1:emit(BaseUI.ON_ACHIEVE, slot1_1, slot0)
			end,
			function (slot0)
				pg.NewStoryMgr.GetInstance():Play(slot0_1.feastShip:GetInvitationStory(), slot0)
			end
		}, function ()
			slot0_1:emit(FeastMediator.ON_SHIP_ENTER_FEAST, slot0_1.feastShip.id)
			slot0_1:emit(FeastScene.ON_BACK_FEAST)
		end)
	end
end

slot0.ClearBindEvents = function(slot0)
	if slot0.eventId then
		slot0:disconnect(slot0.eventId)

		slot0.eventId = nil
	end
end

slot0.LoadItem = function(slot0_1, slot1, slot2_1)
	GetSpriteFromAtlasAsync("ui/FeastInvitation_atlas", "res_icon", function (slot0)
		local slot1
		slot1 = slot0_1.giftTr:GetComponent(typeof(Image))
		slot1.sprite = slot0

		slot1:SetNativeSize()
		slot2_1()
	end)
end

slot0.UpdateGiftState = function(slot0_1, slot1_1, slot2_1)
	slot0_1:ClearGiftEvent()
	parallelAsync({
		function (slot0)
			slot0_1:UpdateContent(slot1_1:GetDialogueForTicket(), 3, slot0)
		end,
		function (slot0_2)
			local slot1_2
			slot1_2 = slot0_1.loadedChar.spineAnimUI

			if not slot1_1:GotTicket() then
				setActive(slot0_1.giftTr, true)
				slot0_1:AddGiftEvent()
				slot1_2:SetAction("activity_wait", 0)
			else
				setActive(slot0_1.giftTr, false)
				slot1_2:SetActionCallBack(function (slot0)
					if slot0 == "finish" then
						slot1_2:SetActionCallBack(nil)
						setActive(slot1_2.gameObject, false)
						slot0_2()
					end
				end)
				slot1_2:SetAction("activity_getletter", 0)
			end
		end
	}, function ()
		if slot2_1 then
			slot2_1()
		end
	end)
end

slot0.Send = function(slot0)
	slot0:emit(FeastMediator.GIVE_TICKET, slot0.feastShip.tid)
end

slot0.SetTipContent = function(slot0)
	slot0.tipTr.text = i18n("feast_drag_invitation_tip")
end

return slot0
