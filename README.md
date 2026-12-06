# lieolon/homebrew-tap

Homebrew casks for apps by [Lielon](https://lielon.com).

```bash
brew tap lieolon/tap
brew trust lieolon/tap
brew install --cask lieolon/tap/faceunlock
```

`brew trust` is required by Homebrew 7+ for any non-official tap.

| Cask | App |
|---|---|
| `faceunlock` | [FaceUnlock](https://github.com/lieolon/face_unloc) — unlock your Mac with your face |

Update: `brew upgrade --cask faceunlock`. Remove with data: `brew uninstall --zap --cask faceunlock`.

---

Установка: те же три команды — `brew tap`, `brew trust` (Homebrew 7+ требует его для сторонних каталогов) и `brew install`. Обновление: `brew upgrade --cask faceunlock`.
