cask "pokedesk" do
  version "1.2"
  sha256 "b1157835f36a0fa9199cf1e8472c02bf7e9ff55c64b11c76398fcc3da8594e3b"

  url "https://github.com/ticketpaper/PokeDesk/releases/download/v#{version}/PokeDesk-#{version}.dmg"
  name "PokeDesk"
  desc "Pokémon desktop pet with a DS-style Pokédex for the menu bar"
  homepage "https://github.com/ticketpaper/PokeDesk"

  auto_updates true
  depends_on macos: :sonoma

  app "PokeDesk.app"

  # Apple 개발자 서명이 없는 앱이라 격리 속성을 지워 첫 실행 경고를 없앰
  postflight_steps do
    run "/usr/bin/xattr",
        args:           ["-dr", "com.apple.quarantine", "PokeDesk.app"],
        chdir:          "{{appdir}}",
        writable_paths: ["{{appdir}}/PokeDesk.app"]
  end

  uninstall quit: "com.LJP.PokeFollower"

  zap trash: "~/Library/Containers/com.LJP.PokeFollower"
end
