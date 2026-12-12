# The user's previous LinkedIn post on orchestration (pasted 2026-12-09, about 00:35 Vilnius)

> The user's request, verbatim: "this was my previous linkedin - update it with all the new rules and add video with the presentation and voiceover - remember now that we can't update artifacts (right?) all tasks must be done and shown localy on dev"
> Keep the user's voice, structure and formatting habits (bold Unicode headings, "▎" before each prompt, short numbered benefits).

---

𝗖𝗹𝗮𝘂𝗱𝗲 𝗖𝗼𝗱𝗲 𝘂𝘀𝗲𝗿𝘀, 𝘁𝗿𝘆 𝘂𝘀𝗶𝗻𝗴 𝘁𝗵𝗲𝘀𝗲 𝗼𝗿𝗰𝗵𝗲𝘀𝘁𝗿𝗮𝘁𝗶𝗼𝗻 𝗽𝗿𝗼𝗺𝗽𝘁𝘀 𝗶𝗻𝘀𝘁𝗲𝗮𝗱 𝗼𝗳 𝗮𝘁𝘁𝗲𝗻𝗱𝗶𝗻𝗴 𝗲𝗮𝗰𝗵 𝗮𝗴𝗲𝗻𝘁 𝘀𝗲𝘀𝘀𝗶𝗼𝗻 𝘀𝗲𝗽𝗮𝗿𝗮𝘁𝗲𝗹𝘆.

Try this prompt:
▎ “Do not do anything yourself, conserve context, delegate all tasks to other agents, new session agents, do not use subagents, delegate every task I give you, be available, wait for the next task”

I call them "Orchestrator Agent" or "Mother Agent" or "Delegator" or "Executive Agent", "A2A" (agent-to-agent), the point is that they are:
1. Always available - you don't have to wait until an agent finishes its work
2. Longer context - you don't have to worry about context as much because orchestrators use a lot fewer tokens, they don't use up their context on tasks, they just pass along messages.
3. One place to manage - you don't need to remember sessions, rename them, find them, etc., orchestrator will handle that.

𝗧𝗿𝘆 𝗮𝗱𝗱𝗶𝗻𝗴 𝘁𝗵𝗲𝘀𝗲 𝗽𝗿𝗼𝗺𝗽𝘁𝘀 𝗮𝘀 𝘄𝗲𝗹𝗹. 𝗧𝗵𝗶𝘀 𝗶𝘀 𝗵𝗼𝘄 𝗜 𝗼𝗿𝗰𝗵𝗲𝘀𝘁𝗿𝗮𝘁𝗲:

𝗙𝗿𝗲𝘀𝗵 𝗢𝗻𝗯𝗼𝗮𝗿𝗱 𝗰𝗼𝗽𝘆:
▎ “Fork <...> this agent for every new task, so it has the right starting context”

𝗢𝗻𝗯𝗼𝗮𝗿𝗱 𝗳𝗶𝘅:
▎ “Add this new rule to the starting context of all freshly created agents <...>”

𝗢𝗻𝗲 𝗽𝗿𝗼𝗺𝗽𝘁, 𝗼𝗻𝗲 𝗮𝗴𝗲𝗻𝘁:
▎ “Delegate every small task, new agent for every single task”

𝗔𝟮𝗔 𝗰𝗼𝗺𝗺𝘂𝗻𝗶𝗰𝗮𝘁𝗶𝗼𝗻:
▎ “Delegate this task to <...> this agent”

𝗡𝗮𝗺𝗲 𝗺𝗮𝗻𝗮𝗴𝗲𝗺𝗲𝗻𝘁:
▎ “After you create an agent, rename it to "worker - <task>". The task should be under 3 words, describing the specific location where it's making changes or specific purpose, not something general like "improve quality" that is impossible to track without context.”

𝗦𝘁𝗮𝘁𝘂𝘀 𝗻𝗮𝗺𝗲𝘀:
▎ “Also rename agents to "DONE|ARCHIVE|BLOCKED - <task>" after they are finished. DONE - means that I might need to look at the result, ARCHIVE - means that it's done and I don't need to check, BLOCKED - means that there is a key decision waiting that has a lot of impact or the task is not possible in some way”

𝗔 𝗺𝗼𝘁𝗵𝗲𝗿 𝗮𝗴𝗲𝗻𝘁 𝗰𝗮𝗻 𝗰𝗿𝗲𝗮𝘁𝗲 𝗮𝗻𝗱 𝗱𝗲𝘀𝘁𝗿𝗼𝘆:
▎ “Archive agents after they have finished the task”

Context management:
▎ “Rename agents that are over 300K tokens with "<name>- 300K" and handoff their session to a fresh agent with the required context not just summarized but with detail.”

𝗔𝗗𝗛𝗗-𝘀𝘁𝘆𝗹𝗲:
▎ “I will not read your child agents' responses, if they respond with something I must see you must tell me, and be loud, if I don't respond, assume I didn't read, create widgets with large colorful text for things that need my attention”
