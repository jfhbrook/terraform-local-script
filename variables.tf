variable "entrypoint" {
  description = "The script's entry point"
  type        = string
}

variable "path" {
  description = "The path to the output file"
  type        = string
}

variable "includes" {
  description = "Snippets to include"
  type        = map(string)
  default     = {}
}

variable "parameters" {
  description = "Values to inject into includes and entry point"
  type        = map(string)
  default     = {}
}

variable "directory_permission" {
  description = "The Unix permissions for the directory containing the script"
  type        = string
  default     = "0755"
}

variable "file_permission" {
  description = "The Unix permissions for the script itself"
  type        = string
  default     = "0755"
}

variable "interpreter" {
  description = "The interpreter, as seen in a shebang"
  type        = string
  default     = "/usr/bin/env bash"
}
