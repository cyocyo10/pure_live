# Pure Live 上游候选同步（2027-01-02）

- Fork baseline / merge base: `366164108a9890fef09b22e3d040051ae17183e1`; upstream frozen: `bb2e1c719ceed4e1cd6589d6369308b72bcd1784`; 73 incoming commits, 55 files. Fork is an ancestor (0 fork-only commits in this interval); this is not proof later changes preserve product behavior.
- Scope: independently reversible fixes only. **This is a draft partial backport, not a full upstream merge, approval or release.** Keep both branch histories; remaining upstream commits are not marked merged or discarded. Target branch remains master unchanged until the actual regression checks are complete.

## semantic_change_ledger / issue_and_bug_mapping / fork_feature_impact

1. `b982dca`: first invalid state is `externalRoomTarget` in eleven site adapters resolving class platform ID as room. Restore sanitized actual room ID; only two lines per adapter. Existing native mapping and all site playback/auth/quality methods unchanged. No upstream issue identifier in commit. New synthetic `RoomExternalOpener` tests use public UI entry point, 11 site paths, malformed identifiers, Windows browser and Android native fallback; no live requests.
2. `e7a794c`: desktop chosen page size was only controller-local while new instances read existing Hive setting. Persist valid configured option in existing settings only when desktop pagination is active, no schema or defaults migration, no change to existing pending request flow. Review reentry and responsive breakpoint (mobile default 20) in real Flutter UI. No upstream issue identifier in commit.
3. `4d4363d`: room overlay toggle wrote global setting and triggered existing chat transport disconnect plus hiding its own toggle; remove only that write. Keep initial global read, global settings page connection control, room overlay rendering, all other visual-setting persistence. Verify sidebar stays alive when overlay disabled, reenable works, global preference persists across rooms. No linked upstream issue identifier in commit.

## file_review / disposition

| Path | Decision |
|---|---|
| `.github/workflows/build_pure_live_release.yml` | defer — preserve build and local proxy workflow |
| `android/gradle/wrapper/gradle-wrapper.properties` | defer — preserve build and local proxy workflow |
| `assets/releases.json` | drop — keep fork publication identity/version |
| `assets/translations/en.json` | defer — foldable/layout and settings changes require joint migration and widget/device tests |
| `assets/translations/zh.json` | defer — foldable/layout and settings changes require joint migration and widget/device tests |
| `assets/version.json` | drop — keep fork publication identity/version |
| `docs/ISSUE_927_PORTRAIT_LIVE_LAYOUT_AUDIT_2026_11_01.md` | defer — foldable/layout and settings changes require joint migration and widget/device tests |
| `docs/ISSUE_TRIAGE_LEDGER_3_2_0.md` | defer — foldable/layout and settings changes require joint migration and widget/device tests |
| `ios/Runner/Info.plist` | defer — no target platform device/build evidence |
| `lib/core/config/player_settings_controller.dart` | defer — foldable/layout and settings changes require joint migration and widget/device tests |
| `lib/core/pagination/base_page_scroll_bone.dart` | adapt — persist explicit desktop choice; keep paging/layout state machine |
| `lib/core/pagination/local_reactive_page_controller.dart` | adapt — persist explicit desktop choice; keep paging/layout state machine |
| `lib/core/pagination/server_all_page_controller.dart` | adapt — persist explicit desktop choice; keep paging/layout state machine |
| `lib/core/pagination/server_fixed_page_controller.dart` | adapt — persist explicit desktop choice; keep paging/layout state machine |
| `lib/core/pagination/server_remote_page_controller.dart` | adapt — persist explicit desktop choice; keep paging/layout state machine |
| `lib/core/platform/desktop_manager.dart` | defer — fullscreen window/traffic-light layout require desktop native checks |
| `lib/core/player/kernel/media_kit_live_properties.dart` | defer — wider player state/session, audio or sync regression needed |
| `lib/core/player/kernel/open_volume.dart` | defer — wider player state/session, audio or sync regression needed |
| `lib/core/player/kernel/player_kernel_service.dart` | defer — wider player state/session, audio or sync regression needed |
| `lib/core/player/presentation/fullscreen_window.dart` | defer — wider player state/session, audio or sync regression needed |
| `lib/domains/live/domain/live_player_facade.dart` | defer — wider player state/session, audio or sync regression needed |
| `lib/domains/live/presentation/multiview/danmaku/multiview_danmaku_session.dart` | defer — wider player state/session, audio or sync regression needed |
| `lib/domains/live/presentation/multiview/models/multiview_models.dart` | defer — wider player state/session, audio or sync regression needed |
| `lib/domains/live/presentation/multiview/multiview_controller.dart` | defer — wider player state/session, audio or sync regression needed |
| `lib/domains/live/presentation/pagination/live_directory_controller.dart` | adapt — persist explicit desktop choice; keep paging/layout state machine |
| `lib/domains/live/presentation/playback/pages/live_play_page.dart` | defer — back/PiP behavior is user-specific; preserve |
| `lib/domains/live/presentation/playback/widgets/layout/live_play_content.dart` | defer — foldable/layout and settings changes require joint migration and widget/device tests |
| `lib/domains/live/presentation/playback/widgets/video_player/video_controller.dart` | accept — room overlay no longer rewrites global visibility |
| `lib/features/remote_receiver/remote_sync_page.dart` | defer — wider player state/session, audio or sync regression needed |
| `lib/features/remote_receiver/remote_sync_service.dart` | defer — wider player state/session, audio or sync regression needed |
| `lib/features/settings/pages/portrait_live_settings_page.dart` | defer — foldable/layout and settings changes require joint migration and widget/device tests |
| `lib/main.dart` | defer — wider player state/session, audio or sync regression needed |
| `lib/shared/platforms/acfun/acfun_site.dart` | accept — sanitized room ID instead of platform ID |
| `lib/shared/platforms/bilibili/bilibili_site.dart` | accept — sanitized room ID instead of platform ID |
| `lib/shared/platforms/cc/cc_site.dart` | accept — sanitized room ID instead of platform ID |
| `lib/shared/platforms/douyu/douyu_site.dart` | accept — sanitized room ID instead of platform ID |
| `lib/shared/platforms/huya/huya_danmaku.dart` | defer — separate transport/quality/danmaku behavior; no network probe |
| `lib/shared/platforms/huya/huya_request_params.dart` | defer — separate transport/quality/danmaku behavior; no network probe |
| `lib/shared/platforms/huya/huya_site.dart` | adapt — only externalRoomTarget; no transport/quality code changes |
| `lib/shared/platforms/huya/huya_utils.dart` | defer — separate transport/quality/danmaku behavior; no network probe |
| `lib/shared/platforms/huya/huya_vip_room_id.dart` | defer — separate transport/quality/danmaku behavior; no network probe |
| `lib/shared/platforms/kuaishou/kuaishou_site.dart` | accept — sanitized room ID instead of platform ID |
| `lib/shared/platforms/missevan/missevan_site.dart` | accept — sanitized room ID instead of platform ID |
| `lib/shared/platforms/picarto/picarto_site.dart` | accept — sanitized room ID instead of platform ID |
| `lib/shared/platforms/soop/soop_site.dart` | accept — sanitized room ID instead of platform ID |
| `lib/shared/platforms/twitcasting/twitcasting_site.dart` | accept — sanitized room ID instead of platform ID |
| `lib/shared/platforms/twitch/twitch_site.dart` | accept — sanitized room ID instead of platform ID |
| `macos/Runner/Configs/AppInfo.xcconfig` | defer — no target platform device/build evidence |
| `macos/Runner/Info.plist` | defer — no target platform device/build evidence |
| `pubspec.lock` | defer — dependency migration has wider kernel compatibility impact; version remains unchanged |
| `pubspec.yaml` | defer — dependency migration has wider kernel compatibility impact; version remains unchanged |
| `test/core/platform/macos_traffic_light_inset_test.dart` | defer — no target platform device/build evidence |
| `test/domains/live/live_play_normal_layout_test.dart` | defer — foldable/layout and settings changes require joint migration and widget/device tests |
| `tool/probes/huya_danmaku_ws_probe_test.dart` | defer — separate transport/quality/danmaku behavior; no network probe |
| `windows/packaging/msix/make_config.yaml` | drop — keep fork publication identity/version |

## Incoming commits

| SHA | Subject | Decision |
|---|---|---|
| `b6eb49f336f91fab2599b71c3dd93a9dfc7e73a6` | fix(ci): Android 构建关闭 Gradle configuration cache(仅 CI) | defer — build configuration outside candidate |
| `85c8402d34a5658a4487d1b1fe12291956531332` | chore: 注释掉代理设置以避免构建问题 | defer — build configuration outside candidate |
| `e3bb4142fca5ac17b292891f5b6cd235b53a52ce` | chore: update releases.json for v3.1.18 [skip ci] | drop — upstream release index; preserve fork |
| `322c6547a2ea1b7c26e4f9090b8161f658d8906e` | chore: update releases.json [skip ci] | drop — upstream release index; preserve fork |
| `467977e3f0714c4070e8d6ceaf68d35158101333` | fix(player,sync): macOS 进直播间闪退、开屏炸音与设备同步直达选择页 | defer — needs playback/platform/dependency regression |
| `2d13690958a41a4b750ed8954ac299db3b15dfe1` | chore: update releases.json for v3.1.18 [skip ci] | drop — upstream release index; preserve fork |
| `14a44907e78504e81887e98a193964878bc5110a` | chore: update releases.json [skip ci] | drop — upstream release index; preserve fork |
| `e7a794c00736322513ad249c8202fefcc7f323ed` | fix(pagination): 每页数量选择持久化,不再每次进入回退默认 20 | adapt — desktop-only existing settings |
| `1256828ce703543e0edbcebe602ead65ebf2a55a` | fix(player): iOS 退出全屏后恢复竖屏 | defer — needs playback/platform/dependency regression |
| `30935111122c08dcbd315eaaabe4c4d5bcbad046` | fix(player): 手机端直播间音量滑杆不再被隐藏的播放器增益砍半 | defer — needs playback/platform/dependency regression |
| `e3d45d3cd8eefee433666c43b5a6a14c2fd215a8` | fix(window): 添加全屏状态下的窗口控制按钮以支持最小化和关闭功能 | defer — needs playback/platform/dependency regression |
| `4d4363d78a884349b0c12a59739fdf4185273963` | fix(danmaku): 关闭画面弹幕不再连坐侧边栏与全局开关 | accept — local overlay independent of global |
| `6295de272f6c43854c5021e3fd226d3ea25a28e5` | sync(huya): 对齐 dart_simple_live —— gid 四态兼容 + 端点实测探针 | defer — needs playback/platform/dependency regression |
| `ff98cd046d7ddba8c8af1f6c234c96f719b4807b` | sync(huya): 对齐 dart_simple_live-dev —— isVip/4K、随机 UA、SC 触发与排序 | defer — needs playback/platform/dependency regression |
| `8f9874e9480673c8ea91703e7f800e4cacd826d7` | fix(player): 系统返回不再被拦截为系统画中画 —— 统一为返回上级界面 | defer — needs playback/platform/dependency regression |
| `b982dca02347b6c4b38549a260866c39d8ab5da9` | fix(platforms): 外部打开链接把房间号换回 liveroom.roomId —— 11 个站点恢复 | adapt — room ID fix only |
| `3f1a464e9809ca7cf74819909ba10a56b84c956f` | fix huya 画质 | defer — needs playback/platform/dependency regression |
| `85e2154cd6bad10494e260bc246b79ef6e3ef2cd` | add new version | drop — fork release/version unchanged |
| `31d4d96b59f87209e2364397296940c7f04a1d9f` | Update version.json | drop — fork release/version unchanged |
| `f4189f5627a2786b90b536bb512ebad279cc3fb4` | chore: update releases.json for v3.1.19 [skip ci] | drop — upstream release index; preserve fork |
| `96890815f932996871a569f785c1be1ba0ec02bc` | chore: update releases.json [skip ci] | drop — upstream release index; preserve fork |
| `e946e0d29029a767ce81ad703d84acb648d63989` | chore: update releases.json [skip ci] | drop — upstream release index; preserve fork |
| `06ffd8651bf8563c1320991b08b8d966a0bbc9e5` | chore: update media_core dependencies to latest commit ref | defer — needs playback/platform/dependency regression |
| `ec0a1bc13c0df4a5ebbac01202ba820340429acb` | fix(ios): add UIBackgroundModes audio for background playback | defer — needs playback/platform/dependency regression |
| `2530e04cf6e87f18ff2e2ac541b3637c1cd686cf` | Merge pull request #931 from vancez/master | defer — needs playback/platform/dependency regression |
| `74d2b88ef764032434c8c17b6ac5e9e89cba8456` | chore: update releases.json [skip ci] | drop — upstream release index; preserve fork |
| `782f113d5ce1cf8555d5052226e5a316f94adda6` | chore: update releases.json [skip ci] | drop — upstream release index; preserve fork |
| `5ed3ed48e145f9ba844d576a220d2e80a44c7bca` | chore: update releases.json [skip ci] | drop — upstream release index; preserve fork |
| `997713d21498350a92f260951fb0400f51e8ef42` | chore: update releases.json [skip ci] | drop — upstream release index; preserve fork |
| `6b9f6c3180e201abb9c8a4bbbd6e6bd5c703fbc4` | chore: update releases.json [skip ci] | drop — upstream release index; preserve fork |
| `e1fe2b90ef66e119cc0aa930d166076fadf86b54` | chore: update releases.json [skip ci] | drop — upstream release index; preserve fork |
| `b6d57759933029e3086990fcf466088ec256b939` | chore: update releases.json [skip ci] | drop — upstream release index; preserve fork |
| `0fa4d23dcde0b245f7abf6fae26333716d756aa3` | chore: update releases.json [skip ci] | drop — upstream release index; preserve fork |
| `0c7d246fc91d578e228a25319e6a161ba0e24180` | chore: update releases.json [skip ci] | drop — upstream release index; preserve fork |
| `63ce0126888f3d24abed74de683cdc74a41e62b6` | chore: update releases.json [skip ci] | drop — upstream release index; preserve fork |
| `81bd78c1c1789e0e255e95974055ba057cafc7ce` | chore: update releases.json [skip ci] | drop — upstream release index; preserve fork |
| `eafd62834d7ee958b4bd021597dd7acd164a500c` | fix(live): 修复竖屏直播适配与折叠屏分屏布局 (#927) | defer — needs playback/platform/dependency regression |
| `1961157a6217216486288dfbdbf0d7b932c13bd1` | Merge pull request #953 from SEY0RK/fix/927-portrait-live-layout | defer — needs playback/platform/dependency regression |
| `36cf04da2e7678e8155a67dc21ed4ba11e804367` | chore: update releases.json [skip ci] | drop — upstream release index; preserve fork |
| `8b3d7406f97989245d75c6a594df5f0dbea4ab99` | chore: update releases.json [skip ci] | drop — upstream release index; preserve fork |
| `0020e6749e3cc4da2501dd2043c19ef283c3faaf` | chore: update releases.json [skip ci] | drop — upstream release index; preserve fork |
| `8f71cee06cfd8ad9c2e9fd7a32c4495169d7d407` | chore: update releases.json [skip ci] | drop — upstream release index; preserve fork |
| `ec69735209e041c29ef281d7a3a87660ab3b95e4` | chore: update releases.json [skip ci] | drop — upstream release index; preserve fork |
| `1a60607cdd308132afcd85cd562f404109499633` | chore: update releases.json [skip ci] | drop — upstream release index; preserve fork |
| `07ee34b9d296aa84184efb85a5c9dd96a46e1044` | chore: update releases.json [skip ci] | drop — upstream release index; preserve fork |
| `d9407837777a7465aaf6151599c9c6dd170c0243` | chore: update releases.json [skip ci] | drop — upstream release index; preserve fork |
| `de278833d9048d0bc51bc11c57021167b86d83d1` | chore: update releases.json [skip ci] | drop — upstream release index; preserve fork |
| `8e668a7cfdffc35d0ae591366c72148017ee551c` | chore: update releases.json [skip ci] | drop — upstream release index; preserve fork |
| `bb64a5971746fd5ee8edcce9034abe4bd3cb783b` | chore: update releases.json [skip ci] | drop — upstream release index; preserve fork |
| `54bcd2a9844df169de142f4e3c3aca6a097fea6d` | chore: update releases.json [skip ci] | drop — upstream release index; preserve fork |
| `96cff7fab8e5e08a2c44cf66ba95e0eb686534e5` | chore: update releases.json [skip ci] | drop — upstream release index; preserve fork |
| `8c6a3e85e1c2885a835767535ec4d3c87439c3eb` | chore: update releases.json [skip ci] | drop — upstream release index; preserve fork |
| `eea03df8f877ccb3783b67f411821d613df5c3e9` | chore: update releases.json [skip ci] | drop — upstream release index; preserve fork |
| `fe9b699c41bf00c9b96f6dc7e4ef6faae85fded8` | chore: update releases.json [skip ci] | drop — upstream release index; preserve fork |
| `e5fa1852c26fc0fb8793cc8b53e61594c509865c` | chore: update releases.json [skip ci] | drop — upstream release index; preserve fork |
| `1a57b9bcb1b8cd22a7b011231cd3a81eced03548` | chore: update releases.json [skip ci] | drop — upstream release index; preserve fork |
| `63591d13a6c4750cf2bc7e4c6f5d439f1a0af24f` | chore: update releases.json [skip ci] | drop — upstream release index; preserve fork |
| `9d5e0ecc8b72499c5c6f29ae86c76ac7e8637e92` | fix(macos): 让页面为原生窗口按钮预留标题栏高度 | defer — needs playback/platform/dependency regression |
| `13fd8059d59f56d807d46876a0efb9a22dad7e74` | chore: update releases.json [skip ci] | drop — upstream release index; preserve fork |
| `1dbd8ba920325b4868889e8772fa16171a29acd7` | fix(macos): 可执行文件名改为 ASCII，规避 CoreFoundation 崩溃 | defer — needs playback/platform/dependency regression |
| `f1faf98d35b6f0b976453609d7b73fd02bfb09ab` | chore: update releases.json [skip ci] | drop — upstream release index; preserve fork |
| `ad8c38ed568e01655c20254340bd261660898818` | chore: update releases.json [skip ci] | drop — upstream release index; preserve fork |
| `d5ed84b2d197ab5aa64a722bc104d8065525fe84` | chore: update releases.json [skip ci] | drop — upstream release index; preserve fork |
| `7c67ce72f7e596b801d2087648b985fd22201e36` | Merge pull request #958 from yangwenwuv5/fix/macos-traffic-light-inset | defer — needs playback/platform/dependency regression |
| `d09b150df96fc75114f4d8ff42f30ce114b37293` | Merge pull request #959 from yangwenwuv5/fix/macos-ascii-executable-name | defer — needs playback/platform/dependency regression |
| `df243ef1f28d9c32766f4a92788052dd8a4a1230` | chore: update releases.json [skip ci] | drop — upstream release index; preserve fork |
| `bb0b1da4cb43f58ccc66a989d815e457dc0141a0` | chore: update releases.json [skip ci] | drop — upstream release index; preserve fork |
| `21a333fddae9c0014c6a1c0f1e76547d73094ed7` | chore: update releases.json [skip ci] | drop — upstream release index; preserve fork |
| `7a36296af681f81d33e525c97003d818ce1089c2` | chore: update releases.json [skip ci] | drop — upstream release index; preserve fork |
| `b81335c6ae6b563a21fc0f5861955bd4e2ea1b48` | chore: update releases.json [skip ci] | drop — upstream release index; preserve fork |
| `edd733825432018ea5c1e86e31ae9ae06bc0f2fe` | chore: update releases.json [skip ci] | drop — upstream release index; preserve fork |
| `d19df96c419c16e785bd2e6acca18099baaa69bf` | chore: update releases.json [skip ci] | drop — upstream release index; preserve fork |
| `bb2e1c719ceed4e1cd6589d6369308b72bcd1784` | chore: update releases.json [skip ci] | drop — upstream release index; preserve fork |

## quality_assessment / conflict_resolution / regression_plan / verification_plan

- Exact base-to-candidate diff restricted to the three fixes, plus test and this record. No merge conflicts or rewritten history; no changes to existing build workflows, deps, versions, assets, navigation, player kernel, native files, or unrelated platform logic. Huya transport/quality changes deliberately excluded, retaining original room/session behavior.
- Local pinned Flutter 3.47.5 and PowerShell not available on this Linux executor; Dart tests, analyzer, APK and Windows/macOS/iOS runs are **not verified**. Upstream's reported test/build outcomes do not prove this candidate. Do not merge or publish based solely on source review.
- `git -c core.whitespace=cr-at-eol diff --check` passed (existing CRLF in four paging files preserved). Baseline and candidate existing architecture strict audit have the same one unapproved coupling in existing local_video_player_controller.dart; full repository audit reports identical 9 preexisting errors (5 workflow input defaults, predictive-back flag, 3 obsolete paths). No policy bypass or unrelated fixes. Requires existing fork's intended verification environment and user-approved merge before release; no tag, version change, device session, or publication.
- Rollback point: original master `366164108a9890fef09b22e3d040051ae17183e1` untouched. This candidate can be abandoned without affecting installed or released versions.
