return {
	id = "ISLAND_GUIDE_24",
	events = {
		{
			alpha = 0,
			doFunc = function ()
				local slot0
				slot0 = pg.MsgboxMgr.GetInstance()

				slot0:ShowMsgBox({
					type = MSGBOX_TYPE_HELP,
					helps = pg.gametip.island_help_commission.tip
				})
			end
		}
	}
}
