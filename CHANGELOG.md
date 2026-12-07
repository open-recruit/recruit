# Changelog

## [11.3.1](https://github.com/open-recruit/recruit/compare/v11.3.0...v11.3.1) (2026-12-07)


### Bug Fixes

* fhir ig maintenance and improvements ([#700](https://github.com/open-recruit/recruit/issues/700)) ([08d08c5](https://github.com/open-recruit/recruit/commit/08d08c504d2ff0b7739cb78dc90c0540262c93f8))

## [11.3.0](https://github.com/open-recruit/recruit/compare/v11.2.2...v11.3.0) (2026-12-01)


### Features

* **ui:** added review queue ([#697](https://github.com/open-recruit/recruit/issues/697)) ([e4603fb](https://github.com/open-recruit/recruit/commit/e4603fbcd575d0998cc4a3e2b6e44cdf4dd967d9))


### Miscellaneous Chores

* **deps:** updated all packages to latest major version ([#699](https://github.com/open-recruit/recruit/issues/699)) ([63af493](https://github.com/open-recruit/recruit/commit/63af493dca4a8840fc12588e7095fce5ec2569da))

## [11.2.2](https://github.com/open-recruit/recruit/compare/v11.2.1...v11.2.2) (2026-11-30)


### Bug Fixes

* **ui:** UI refresh and fixed eligibility criteria unknown handling ([#694](https://github.com/open-recruit/recruit/issues/694)) ([b916870](https://github.com/open-recruit/recruit/commit/b916870a6a9cd2742423cbc7723a37e767b9174b))

## [11.2.1](https://github.com/open-recruit/recruit/compare/v11.2.0...v11.2.1) (2026-11-16)


### Bug Fixes

* allow sticky service session config and .net 11 upgrade ([#692](https://github.com/open-recruit/recruit/issues/692)) ([dde6f05](https://github.com/open-recruit/recruit/commit/dde6f0546462ac0cd5bfd5b1461a36745780ee0d))

## [11.2.0](https://github.com/open-recruit/recruit/compare/v11.1.0...v11.2.0) (2026-11-15)


### Features

* **ui:** show met/unmet count in list with filter buttons ([#690](https://github.com/open-recruit/recruit/issues/690)) ([34f5798](https://github.com/open-recruit/recruit/commit/34f5798b45392f2cb0816a682b8d126ee6c794ad))

## [11.1.0](https://github.com/open-recruit/recruit/compare/v11.0.2...v11.1.0) (2026-11-01)


### Features

* **list:** allow multiple admin roles via Auth:AdminRoles ([#687](https://github.com/open-recruit/recruit/issues/687)) ([8857b94](https://github.com/open-recruit/recruit/commit/8857b94fa10c6703f1fe7da2d12db43d209b55af))


### Bug Fixes

* de-sloppify to increase test coverage and fix minor bugs ([#689](https://github.com/open-recruit/recruit/issues/689)) ([b327bf3](https://github.com/open-recruit/recruit/commit/b327bf3ac7b6da4d4ce3cfd45023b0948c6847d3))

## [11.0.2](https://github.com/open-recruit/recruit/compare/v11.0.1...v11.0.2) (2026-10-27)


### Documentation

* updated k8s prod docs ([#684](https://github.com/open-recruit/recruit/issues/684)) ([b828e7d](https://github.com/open-recruit/recruit/commit/b828e7d4e3323b203e67ba7aa0894ad4ac5ef829))


### Miscellaneous Chores

* **deps:** update gcr.io/distroless/java25-debian13:nonroot docker digest to 5d31772 ([#683](https://github.com/open-recruit/recruit/issues/683)) ([5e2f67a](https://github.com/open-recruit/recruit/commit/5e2f67a7138521d6e202c0224d84b842c52aa4fa))


### CI/CD

* speed up pipeline ([#686](https://github.com/open-recruit/recruit/issues/686)) ([8597b96](https://github.com/open-recruit/recruit/commit/8597b9680f0c51612e17dd277d345d0a1d61a2fd))

## [11.0.1](https://github.com/open-recruit/recruit/compare/v11.0.0...v11.0.1) (2026-10-25)


### Bug Fixes

* compose release still pinned to a PR tag ([#678](https://github.com/open-recruit/recruit/issues/678)) ([8a9ee96](https://github.com/open-recruit/recruit/commit/8a9ee9680bc2a51eff57fe422a8c68316bac03e6))
* read-only duckdb temp dir ([#680](https://github.com/open-recruit/recruit/issues/680)) ([598e41c](https://github.com/open-recruit/recruit/commit/598e41c61200a302a076511d8343b80fb722b5ef))


### Documentation

* screenshots ([#682](https://github.com/open-recruit/recruit/issues/682)) ([9532c02](https://github.com/open-recruit/recruit/commit/9532c0259fa2a406f7459e17433009129a6c1bb3))


### Miscellaneous Chores

* reset chart changelog after v11.0.0 ([#677](https://github.com/open-recruit/recruit/issues/677)) ([10d3fce](https://github.com/open-recruit/recruit/commit/10d3fce644ecf3f8be817256c6e751dbc8458aec))

## [11.0.0](https://github.com/open-recruit/recruit/compare/v10.5.7...v11.0.0) (2026-10-25)


### ⚠ BREAKING CHANGES

* next-generation list module and only support SQL-on-FHIR query module ([#642](https://github.com/open-recruit/recruit/issues/642))

### Features

* edit screening notes, consistent patient name, ctrl+enter to save ([#672](https://github.com/open-recruit/recruit/issues/672)) ([f33ea59](https://github.com/open-recruit/recruit/commit/f33ea59de2c3164f529c15e73ca7ee406a5eff0d))
* improved notifications UI ([#658](https://github.com/open-recruit/recruit/issues/658)) ([8034175](https://github.com/open-recruit/recruit/commit/803417522c99c6912e95523d559abf41eab3f078))
* next-generation list module and only support SQL-on-FHIR query module ([#642](https://github.com/open-recruit/recruit/issues/642)) ([cc186fa](https://github.com/open-recruit/recruit/commit/cc186faf5eff1c6a9fa09ff505cbe7106f1c2ea3))
* pushgateway support for query module ([#661](https://github.com/open-recruit/recruit/issues/661)) ([9cb6da1](https://github.com/open-recruit/recruit/commit/9cb6da1386dd66900733f3659d5d4e9af2dff1cd))
* support for DuckDB as a query engine - used to simplify the demo chart deployment ([#656](https://github.com/open-recruit/recruit/issues/656)) ([a07eed5](https://github.com/open-recruit/recruit/commit/a07eed59b01c795d3ea97b184941a8d8542b030d))
* **ui:** new suggestions indicator and notification tester ([#660](https://github.com/open-recruit/recruit/issues/660)) ([a08670a](https://github.com/open-recruit/recruit/commit/a08670aa4ac3a1e6c79ed24f94753099fabac681))
* **ui:** show sql dialect in Library card ([#671](https://github.com/open-recruit/recruit/issues/671)) ([83adec3](https://github.com/open-recruit/recruit/commit/83adec37caa0179eaa8c3e6678f41998e31a9598))


### Bug Fixes

* added fuzz testing and fixed timezone errors in scheduling config ([#673](https://github.com/open-recruit/recruit/issues/673)) ([8634372](https://github.com/open-recruit/recruit/commit/86343720b5f4cc0b527d0ef31ad8a6531997ebf9))
* **deps:** update all non-major dependencies ([#646](https://github.com/open-recruit/recruit/issues/646)) ([51aa202](https://github.com/open-recruit/recruit/commit/51aa202b87d10bf741b0e5e5299e62126d304c66))
* **deps:** update all non-major dependencies ([#666](https://github.com/open-recruit/recruit/issues/666)) ([2fe3065](https://github.com/open-recruit/recruit/commit/2fe306561307ebe73daaa5264e03933758e26cd3))
* **deps:** update all non-major dependencies ([#675](https://github.com/open-recruit/recruit/issues/675)) ([1002ecd](https://github.com/open-recruit/recruit/commit/1002ecd9ccfb4db922df4063c98c17d8ca2d0207))
* **deps:** update dependency checkstyle to v14 ([#663](https://github.com/open-recruit/recruit/issues/663)) ([78ff7ec](https://github.com/open-recruit/recruit/commit/78ff7ec593fa861ee49799406ab1f773c49000b3))
* **deps:** update dependency io.trino:trino-jdbc to v483 ([#668](https://github.com/open-recruit/recruit/issues/668)) ([eaa517e](https://github.com/open-recruit/recruit/commit/eaa517efd2541fd9c408c1c14231343255abf557))
* **deps:** update dependency io.trino:trino-jdbc to v484 ([#676](https://github.com/open-recruit/recruit/issues/676)) ([5d985b7](https://github.com/open-recruit/recruit/commit/5d985b7f10ae9650097b53cc008a4eba3774d226))
* **deps:** update dependency org.duckdb:duckdb_jdbc to v2 ([#669](https://github.com/open-recruit/recruit/issues/669)) ([6f1d54f](https://github.com/open-recruit/recruit/commit/6f1d54f25de2125eabd780ef724e8941b86bdfd4))
* migrate to blazor v4 and minor ui fixes ([#657](https://github.com/open-recruit/recruit/issues/657)) ([37c1e6f](https://github.com/open-recruit/recruit/commit/37c1e6f523c319d7108fc4941f214a3325455e75))


### Documentation

* build ig and pages concurrently ([#652](https://github.com/open-recruit/recruit/issues/652)) ([bcce849](https://github.com/open-recruit/recruit/commit/bcce849b86a0b795f402c8b11ff8174fb23204e7))


### Miscellaneous Chores

* cache and yaml rewrite fix ([#654](https://github.com/open-recruit/recruit/issues/654)) ([5dcb4c7](https://github.com/open-recruit/recruit/commit/5dcb4c7715b53580e18b5d93d5a6234a4438603d))
* **deps:** update all digest updates ([#664](https://github.com/open-recruit/recruit/issues/664)) ([5193d8f](https://github.com/open-recruit/recruit/commit/5193d8f8e13690183a0d9683d7fb2029b9e7ac06))
* **deps:** update dependency microsoft.net.test.sdk to v18 ([#662](https://github.com/open-recruit/recruit/issues/662)) ([09b0514](https://github.com/open-recruit/recruit/commit/09b0514375532908ee480090014070b6439dcb2b))
* **deps:** update docker.io/trinodb/trino docker tag to v484 ([#667](https://github.com/open-recruit/recruit/issues/667)) ([39ac6b1](https://github.com/open-recruit/recruit/commit/39ac6b12751c75c0fe1684516e6197a76c9ea60d))
* **deps:** update github-actions ([#665](https://github.com/open-recruit/recruit/issues/665)) ([fc32a83](https://github.com/open-recruit/recruit/commit/fc32a831ef3c0c19d1897b106c3c3e6595cfefa4))
* **deps:** update github-actions ([#670](https://github.com/open-recruit/recruit/issues/670)) ([6fee45e](https://github.com/open-recruit/recruit/commit/6fee45ec53242424493d9b02c8b1a8e27e483f67))
* fsh refactor to comply to mii resources and removal of older miracum urls ([#659](https://github.com/open-recruit/recruit/issues/659)) ([b1c6978](https://github.com/open-recruit/recruit/commit/b1c69783903c3e0a0c89bf1e18bbe9fd30764998))


### CI/CD

* fix chart tags on non-PR pushes ([4f06807](https://github.com/open-recruit/recruit/commit/4f0680789d8827fade032c3ac84f5154e235b3c3))
* reset chart changelog annotations ([#653](https://github.com/open-recruit/recruit/issues/653)) ([5a61873](https://github.com/open-recruit/recruit/commit/5a618737f7e0d98ef20cee04b32ee2d35f396c24))

## [10.5.7](https://github.com/miracum/recruit/compare/v10.5.6...v10.5.7) (2026-08-03)


### Bug Fixes

* **deps:** update all non-major dependencies ([#632](https://github.com/miracum/recruit/issues/632)) ([98cd682](https://github.com/miracum/recruit/commit/98cd682635e61f673679c77a305df66d06b3ba24))
* **deps:** update all non-major dependencies ([#641](https://github.com/miracum/recruit/issues/641)) ([4163dae](https://github.com/miracum/recruit/commit/4163dae89d685b7e482de084524bb6df38465a5a))
* **deps:** update dependency fhirpath to v5 ([#631](https://github.com/miracum/recruit/issues/631)) ([4fed93a](https://github.com/miracum/recruit/commit/4fed93a4dd15188cfbe65c19546938272f5581c2))


### Miscellaneous Chores

* **deps:** lockfile update ([#634](https://github.com/miracum/recruit/issues/634)) ([ce5e991](https://github.com/miracum/recruit/commit/ce5e99159ccb51ee06309785cecb4f174a331630))
* **deps:** update all digest updates ([#628](https://github.com/miracum/recruit/issues/628)) ([38cf73a](https://github.com/miracum/recruit/commit/38cf73a25c8b409fe956315556e94cf43c51a357))
* **deps:** update all non-major dependencies ([#637](https://github.com/miracum/recruit/issues/637)) ([6355207](https://github.com/miracum/recruit/commit/63552073db547f4a4e20ead7a9813de3f6023873))
* **deps:** update dependency jsdom to v30 ([#630](https://github.com/miracum/recruit/issues/630)) ([2b7126e](https://github.com/miracum/recruit/commit/2b7126ef74de9d0dd248cf64c8202eee8c1ce948))
* **deps:** update docker.io/trinodb/trino docker tag to v483 ([#639](https://github.com/miracum/recruit/issues/639)) ([024d435](https://github.com/miracum/recruit/commit/024d4356b352070def6167836d65a90c772fad87))
* **deps:** update gcr.io/distroless/java25-debian13:nonroot docker digest to 2ce7f9e ([#636](https://github.com/miracum/recruit/issues/636)) ([9ada120](https://github.com/miracum/recruit/commit/9ada1204a42f30657794ab32e0cedf7b7936d8b1))
* **deps:** update github-actions ([#629](https://github.com/miracum/recruit/issues/629)) ([ce9f836](https://github.com/miracum/recruit/commit/ce9f83639a9dcf05d897c6f3b7af032cdcdf7ae2))
* **deps:** update github-actions ([#638](https://github.com/miracum/recruit/issues/638)) ([5a412cd](https://github.com/miracum/recruit/commit/5a412cda617d3b2744c1fcde254e27c111ae259b))


### CI/CD

* switch to actions/attest ([#640](https://github.com/miracum/recruit/issues/640)) ([62fe8b9](https://github.com/miracum/recruit/commit/62fe8b947795f6d004a642db59e1d6fe0e05664f))

## [10.5.6](https://github.com/miracum/recruit/compare/v10.5.5...v10.5.6) (2026-07-27)


### Bug Fixes

* **deps:** update dependency io.trino:trino-jdbc to v482 ([#623](https://github.com/miracum/recruit/issues/623)) ([4f39a79](https://github.com/miracum/recruit/commit/4f39a795932e8d517033c600e1b3ddece0015d5c))
* **deps:** update dependency js-yaml to v5.2.2 [security] ([#625](https://github.com/miracum/recruit/issues/625)) ([28315d1](https://github.com/miracum/recruit/commit/28315d17aa7b7ce5fdf61ff3f9219f53dd5a634c))


### Miscellaneous Chores

* **deps:** update all digest updates ([#618](https://github.com/miracum/recruit/issues/618)) ([a6c3351](https://github.com/miracum/recruit/commit/a6c3351dc9f25ca8cccc04fd9aa504ebd5599fcd))
* **deps:** update dependency backrefs to v7 ([#621](https://github.com/miracum/recruit/issues/621)) ([8503580](https://github.com/miracum/recruit/commit/8503580eec8b7e28c66ae5f6587d2a80e811b50d))
* **deps:** update dependency pymdown-extensions to v11 ([#599](https://github.com/miracum/recruit/issues/599)) ([0f55523](https://github.com/miracum/recruit/commit/0f555233b9aff6b3d07157c10e1558610746f0a5))
* **deps:** update docker.io/trinodb/trino docker tag to v482 ([#622](https://github.com/miracum/recruit/issues/622)) ([1f58b53](https://github.com/miracum/recruit/commit/1f58b537bb5df8f8fc6e7fd623a04d426d509773))
* **deps:** update ghcr.io/chgl/kube-powertools docker tag to v2.5.55 ([#619](https://github.com/miracum/recruit/issues/619)) ([75fa634](https://github.com/miracum/recruit/commit/75fa63476751be47aacb545119875365ef675e71))
* **deps:** update github-actions ([#620](https://github.com/miracum/recruit/issues/620)) ([2c60abc](https://github.com/miracum/recruit/commit/2c60abc265dd72386e32c48837487dc008a8d077))
* **deps:** updated jwks lib and test setup ([#626](https://github.com/miracum/recruit/issues/626)) ([d43d620](https://github.com/miracum/recruit/commit/d43d62048b1e43617bc851c048a4a288f7d1a2b0))

## [10.5.5](https://github.com/miracum/recruit/compare/v10.5.4...v10.5.5) (2026-07-05)


### Bug Fixes

* bundle handling with no entries for non-admin users ([#615](https://github.com/miracum/recruit/issues/615)) ([9e5a267](https://github.com/miracum/recruit/commit/9e5a267f088b829b1302ff91da9f80b255523195))

## [10.5.4](https://github.com/miracum/recruit/compare/v10.5.3...v10.5.4) (2026-07-05)


### Miscellaneous Chores

* drop policies ([#612](https://github.com/miracum/recruit/issues/612)) ([ffdd92a](https://github.com/miracum/recruit/commit/ffdd92a5b7a8a196fe08c0e6f1dd842aae375031))


### CI/CD

* digest pin image artifacts ([#614](https://github.com/miracum/recruit/issues/614)) ([7326f59](https://github.com/miracum/recruit/commit/7326f59fc3dc9fe5242d5cef5c111223e25fc351))

## [10.5.3](https://github.com/miracum/recruit/compare/v10.5.2...v10.5.3) (2026-07-05)


### Miscellaneous Chores

* **deps:** update github-actions ([#610](https://github.com/miracum/recruit/issues/610)) ([cd55ee6](https://github.com/miracum/recruit/commit/cd55ee61e05ed5558bf0c80130d075d374c55204))
* **deps:** update github-actions (major) ([#601](https://github.com/miracum/recruit/issues/601)) ([acf72ac](https://github.com/miracum/recruit/commit/acf72ac13e0fa2069edfd6c0c93e7d28b931cbb4))

## [10.5.2](https://github.com/miracum/recruit/compare/v10.5.1...v10.5.2) (2026-07-05)


### Bug Fixes

* **deps:** update dependency com.approvaltests:approvaltests to v31 ([#602](https://github.com/miracum/recruit/issues/602)) ([3a8e55d](https://github.com/miracum/recruit/commit/3a8e55da30d106ecf1744a87e20da07cd7fa8387))
* **deps:** update dependency com.github.slugify:slugify to v4 ([#603](https://github.com/miracum/recruit/issues/603)) ([393d833](https://github.com/miracum/recruit/commit/393d833036e2cd1873ecbc96e86af6ab03866ae2))
* **deps:** update dependency io.trino:trino-jdbc to v481 ([#604](https://github.com/miracum/recruit/issues/604)) ([3f48bd1](https://github.com/miracum/recruit/commit/3f48bd1f5589666f10d26d878889e93e8259224f))
* **deps:** update dependency js-yaml to v5 ([#605](https://github.com/miracum/recruit/issues/605)) ([239dfd7](https://github.com/miracum/recruit/commit/239dfd7e4dc552628eeba9d2e2883a43355697a1))


### Miscellaneous Chores

* **deps:** pin mcr.microsoft.com/playwright docker tag to 5b8f294 ([#597](https://github.com/miracum/recruit/issues/597)) ([338084f](https://github.com/miracum/recruit/commit/338084f354b0d82eceb8d2a5c069c14b974b9bb1))
* **deps:** update all digest updates ([#598](https://github.com/miracum/recruit/issues/598)) ([1644d71](https://github.com/miracum/recruit/commit/1644d719d4cb4fb81daff5139308e10085de74c1))
* **deps:** update docker.io/trinodb/trino docker tag to v481 ([#600](https://github.com/miracum/recruit/issues/600)) ([9cd69d9](https://github.com/miracum/recruit/commit/9cd69d9450d56acf529cef3b33bf76c1080c452f))
* **deps:** update github-actions ([#607](https://github.com/miracum/recruit/issues/607)) ([d1c4cc2](https://github.com/miracum/recruit/commit/d1c4cc29aa89ba7e9388016a503f819dcf14973d))
* **deps:** upgraded keycloak ([#606](https://github.com/miracum/recruit/issues/606)) ([71e7b11](https://github.com/miracum/recruit/commit/71e7b117adf82ceab66e9420f8d176411d8cc991))

## [10.5.1](https://github.com/miracum/recruit/compare/v10.5.0...v10.5.1) (2026-07-04)


### Bug Fixes

* **deps:** update all non-major dependencies ([#587](https://github.com/miracum/recruit/issues/587)) ([bd23a00](https://github.com/miracum/recruit/commit/bd23a007f336a7608ac44eb79d7b8354d35ba670))
* **deps:** update dependency axios to v1.16.0 [security] ([#580](https://github.com/miracum/recruit/issues/580)) ([274708f](https://github.com/miracum/recruit/commit/274708f97e937447d1ffcbc1dd2ee4075db83a73))
* **deps:** update dependency js-yaml to v4.2.0 [security] ([#584](https://github.com/miracum/recruit/issues/584)) ([790611a](https://github.com/miracum/recruit/commit/790611a0d3a9bf965943cfeedc534493690438dc))
* VueJS v2 -&gt; v3 and Cypress -&gt; Playwright migration ([#592](https://github.com/miracum/recruit/issues/592)) ([43d6d61](https://github.com/miracum/recruit/commit/43d6d61c9f2878e33d0c24135533a1cfef69aea0))


### Miscellaneous Chores

* **deps:** spring boot v4 upgrade ([#596](https://github.com/miracum/recruit/issues/596)) ([8351604](https://github.com/miracum/recruit/commit/83516042ca7d2b9937f1674b585fd90ccee309e4))
* **deps:** update dependency idna to v3.15 [security] ([#576](https://github.com/miracum/recruit/issues/576)) ([3a996d9](https://github.com/miracum/recruit/commit/3a996d9bc81eb2858535a824c512ca62caecef6d))
* **deps:** update dependency pymdown-extensions to v10.21.3 [security] ([#575](https://github.com/miracum/recruit/issues/575)) ([9717352](https://github.com/miracum/recruit/commit/9717352d1f18e037011898d1d4c52756dcb956a9))

## [10.5.0](https://github.com/miracum/recruit/compare/v10.4.5...v10.5.0) (2026-05-14)


### Features

* migrate list module frontend from Vue 2 to Vue 3 ([#554](https://github.com/miracum/recruit/issues/554)) ([a0682a3](https://github.com/miracum/recruit/commit/a0682a3ae4f98f63405fa2f9efd6d243e3a0346d))


### Bug Fixes

* **deps:** update all non-major dependencies ([#487](https://github.com/miracum/recruit/issues/487)) ([218f6bc](https://github.com/miracum/recruit/commit/218f6bc0880811557c3bb9e11ed35149724c2b50))
* **deps:** update dependency axios to v1.15.0 [security] ([#557](https://github.com/miracum/recruit/issues/557)) ([badd899](https://github.com/miracum/recruit/commit/badd899b00168752b5b39fe84f1a474fd764bd6e))
* **deps:** update dependency axios to v1.15.0 [security] ([#564](https://github.com/miracum/recruit/issues/564)) ([5e332b1](https://github.com/miracum/recruit/commit/5e332b13d1a96836404f581687a7cb141348037e))
* **deps:** update dependency axios to v1.15.2 [security] ([#566](https://github.com/miracum/recruit/issues/566)) ([c215989](https://github.com/miracum/recruit/commit/c21598941905a33a1241ead066952a553c6825c2))
* **deps:** update dependency vue-router to v5 ([#544](https://github.com/miracum/recruit/issues/544)) ([bfff633](https://github.com/miracum/recruit/commit/bfff633b267a4cff99920d96edb4dd36d7a8e1b3))
* revert vuejs upgrade ([#560](https://github.com/miracum/recruit/issues/560)) ([6973800](https://github.com/miracum/recruit/commit/6973800c328cb18388e88016de2e72f76450e170))
* Vuejs upgrade fixes ([#559](https://github.com/miracum/recruit/issues/559)) ([9bf7f3d](https://github.com/miracum/recruit/commit/9bf7f3d098d6e74f4e40f04cde5c72c12ce6cc19))


### Miscellaneous Chores

* **deps:** bump pytest ([#571](https://github.com/miracum/recruit/issues/571)) ([e3a2663](https://github.com/miracum/recruit/commit/e3a266346468579482680caa1526fa2f1a19cf47))
* **deps:** update dependency cypress to v15 ([#490](https://github.com/miracum/recruit/issues/490)) ([232b969](https://github.com/miracum/recruit/commit/232b9699e18f8068c6e1f6f0f179240a305ca364))
* **deps:** update dependency pygments to v2.20.0 [security] ([#551](https://github.com/miracum/recruit/issues/551)) ([bae9479](https://github.com/miracum/recruit/commit/bae9479e82669d995b503ea3d7d4a0fcebbf787c))
* **deps:** update dependency pygments to v2.20.0 [security] ([#562](https://github.com/miracum/recruit/issues/562)) ([ebb520d](https://github.com/miracum/recruit/commit/ebb520de6db236d07ef0496a14f439bab6572c13))
* **deps:** update dependency pytest to v9.0.3 [security] ([#553](https://github.com/miracum/recruit/issues/553)) ([0b830cf](https://github.com/miracum/recruit/commit/0b830cfa91b8b06ba23bc8894057ca10fd0813f3))
* **deps:** update dependency pytest to v9.0.3 [security] ([#561](https://github.com/miracum/recruit/issues/561)) ([c67219f](https://github.com/miracum/recruit/commit/c67219f0781221ec55ab51bd6b2ad543080e74e7))
* **deps:** update dependency requests to v2.33.0 [security] ([#550](https://github.com/miracum/recruit/issues/550)) ([321f408](https://github.com/miracum/recruit/commit/321f40844ffbf53d945fda1bf4473b3a288a7496))
* **deps:** update dependency requests to v2.33.0 [security] ([#563](https://github.com/miracum/recruit/issues/563)) ([d3259b0](https://github.com/miracum/recruit/commit/d3259b079e259266219383e79650a80132534ef8))
* **deps:** update dependency urllib3 to v2.7.0 [security] ([#573](https://github.com/miracum/recruit/issues/573)) ([137e3c7](https://github.com/miracum/recruit/commit/137e3c7cf737990954c48253890cf1a4b66b7ffa))
* **deps:** update docker.io/cypress/included docker tag to v15 ([#491](https://github.com/miracum/recruit/issues/491)) ([01f0bc7](https://github.com/miracum/recruit/commit/01f0bc7a0e318f014c5ddbcec3af45858f87ecaf))


### Build

* updated list dockerfile ([#558](https://github.com/miracum/recruit/issues/558)) ([985618f](https://github.com/miracum/recruit/commit/985618fd91124e47a69de9135c996916bd8360c5))


### CI/CD

* switch to standard image build ([#555](https://github.com/miracum/recruit/issues/555)) ([aa0440e](https://github.com/miracum/recruit/commit/aa0440e601a76e1b3571d1115d4fb3152194ed58))

## [10.4.5](https://github.com/miracum/recruit/compare/v10.4.4...v10.4.5) (2026-03-05)


### Bug Fixes

* **deps:** update dependency axios to v1.12.0 [security] ([#464](https://github.com/miracum/recruit/issues/464)) ([4f0f2d4](https://github.com/miracum/recruit/commit/4f0f2d41647eefefeefc8edeb17245729a9b1b07))
* **deps:** update dependency axios to v1.13.5 [security] ([#545](https://github.com/miracum/recruit/issues/545)) ([49e4958](https://github.com/miracum/recruit/commit/49e4958c30dcdabf4663ab017ddeb33e9769d5bb))
* **deps:** update dependency axios to v1.13.5 [security] ([#546](https://github.com/miracum/recruit/issues/546)) ([386fa95](https://github.com/miracum/recruit/commit/386fa95bd6757ff68dc5b2c513f26e6c5d58acda))
* **deps:** update dependency checkstyle to v12 ([#503](https://github.com/miracum/recruit/issues/503)) ([9075011](https://github.com/miracum/recruit/commit/9075011ef8d6e16fcd3017179e76f139a06afc00))
* **deps:** update dependency checkstyle to v13 ([#532](https://github.com/miracum/recruit/issues/532)) ([50a08b1](https://github.com/miracum/recruit/commit/50a08b1192d90fb30beb2166c0811a63714fe947))
* **deps:** update dependency com.approvaltests:approvaltests to v26 ([#533](https://github.com/miracum/recruit/issues/533)) ([82693ab](https://github.com/miracum/recruit/commit/82693ab70a50c50feb9b81ab7c392bd7db50d7d4))
* **deps:** update dependency com.approvaltests:approvaltests to v29 ([#543](https://github.com/miracum/recruit/issues/543)) ([ee32dfa](https://github.com/miracum/recruit/commit/ee32dfa79d8c189c2370c0464de3f6beb0c98a3a))
* **deps:** update dependency io.trino:trino-jdbc to v478 ([#504](https://github.com/miracum/recruit/issues/504)) ([770d291](https://github.com/miracum/recruit/commit/770d291160974a9450b662f7499ce19c4cbf14dd))
* **deps:** update dependency io.trino:trino-jdbc to v479 ([#534](https://github.com/miracum/recruit/issues/534)) ([469a208](https://github.com/miracum/recruit/commit/469a208ebc89ff88ed340cf3e4de253f524fb138))
* **deps:** update dependency js-yaml to v4.1.1 [security] ([#519](https://github.com/miracum/recruit/issues/519)) ([a476676](https://github.com/miracum/recruit/commit/a476676fa8d86ef2440efca7993dc665032c0bcf))
* **deps:** update dependency net.logstash.logback:logstash-logback-encoder to v9 ([#505](https://github.com/miracum/recruit/issues/505)) ([aec3ac5](https://github.com/miracum/recruit/commit/aec3ac5b546226e259eebf5059cebf039bdc085e))
* **deps:** update dependency pino to v10 ([#506](https://github.com/miracum/recruit/issues/506)) ([b0e206e](https://github.com/miracum/recruit/commit/b0e206ec071b48c1b0b89c3c09ea7501598a31f8))
* **deps:** update dependency pino-http to v11 ([#507](https://github.com/miracum/recruit/issues/507)) ([f95bcf9](https://github.com/miracum/recruit/commit/f95bcf95c4114b51766c89c49f8c58be7c4bf511))
* **deps:** update dependency retry-axios to v4 ([#508](https://github.com/miracum/recruit/issues/508)) ([eced221](https://github.com/miracum/recruit/commit/eced2216a8bb1e8b1c9c3a672831ad42db1eb664))


### Miscellaneous Chores

* **deps:** aggregated dep updates and maintenance ([#522](https://github.com/miracum/recruit/issues/522)) ([2c11876](https://github.com/miracum/recruit/commit/2c118760006e85eadb5515226ae9eef424e3bde0))
* **deps:** bump @cypress/request ([#510](https://github.com/miracum/recruit/issues/510)) ([0f7c0c9](https://github.com/miracum/recruit/commit/0f7c0c96412413062359d2ed21d8df1048eaa255))
* **deps:** update all digest updates ([#486](https://github.com/miracum/recruit/issues/486)) ([d8e98fb](https://github.com/miracum/recruit/commit/d8e98fbd821f31d342e12f38d430e8d5332fb579))
* **deps:** update all digest updates ([#497](https://github.com/miracum/recruit/issues/497)) ([21d8fb9](https://github.com/miracum/recruit/commit/21d8fb9ac8b7b5ef09c9b7b7bbd89db7ebd678a8))
* **deps:** update all digest updates ([#513](https://github.com/miracum/recruit/issues/513)) ([8fb9d3a](https://github.com/miracum/recruit/commit/8fb9d3a9910039c0d4da3a0b5035560efcf58f72))
* **deps:** update all digest updates ([#526](https://github.com/miracum/recruit/issues/526)) ([431d839](https://github.com/miracum/recruit/commit/431d8398ac5445697477ecf050344812bbd48b75))
* **deps:** update all digest updates ([#539](https://github.com/miracum/recruit/issues/539)) ([4c1bf65](https://github.com/miracum/recruit/commit/4c1bf65c78ed9048b49fd7f4a39e5efacfe4ba55))
* **deps:** update dependency backrefs to v6 ([#489](https://github.com/miracum/recruit/issues/489)) ([34e7f41](https://github.com/miracum/recruit/commit/34e7f41dbe5fde9115578c9e47f66b6f940d94e8))
* **deps:** update dependency certifi to v2026 ([#528](https://github.com/miracum/recruit/issues/528)) ([9d404f0](https://github.com/miracum/recruit/commit/9d404f0d1fb8d30ab87437908c8f87ae46977679))
* **deps:** update dependency hl7.fhir.r4 to v6 ([#499](https://github.com/miracum/recruit/issues/499)) ([49429b8](https://github.com/miracum/recruit/commit/49429b8f1739e849e8f9cef0177de4b1316c1164))
* **deps:** update dependency packaging to v26 ([#529](https://github.com/miracum/recruit/issues/529)) ([fa51f3a](https://github.com/miracum/recruit/commit/fa51f3aabe0391f86aa9a4db7c6abf414eb29527))
* **deps:** update dependency pathspec to v1 ([#530](https://github.com/miracum/recruit/issues/530)) ([0ce124b](https://github.com/miracum/recruit/commit/0ce124b7dafbeeb88bf3d7d02d5b913bd2dbaaa3))
* **deps:** update dependency pytest to v9 ([#516](https://github.com/miracum/recruit/issues/516)) ([83d4eed](https://github.com/miracum/recruit/commit/83d4eed17fd56e108c06e24eea9d423bf64c3eec))
* **deps:** update dependency urllib3 to v2.6.0 [security] ([#521](https://github.com/miracum/recruit/issues/521)) ([bd770b7](https://github.com/miracum/recruit/commit/bd770b77b36928d6f1d09c298bccb3248893699f))
* **deps:** update dependency urllib3 to v2.6.3 [security] ([#525](https://github.com/miracum/recruit/issues/525)) ([f437987](https://github.com/miracum/recruit/commit/f437987a0daa7922c5454318f89fe9045501041e))
* **deps:** update docker.io/trinodb/trino docker tag to v478 ([#500](https://github.com/miracum/recruit/issues/500)) ([e83f9f5](https://github.com/miracum/recruit/commit/e83f9f50c8f74cc20a4b2ea44bbdb72922558fa4))
* **deps:** update docker.io/trinodb/trino docker tag to v479 ([#531](https://github.com/miracum/recruit/issues/531)) ([4501d46](https://github.com/miracum/recruit/commit/4501d46d60f252198f6a6b2784f409047a00a781))
* **deps:** update github-actions ([#488](https://github.com/miracum/recruit/issues/488)) ([6018f9e](https://github.com/miracum/recruit/commit/6018f9eaf0d544f2f9cab74c4ade84d169029699))
* **deps:** update github-actions ([#498](https://github.com/miracum/recruit/issues/498)) ([fbc0409](https://github.com/miracum/recruit/commit/fbc04090a9b2419fe0a5892fc993f2ae6aecf718))
* **deps:** update github-actions ([#501](https://github.com/miracum/recruit/issues/501)) ([227e1cc](https://github.com/miracum/recruit/commit/227e1cc16c6df2daf7db6a14b8c786bf9a353f0a))
* **deps:** update github-actions ([#509](https://github.com/miracum/recruit/issues/509)) ([26a6288](https://github.com/miracum/recruit/commit/26a6288e7c18289ed3b337f95e09e0d2cfcdb11b))
* **deps:** update github-actions ([#514](https://github.com/miracum/recruit/issues/514)) ([2d065f0](https://github.com/miracum/recruit/commit/2d065f0032125a2991b541a1e936272cb82849b8))
* **deps:** update github-actions ([#515](https://github.com/miracum/recruit/issues/515)) ([07fb2cc](https://github.com/miracum/recruit/commit/07fb2cca041b30d43d4831a1cbfaf116f26c9577))
* **deps:** update github-actions ([#527](https://github.com/miracum/recruit/issues/527)) ([30b044e](https://github.com/miracum/recruit/commit/30b044e64fb5ce504e7d68d70f431cc9ae47cc00))
* **deps:** update github-actions ([#540](https://github.com/miracum/recruit/issues/540)) ([2fae386](https://github.com/miracum/recruit/commit/2fae386309611b3885bcbd3db571290ebb469609))
* **deps:** update github-actions ([#542](https://github.com/miracum/recruit/issues/542)) ([c248a82](https://github.com/miracum/recruit/commit/c248a829acd8a418e7d6db65d9dee1f2fbf880fd))

## [10.4.4](https://github.com/miracum/recruit/compare/v10.4.3...v10.4.4) (2025-09-27)


### Bug Fixes

* **deps:** update all non-major dependencies ([#477](https://github.com/miracum/recruit/issues/477)) ([1fd389f](https://github.com/miracum/recruit/commit/1fd389f3b1bedf3cbaa3612a19351bbf98a27a54))
* **deps:** update dependency com.diffplug.spotless:spotless-plugin-gradle to v8 ([#479](https://github.com/miracum/recruit/issues/479)) ([08d02d8](https://github.com/miracum/recruit/commit/08d02d84cf1e5c263e07f9165f23cd39d7eec9b7))
* **deps:** update dependency io.freefair.gradle:lombok-plugin to v9 ([#483](https://github.com/miracum/recruit/issues/483)) ([8300197](https://github.com/miracum/recruit/commit/8300197f049afa3a170a57e1cddc0ec62af92c04))
* **deps:** update dependency io.trino:trino-jdbc to v477 ([#484](https://github.com/miracum/recruit/issues/484)) ([f126067](https://github.com/miracum/recruit/commit/f1260679723217980721c507743715dcf1ca4b76))


### Miscellaneous Chores

* **deps:** update actions/cache action to v4.3.0 ([#476](https://github.com/miracum/recruit/issues/476)) ([5686a1a](https://github.com/miracum/recruit/commit/5686a1a232113014d0c98be39ab6e9820dedc48b))
* **deps:** update all digest updates ([#475](https://github.com/miracum/recruit/issues/475)) ([a00a8bf](https://github.com/miracum/recruit/commit/a00a8bfd3dcf5fa96b9bfadfda1f3f610b7a23c6))
* **deps:** update docker.io/library/postgres docker tag to v18 ([#481](https://github.com/miracum/recruit/issues/481)) ([c139c59](https://github.com/miracum/recruit/commit/c139c59e07d05427e4f73e60ff53f486a990715e))
* **deps:** update docker.io/trinodb/trino docker tag to v477 ([#482](https://github.com/miracum/recruit/issues/482)) ([ced04af](https://github.com/miracum/recruit/commit/ced04af598bc4d5baa8f82c710a6a3d557f04b90))
* **deps:** update gradle to v9 ([#478](https://github.com/miracum/recruit/issues/478)) ([ac22b69](https://github.com/miracum/recruit/commit/ac22b69fcfcb78130f841dfd1cf9dd48bc3d7cce))

## [10.4.3](https://github.com/miracum/recruit/compare/v10.4.2...v10.4.3) (2025-09-24)


### Bug Fixes

* **deps:** update dependency checkstyle to v11 ([#472](https://github.com/miracum/recruit/issues/472)) ([cf5718f](https://github.com/miracum/recruit/commit/cf5718fe507f7974e1ffa9f158caab712896f34c))
* migrate away from bitnami images ([#468](https://github.com/miracum/recruit/issues/468)) ([c513715](https://github.com/miracum/recruit/commit/c513715d790322f6c8a8810e3719d625ffd0cfb8))


### Miscellaneous Chores

* **deps:** refresh pip-compile outputs ([#462](https://github.com/miracum/recruit/issues/462)) ([04b24d3](https://github.com/miracum/recruit/commit/04b24d3f4bafffd97f7c0e2d90047471e7cfe396))
* **deps:** refresh pip-compile outputs ([#463](https://github.com/miracum/recruit/issues/463)) ([9594e49](https://github.com/miracum/recruit/commit/9594e490a9640d738899b552d435809f844b8ae5))
* **deps:** refresh pip-compile outputs ([#467](https://github.com/miracum/recruit/issues/467)) ([4483615](https://github.com/miracum/recruit/commit/44836152a413f4887a2d2b12650a8b795b27cb1d))
* **deps:** update all digest updates ([#459](https://github.com/miracum/recruit/issues/459)) ([a65f56d](https://github.com/miracum/recruit/commit/a65f56dd46e52a31c8b561a3914d521293cc68a8))
* **deps:** update all digest updates ([#465](https://github.com/miracum/recruit/issues/465)) ([edbbb06](https://github.com/miracum/recruit/commit/edbbb06d6b9c9bba4971628361c6d02e70da215a))
* **deps:** update docker.io/library/postgres docker tag to v17 ([#470](https://github.com/miracum/recruit/issues/470)) ([e1fc5c3](https://github.com/miracum/recruit/commit/e1fc5c3705d3865cf2a8563479987e56ebca1d27))
* **deps:** update github-actions ([#460](https://github.com/miracum/recruit/issues/460)) ([e8020ac](https://github.com/miracum/recruit/commit/e8020acf8046b1cb35d0b4bcbeb2c28119c43bac))
* **deps:** update github-actions ([#466](https://github.com/miracum/recruit/issues/466)) ([baf111f](https://github.com/miracum/recruit/commit/baf111ff820cd949aa323223216880d57ebb3b7f))
* **deps:** update github-actions ([#469](https://github.com/miracum/recruit/issues/469)) ([69a106d](https://github.com/miracum/recruit/commit/69a106d1b0f6ed2e8d91f8da1369d1a19d553725))
* **deps:** update github-actions ([#471](https://github.com/miracum/recruit/issues/471)) ([6a6eff0](https://github.com/miracum/recruit/commit/6a6eff0a8ed5dd765d2d8d972eab5fa3046934d4))
* **deps:** update gradle to v9 ([#473](https://github.com/miracum/recruit/issues/473)) ([5b38ba5](https://github.com/miracum/recruit/commit/5b38ba522d0d50e7a7c1cf5a3c3384393f0b5b7d))


### CI/CD

* fixed release please ([#474](https://github.com/miracum/recruit/issues/474)) ([52da2c6](https://github.com/miracum/recruit/commit/52da2c6e7a0ee6229a7427bbe6541b21ea76ab87))

## [10.4.2](https://github.com/miracum/recruit/compare/v10.4.1...v10.4.2) (2025-07-26)


### Bug Fixes

* **deps:** update all non-major dependencies ([#453](https://github.com/miracum/recruit/issues/453)) ([b3ce120](https://github.com/miracum/recruit/commit/b3ce1208e636dea015fe81d773058824dc42b9ed))
* **deps:** update dependency com.approvaltests:approvaltests to v25 ([#454](https://github.com/miracum/recruit/issues/454)) ([295eeea](https://github.com/miracum/recruit/commit/295eeea49a11a176f5ad748b3638684a0eb1ae20))
* **deps:** update dependency com.squareup.okhttp3:okhttp to v5 ([#455](https://github.com/miracum/recruit/issues/455)) ([ec2a858](https://github.com/miracum/recruit/commit/ec2a8584d5ef8911f4ab94777492cd73803b545a))


### Miscellaneous Chores

* **deps:** update all digest updates ([#449](https://github.com/miracum/recruit/issues/449)) ([603912d](https://github.com/miracum/recruit/commit/603912d448c424ab51ff097afb5c9bd25c9355ae))
* **deps:** update all digest updates ([#451](https://github.com/miracum/recruit/issues/451)) ([211b94a](https://github.com/miracum/recruit/commit/211b94ab962bce63624bd3754dc6896fff5d7e64))
* **deps:** update all non-major dependencies ([#445](https://github.com/miracum/recruit/issues/445)) ([487723c](https://github.com/miracum/recruit/commit/487723c6da474980249aeb28b21c49dac43d9049))
* **deps:** update dependency urllib3 to v2.5.0 [security] ([#448](https://github.com/miracum/recruit/issues/448)) ([6c883aa](https://github.com/miracum/recruit/commit/6c883aa7a4960a48af587a650eb2e1c2d511334d))
* **deps:** update docker.io/library/python:3.13.5-slim-bookworm docker digest to 4c2cf99 ([#457](https://github.com/miracum/recruit/issues/457)) ([1995f9d](https://github.com/miracum/recruit/commit/1995f9d3e97317a8d23092facaa437ef0d18bfe3))
* **deps:** update github-actions ([#450](https://github.com/miracum/recruit/issues/450)) ([4d0a888](https://github.com/miracum/recruit/commit/4d0a8880f6b4a9872e6e4a89b3057437e1a6c30a))
* **deps:** update github-actions ([#452](https://github.com/miracum/recruit/issues/452)) ([e8c9aa4](https://github.com/miracum/recruit/commit/e8c9aa42e487be2ac31bc3bf7a62a7894937a0b1))
* **deps:** update github-actions ([#458](https://github.com/miracum/recruit/issues/458)) ([5558755](https://github.com/miracum/recruit/commit/5558755c7b83af5b025da80bc8cc29b3faf9229b))

## [10.4.1](https://github.com/miracum/recruit/compare/v10.4.0...v10.4.1) (2025-06-15)


### Bug Fixes

* **deps:** update all non-major dependencies ([#421](https://github.com/miracum/recruit/issues/421)) ([b1db5bd](https://github.com/miracum/recruit/commit/b1db5bd36fd2b4fc71fc901914738a3186047d7c))
* **deps:** update all non-major dependencies ([#427](https://github.com/miracum/recruit/issues/427)) ([e5f69f4](https://github.com/miracum/recruit/commit/e5f69f43d6728cad8a0dbb62d5b29ce960dac092))
* **deps:** update all non-major dependencies ([#432](https://github.com/miracum/recruit/issues/432)) ([5c93d60](https://github.com/miracum/recruit/commit/5c93d60150520983bbd267692186eb22a998b80a))
* **deps:** update all non-major dependencies ([#435](https://github.com/miracum/recruit/issues/435)) ([d07bddc](https://github.com/miracum/recruit/commit/d07bddc4e8bd1a560ac8d22e515761e4a9516a4a))
* **deps:** update dependency fhirpath to v4 ([#431](https://github.com/miracum/recruit/issues/431)) ([ad4bef5](https://github.com/miracum/recruit/commit/ad4bef51abd9a92344bb110139788f11f22357fb))
* **deps:** update dependency http-proxy-middleware to v3 [security] ([#415](https://github.com/miracum/recruit/issues/415)) ([59d6b37](https://github.com/miracum/recruit/commit/59d6b370f902fa32d2765594965b92caf9496eb9))
* **deps:** update dependency io.trino:trino-jdbc to v475 ([#420](https://github.com/miracum/recruit/issues/420)) ([fa4cc6e](https://github.com/miracum/recruit/commit/fa4cc6e851bca5d247a41f6942f7e34aedb7080d))
* **deps:** update dependency io.trino:trino-jdbc to v476 ([#443](https://github.com/miracum/recruit/issues/443)) ([b551354](https://github.com/miracum/recruit/commit/b551354233a086179f33a00803843027fabeefcb))
* pinned deps ([#444](https://github.com/miracum/recruit/issues/444)) ([0a9b1a3](https://github.com/miracum/recruit/commit/0a9b1a3c240966a3eef0554588d24ccbe65e4495))


### Documentation

* added citation file ([95b25e9](https://github.com/miracum/recruit/commit/95b25e9d86bbd7b32848e2fa0852f7f542bc44fa))


### Miscellaneous Chores

* **config:** migrate renovate config ([#428](https://github.com/miracum/recruit/issues/428)) ([72203a0](https://github.com/miracum/recruit/commit/72203a0790000d5bd989b36436dd6b57925c5145))
* **deps:** refresh pip-compile outputs ([#414](https://github.com/miracum/recruit/issues/414)) ([bd36f82](https://github.com/miracum/recruit/commit/bd36f829eacc12e6b37df99d9fc333d3acf421a9))
* **deps:** refresh pip-compile outputs ([#422](https://github.com/miracum/recruit/issues/422)) ([9494182](https://github.com/miracum/recruit/commit/949418283ad77b817453046d93168920cfb86e16))
* **deps:** refresh pip-compile outputs ([#425](https://github.com/miracum/recruit/issues/425)) ([09d9b86](https://github.com/miracum/recruit/commit/09d9b86c026ea526336be21346c0ec6564206dee))
* **deps:** update all digest updates ([#416](https://github.com/miracum/recruit/issues/416)) ([4173be2](https://github.com/miracum/recruit/commit/4173be266f71a3cd8c449a9098f1e6611c8af687))
* **deps:** update all digest updates ([#423](https://github.com/miracum/recruit/issues/423)) ([84f4fa4](https://github.com/miracum/recruit/commit/84f4fa46ab6d7bcb361d8ea9ed44db6083bc8b33))
* **deps:** update all digest updates ([#429](https://github.com/miracum/recruit/issues/429)) ([8765e1c](https://github.com/miracum/recruit/commit/8765e1c070563c38ff987b49da6a30a45377179f))
* **deps:** update all digest updates ([#433](https://github.com/miracum/recruit/issues/433)) ([5d48a9e](https://github.com/miracum/recruit/commit/5d48a9e082f83a8c0c659c38bea62256b2c8f550))
* **deps:** update all digest updates ([#440](https://github.com/miracum/recruit/issues/440)) ([f083d04](https://github.com/miracum/recruit/commit/f083d04781c334c7ff5b9021d05a21ac61fef2e9))
* **deps:** update dependency csharpier to v1 ([#418](https://github.com/miracum/recruit/issues/418)) ([61832c9](https://github.com/miracum/recruit/commit/61832c9de8e2e8e3ec5793f415e4aa1513a68112))
* **deps:** update dependency requests to v2.32.4 [security] ([#439](https://github.com/miracum/recruit/issues/439)) ([8105526](https://github.com/miracum/recruit/commit/8105526e2ae928028df7964e00ad7af36291119b))
* **deps:** update docker.io/bitnami/minio:2025.3.12 docker digest to 31d778a ([#409](https://github.com/miracum/recruit/issues/409)) ([8a6bb94](https://github.com/miracum/recruit/commit/8a6bb94310f3e2ddd93949306e79539c3f13ead2))
* **deps:** update docker.io/curlimages/curl:8.12.0 docker digest to 3dfa70a ([#410](https://github.com/miracum/recruit/issues/410)) ([6424e85](https://github.com/miracum/recruit/commit/6424e854d2e322fa75ada8bfc139e626565d9c6a))
* **deps:** update docker.io/trinodb/trino docker tag to v475 ([#419](https://github.com/miracum/recruit/issues/419)) ([f6c9f82](https://github.com/miracum/recruit/commit/f6c9f8250f800040cad16b291f856970889b6ec3))
* **deps:** update docker.io/trinodb/trino docker tag to v476 ([#442](https://github.com/miracum/recruit/issues/442)) ([85e80b9](https://github.com/miracum/recruit/commit/85e80b964aeb31501b34c1fe98d06b161d44f738))
* **deps:** update gcr.io/distroless/java21-debian12:nonroot docker digest to 8530efa ([#411](https://github.com/miracum/recruit/issues/411)) ([5611b62](https://github.com/miracum/recruit/commit/5611b627621cbeb4cfd33672373128c705737f0c))
* **deps:** update github-actions ([#417](https://github.com/miracum/recruit/issues/417)) ([d809115](https://github.com/miracum/recruit/commit/d80911571b9fd3428209a75798b6d4a4541871af))
* **deps:** update github-actions ([#424](https://github.com/miracum/recruit/issues/424)) ([6b7e0df](https://github.com/miracum/recruit/commit/6b7e0df168b645113a430b85dbc6bd8d5c07b442))
* **deps:** update github-actions ([#426](https://github.com/miracum/recruit/issues/426)) ([6d72b5a](https://github.com/miracum/recruit/commit/6d72b5a3fff9b0554a5e275f228f87c2a610fd60))
* **deps:** update github-actions ([#430](https://github.com/miracum/recruit/issues/430)) ([6c4955d](https://github.com/miracum/recruit/commit/6c4955deb57913e2f096c3b0c3aa6b31ba37bd3e))
* **deps:** update github-actions ([#434](https://github.com/miracum/recruit/issues/434)) ([7a03e38](https://github.com/miracum/recruit/commit/7a03e3896cb87927d9acdb276b2bfeef538e359a))
* **deps:** update github-actions ([#441](https://github.com/miracum/recruit/issues/441)) ([990c68a](https://github.com/miracum/recruit/commit/990c68afd8a31748f322934c9863d063ac0a73fb))
* **helm:** reset Chart.yaml changelog annotations ([e4b980b](https://github.com/miracum/recruit/commit/e4b980b01d100a15be66416b6ac1a4787972508b))
* re-formatted Chart.yaml ([89dec37](https://github.com/miracum/recruit/commit/89dec37612e57326ca6ea712468f6bd1708adb3f))
* **renovate:** group:allDigest ([9e5e048](https://github.com/miracum/recruit/commit/9e5e048d5cfd10dd60c7d193c52be52462d486c5))

## [10.4.0](https://github.com/miracum/recruit/compare/v10.3.0...v10.4.0) (2025-03-27)


### Features

* added config for upsert instead of conditional create to support Blaze ([#407](https://github.com/miracum/recruit/issues/407)) ([ab9d8fe](https://github.com/miracum/recruit/commit/ab9d8fec3abbb96ad95f967d639d636dddce2c23))


### Bug Fixes

* resource presets and pdb config ([#406](https://github.com/miracum/recruit/issues/406)) ([7c85a5d](https://github.com/miracum/recruit/commit/7c85a5d09beeba39d00e164664ef67b617f6fb5b))


### Miscellaneous Chores

* **helm:** reset Chart.yaml changelog annotations ([112453d](https://github.com/miracum/recruit/commit/112453d07bdedc0d9be6ea9d03fe3b8f6910300a))

## [10.3.0](https://github.com/miracum/recruit/compare/v10.2.1...v10.3.0) (2025-03-24)


### Features

* **helm:** support for extra volume (mounts) ([#404](https://github.com/miracum/recruit/issues/404)) ([2c762e1](https://github.com/miracum/recruit/commit/2c762e14d7ed37d78040758ef6a83c03e3c27394))


### Miscellaneous Chores

* **helm:** reset Chart.yaml changelog annotations ([c63c31b](https://github.com/miracum/recruit/commit/c63c31bace18bdd32fe730948d9533167ab7200f))

## [10.2.1](https://github.com/miracum/recruit/compare/v10.2.0...v10.2.1) (2025-03-24)


### Bug Fixes

* **ci:** ignore e2e failure temporarily ([bd3521c](https://github.com/miracum/recruit/commit/bd3521c8b6751d303b5cc3b21f00f253fa9dd24d))

## [10.2.0](https://github.com/miracum/recruit/compare/v10.1.12...v10.2.0) (2025-03-23)


### Features

* initial support for querying FHIR resources directly ([#401](https://github.com/miracum/recruit/issues/401)) ([5d06207](https://github.com/miracum/recruit/commit/5d062079a37d682c7da4ad5a71ef774ad040c334))


### Bug Fixes

* **deps:** update dependency axios to v1.7.4 [security] ([#347](https://github.com/miracum/recruit/issues/347)) ([b99771f](https://github.com/miracum/recruit/commit/b99771f1a3266f472aff81de5744fcd754d4ad99))
* **deps:** update dependency ca.uhn.hapi.fhir:hapi-fhir-base to v8 ([#385](https://github.com/miracum/recruit/issues/385)) ([b81c66b](https://github.com/miracum/recruit/commit/b81c66b28cc38ef6ed3cdd96c2448dcfa71abaf3))
* **deps:** update dependency ca.uhn.hapi.fhir:hapi-fhir-client to v8 ([#386](https://github.com/miracum/recruit/issues/386)) ([fcc17ea](https://github.com/miracum/recruit/commit/fcc17ea3aac6e59b1ac9663376d2cd69da9e33ea))
* **deps:** update dependency ca.uhn.hapi.fhir:hapi-fhir-client-okhttp to v8 ([#387](https://github.com/miracum/recruit/issues/387)) ([4dee23d](https://github.com/miracum/recruit/commit/4dee23d2c6353f1178f642505b65c95c03feb347))
* **deps:** update dependency com.approvaltests:approvaltests to v24 ([#363](https://github.com/miracum/recruit/issues/363)) ([962553e](https://github.com/miracum/recruit/commit/962553eacf65ebb10c07963f99cd8f5b0b2fc1d7))
* **deps:** update dependency com.diffplug.spotless:spotless-plugin-gradle to v7 ([#389](https://github.com/miracum/recruit/issues/389)) ([5be7a86](https://github.com/miracum/recruit/commit/5be7a8691e97da274d9a787f342716b9499ac129))
* **deps:** update dependency express to v4.20.0 [security] ([#353](https://github.com/miracum/recruit/issues/353)) ([92d221f](https://github.com/miracum/recruit/commit/92d221f7547d56a23bea66b1ec651bf3f52f41ed))
* **deps:** update dependency express-bearer-token to v3 ([#390](https://github.com/miracum/recruit/issues/390)) ([4ae7320](https://github.com/miracum/recruit/commit/4ae73206b9d137b80ebb6dd4fed20bc6cdba7e99))
* **deps:** update dependency express-prom-bundle to v8 ([#364](https://github.com/miracum/recruit/issues/364)) ([a979b0e](https://github.com/miracum/recruit/commit/a979b0eb5323a7e9ac53bc043a2f1a8549d76058))
* **deps:** update dependency fhirpath to v3.18.0 ([#383](https://github.com/miracum/recruit/issues/383)) ([fa9e0f5](https://github.com/miracum/recruit/commit/fa9e0f5f5fdd25b546b2004ea06c62c413529485))
* **deps:** update dependency helmet to v8 ([#365](https://github.com/miracum/recruit/issues/365)) ([9518651](https://github.com/miracum/recruit/commit/951865184438d9f242aead47583b1a4e26762986))
* **deps:** update dependency net.logstash.logback:logstash-logback-encoder to v8 ([#366](https://github.com/miracum/recruit/issues/366)) ([4d3b816](https://github.com/miracum/recruit/commit/4d3b81631ea0dbde373ce57755148de103ed48cb))
* **deps:** update opentelemetry-js monorepo to v2 ([#398](https://github.com/miracum/recruit/issues/398)) ([c6b7521](https://github.com/miracum/recruit/commit/c6b7521357fabc0d286b989616386608983de709))


### Documentation

* minor maintenance ([#368](https://github.com/miracum/recruit/issues/368)) ([ed788b4](https://github.com/miracum/recruit/commit/ed788b4dc4f94d347063841a228ff74aa8247596))


### Miscellaneous Chores

* **config:** migrate config .renovaterc.json ([#345](https://github.com/miracum/recruit/issues/345)) ([9b695df](https://github.com/miracum/recruit/commit/9b695dff640c9c212bb661af5067bdcae607de23))
* **deps:** aggregated dependency updates ([#382](https://github.com/miracum/recruit/issues/382)) ([9847737](https://github.com/miracum/recruit/commit/98477376f47fb0af2b3cbf493f8765599e893e2f))
* **deps:** refresh pip-compile outputs ([#327](https://github.com/miracum/recruit/issues/327)) ([993d001](https://github.com/miracum/recruit/commit/993d001450edec014899e7acb5cc332ad8f039e2))
* **deps:** refresh pip-compile outputs ([#329](https://github.com/miracum/recruit/issues/329)) ([cd3b2ef](https://github.com/miracum/recruit/commit/cd3b2efab23e845ee9e709252f8e031b5b969f10))
* **deps:** refresh pip-compile outputs ([#344](https://github.com/miracum/recruit/issues/344)) ([81cd95b](https://github.com/miracum/recruit/commit/81cd95b49f3f5211f58e5261b84d6d9a9ae16ac9))
* **deps:** refresh pip-compile outputs ([#346](https://github.com/miracum/recruit/issues/346)) ([8260058](https://github.com/miracum/recruit/commit/8260058e9edceb37f2277643fd8a633adb752e77))
* **deps:** refresh pip-compile outputs ([#348](https://github.com/miracum/recruit/issues/348)) ([864d134](https://github.com/miracum/recruit/commit/864d134f1acf8a70677f5c4f9446df3c902fad49))
* **deps:** refresh pip-compile outputs ([#352](https://github.com/miracum/recruit/issues/352)) ([cf6af79](https://github.com/miracum/recruit/commit/cf6af79d1b7e508a8d6cee9f75e53fd27622151b))
* **deps:** refresh pip-compile outputs ([#359](https://github.com/miracum/recruit/issues/359)) ([2a14ef3](https://github.com/miracum/recruit/commit/2a14ef3407d81e14ca737853ee851a9cbac30b00))
* **deps:** refresh pip-compile outputs ([#371](https://github.com/miracum/recruit/issues/371)) ([698b164](https://github.com/miracum/recruit/commit/698b1641523217be5e1dcd08d2d1b25fe923e719))
* **deps:** refresh pip-compile outputs ([#373](https://github.com/miracum/recruit/issues/373)) ([ed757e9](https://github.com/miracum/recruit/commit/ed757e99f45f87d95101e5157beb9600b57a84e6))
* **deps:** refresh pip-compile outputs ([#399](https://github.com/miracum/recruit/issues/399)) ([02b0fbf](https://github.com/miracum/recruit/commit/02b0fbf758d77d061b79baa7c5455705b51ba8ce))
* **deps:** update all non-major dependencies ([#339](https://github.com/miracum/recruit/issues/339)) ([8a17429](https://github.com/miracum/recruit/commit/8a17429569d3f5f9314b6823ab7b8339d41c0c39))
* **deps:** update all non-major dependencies ([#367](https://github.com/miracum/recruit/issues/367)) ([6033a6f](https://github.com/miracum/recruit/commit/6033a6f4ba850876dcae5a2cbce4669774c69b34))
* **deps:** update all non-major dependencies ([#372](https://github.com/miracum/recruit/issues/372)) ([c0deda5](https://github.com/miracum/recruit/commit/c0deda583219682fd3a8815e7f1ded8b90c87495))
* **deps:** update dependency certifi to v2024.7.4 [security] ([#333](https://github.com/miracum/recruit/issues/333)) ([24afd8c](https://github.com/miracum/recruit/commit/24afd8ccd8407153762b8094d6192fff877d0f26))
* **deps:** update dependency cypress to v13 ([#324](https://github.com/miracum/recruit/issues/324)) ([a5212f4](https://github.com/miracum/recruit/commit/a5212f4827b0515681479b57135071b794eb951a))
* **deps:** update dependency sass-loader to v16 ([#397](https://github.com/miracum/recruit/issues/397)) ([9ac98d6](https://github.com/miracum/recruit/commit/9ac98d6bc5c202228e08a94e4c07076805c45f48))
* **deps:** update dependency urllib3 to v2.2.2 [security] ([#328](https://github.com/miracum/recruit/issues/328)) ([b2c31db](https://github.com/miracum/recruit/commit/b2c31dbcc9653e09c466d679b1a31aa2516101a6))
* **deps:** update docker.io/bitnami/kubectl:1.30.3 docker digest to fc6e485 ([#349](https://github.com/miracum/recruit/issues/349)) ([08408ab](https://github.com/miracum/recruit/commit/08408ab9d442d49c1ac6709e7e7230d1ef73fdee))
* **deps:** update docker.io/cypress/included docker tag to v14 ([#395](https://github.com/miracum/recruit/issues/395)) ([d414210](https://github.com/miracum/recruit/commit/d414210c4c9bc01fdd088e0a2b36f7ee6e6a1aa5))
* **deps:** update docker.io/cypress/included:13.11.0 docker digest to 8b88199 ([#330](https://github.com/miracum/recruit/issues/330)) ([48ced9c](https://github.com/miracum/recruit/commit/48ced9c703888ab3bff71761f8853e399c69b8a4))
* **deps:** update docker.io/hapiproject/hapi docker tag to v8 ([#384](https://github.com/miracum/recruit/issues/384)) ([315ad63](https://github.com/miracum/recruit/commit/315ad631f7ee0ad605e81cefb9adfdd2507ab2d9))
* **deps:** update docker.io/library/gradle:8.8.0-jdk21 docker digest to 62c8919 ([#334](https://github.com/miracum/recruit/issues/334)) ([6004ad8](https://github.com/miracum/recruit/commit/6004ad8a5bfd763fea910bdb1900280cf4f160d6))
* **deps:** update docker.io/library/gradle:8.8.0-jdk21 docker digest to ea95b17 ([#331](https://github.com/miracum/recruit/issues/331)) ([0172bd1](https://github.com/miracum/recruit/commit/0172bd15322f46afdd5c045791504edd61bda088))
* **deps:** update docker.io/library/python:3.12.4-alpine docker digest to 63094ab ([#350](https://github.com/miracum/recruit/issues/350)) ([39fcb45](https://github.com/miracum/recruit/commit/39fcb4563dbb0b1e5eb4386266cdfed17cf2d448))
* **deps:** update docker.io/library/traefik docker tag to v3 ([#325](https://github.com/miracum/recruit/issues/325)) ([7319a4f](https://github.com/miracum/recruit/commit/7319a4f63492363173cae744544bc588a8495836))
* **deps:** update gcr.io/distroless/java21-debian12:nonroot docker digest to 2985410 ([#354](https://github.com/miracum/recruit/issues/354)) ([6cc3099](https://github.com/miracum/recruit/commit/6cc3099e10e91445f5e18303825af947d77862b7))
* **deps:** update gcr.io/distroless/java21-debian12:nonroot docker digest to 5723ccd ([#335](https://github.com/miracum/recruit/issues/335)) ([df1c90a](https://github.com/miracum/recruit/commit/df1c90a8b6ba14b5d1e11eee5caf9912c8da0dcd))
* **deps:** update gcr.io/distroless/java21-debian12:nonroot docker digest to c558ed3 ([#351](https://github.com/miracum/recruit/issues/351)) ([0c0c662](https://github.com/miracum/recruit/commit/0c0c662266a5ee4af9f7b6afd69fe5bd99c74900))
* **deps:** update gcr.io/distroless/nodejs22-debian12:nonroot docker digest to 0791089 ([#342](https://github.com/miracum/recruit/issues/342)) ([e18f477](https://github.com/miracum/recruit/commit/e18f477224992b42f7436e7c3d4a4ec758923e3c))
* **deps:** update gcr.io/distroless/nodejs22-debian12:nonroot docker digest to 9f0d01f ([#355](https://github.com/miracum/recruit/issues/355)) ([78b9874](https://github.com/miracum/recruit/commit/78b98746d12bb6369107220d6d80233586e8058b))
* **deps:** update gcr.io/distroless/nodejs22-debian12:nonroot docker digest to 9f702c5 ([#336](https://github.com/miracum/recruit/issues/336)) ([07e1a18](https://github.com/miracum/recruit/commit/07e1a18cbbfc4ea862cb271fa83225cf658bdb2d))
* **deps:** update gcr.io/distroless/nodejs22-debian12:nonroot docker digest to b821718 ([#360](https://github.com/miracum/recruit/issues/360)) ([baba99f](https://github.com/miracum/recruit/commit/baba99fa0a6b15b68f7515fca8ca2043998a5a59))
* **deps:** update github-actions ([#323](https://github.com/miracum/recruit/issues/323)) ([0735524](https://github.com/miracum/recruit/commit/073552440060c9db2f76e96c5cd3f4ffa00a4f48))
* **deps:** update github-actions ([#340](https://github.com/miracum/recruit/issues/340)) ([424f07c](https://github.com/miracum/recruit/commit/424f07c9ea262287ec258d16ad492a0db3f16447))
* **deps:** update github-actions ([#357](https://github.com/miracum/recruit/issues/357)) ([2b6940a](https://github.com/miracum/recruit/commit/2b6940a55157602c61187e969d96ed2cc714d462))
* **deps:** update github-actions (major) ([#358](https://github.com/miracum/recruit/issues/358)) ([bc58e8b](https://github.com/miracum/recruit/commit/bc58e8be6b2f866c3b3636a1e7b895314ff5c729))
* **deps:** update helm release hapi-fhir-jpaserver to v0.19.0 ([#396](https://github.com/miracum/recruit/issues/396)) ([a274c3c](https://github.com/miracum/recruit/commit/a274c3cd9d0a0eb6ec1866dc3a10b03e62c42ed0))
* **deps:** update mcr.microsoft.com/dotnet/nightly/runtime:8.0-jammy-chiseled docker digest to 844de06 ([#356](https://github.com/miracum/recruit/issues/356)) ([ed17d3b](https://github.com/miracum/recruit/commit/ed17d3bf2e20eecfc4f48e5c5a0eb0dd6525ad04))
* **deps:** update mcr.microsoft.com/dotnet/nightly/runtime:8.0-jammy-chiseled docker digest to 9864dc9 ([#337](https://github.com/miracum/recruit/issues/337)) ([ff3de5b](https://github.com/miracum/recruit/commit/ff3de5bea999ce1b82c2fad7a67052437da15025))
* **deps:** update mcr.microsoft.com/dotnet/nightly/runtime:8.0-jammy-chiseled docker digest to 9947dbb ([#343](https://github.com/miracum/recruit/issues/343)) ([a3ca4aa](https://github.com/miracum/recruit/commit/a3ca4aa511b5d920d97c8f34459d743504b5dfef))
* **deps:** update mcr.microsoft.com/dotnet/sdk:8.0-jammy docker digest to 1a6f815 ([#361](https://github.com/miracum/recruit/issues/361)) ([0d2b158](https://github.com/miracum/recruit/commit/0d2b15804a7b09ff7f86cc72c1be7ae0c160edc3))
* **deps:** update mcr.microsoft.com/dotnet/sdk:8.0-jammy docker digest to aabefd2 ([#338](https://github.com/miracum/recruit/issues/338)) ([bdb6ebc](https://github.com/miracum/recruit/commit/bdb6ebcbfb5af1f521cb2b950f5525a6b723dde2))
* **deps:** updated list server deps ([#400](https://github.com/miracum/recruit/issues/400)) ([b52d820](https://github.com/miracum/recruit/commit/b52d820a84c107b34e6255887eb13841e23e1ae2))
* **deps:** updated postgresql in chart ([c6a452b](https://github.com/miracum/recruit/commit/c6a452b749cd2d98676e489389d27ba966a5eb20))
* **helm:** reset Chart.yaml changelog annotations ([90c7c3c](https://github.com/miracum/recruit/commit/90c7c3cfdfb2f1cc06d7f9ada7e83b99f10cfee4))


### CI/CD

* fix build-docs.yaml ([7d2cc88](https://github.com/miracum/recruit/commit/7d2cc88c21d23fd0aa67ace23b1b755adb9df8b8))

## [10.1.12](https://github.com/miracum/recruit/compare/v10.1.11...v10.1.12) (2024-06-06)


### Bug Fixes

* **deps:** update all non-major dependencies ([#318](https://github.com/miracum/recruit/issues/318)) ([73610f7](https://github.com/miracum/recruit/commit/73610f77a2d47449c2cf2f8444878914f961d80b))
* **deps:** update dependency ca.uhn.hapi.fhir:hapi-fhir-base to v7 ([#258](https://github.com/miracum/recruit/issues/258)) ([d019402](https://github.com/miracum/recruit/commit/d019402d1e981e48fc8721d0e92fb58577c20cff))
* **deps:** update dependency ca.uhn.hapi.fhir:hapi-fhir-client to v7 ([#259](https://github.com/miracum/recruit/issues/259)) ([65ef85e](https://github.com/miracum/recruit/commit/65ef85eb2447af1e28f779044a10e3044067b94b))
* **deps:** update dependency ca.uhn.hapi.fhir:hapi-fhir-client-okhttp to v7 ([#319](https://github.com/miracum/recruit/issues/319)) ([418ac3c](https://github.com/miracum/recruit/commit/418ac3c3751407512b98f5205bdfa4b17a78600d))
* **deps:** update dependency ca.uhn.hapi.fhir:hapi-fhir-structures-r4 to v7 ([#320](https://github.com/miracum/recruit/issues/320)) ([771636d](https://github.com/miracum/recruit/commit/771636d939b1723172fa9504ad899327cf038dea))


### Miscellaneous Chores

* **deps:** aggregated dependency updates and fixes ([#288](https://github.com/miracum/recruit/issues/288)) ([d159db6](https://github.com/miracum/recruit/commit/d159db671d71c856848ac660841b33915695b0ed))
* **deps:** list dep updates ([#322](https://github.com/miracum/recruit/issues/322)) ([03cddd4](https://github.com/miracum/recruit/commit/03cddd430858263dd99858ab3e1488e0f0abcb52))
* **deps:** refresh pip-compile outputs ([#297](https://github.com/miracum/recruit/issues/297)) ([4cd0748](https://github.com/miracum/recruit/commit/4cd07482d9987f031aec2673d156219ba147d684))
* **deps:** refresh pip-compile outputs ([#299](https://github.com/miracum/recruit/issues/299)) ([9754067](https://github.com/miracum/recruit/commit/9754067e23b7753d8d73a46fc53346c25ffa7d2f))
* **deps:** refresh pip-compile outputs ([#309](https://github.com/miracum/recruit/issues/309)) ([4f725d7](https://github.com/miracum/recruit/commit/4f725d741466c672e7874faa872f97ae1b638d92))
* **deps:** refresh pip-compile outputs ([#321](https://github.com/miracum/recruit/issues/321)) ([240094c](https://github.com/miracum/recruit/commit/240094c480251dddfe89a764d590e005cc0e1482))
* **deps:** update all non-major dependencies ([#279](https://github.com/miracum/recruit/issues/279)) ([f412a22](https://github.com/miracum/recruit/commit/f412a227ffdea1aa6375fe4b6180d993153c4c2f))
* **deps:** update all non-major dependencies ([#310](https://github.com/miracum/recruit/issues/310)) ([eeccde0](https://github.com/miracum/recruit/commit/eeccde03f3d2af077aa2d608aaa449dd168446f4))
* **deps:** update dependency idna to v3.7 [security] ([#285](https://github.com/miracum/recruit/issues/285)) ([570fcf8](https://github.com/miracum/recruit/commit/570fcf88f3c189bb40fb0315803026efdbf93aa2))
* **deps:** update docker.io/bitnami/kubectl:1.30.1 docker digest to cdca6c1 ([#312](https://github.com/miracum/recruit/issues/312)) ([88e6fc6](https://github.com/miracum/recruit/commit/88e6fc6712404fe7c117db11308dd2efee7cec23))
* **deps:** update docker.io/library/python:3.12.3-alpine docker digest to 32385e6 ([#313](https://github.com/miracum/recruit/issues/313)) ([b6ef9da](https://github.com/miracum/recruit/commit/b6ef9da5c915361b0db802d342d7fb0ed8cb8363))
* **deps:** update docker.io/library/traefik:v2.11.3 docker digest to bdda4dc ([#314](https://github.com/miracum/recruit/issues/314)) ([f70b2c7](https://github.com/miracum/recruit/commit/f70b2c7ffe972586e89a9e366870fe467aa8e95d))
* **deps:** update gcr.io/distroless/nodejs20-debian12:nonroot docker digest to 370f577 ([#289](https://github.com/miracum/recruit/issues/289)) ([1813207](https://github.com/miracum/recruit/commit/18132077a77b887aaa51058c003aed6f268cf82d))
* **deps:** update gcr.io/distroless/nodejs20-debian12:nonroot docker digest to 8fb7503 ([#315](https://github.com/miracum/recruit/issues/315)) ([c19253b](https://github.com/miracum/recruit/commit/c19253b4ad988ddaa20f59bedb3e3543b580e553))
* **deps:** update github-actions ([#290](https://github.com/miracum/recruit/issues/290)) ([9b908d6](https://github.com/miracum/recruit/commit/9b908d6bee13080c7a75d1dad3b364b61596ceb2))
* **deps:** update github-actions ([#311](https://github.com/miracum/recruit/issues/311)) ([6c58101](https://github.com/miracum/recruit/commit/6c58101840696a8b5b4fdd029feee77b2f9d2fcf))
* **deps:** update mcr.microsoft.com/dotnet/nightly/runtime:8.0-jammy-chiseled docker digest to d81af72 ([#317](https://github.com/miracum/recruit/issues/317)) ([0d17f96](https://github.com/miracum/recruit/commit/0d17f96de8e6572f92bc26fe4e103ec44b1b855c))
* **deps:** update mcr.microsoft.com/dotnet/sdk:8.0-jammy docker digest to 0eadc53 ([#316](https://github.com/miracum/recruit/issues/316)) ([da0a017](https://github.com/miracum/recruit/commit/da0a01702cffb1b8a5974e8b0fe50b6896d6634c))


### CI/CD

* update check-links.yaml ([d6e1d91](https://github.com/miracum/recruit/commit/d6e1d914bcd52cc498549b1ba2a851d631c2beff))
* updated actions for consistency ([6f1a481](https://github.com/miracum/recruit/commit/6f1a481eca1a7f97bb240a43bd3871ac8097749e))

## [10.1.11](https://github.com/miracum/recruit/compare/v10.1.10...v10.1.11) (2024-04-01)


### Miscellaneous Chores

* **deps:** update dependency cypress to v13 ([#280](https://github.com/miracum/recruit/issues/280)) ([9e78f63](https://github.com/miracum/recruit/commit/9e78f6357d4f7002bd80c86eee3dce259ca70cc4))
* **renovate:** don't pin helm manager deps ([5fd37ca](https://github.com/miracum/recruit/commit/5fd37cadcb7821c40701840fdef9f9290b06c12a))


### CI/CD

* fix add-and-commit ([910cc24](https://github.com/miracum/recruit/commit/910cc24c1c2fe0dd939925c4f33be56f023f57a6))

## [10.1.10](https://github.com/miracum/recruit/compare/v10.1.9...v10.1.10) (2024-04-01)


### Miscellaneous Chores

* **deps:** update gcr.io/distroless/java17-debian12:nonroot docker digest to 523c2d8 ([#274](https://github.com/miracum/recruit/issues/274)) ([640859f](https://github.com/miracum/recruit/commit/640859f5c0f6e383d54a798c2912205ca09fe0b4))
* **deps:** update gcr.io/distroless/nodejs20-debian12:nonroot docker digest to 13fa526 ([#275](https://github.com/miracum/recruit/issues/275)) ([977c747](https://github.com/miracum/recruit/commit/977c7474b83cbfd8bcd63f8de5d632381a84360b))
* **deps:** update github-actions ([#278](https://github.com/miracum/recruit/issues/278)) ([2947c5a](https://github.com/miracum/recruit/commit/2947c5a7ae69cbf0b161873cb6fee1ea1befe995))
* **deps:** update mcr.microsoft.com/dotnet/sdk:8.0-jammy docker digest to c2c75cb ([#276](https://github.com/miracum/recruit/issues/276)) ([1dacfbe](https://github.com/miracum/recruit/commit/1dacfbe8fe5ff44e227e068e02c1e2cecf886040))


### CI/CD

* possibly fix add-and-commit for resetting chart changelog annotations ([debdec5](https://github.com/miracum/recruit/commit/debdec57e9e7a95509114097808a2aefe05e4939))

## [10.1.9](https://github.com/miracum/recruit/compare/v10.1.8...v10.1.9) (2024-04-01)


### Bug Fixes

* **deps:** update all non-major dependencies ([#251](https://github.com/miracum/recruit/issues/251)) ([7b8a168](https://github.com/miracum/recruit/commit/7b8a168984c7a61ff7e85d5bacb0b486bb5e4925))
* **deps:** update all non-major dependencies ([#266](https://github.com/miracum/recruit/issues/266)) ([e87de1d](https://github.com/miracum/recruit/commit/e87de1d32fae2d481181acb5dddc52e3d1b6dec2))
* **deps:** update dependency @opentelemetry/api to v1.8.0 ([#254](https://github.com/miracum/recruit/issues/254)) ([23cdae6](https://github.com/miracum/recruit/commit/23cdae63f944e08e034983bca790d34b0786b564))
* **deps:** update dependency ca.uhn.hapi.fhir:hapi-fhir-client-okhttp to v7 ([#260](https://github.com/miracum/recruit/issues/260)) ([168be5e](https://github.com/miracum/recruit/commit/168be5ef532f5f41a6c7cfecf42396ba67fd8c9f))
* **deps:** update dependency ca.uhn.hapi.fhir:hapi-fhir-structures-r4 to v7 ([#261](https://github.com/miracum/recruit/issues/261)) ([6ed5928](https://github.com/miracum/recruit/commit/6ed59283103f08eae8b45057a5c185db07301bc2))
* **deps:** update dependency com.approvaltests:approvaltests to v22 ([#210](https://github.com/miracum/recruit/issues/210)) ([b1dcf4d](https://github.com/miracum/recruit/commit/b1dcf4d0c77b56e62805e754b002ad8bce108328))
* **deps:** update dependency com.approvaltests:approvaltests to v23 ([#262](https://github.com/miracum/recruit/issues/262)) ([ad37330](https://github.com/miracum/recruit/commit/ad3733053c2a39b0cd00b2669b28ab75f8e14071))
* **deps:** update dependency express to v4.19.2 [security] ([#272](https://github.com/miracum/recruit/issues/272)) ([7d4b56c](https://github.com/miracum/recruit/commit/7d4b56c73d4b851d4aa712526c08ba51d53b1b14))
* **deps:** update dependency helmet to v7 ([#212](https://github.com/miracum/recruit/issues/212)) ([15da605](https://github.com/miracum/recruit/commit/15da605bbebb64bad902a13dc167f238cd3f07e2))
* **deps:** update dependency io.freefair.gradle:lombok-plugin to v8 ([#213](https://github.com/miracum/recruit/issues/213)) ([ebd54a5](https://github.com/miracum/recruit/commit/ebd54a5c5e6484343d7afcbbe5b6ffb0aaa0516e))


### Miscellaneous Chores

* bootstrap releases for path: . ([#218](https://github.com/miracum/recruit/issues/218)) ([a6df5ab](https://github.com/miracum/recruit/commit/a6df5ab86869fa0c27be7dbcfe7cffba7e3ad879))
* checkov and renovate config ([bd84b8b](https://github.com/miracum/recruit/commit/bd84b8b37abac1aaa5c131fe08e232a9865f514f))
* **config:** migrate config .renovaterc.json ([#242](https://github.com/miracum/recruit/issues/242)) ([5eb4170](https://github.com/miracum/recruit/commit/5eb41700bb4370ae6903a771d378a87c554d42b7))
* **deps:** update actions/cache action to v4 ([#222](https://github.com/miracum/recruit/issues/222)) ([440cf9d](https://github.com/miracum/recruit/commit/440cf9de6fe5334b5e9eb1f7d3bc7e8a5c83beda))
* **deps:** update actions/setup-java digest to 99b8673 ([#265](https://github.com/miracum/recruit/issues/265)) ([f335635](https://github.com/miracum/recruit/commit/f335635c6c9363259593308354f00b6d36159e22))
* **deps:** update actions/upload-artifact action to v4.1.0 ([#216](https://github.com/miracum/recruit/issues/216)) ([dc8548c](https://github.com/miracum/recruit/commit/dc8548c4fb766973f4233a6b62817b2679575244))
* **deps:** update all non-major dependencies ([#191](https://github.com/miracum/recruit/issues/191)) ([f0a56e2](https://github.com/miracum/recruit/commit/f0a56e2308f5cc39c9642fb26a79b21e23c4d479))
* **deps:** update all non-major dependencies ([#256](https://github.com/miracum/recruit/issues/256)) ([09a3f06](https://github.com/miracum/recruit/commit/09a3f06e31dd24a95fb36ca14f56cb4845807964))
* **deps:** update arduino/setup-task action to v2 ([#235](https://github.com/miracum/recruit/issues/235)) ([59a25f8](https://github.com/miracum/recruit/commit/59a25f8464f28e488677b2958704801d194cea12))
* **deps:** update dependency @vue/test-utils to v2 ([#156](https://github.com/miracum/recruit/issues/156)) ([4d231a5](https://github.com/miracum/recruit/commit/4d231a55ff486aaf2afba952112798d1f29512a9))
* **deps:** update dependency certifi to v2024 ([#236](https://github.com/miracum/recruit/issues/236)) ([38c3884](https://github.com/miracum/recruit/commit/38c3884588889b7c089e3b5722eb81dc03769c79))
* **deps:** update dependency cypress to v13 ([#194](https://github.com/miracum/recruit/issues/194)) ([9a615df](https://github.com/miracum/recruit/commit/9a615df397157b7723d453ef177d0949720ca991))
* **deps:** update dependency eslint-config-prettier to v9 ([#196](https://github.com/miracum/recruit/issues/196)) ([8568040](https://github.com/miracum/recruit/commit/85680400348fdfb74f7643d0da4469637a3ac5c3))
* **deps:** update dependency jest to v29 ([#197](https://github.com/miracum/recruit/issues/197)) ([d0bb873](https://github.com/miracum/recruit/commit/d0bb87340a30997affb96863e3441f175a0c9466))
* **deps:** update dependency packaging to v24 ([#253](https://github.com/miracum/recruit/issues/253)) ([fa767f8](https://github.com/miracum/recruit/commit/fa767f82f67ceb3c96c98021c1553aaf891d3875))
* **deps:** update dependency polly to v8 ([#198](https://github.com/miracum/recruit/issues/198)) ([da8f247](https://github.com/miracum/recruit/commit/da8f247cb4cdb0aae86aa80942af2e67d61faaa1))
* **deps:** update dependency pytest to v8 ([#228](https://github.com/miracum/recruit/issues/228)) ([53fd70b](https://github.com/miracum/recruit/commit/53fd70ba38e0dd812cff65c010741a663ba93d30))
* **deps:** update dependency sass-loader to v14 ([#224](https://github.com/miracum/recruit/issues/224)) ([21ad1f6](https://github.com/miracum/recruit/commit/21ad1f6e25cced1789a48fafe857edb00b6d2061))
* **deps:** update docker.io/bitnami/kubectl:1.29.0 docker digest to 121fa92 ([#207](https://github.com/miracum/recruit/issues/207)) ([436b218](https://github.com/miracum/recruit/commit/436b218e701ace0b13659981d4c5081c9bb81a02))
* **deps:** update docker.io/bitnami/kubectl:1.29.1 docker digest to 0ecbdad ([#243](https://github.com/miracum/recruit/issues/243)) ([05416b1](https://github.com/miracum/recruit/commit/05416b14c4eee72220dc06f43da97d10065a4768))
* **deps:** update docker.io/cypress/included docker tag to v13 ([#199](https://github.com/miracum/recruit/issues/199)) ([2f5b03b](https://github.com/miracum/recruit/commit/2f5b03b7a4c9141eb72ad51f571121716f45ae0e))
* **deps:** update docker.io/hapiproject/hapi docker tag to v7 ([#257](https://github.com/miracum/recruit/issues/257)) ([14146d3](https://github.com/miracum/recruit/commit/14146d3beb2363f95e1aaa51a204cce43183472e))
* **deps:** update docker.io/library/gradle:8.6.0-jdk17 docker digest to 27ed984 ([#245](https://github.com/miracum/recruit/issues/245)) ([e64727c](https://github.com/miracum/recruit/commit/e64727c1e068ddbd36f7658301348fc604e954f3))
* **deps:** update docker.io/library/python:3.12.0-alpine docker digest to 09f18c1 ([#182](https://github.com/miracum/recruit/issues/182)) ([05d92e7](https://github.com/miracum/recruit/commit/05d92e703219ecf2b2cf1cb7773c3b6ab88e8384))
* **deps:** update docker.io/library/python:3.12.2-alpine docker digest to 25a82f6 ([#269](https://github.com/miracum/recruit/issues/269)) ([1a2aa30](https://github.com/miracum/recruit/commit/1a2aa309013ab902b9758e2ccda0ecfcaed7a1e7))
* **deps:** update docker.io/library/python:3.12.2-alpine docker digest to c7eb5c9 ([#273](https://github.com/miracum/recruit/issues/273)) ([98b23f8](https://github.com/miracum/recruit/commit/98b23f88250f16abf57cc33164db88e7bdf56104))
* **deps:** update docker.io/library/traefik:2.11.0 docker digest to 0a5157f ([#270](https://github.com/miracum/recruit/issues/270)) ([9e087e4](https://github.com/miracum/recruit/commit/9e087e4e5cee00ae259469a485d05ed54eb98283))
* **deps:** update gcr.io/distroless/java17-debian12:nonroot docker digest to 33ef074 ([#231](https://github.com/miracum/recruit/issues/231)) ([c67050d](https://github.com/miracum/recruit/commit/c67050d51ec89e36d3ce5dc7a8c8c2bc79e3af67))
* **deps:** update gcr.io/distroless/java17-debian12:nonroot docker digest to 9401092 ([#246](https://github.com/miracum/recruit/issues/246)) ([6c87fdf](https://github.com/miracum/recruit/commit/6c87fdf84442a0b1bc79ef10913ef9e850c6e8ea))
* **deps:** update gcr.io/distroless/nodejs20-debian12:nonroot docker digest to 7819572 ([#232](https://github.com/miracum/recruit/issues/232)) ([106c8dd](https://github.com/miracum/recruit/commit/106c8dde0b79aa3912cc99dadb3b2a843ced3fb9))
* **deps:** update gcr.io/distroless/nodejs20-debian12:nonroot docker digest to bcc0049 ([#247](https://github.com/miracum/recruit/issues/247)) ([5a92b55](https://github.com/miracum/recruit/commit/5a92b55e655037806ae9cb72a6172a0c41c7af43))
* **deps:** update gcr.io/distroless/nodejs20-debian12:nonroot docker digest to e49fade ([#208](https://github.com/miracum/recruit/issues/208)) ([8794282](https://github.com/miracum/recruit/commit/87942823865088e0d9f0031b40655827e853d5cc))
* **deps:** update github-actions ([#192](https://github.com/miracum/recruit/issues/192)) ([f40a3af](https://github.com/miracum/recruit/commit/f40a3af6d14c871c9df6089bebdd03e8e23a9990))
* **deps:** update github-actions ([#200](https://github.com/miracum/recruit/issues/200)) ([cd6af83](https://github.com/miracum/recruit/commit/cd6af83bac9165f3b4ad581094c8576be51ff6ef))
* **deps:** update github-actions ([#203](https://github.com/miracum/recruit/issues/203)) ([98c87b1](https://github.com/miracum/recruit/commit/98c87b122d3f3f9130a5ec122dd3712671c2cc53))
* **deps:** update github-actions ([#209](https://github.com/miracum/recruit/issues/209)) ([56ecbb6](https://github.com/miracum/recruit/commit/56ecbb64bed96e9f2b41f4367f3f9a94fc7b3ed6))
* **deps:** update github-actions ([#219](https://github.com/miracum/recruit/issues/219)) ([66e939f](https://github.com/miracum/recruit/commit/66e939f9744739b5626e49ee8b6b428e45ec5abe))
* **deps:** update github-actions ([#233](https://github.com/miracum/recruit/issues/233)) ([c8741ee](https://github.com/miracum/recruit/commit/c8741eecafa2c1c21d33b60a25c6af0a2267a336))
* **deps:** update github-actions ([#238](https://github.com/miracum/recruit/issues/238)) ([ea4675b](https://github.com/miracum/recruit/commit/ea4675bf7110990fcb06c3dbb55f330f93eaa831))
* **deps:** update github-actions ([#250](https://github.com/miracum/recruit/issues/250)) ([5f37620](https://github.com/miracum/recruit/commit/5f37620da824a1b114ec10fd39bff485470179b1))
* **deps:** update github-actions ([#255](https://github.com/miracum/recruit/issues/255)) ([5361e1a](https://github.com/miracum/recruit/commit/5361e1a14dc0e5b0bbc0aa3a862eb2161f3a5e54))
* **deps:** update github-actions ([#263](https://github.com/miracum/recruit/issues/263)) ([2d69993](https://github.com/miracum/recruit/commit/2d69993a1af15777fe4dda1a9d6378c9ba41077e))
* **deps:** update mcr.microsoft.com/dotnet/nightly/runtime:7.0-jammy-chiseled docker digest to 2288d38 ([#188](https://github.com/miracum/recruit/issues/188)) ([9a265ea](https://github.com/miracum/recruit/commit/9a265ea47d6d57ec50214e3226391e5391a908b0))
* **deps:** update mcr.microsoft.com/dotnet/nightly/runtime:8.0-jammy-chiseled docker digest to 52219ce ([#252](https://github.com/miracum/recruit/issues/252)) ([55c4f25](https://github.com/miracum/recruit/commit/55c4f257ec97d305a1a58c3748368f9ade01fd04))
* **deps:** update mcr.microsoft.com/dotnet/nightly/runtime:8.0-jammy-chiseled docker digest to d4a6b70 ([#248](https://github.com/miracum/recruit/issues/248)) ([2391aee](https://github.com/miracum/recruit/commit/2391aee9885970865ea6bfbb5d195d26d604d972))
* **deps:** update mcr.microsoft.com/dotnet/nightly/runtime:8.0-jammy-chiseled docker digest to d8cfc88 ([#271](https://github.com/miracum/recruit/issues/271)) ([95b863e](https://github.com/miracum/recruit/commit/95b863e4e6103ad96054816512a5a954009a6b1a))
* **deps:** update mcr.microsoft.com/dotnet/nightly/runtime:8.0-jammy-chiseled docker digest to f2c8cc5 ([#226](https://github.com/miracum/recruit/issues/226)) ([6186ff4](https://github.com/miracum/recruit/commit/6186ff48c9e87647195d42bb44e667a797d45289))
* **deps:** update mcr.microsoft.com/dotnet/sdk:7.0-jammy docker digest to f2e5364 ([#189](https://github.com/miracum/recruit/issues/189)) ([f4add45](https://github.com/miracum/recruit/commit/f4add45e4072b842cc01e9798298ab12c0f84a51))
* **deps:** update mcr.microsoft.com/dotnet/sdk:8.0-jammy docker digest to 094a909 ([#237](https://github.com/miracum/recruit/issues/237)) ([1c2b109](https://github.com/miracum/recruit/commit/1c2b109db72c00d36af7a555f0252b2d4aeec794))
* **deps:** update mcr.microsoft.com/dotnet/sdk:8.0-jammy docker digest to 11cb732 ([#249](https://github.com/miracum/recruit/issues/249)) ([313bd68](https://github.com/miracum/recruit/commit/313bd683174c23c9bee59c286a815dfcf2962b41))
* **deps:** update mcr.microsoft.com/dotnet/sdk:8.0-jammy docker digest to 4f63cff ([#227](https://github.com/miracum/recruit/issues/227)) ([ae0e27c](https://github.com/miracum/recruit/commit/ae0e27cf88088ecf2562bc318a78155a1265f186))
* **deps:** update mcr.microsoft.com/dotnet/sdk:8.0-jammy docker digest to d1cba71 ([#223](https://github.com/miracum/recruit/issues/223)) ([526c6e6](https://github.com/miracum/recruit/commit/526c6e629bcfef3f1101b293c5956f83495f02e6))
* **deps:** update node.js to 146bbe4 ([#190](https://github.com/miracum/recruit/issues/190)) ([1b5bdd5](https://github.com/miracum/recruit/commit/1b5bdd539a2fd1a92a9707baa3c4d6dc92c58690))
* **deps:** update peter-evans/create-issue-from-file action to v5 ([#229](https://github.com/miracum/recruit/issues/229)) ([204e8b3](https://github.com/miracum/recruit/commit/204e8b33b3e0a8194b9a6d04e942273336cd4b04))
* **deps:** update softprops/action-gh-release action to v2 ([#267](https://github.com/miracum/recruit/issues/267)) ([69bd6a1](https://github.com/miracum/recruit/commit/69bd6a1a24cf2af585658dca7cfacca8ee36eb8b))
* **deps:** updated chaos testing image to .NET 8 ([#206](https://github.com/miracum/recruit/issues/206)) ([fa0533f](https://github.com/miracum/recruit/commit/fa0533f6c066e085ce2fae078ca1c318170b168a))
* **deps:** updated some major dependencies at once ([#215](https://github.com/miracum/recruit/issues/215)) ([06d9c0a](https://github.com/miracum/recruit/commit/06d9c0a234cf0a12c8be49d8e8e98685a070384d))
* fix changelog sections ([53216f2](https://github.com/miracum/recruit/commit/53216f2c7fad63a3454a0ebc2754e95946d99dff))
* ignore docker-compose folder via checkov ([4437370](https://github.com/miracum/recruit/commit/4437370e6ee9b3dce1848fb8ab2111e2a1229c37))
* rm release please config ([b164ccf](https://github.com/miracum/recruit/commit/b164ccf6a7af4e0c430a43a0b6abda43a4ef4f28))
* Update .mega-linter.yml ([bfb8203](https://github.com/miracum/recruit/commit/bfb820372adfdb8820ef7106d89c23683fae04b4))


### CI/CD

* added master scope to lint pr config for release-please titles ([dbf3d8e](https://github.com/miracum/recruit/commit/dbf3d8eda3044b0599192a4cfa09757dbbf575c6))
* fix release please config ([0d57f31](https://github.com/miracum/recruit/commit/0d57f31202f031851c2578a16c1c10a59b07f9f6))

## [10.1.8](https://github.com/miracum/recruit/compare/v10.1.7...v10.1.8) (2024-01-08)


### Miscellaneous Chores

* **deps:** refresh pip-compile outputs ([#160](https://github.com/miracum/recruit/issues/160)) ([9beb7c9](https://github.com/miracum/recruit/commit/9beb7c923f0c52fa60dc1780fce6a3708eb4448a))
* **deps:** refresh pip-compile outputs ([#162](https://github.com/miracum/recruit/issues/162)) ([357c9ca](https://github.com/miracum/recruit/commit/357c9cafdf384e36e704bd906ebc3cb8a054313a))
* **deps:** refresh pip-compile outputs ([#163](https://github.com/miracum/recruit/issues/163)) ([51bf59f](https://github.com/miracum/recruit/commit/51bf59f99df2f4955d531c05f17e0d64102fc8ab))
* **deps:** refresh pip-compile outputs ([#168](https://github.com/miracum/recruit/issues/168)) ([0798ec2](https://github.com/miracum/recruit/commit/0798ec251528078f8d3e16a67a8945d29367a121))
* **deps:** update docker.io/bitnami/kubectl:1.28.3 docker digest to 0defec7 ([#164](https://github.com/miracum/recruit/issues/164)) ([8553fef](https://github.com/miracum/recruit/commit/8553fef1be2ef5517e2a1a5fd0daf9e52aeea499))
* **deps:** update docker.io/cypress/included:12.17.4 docker digest to 658c7ba ([#165](https://github.com/miracum/recruit/issues/165)) ([5f9ec71](https://github.com/miracum/recruit/commit/5f9ec710b450b387b2f590e52c4fa0ed0f028b3e))
* **deps:** update docker.io/library/python:3.12.0-alpine docker digest to 3d2969e ([#166](https://github.com/miracum/recruit/issues/166)) ([aa14974](https://github.com/miracum/recruit/commit/aa1497449fdd2982686780b0b969da51bf8d5663))
* **deps:** update gcr.io/distroless/java17-debian12:nonroot docker digest to 53fe1e3 ([#167](https://github.com/miracum/recruit/issues/167)) ([31f4f09](https://github.com/miracum/recruit/commit/31f4f092ea5bd065df358d5b451b1e000fcf27d1))
* **deps:** update gcr.io/distroless/java17-debian12:nonroot docker digest to cbf2ec0 ([#183](https://github.com/miracum/recruit/issues/183)) ([9744c11](https://github.com/miracum/recruit/commit/9744c111b6a0a651cae8a4186bbe5250ce1368d2))
* update .lychee.toml to ignore chnagelog.md ([b24a158](https://github.com/miracum/recruit/commit/b24a15878ef507394ddab002e705d48558e37d72))

## [10.1.7](https://github.com/miracum/recruit/compare/v10.1.6...v10.1.7) (2023-11-03)


### Bug Fixes

* **deps:** update all non-major dependencies ([#144](https://github.com/miracum/recruit/issues/144)) ([298b6d9](https://github.com/miracum/recruit/commit/298b6d9254cc8511456eddae5c6f255a91d84aab))
* **deps:** update all non-major dependencies ([#155](https://github.com/miracum/recruit/issues/155)) ([9973af5](https://github.com/miracum/recruit/commit/9973af5bbfca4f27cae6c1a010e5192928be4091))


### Documentation

* updated chart readme with latest helm-docs ([25ec6f5](https://github.com/miracum/recruit/commit/25ec6f5de8f9ea6eeda739adc5676f5651f9efb4))


### Miscellaneous Chores

* **deps:** container image updates ([#150](https://github.com/miracum/recruit/issues/150)) ([be965ad](https://github.com/miracum/recruit/commit/be965adeff73c475c20170334576ba75e00b2148))
* **deps:** npm audit fix to address CVE-2023-45133 ([#159](https://github.com/miracum/recruit/issues/159)) ([d9fc7b8](https://github.com/miracum/recruit/commit/d9fc7b8dda5640620ba49798fed35b66a5205c28))
* **deps:** refresh pip-compile outputs ([#132](https://github.com/miracum/recruit/issues/132)) ([08e7d15](https://github.com/miracum/recruit/commit/08e7d15f98fb7e588ae8732bb6f84771a6901eae))
* **deps:** refresh pip-compile outputs ([#146](https://github.com/miracum/recruit/issues/146)) ([80cb3b6](https://github.com/miracum/recruit/commit/80cb3b619f84e5a2b9c50087620ea7ecefad17c6))
* **deps:** refresh pip-compile outputs ([#152](https://github.com/miracum/recruit/issues/152)) ([03f23bc](https://github.com/miracum/recruit/commit/03f23bc2425c94cd1c5465b3f51f0e89f84c8e8d))
* **deps:** update container-images ([#143](https://github.com/miracum/recruit/issues/143)) ([f960b17](https://github.com/miracum/recruit/commit/f960b17e9fe782e8142240b6b269874863761a5e))
* **deps:** update container-images ([#153](https://github.com/miracum/recruit/issues/153)) ([56c6e93](https://github.com/miracum/recruit/commit/56c6e93829234218bc4e258d3a5aaca9a5e3ca1b))
* **deps:** update dependency cypress to v13 ([#158](https://github.com/miracum/recruit/issues/158)) ([090acf8](https://github.com/miracum/recruit/commit/090acf871046b98b2b13679827af4882f0f93572))
* **deps:** update dependency urllib3 to v2.0.7 [security] ([#151](https://github.com/miracum/recruit/issues/151)) ([746840c](https://github.com/miracum/recruit/commit/746840c41483454ca91a1e400efae8e60575a1c6))
* **deps:** update github-actions ([#142](https://github.com/miracum/recruit/issues/142)) ([64d574b](https://github.com/miracum/recruit/commit/64d574b7d6fb3450c6e6779651626352046455a2))
* **deps:** update github-actions ([#154](https://github.com/miracum/recruit/issues/154)) ([59db615](https://github.com/miracum/recruit/commit/59db615fa4afbd2c4b811f5d8b701855ccb66a0f))


### CI/CD

* updated megalinter to latest to stop trivy issue ([#148](https://github.com/miracum/recruit/issues/148)) ([bf49abf](https://github.com/miracum/recruit/commit/bf49abfa78211ea823e29e38bde374bdbb3c5f04))

## [10.1.6](https://github.com/miracum/recruit/compare/v10.1.5...v10.1.6) (2023-09-09)


### CI/CD

* possibly fixed chart annotations reset ([c4db6fa](https://github.com/miracum/recruit/commit/c4db6fa133cf43604c1ba44c905fab1e156b1705))


### Miscellaneous Chores

* **deps:** updated ohdsi sub-chart to latest ([c4db6fa](https://github.com/miracum/recruit/commit/c4db6fa133cf43604c1ba44c905fab1e156b1705))
* updated chart resource quotas and fixed chart annotations reset workflow ([#140](https://github.com/miracum/recruit/issues/140)) ([c4db6fa](https://github.com/miracum/recruit/commit/c4db6fa133cf43604c1ba44c905fab1e156b1705))

## [10.1.5](https://github.com/miracum/recruit/compare/v10.1.4...v10.1.5) (2023-09-08)


### Bug Fixes

* attempt to fix release workflow ([#138](https://github.com/miracum/recruit/issues/138)) ([197c0b7](https://github.com/miracum/recruit/commit/197c0b7000b556c613eb21ca8600b1aeb60ad543))


### Miscellaneous Chores

* **deps:** update docker.io/bitnami/kubectl:1.27.5 docker digest to d7dfaa5 ([#134](https://github.com/miracum/recruit/issues/134)) ([4bff806](https://github.com/miracum/recruit/commit/4bff8061f4971b6d3a817421e6a9dc48a30c99b0))

## [10.1.4](https://github.com/miracum/recruit/compare/v10.1.3...v10.1.4) (2023-09-08)


### Miscellaneous Chores

* **deps:** aggregated renovate updates and addressed CVEs ([#136](https://github.com/miracum/recruit/issues/136)) ([d998071](https://github.com/miracum/recruit/commit/d99807176d4befcc4fb2fb0fa0c8274c53b8622e))
* **deps:** refresh pip-compile outputs ([#125](https://github.com/miracum/recruit/issues/125)) ([ee8dfec](https://github.com/miracum/recruit/commit/ee8dfec7d720c2c0b197b68d23d96897ab344c51))
* **deps:** update all non-major dependencies ([#135](https://github.com/miracum/recruit/issues/135)) ([0e6d5ea](https://github.com/miracum/recruit/commit/0e6d5eae8ca7e8ac1504566eb03e4dcc294a7513))
* **renovate:** ignore fhir/ packages ([cdbee8e](https://github.com/miracum/recruit/commit/cdbee8e1800891b20b72125d7028ba64c4af6160))

## [10.1.3](https://github.com/miracum/recruit/compare/v10.1.2...v10.1.3) (2023-06-26)


### Documentation

* updated kyverno sample policy ([b078ba8](https://github.com/miracum/recruit/commit/b078ba8c975ddaff6ba7d294ea2215a6a09b3743))


### CI/CD

* fix check links workflow ([#109](https://github.com/miracum/recruit/issues/109)) ([700f14a](https://github.com/miracum/recruit/commit/700f14ab3ebb9362474865f67d8aa16225aecc13))
* push kyverno policies to ghcr.io registry (experimental) ([#116](https://github.com/miracum/recruit/issues/116)) ([0c227cd](https://github.com/miracum/recruit/commit/0c227cde7c5767bb530dc35872a558bd625f439a))


### Miscellaneous Chores

* **deps:** fix pip lockfile refresh ([#128](https://github.com/miracum/recruit/issues/128)) ([21380a8](https://github.com/miracum/recruit/commit/21380a85c6d6c672024f901410159707029f0377))
* **deps:** fixed dependency updates ([#127](https://github.com/miracum/recruit/issues/127)) ([386ad7f](https://github.com/miracum/recruit/commit/386ad7f932c01fdd6d4010711172d5fb25bae9b0))
* **deps:** refresh pip-compile outputs ([#106](https://github.com/miracum/recruit/issues/106)) ([5ac8d9a](https://github.com/miracum/recruit/commit/5ac8d9abdbb53bc665facc7ecad21082813aef4e))
* **deps:** refresh pip-compile outputs ([#115](https://github.com/miracum/recruit/issues/115)) ([ffe4949](https://github.com/miracum/recruit/commit/ffe49490ed5aa5d8ad39058d662ec97e53e3aa4d))
* **deps:** update container-images ([#113](https://github.com/miracum/recruit/issues/113)) ([628e73d](https://github.com/miracum/recruit/commit/628e73d528a50182d975e50a6dfa487dde653969))
* **deps:** update container-images ([#120](https://github.com/miracum/recruit/issues/120)) ([7d3f0d8](https://github.com/miracum/recruit/commit/7d3f0d89241ad911d5ce0e7789cd20397279aa46))
* **deps:** update dependency requests to v2.31.0 [security] ([#117](https://github.com/miracum/recruit/issues/117)) ([5a8f113](https://github.com/miracum/recruit/commit/5a8f1137538b47a0dfd79e4ff530517340c7600f))
* **deps:** update github-actions ([#112](https://github.com/miracum/recruit/issues/112)) ([9e6d17b](https://github.com/miracum/recruit/commit/9e6d17b3aa5724cc2e646c53ad88ad4f20f1bb06))
* **deps:** update github-actions ([#121](https://github.com/miracum/recruit/issues/121)) ([fd4de81](https://github.com/miracum/recruit/commit/fd4de81ce571d49f786ed4d8a0f6d879fce002bc))
* **deps:** update ohdsi docker tag to v0.21.6 ([#119](https://github.com/miracum/recruit/issues/119)) ([43be812](https://github.com/miracum/recruit/commit/43be812c96d89f8d7253c6b4870e01ef0d95f3ac))
* **deps:** updated camel to v4 for Spring Boot v3 support ([8b9a2a3](https://github.com/miracum/recruit/commit/8b9a2a3084a9ced32034ffebdbd8dc727174539d))
* **deps:** updated keycloak from v15 to v21 ([#111](https://github.com/miracum/recruit/issues/111)) ([2f98064](https://github.com/miracum/recruit/commit/2f98064cf28f4b0f27c791212a630d7afd43e40f))
* **deps:** updated spring boot to 3.0.6 ([8b9a2a3](https://github.com/miracum/recruit/commit/8b9a2a3084a9ced32034ffebdbd8dc727174539d))
* **deps:** updated spring boot to 3.0.6 ([#107](https://github.com/miracum/recruit/issues/107)) ([8b9a2a3](https://github.com/miracum/recruit/commit/8b9a2a3084a9ced32034ffebdbd8dc727174539d))
* possibly fixed renovate updates for fhir packages and also fixed AVD-DS-0002 ([#123](https://github.com/miracum/recruit/issues/123)) ([56573ed](https://github.com/miracum/recruit/commit/56573ed3bf6ebc8e2867c689c0c283dc01bdb8e9))
* updated sub-charts to use OCI registries where available ([#124](https://github.com/miracum/recruit/issues/124)) ([560baf0](https://github.com/miracum/recruit/commit/560baf0d9ca4cf75de0c64c2b25a94d9e5265374))

## [10.1.2](https://github.com/miracum/recruit/compare/v10.1.1...v10.1.2) (2023-04-10)


### CI/CD

* delete old recruit chart before syncing ([bea2188](https://github.com/miracum/recruit/commit/bea2188d67b5a7620dc8fa61734dd311eadad539))

## [10.1.1](https://github.com/miracum/recruit/compare/v10.1.0...v10.1.1) (2023-04-09)


### Bug Fixes

* **deps:** update dependency com.squareup.okhttp3:okhttp to v4 ([#94](https://github.com/miracum/recruit/issues/94)) ([25e4a0e](https://github.com/miracum/recruit/commit/25e4a0eea03b57a9fee7022c3a3403b055e28d21))


### Documentation

* added sample ArgoWorkflow for running query as a one-shot ([#100](https://github.com/miracum/recruit/issues/100)) ([10de301](https://github.com/miracum/recruit/commit/10de30109d6195c4ea4d63b1c8de9ffd78b9ef27))


### Miscellaneous Chores

* **deps:** update all non-major dependencies ([#73](https://github.com/miracum/recruit/issues/73)) ([ae05502](https://github.com/miracum/recruit/commit/ae055027dc44ec06332cae26e21ebd29ec1ea937))
* **deps:** update container-images ([#102](https://github.com/miracum/recruit/issues/102)) ([aaf3609](https://github.com/miracum/recruit/commit/aaf360957f53d4ce32a657724f8cf3a92870a6b5))
* **deps:** update container-images ([#93](https://github.com/miracum/recruit/issues/93)) ([c48c788](https://github.com/miracum/recruit/commit/c48c7880757f6046e345ba6853df04e04a16e0d5))
* **deps:** update github-actions ([#103](https://github.com/miracum/recruit/issues/103)) ([9c7fa5c](https://github.com/miracum/recruit/commit/9c7fa5c8a40c51834ffc64f036a606101b28b3b3))
* **deps:** updated fhirpath to v3 ([2c84fd0](https://github.com/miracum/recruit/commit/2c84fd01bbe8dd325fef88dc593ac4aa2a11bec5))
* **deps:** updated fhirpath to v3 ([#104](https://github.com/miracum/recruit/issues/104)) ([2c84fd0](https://github.com/miracum/recruit/commit/2c84fd01bbe8dd325fef88dc593ac4aa2a11bec5))
* **deps:** updated helm chart deps ([2c84fd0](https://github.com/miracum/recruit/commit/2c84fd01bbe8dd325fef88dc593ac4aa2a11bec5))
* set host.docker.internal as an extra host to better run on linux ([2c84fd0](https://github.com/miracum/recruit/commit/2c84fd01bbe8dd325fef88dc593ac4aa2a11bec5))

## [10.1.0](https://github.com/miracum/recruit/compare/v10.0.8...v10.1.0) (2023-03-18)


### Features

* **query:** allow running the query module as a one-shot container ([#90](https://github.com/miracum/recruit/issues/90)) ([5e0afa6](https://github.com/miracum/recruit/commit/5e0afa6f46b4a2ec9c7610ad6144240baab0a8c9))


### Bug Fixes

* **helm:** set some security context for postgresql sub-charts ([30045ca](https://github.com/miracum/recruit/commit/30045ca8686636b4ea26a92b910e27d23e57e7a0))


### CI/CD

* fix cosign and renovate config ([#98](https://github.com/miracum/recruit/issues/98)) ([0ce2d7d](https://github.com/miracum/recruit/commit/0ce2d7d40a3684d9ad3fa37ab1754b4b893216bc))
* fixed cosign ([0ce2d7d](https://github.com/miracum/recruit/commit/0ce2d7d40a3684d9ad3fa37ab1754b4b893216bc))


### Miscellaneous Chores

* **deps:** update container-images ([#74](https://github.com/miracum/recruit/issues/74)) ([d993ca2](https://github.com/miracum/recruit/commit/d993ca21824a91a3d4aefee9285b4dd1fe8c8403))
* **deps:** update container-images ([#88](https://github.com/miracum/recruit/issues/88)) ([758b066](https://github.com/miracum/recruit/commit/758b066a5cc6faac3a9dfad97cc913c8f5998974))
* **deps:** update container-images ([#91](https://github.com/miracum/recruit/issues/91)) ([1039f99](https://github.com/miracum/recruit/commit/1039f9965f23f7a8e9c980f73e003d5fdd41ca2b))
* **deps:** update dependency hl7.fhir.r4 to v5 ([#85](https://github.com/miracum/recruit/issues/85)) ([8b84274](https://github.com/miracum/recruit/commit/8b842748254186b9f14203fa90f1e346152e9ec6))
* **deps:** update docker.io/bitnami/kubectl:1.26.2 docker digest to e3370de ([#75](https://github.com/miracum/recruit/issues/75)) ([9f7cfba](https://github.com/miracum/recruit/commit/9f7cfba111a1b34847c8349ba4050869ac492722))
* **deps:** update github-actions ([#76](https://github.com/miracum/recruit/issues/76)) ([bfcf9c0](https://github.com/miracum/recruit/commit/bfcf9c0bab95590c468e50fef7d6ddbbdaebaa23))
* **deps:** update github-actions ([#87](https://github.com/miracum/recruit/issues/87)) ([2affb57](https://github.com/miracum/recruit/commit/2affb57a8c847982d0ed01814b01bae4cf101fde))
* **deps:** update github-actions ([#92](https://github.com/miracum/recruit/issues/92)) ([ed30103](https://github.com/miracum/recruit/commit/ed30103ba278f9daa0b60f69059593366d1805d3))
* **deps:** update oxsecurity/megalinter action to v6.20.1 ([#81](https://github.com/miracum/recruit/issues/81)) ([dea798b](https://github.com/miracum/recruit/commit/dea798b7d6e00481767582ac373138a1c6193c52))
* **deps:** updated all deps ([#99](https://github.com/miracum/recruit/issues/99)) ([9df82e2](https://github.com/miracum/recruit/commit/9df82e25700ad4679d987c6faf49f82ae522e38b))
* fix renovate config ([de32b21](https://github.com/miracum/recruit/commit/de32b2176a60a565769d7900cc8dd4a0f7db22b7))
* **helm:** switched to helm-docs ([30045ca](https://github.com/miracum/recruit/commit/30045ca8686636b4ea26a92b910e27d23e57e7a0))
* test renovate with default config ([#71](https://github.com/miracum/recruit/issues/71)) ([30045ca](https://github.com/miracum/recruit/commit/30045ca8686636b4ea26a92b910e27d23e57e7a0))
* use standard preset for renovate config again ([0ce2d7d](https://github.com/miracum/recruit/commit/0ce2d7d40a3684d9ad3fa37ab1754b4b893216bc))
* use the omop cdm init container hosted on ghcr.io ([#67](https://github.com/miracum/recruit/issues/67)) ([2bd1de9](https://github.com/miracum/recruit/commit/2bd1de9a1b966bc3cf5cefff27c3088ff461a352))

## [10.0.8](https://github.com/miracum/recruit/compare/v10.0.7...v10.0.8) (2023-02-16)


### Bug Fixes

* **list:** handle unset user object in admin role check ([#66](https://github.com/miracum/recruit/issues/66)) ([bcc3e0c](https://github.com/miracum/recruit/commit/bcc3e0c2f0613640090ab6f1486ba1c42a6def2e))


### Documentation

* enable permalink support ([51aff32](https://github.com/miracum/recruit/commit/51aff3235ec9aba2ad33ad5b253600ee4865b514))
* switch to OCI-based installation instructions for kubernetes ([0b5cbe6](https://github.com/miracum/recruit/commit/0b5cbe6da4408f40a5c846ced462a7f551128556))


### CI/CD

* added workflow to reset Chart.yaml changelog annotations on release ([7a8e7aa](https://github.com/miracum/recruit/commit/7a8e7aa730a8e7d576caf169aca7e8d361bc29fd))


### Miscellaneous Chores

* **deps:** update docker.io/bitnami/kubectl:1.24.8 docker digest to 9c1bd1f ([#61](https://github.com/miracum/recruit/issues/61)) ([d6d38ff](https://github.com/miracum/recruit/commit/d6d38ff2cf7b4cee93ab701061b4a4d4c9f8f970))
* **deps:** update docker.io/library/gradle:7.6.0 docker digest to bd88522 ([#62](https://github.com/miracum/recruit/issues/62)) ([6d1317a](https://github.com/miracum/recruit/commit/6d1317a89ee0fda8a2989f6738ac5f8fa9d8b411))

## [10.0.7](https://github.com/miracum/recruit/compare/v10.0.6...v10.0.7) (2023-01-18)


### Bug Fixes

* **docker-compose:** mount path for the notify rules config file ([fc654b8](https://github.com/miracum/recruit/commit/fc654b856f3e29c18a12c712a1385e61e95b895a))


### Miscellaneous Chores

* **helm:** reset Chart.yaml changelog ([862cf89](https://github.com/miracum/recruit/commit/862cf899ae5d223838147d1b0a803492fea789c4))

## [10.0.6](https://github.com/miracum/recruit/compare/v10.0.5...v10.0.6) (2023-01-17)


### CI/CD

* fix secret for helm sync job in reusable workflow ([e283cbb](https://github.com/miracum/recruit/commit/e283cbb7f21525973e299aadf2a54d71e0562185))

## [10.0.5](https://github.com/miracum/recruit/compare/v10.0.4...v10.0.5) (2023-01-16)


### CI/CD

* fixed sync helm chart permissions ([3c19e7b](https://github.com/miracum/recruit/commit/3c19e7bdf0f26471510da3de2b8da599bbc89b14))


### Miscellaneous Chores

* **deps:** refresh pip-compile outputs ([#56](https://github.com/miracum/recruit/issues/56)) ([efe24e6](https://github.com/miracum/recruit/commit/efe24e6a0c1af4bdb46f43a313434116cd0fb2b0))

## [10.0.4](https://github.com/miracum/recruit/compare/v10.0.3...v10.0.4) (2023-01-15)


### CI/CD

* moved helm chart sync job back to release ([30ec03d](https://github.com/miracum/recruit/commit/30ec03d91fc61652ddfc14b9101b4065b23c4ff3))
* run chart sync on master for testing ([734beee](https://github.com/miracum/recruit/commit/734beeea74406d4fa48ca03496063ec7304b19d9))

## [10.0.3](https://github.com/miracum/recruit/compare/v10.0.2...v10.0.3) (2023-01-15)


### CI/CD

* possibly fixed helm chart sync job ([51c1a87](https://github.com/miracum/recruit/commit/51c1a8751135db8036c9d7bfcda91b772bef382f))

## [10.0.2](https://github.com/miracum/recruit/compare/v10.0.1...v10.0.2) (2023-01-15)


### CI/CD

* added job to sync chart to central chart repo ([#52](https://github.com/miracum/recruit/issues/52)) ([f07a089](https://github.com/miracum/recruit/commit/f07a089486439cd22da459ace9a0a412ebb34431))

## [10.0.1](https://github.com/miracum/recruit/compare/v10.0.0...v10.0.1) (2023-01-14)


### CI/CD

* fixed helm dependency update and possibly ci permissions ([#49](https://github.com/miracum/recruit/issues/49)) ([6e73191](https://github.com/miracum/recruit/commit/6e7319154eb9f4e7b0530fb9189dd9ef572ce8ac))

## [10.0.0](https://github.com/miracum/recruit/compare/v9.16.0...v10.0.0) (2023-01-14)


### ⚠ BREAKING CHANGES

* moved source code to monorepo (#34)

### Features

* moved source code to monorepo ([#34](https://github.com/miracum/recruit/issues/34)) ([6005389](https://github.com/miracum/recruit/commit/6005389ead1129a22acb7dc8d69c11fdf838e8e8))


### Miscellaneous Chores

* **deps:** update dependency certifi to v2022.12.7 [security] ([bd58732](https://github.com/miracum/recruit/commit/bd587322a65572b3c2ef85171804055860251c7d))
* fixed list cve and disabled automerge ([#47](https://github.com/miracum/recruit/issues/47)) ([a437045](https://github.com/miracum/recruit/commit/a437045f23156fdb89701f621ab5bcea5f31625a))


### CI/CD

* added helm linting workflow ([#48](https://github.com/miracum/recruit/issues/48)) ([fcdd266](https://github.com/miracum/recruit/commit/fcdd266113d1f879d5c50a08d18a7a02952f5b28))
