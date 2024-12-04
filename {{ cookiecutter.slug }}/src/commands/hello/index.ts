import { Args, Command, Flags } from "@oclif/core";
import { greetings } from "@/lib/index.js";

export default class Hello extends Command {
  static description = "Say hello";
  static examples = [`<%= config.bin %> <%= command.id %> friend --from oclif`];
  static args = {
    to: Args.string({
      description: "Person to say hello to",
      required: true,
    }),
  };
  static flags = {
    from: Flags.string({
      char: "f",
      description: "Who is saying hello",
      default: "localhost",
      required: true,
    }),
  };

  async run(): Promise<void> {
    const { args, flags } = await this.parse(Hello);
    const message = greetings(args.to, flags.from);
    this.log(`(./src/commands/hello/world.ts) ${message}`);
  }
}
