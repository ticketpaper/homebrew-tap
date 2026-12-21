cask "pokedesk" do
  version "1.2.1"
  sha256 "49fd06b76d628ce145d0af6bfa9207fdc77dabcda9045162463f219aaa88f4a9"

  url "https://github.com/ticketpaper/PokeDesk/releases/download/v#{version}/PokeDesk-#{version}.dmg"
  name "PokéDesk"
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
