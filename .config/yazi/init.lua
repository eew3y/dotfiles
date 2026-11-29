require("full-border"):setup()

require("git"):setup({
	-- Order of status signs showing in the linemode
	order = 1500,
})

require("simple-mtpfs"):setup({
	mount_point = os.getenv("HOME") .. "/Android",
})
