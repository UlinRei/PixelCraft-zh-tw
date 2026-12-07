use std::{env, path::PathBuf, process::Command};
fn main() {
    println!("cargo:rerun-if-changed=assets/pixelcraft.ico");
    println!("cargo:rerun-if-changed=packaging/pixelcraft.rc");
    if env::var("CARGO_CFG_TARGET_OS").as_deref() != Ok("windows") {
        return;
    }
    if env::var_os("PIXELCRAFT_SKIP_ICON").is_some() {
        println!("cargo:warning=Skipping Windows icon resource compilation");
        return;
    }
    let root = PathBuf::from(env::var_os("CARGO_MANIFEST_DIR").unwrap());
    let resource = PathBuf::from(env::var_os("OUT_DIR").unwrap()).join("pixelcraft.res");
    let resource_compiler = env::var_os("PIXELCRAFT_RC").unwrap_or_else(|| "rc.exe".into());
    let status = Command::new(resource_compiler)
        .current_dir(root.join("packaging"))
        .arg("/nologo")
        .arg("/fo")
        .arg(&resource)
        .arg("pixelcraft.rc")
        .status()
        .expect("Windows icon compilation requires rc.exe from an MSVC developer shell");
    assert!(status.success(), "Windows icon resource compilation failed");
    println!("cargo:rustc-link-arg-bins={}", resource.display());
}
