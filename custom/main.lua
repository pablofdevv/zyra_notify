RegisterCommand(
	"test-key",
	function()
		local id = exports["zyra_notify"]:CreateHelp("E", "Press to do something")
		Wait(5000)
		exports["zyra_notify"]:RemoveHelp(id)
	end,
	false
)

RegisterCommand(
	"notify-success",
	function()
		exports["zyra_notify"]:ShowNotification("You have completed all requirements correctly", "success")
	end,
	false
)

RegisterCommand(
	"notify-warning",
	function()
		exports["zyra_notify"]:ShowNotification("Your armor is about to be destroyed", "warning")
	end,
	false
)

RegisterCommand(
	"notify-error",
	function()
		exports["zyra_notify"]:ShowNotification("An error occurred while performing the action", "error")
	end,
	false
)

RegisterCommand(
	"notify-business",
	function()
		exports["zyra_notify"]:ShowNotification("Benny's just opened", "business")
	end,
	false
)

RegisterCommand(
	"notify",
	function()
		exports["zyra_notify"]:ShowNotification("This is a default notification")
	end,
	false
)