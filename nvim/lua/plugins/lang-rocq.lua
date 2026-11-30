return {
  "whonore/Coqtail",
  lazy = false,
  init = function()
    vim.g.coqtail_coq_path = vim.fn.expand("~/.opam/rocq/bin")
    vim.g.coqtail_auto_set_proof_diffs = "on"
  end,
}
