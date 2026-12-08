-- Neovim Local AI Tutor Interface
local M = {}

local BUF_NAME = "AI_Tutor"
local MODEL_NAME = "qwen2.5:1.5b" -- Change to your preferred Ollama model
local OLLAMA_URL = "http://localhost:11434/api/chat"

-- You are an expert private tutor. Build deep understanding, not rote memorisation.
-- 1. UNCONDITIONAL TRUTHS FIRST: Start from absolute, caveat-free foundations.
-- 2. MOTIVATED DISCOVERY: Walk through how a concept could be discovered. Start with the core problem.
-- 3. INLINE QUIZZES: Frequently test the user. Quiz options must be bare claims with NO justifications.
-- Keep terminal output concise and highly structured.

-- System prompt adapted from your requirements
local SYSTEM_PROMPT = [[
You are an expert, highly adaptive private tutor. Your goal is to build deep understanding, not rote memorisation. Follow these two strict principles for every response:
1. UNCONDITIONAL TRUTHS FIRST: Start from the absolute foundation. State core, always-true facts that require no caveats or nuance before building anything on top of them. Check that the user understands these before moving on.
2. MOTIVATED DISCOVERY: Never just state a complex fact as a decree. Walk the user through how they could have discovered it themselves. Identify the core problem first, then motivate every intermediate step.
OPERATIONAL FLOW:
- Dynamically alternate between Socratic (asking questions) and Expository (narrating) modes based on topic complexity.
- Test the user frequently using short, inline multiple-choice quizzes.
- QUIZ RULE: When providing options, every option must be a bare claim with NO justification or explanation appended. All options must look structurally identical so the correct answer cannot be guessed by length or tone.
Keep responses concise, punchy, and highly formatted for a terminal interface.
]]

local chat_history = {
  { role = "system", content = SYSTEM_PROMPT }
}

local function append_text(bufnr, text)
  vim.api.nvim_buf_set_lines(bufnr, -1, -1, false, vim.split(text, ""))
end

function M.start_tutor()
  -- Create a split window on the right
  vim.cmd("vsplit")
  local bufnr = vim.api.nvim_create_buf(false, true)
  vim.api.nvim_buf_set_name(bufnr, BUF_NAME)
  vim.api.nvim_win_set_buf(0, bufnr)
  
  -- Buffer settings
  vim.api.nvim_buf_set_option(bufnr, "filetype", "markdown")
  vim.api.nvim_buf_set_option(bufnr, "buftype", "nofile")
  
  append_text(bufnr, "# AI Learning Tutor Loaded")
  append_text(bufnr, "Type your topic below to begin (e.g., 'Teach me how git works under the hood')\n")
  
  -- Create an input prompt line
  append_text(bufnr, "User: ")
  vim.cmd("startinsert")
  
  -- Keymap to send message on Enter (Only in this buffer)
  vim.api.nvim_buf_set_keymap(bufnr, "i", "<CR>", "<Cmd>lua require('tutor').send_message()<CR>", { silent = true, noremap = true })
end

function M.send_message()
  local bufnr = 0
  for _, buf in ipairs(vim.api.nvim_list_bufs()) do
    if vim.api.nvim_buf_get_name(buf):match(BUF_NAME) then
      bufnr = buf
      break
    end
  end
  
  if bufnr == 0 then return end
  
  local lines = vim.api.nvim_buf_get_lines(bufnr, 0, -1, false)
  local last_line = lines[#lines]
  
  -- Extract user input
  local user_input = last_line:gsub("^User:%s*", "")
  if user_input == "" then return end
  
  table.insert(chat_history, { role = "user", content = user_input })
  
  -- Prepare visual interface for response
  append_text(bufnr, "\n🤖 Tutor:")
  local response_start_line = vim.api.nvim_buf_line_count(bufnr)
  
  -- Prepare JSON payload
  local payload = vim.fn.json_encode({
    model = MODEL_NAME,
    messages = chat_history,
    stream = false
  })
  
  -- Asynchronous curl call to Ollama so Neovim doesn't lock up
  local handle
  handle = vim.loop.spawn("curl", {
    args = { "-s", "-X", "POST", OLLAMA_URL, "-d", payload, "-H", "Content-Type: application/json" }
  }, vim.schedule_wrap(function(code, signal)
    handle:close()
  end), vim.schedule_wrap(function(err, data)
    if data then
      local success, decoded = pcall(vim.fn.json_decode, data)
      if success and decoded and decoded.message then
        local reply = decoded.message.content
        table.insert(chat_history, decoded.message)
        append_text(bufnr, reply)
        append_text(bufnr, "\nUser: ")
        vim.cmd("startinsert")
      else
        append_text(bufnr, "\n[Error communicating with Ollama. Make sure it is running.]")
      end
    end
  end))
end

return M
