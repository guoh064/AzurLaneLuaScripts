slot0 = class("MainOverDueAttireSequence")

slot0.Execute = function(slot0, slot1)
	local slot3
	slot3 = getProxy(AttireProxy):getExpiredChaces()

	if #slot3 > 0 then
		slot0:Display(AttireExpireDisplayPage, slot3, slot1)
	else
		slot1()
	end
end

slot0.Display = function(slot0_1, slot1, slot2, slot3_1)
	slot0_1.page = slot1.New(pg.UIMgr.GetInstance().UIMain)

	slot0_1.page.Hide = function()
		slot0_1:Clear()
		slot3_1()
	end

	slot0_1.page:ExecuteAction("Show", slot2)
end

slot0.Clear = function(slot0)
	if slot0.page then
		slot0.page:Destroy()

		slot0.page = nil
	end
end

slot0.Dispose = function(slot0)
	slot0:Clear()
end

return slot0
