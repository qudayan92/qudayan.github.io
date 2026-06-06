const { Plugin } = require("obsidian");

module.exports = class TemplaterPlugin extends Plugin {
  async onload() {
    console.log("Hugo Templater: loaded");
    
    this.registerEvent(
      this.app.vault.on("create", async (file) => {
        if (!file || file.extension !== "md") return;
        // Only auto-template files in posts folder
        if (!file.path.includes("posts")) return;
        
        // Wait for Obsidian to finish opening the file
        setTimeout(async () => {
          try {
            const content = await this.app.vault.read(file);
            if (content.trim() !== "") return; // not empty, skip
            
            const title = file.basename;
            const date = new Date().toISOString().slice(0, 10);
            const frontmatter = [
              "---",
              `title: "${title}"`,
              `date: ${date}`,
              "draft: false",
              "tags: []",
              "categories: []",
              'description: ""',
              "---",
              ""
            ].join("\n");
            
            await this.app.vault.modify(file, frontmatter);
            console.log("Hugo Templater: auto-inserted frontmatter for", title);
          } catch (e) {
            console.error("Hugo Templater error:", e);
          }
        }, 200);
      })
    );
    
    // Also provide a command to manually insert template into current file
    this.addCommand({
      id: "insert-hugo-frontmatter",
      name: "Insert Hugo frontmatter",
      editorCallback: (editor, view) => {
        const file = view.file;
        if (!file) return;
        const title = file.basename;
        const date = new Date().toISOString().slice(0, 10);
        const frontmatter = [
          "---",
          `title: "${title}"`,
          `date: ${date}`,
          "draft: false",
          "tags: []",
          "categories: []",
          'description: ""',
          "---",
          ""
        ].join("\n");
        editor.replaceRange(frontmatter, { line: 0, ch: 0 }, { line: 0, ch: 0 });
      }
    });
  }

  onunload() {
    console.log("Hugo Templater: unloaded");
  }
};