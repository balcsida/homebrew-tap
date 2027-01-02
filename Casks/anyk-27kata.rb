cask "anyk-27kata" do
  version :latest
  sha256 :no_check

  url "https://nav.gov.hu/pfile/programFile?path=/nyomtatvanyok/letoltesek/nyomtatvanykitolto_programok/nyomtatvanykitolto_programok_nav/27KATA/nav_27kata"
  name "NAV 27KATA Template"
  desc "Nyilatkozat és bevallás a kisadózó vállalkozó adójáról"
  homepage "https://nav.gov.hu/nyomtatvanyok/letoltesek/nyomtatvanykitolto_programok/nyomtatvanykitolto_programok_nav/27KATA"

  depends_on cask: "anyk"

  preflight_steps do
    run "/usr/bin/unzip",
        args:         ["-o", "-q", "nav_27kata.jar", "application/*"],
        chdir:        "{{staged_path}}",
        must_succeed: false,
        print_stderr: false
    copy "application/.", "share/abevjava", target_base: :homebrew_prefix, recursive: true
  end

  uninstall_preflight_steps do
    remove "share/abevjava/nyomtatvanyok/*27KATA*.tem.enyk", base: :homebrew_prefix
  end

  caveats <<~EOS
    NAV 27KATA template has been installed automatically.
    Open ÁNYK and the template will be available.
  EOS
end
