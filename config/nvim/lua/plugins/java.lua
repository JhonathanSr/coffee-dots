-- Java: this JDT LS build requires Java 25 to run. We launch jdtls with a
-- dedicated JDK 25 wrapper (see bin/jdtls-jdk25) so the server starts, while
-- each project keeps its own JDK (17/21) for Gradle import and runtimes.
local function mise_java(v)
  return vim.fn.expand("~/.local/share/mise/installs/java/" .. v)
end

local wrapper = vim.fn.expand("~/.config/nvim/bin/jdtls-jdk25")

return {
  {
    "mfussenegger/nvim-jdtls",
    opts = function(_, opts)
      if vim.fn.executable(wrapper) == 1 and type(opts.cmd) == "table" then
        -- Keep the rest of cmd (args added by LazyVim, including the Lombok
        -- -javaagent jvm-arg); only swap the launcher for the JDK 25 wrapper.
        opts.cmd[1] = wrapper
        -- Explicit JVM selection: JAVA_HOME alone was not honored reliably.
        if not vim.tbl_contains(opts.cmd, "--java-executable") then
          vim.list_extend(opts.cmd, { "--java-executable", mise_java("25") .. "/bin/java" })
        end
      end

      opts.settings = opts.settings or {}
      opts.settings.java = opts.settings.java or {}

      -- Run the Gradle build with JDK 21 (Gradle 8.x does not support 25).
      opts.settings.java.import = opts.settings.java.import or {}
      opts.settings.java.import.gradle = opts.settings.java.import.gradle or {}
      opts.settings.java.import.gradle.javaHome = mise_java("21")

      -- Register project JDKs so JDT resolves the toolchain per project.
      opts.settings.java.configuration = opts.settings.java.configuration or {}
      opts.settings.java.configuration.runtimes = {
        { name = "JavaSE-17", path = mise_java("17") },
        { name = "JavaSE-21", path = mise_java("21") },
        { name = "JavaSE-25", path = mise_java("25") },
      }
    end,
  },
}
