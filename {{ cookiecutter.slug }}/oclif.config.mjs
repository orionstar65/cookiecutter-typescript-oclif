
export default {
  bin: "{{ cookiecutter.slug }}",
  dirname: "{{ cookiecutter.slug }}",
  commands: "./dist/commands",
  plugins: [
    "@oclif/plugin-help",
    "@oclif/plugin-plugins"
  ]
}