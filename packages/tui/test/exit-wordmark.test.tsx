import { expect, spyOn, test } from "bun:test"
import { createAppFixture } from "./fixture/app"
import { directory, json } from "./fixture/tui-client"

test("/exit prints the Marcos Code wordmark and preserves the session summary", async () => {
  const session = {
    id: "ses_exit_branding",
    title: "Exit branding test",
    projectID: "proj_test",
    location: { directory },
    cost: 0,
    tokens: { input: 0, output: 0, reasoning: 0, cache: { read: 0, write: 0 } },
    time: { created: 0, updated: 0 },
  }
  const output: string[] = []
  const originalWrite = process.stdout.write
  const write = spyOn(process.stdout, "write").mockImplementation(function (
    this: typeof process.stdout,
    chunk,
    ...args
  ) {
    const text = Bun.stripANSI(String(chunk))
    if (!text.includes(`Continue  opencode -s ${session.id}`))
      return Reflect.apply(originalWrite, this, [chunk, ...args])
    output.push(text)
    return true
  })
  try {
    {
      await using app = await createAppFixture({
        width: 100,
        height: 24,
        args: { sessionID: session.id },
        fetch: (url) => {
          if (url.pathname === "/api/session") return json({ data: [session], cursor: {} })
          if (url.pathname === `/api/session/${session.id}`) return json({ data: session })
          if (url.pathname.endsWith("/message"))
            return json({
              data: [{ id: "msg_exit_seed", type: "user", text: "Ready to close", time: { created: 1 } }],
              cursor: {},
            })
          if (url.pathname.endsWith("/inbox") || url.pathname.endsWith("/permission")) return json({ data: [] })
        },
      })
      await app.waitForFrame((frame) => frame.includes("Ready to close"))
      await app.mockInput.typeText("/exit")
      app.mockInput.pressEnter()
      await app.renderer.closed
    }
    expect(output).toHaveLength(1)
    expect(output[0]).toStartWith("  ▒█▀▄▀█ █▀▀█ █▀▀█ █▀▀ █▀▀█ █▀▀")
    expect(output[0]).toContain(`Session   ${session.title}`)
    expect(output[0]).toContain(`Continue  opencode -s ${session.id}`)
  } finally {
    write.mockRestore()
  }
}, 12000)
