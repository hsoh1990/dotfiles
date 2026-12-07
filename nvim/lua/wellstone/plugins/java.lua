-- Java 언어 서버(jdtls). 프로젝트(Gradle/Maven 루트)마다 서버를 따로 띄운다.
-- 서버 자체는 JDK 25로 돌리고, 프로젝트는 아래 목록의 JDK 중 맞는 버전으로 분석한다.
local server_java_home = "/opt/homebrew/opt/openjdk@25/libexec/openjdk.jdk/Contents/Home"

local project_jdks = {
  { name = "JavaSE-17", path = "/Library/Java/JavaVirtualMachines/zulu-17.jdk/Contents/Home", default = true },
  { name = "JavaSE-11", path = "/Library/Java/JavaVirtualMachines/zulu-11.jdk/Contents/Home" },
  { name = "JavaSE-1.8", path = "/Library/Java/JavaVirtualMachines/zulu-8.jdk/Contents/Home" },
}

local function start(buf)
  local jdtls_dir = vim.fn.stdpath("data") .. "/mason/packages/jdtls"
  if vim.fn.isdirectory(jdtls_dir) == 0 or vim.fn.isdirectory(server_java_home) == 0 then
    return
  end

  local root = vim.fs.root(buf, { "gradlew", "mvnw", ".git" })
    or vim.fs.root(buf, { "build.gradle", "build.gradle.kts", "pom.xml" })
  if not root then
    return
  end

  local runtimes = vim.tbl_filter(function(jdk)
    return vim.fn.isdirectory(jdk.path) == 1
  end, project_jdks)

  local settings = {
    java = {
      configuration = { runtimes = runtimes },
      -- 프로젝트 폴더에 .project, .classpath 같은 파일을 만들지 않는다
      import = { generatesMetadataFilesAtProjectRoot = false },
    },
  }

  require("jdtls").start_or_attach({
    cmd = {
      jdtls_dir .. "/bin/jdtls",
      "--jvm-arg=-javaagent:" .. jdtls_dir .. "/lombok.jar",
      -- 프로젝트 폴더에 .project, .classpath, bin/ 을 만들지 않는다 (서버가 뜨기 전에 알아야 해서 JVM 인자로 준다)
      "--jvm-arg=-Djava.import.generatesMetadataFilesAtProjectRoot=false",
      "-data",
      vim.fn.stdpath("data") .. "/jdtls-workspace/" .. vim.fs.basename(root),
    },
    cmd_env = { JAVA_HOME = server_java_home },
    root_dir = root,
    capabilities = require("blink.cmp").get_lsp_capabilities(),
    settings = settings,
    -- 프로젝트를 가져오기 전에 적용되도록 시작할 때도 같은 설정을 넘긴다
    init_options = { settings = settings },
    on_attach = function(_, bufnr)
      vim.keymap.set("n", "<leader>co", function()
        require("jdtls").organize_imports()
      end, { buffer = bufnr, desc = "import 정리 (Java)" })
    end,
  })
end

vim.api.nvim_create_autocmd("FileType", {
  pattern = "java",
  callback = function(args)
    start(args.buf)
  end,
})
