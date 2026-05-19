return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        -- Change this to 'basedpyright' if that is what you are using
        pyright = {
          settings = {
            python = {
              analysis = {
                -- This turns the strict type checking into hints/warnings
                ---- This is the equivalent of "extraPaths" in the JSON
                extraPaths = { ".", "./src" },
                autoSearchPaths = true,
                useLibraryCodeForTypes = true,
                diagnosticMode = "workspace",
                typeCheckingMode = "basic",
                diagnosticSeverityOverrides = {
                  -- This specifically targets the "not assignable" error in your screenshot
                  reportGeneralTypeIssues = "warning",
                  reportOptionalMemberAccess = "warning",
                  reportOptionalSubscript = "warning",
                  reportPrivateImportUsage = "warning",
                  -- This handles errors when passing the wrong type to a function
                  reportArgumentType = "warning",
                  -- This handles the mismatch when a function returns something unexpected
                  reportReturnType = "warning",
                  -- This handles assigning a value to a variable with a different type hint
                  reportAssignmentType = "warning",
                  -- reportGeneralTypeIssues = "none",
                  reportAttributeAccessIssue = "warning",
                },
              },
            },
          },
        },
      },
    },
  },
}
