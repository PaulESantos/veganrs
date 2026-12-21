.onAttach <- function(lib, pkg)  {
    if (interactive())
        packageStartupMessage(
            "This is ", pkg, " ",
            utils::packageDescription(pkg, fields = "Version"),
            " (Rust backend: vegan_rs)",
            appendLF = TRUE)
}
