vim.filetype.add({
  extension = {
    tf = "terraform",
    tfvars = "terraform-vars",
    hcl = "hcl",
  },
  filename = {
    ["terragrunt.hcl"] = "hcl",
  },
})
