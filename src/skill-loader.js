import fs from "node:fs/promises";
import path from "node:path";

async function readIfExists(filePath) {
  try {
    return await fs.readFile(filePath, "utf8");
  } catch (error) {
    if (error && error.code === "ENOENT") {
      return "";
    }

    throw error;
  }
}

export async function loadSkillContext(skillRoot) {
  const skillPath = path.join(skillRoot, "SKILL.md");
  const outputTemplatePath = path.join(skillRoot, "references", "output-template.md");
  const playbookPath = path.join(skillRoot, "references", "research-playbook.md");
  const subredditIndexPath = path.join(skillRoot, "assets", "subreddits", "index.json");

  const [skill, outputTemplate, playbook, subredditIndex] = await Promise.all([
    fs.readFile(skillPath, "utf8"),
    readIfExists(outputTemplatePath),
    readIfExists(playbookPath),
    readIfExists(subredditIndexPath)
  ]);

  return {
    skill,
    outputTemplate,
    playbook,
    subredditIndex
  };
}
