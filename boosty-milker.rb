class BoostyMilker < Formula
  include Language::Python::Virtualenv

  desc "CLI tool to download photos from Boosty"
  homepage "https://github.com/F3T1W/BoostyMilker"
  url "https://github.com/F3T1W/BoostyMilker/archive/refs/tags/v1.0.4.tar.gz"
  sha256 "18b553f7d8f5bf3ef59065b60c34311f8ccbca4e523bd4f8b004df4704db0f86"
  license "MIT"

  depends_on "python@3.11"

  def install
    # Создаем виртуальное окружение
    venv = virtualenv_create(libexec, "python3.11")
    
    # Устанавливаем зависимости с их под-зависимостями
    # Порядок важен для некоторых библиотек
    dependencies = [
      "multidict",
      "yarl",
      "frozenlist",
      "aiosignal",
      "async-timeout",
      "attrs",
      "aiohttp",
      "tqdm",
      "colorama"
    ]

    dependencies.each do |dep|
      venv.pip_install dep
    end
    
    # Устанавливаем сам пакет
    venv.pip_install_and_link buildpath
  end

  test do
    system "#{bin}/boosty-milker", "--help"
  end
end
