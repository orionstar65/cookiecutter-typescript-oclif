import { Command } from "@oclif/core";
import { greetings } from "@/lib/index.js";

export default class World extends Command {
  static override args = {};
  static override flags = {};
  static override description = "Say hello world";
  static override examples = [`<%= config.bin %> <%= command.id %>`];

  async run(): Promise<void> {
    const message = greetings("World", "localhost");
    this.log(`(./src/commands/hello/world.ts) ${message}`);
  }
}
