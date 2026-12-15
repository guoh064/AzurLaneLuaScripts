return {
	{
		IsVirtualIcon = true,
		Image = "doa_virtual_buff",
		CheckExist = function ()
			local slot0
			slot0 = getProxy(ActivityProxy):getActivityById(ActivityConst.DOA_PT_ID)

			if not slot0 then
				return false
			end

			slot1 = ActivityPtData.New(slot0)

			if not slot0.isEnd(slot0) and slot1.isInBuffTime(slot1) then
				return true
			end

			return false
		end
	},
	CurrentIconList = {
		1
	}
}
