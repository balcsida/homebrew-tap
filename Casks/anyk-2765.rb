cask "anyk-2765" do
  version :latest
  sha256 :no_check

  url "https://nav.gov.hu/pfile/programFile?path=/nyomtatvanyok/letoltesek/nyomtatvanykitolto_programok/nyomtatvanykitolto_programok_nav/2765/nav_2765"
  name "NAV 2765 Template"
  desc "2765 ÁFABEVALLÁS (BEVALLÁS, ADATSZOLGÁLTATÁS)"
  homepage "https://nav.gov.hu/nyomtatvanyok/letoltesek/nyomtatvanykitolto_programok/nyomtatvanykitolto_programok_nav/2765"

  depends_on cask: "anyk"

  preflight_steps do
    run "/usr/bin/unzip",
        args:         ["-o", "-q", "nav_2765.jar", "application/*"],
        chdir:        "{{staged_path}}",
        must_succeed: false,
        print_stderr: false
    copy "application/.", "share/abevjava", target_base: :homebrew_prefix, recursive: true
  end

  uninstall_preflight_steps do
    remove "share/abevjava/nyomtatvanyok/*2765*.tem.enyk", base: :homebrew_prefix
  end

  caveats <<~EOS
    NAV 2765 template has been installed automatically.
    Open ÁNYK and the template will be available.
  EOS
end
