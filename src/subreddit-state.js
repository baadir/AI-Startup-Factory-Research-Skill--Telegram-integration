import { execFile } from "node:child_process";
import path from "node:path";
import { promisify } from "node:util";

const execFileAsync = promisify(execFile);

export async function updateSubredditState({ skillRoot, subreddit, state, notes }) {
  const scriptPath = path.join(skillRoot, "scripts", "update-subreddit-state.ps1");
  const args = [
    "-ExecutionPolicy",
    "Bypass",
    "-File",
    scriptPath,
    "-SkillRoot",
    skillRoot,
    "-Subreddit",
    subreddit,
    "-State",
    state
  ];

  if (notes && notes.trim()) {
    args.push("-Notes", notes.trim());
  }

  const { stdout, stderr } = await execFileAsync("powershell", args, {
    windowsHide: true
  });

  return (stdout || stderr || "").trim();
}
