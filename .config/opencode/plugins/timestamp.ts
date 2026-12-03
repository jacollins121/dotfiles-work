import { Plugin } from "@opencode/plugin"

function stamp() {
  return new Date().toLocaleString("en-US", {
    month: "short",
    day: "numeric",
    year: "numeric",
    hour: "numeric",
    minute: "2-digit",
    hour12: true,
    timeZoneName: "short",
  })
}

export default Plugin.define({
  id: "timestamp",
  async setup(ctx) {
    await ctx.session.hook("prompt", (event) => {
      try {
        event.prompt.text = `[${stamp()}] ${event.prompt.text}`
      } catch (error) {
        console.error("timestamp plugin: failed to stamp prompt", error)
      }
    })
  },
})
