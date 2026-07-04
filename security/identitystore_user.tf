resource "aws_identitystore_user" "tfer--bryan_devops" {
  display_name = "Bryan Belanger"

  emails {
    primary = "true"
    type    = "work"
    value   = "devops_bryanbelanger@outlook.com"
  }

  identity_store_id = "d-9a67585a60"

  name {
    family_name = "Belanger"
    given_name  = "Bryan"
  }

  user_name = "bryan_devops"
}
