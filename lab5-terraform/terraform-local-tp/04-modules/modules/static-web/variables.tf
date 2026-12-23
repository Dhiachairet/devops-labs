variable "filename" { type = string }
variable "title"    { type = string }

# Correction : le document écrit { type = string default = "" } sur une ligne.
# Un bloc sur une seule ligne ne peut contenir qu'UN argument -> erreur
# "Invalid single-argument block definition". On passe donc sur plusieurs lignes.
variable "content" {
  type    = string
  default = ""
}
