# Changelog

## [1.19.0](https://github.com/xy36/birdbreeder/compare/v1.18.0...v1.19.0) (2026-12-30)


### Features

* **account:** email sign-in, sign-out and account deletion ([#158](https://github.com/xy36/birdbreeder/issues/158)) ([51cb86c](https://github.com/xy36/birdbreeder/commit/51cb86c8e5c894aa3e50d8ac5f9b1aa897121256)), closes [#101](https://github.com/xy36/birdbreeder/issues/101)
* **account:** export all data straight from the online account card ([#191](https://github.com/xy36/birdbreeder/issues/191)) ([2c42de7](https://github.com/xy36/birdbreeder/commit/2c42de7b3c57f2ff558e6589a499fcbb97c220f9))
* **account:** give existing devices 30 days without an account ([#229](https://github.com/xy36/birdbreeder/issues/229)) ([2303b57](https://github.com/xy36/birdbreeder/commit/2303b57d2baf6c2b0d24ec781f06329eb6615d7d))
* **account:** request the confirmation mail again and change the password ([#237](https://github.com/xy36/birdbreeder/issues/237)) ([27cbc74](https://github.com/xy36/birdbreeder/commit/27cbc7453509a6756dde62ea6269e74b92cc00d6))
* **account:** require an account and connect the Bestand by itself ([#228](https://github.com/xy36/birdbreeder/issues/228)) ([761d8df](https://github.com/xy36/birdbreeder/commit/761d8df68b2edb3c695bf3f301224aff2b5f43d8))
* **account:** set a forgotten password with a code from the mail ([#235](https://github.com/xy36/birdbreeder/issues/235)) ([8ee516d](https://github.com/xy36/birdbreeder/commit/8ee516de45ee28519ae2613919b237bc4259d6f6))
* **account:** sign in with Google on the web and on Android ([#248](https://github.com/xy36/birdbreeder/issues/248)) ([29ef608](https://github.com/xy36/birdbreeder/commit/29ef60862da37bb589d465ff47ee7adb92635d67))
* **android:** build a test app next to the real one ([#293](https://github.com/xy36/birdbreeder/issues/293)) ([c218c43](https://github.com/xy36/birdbreeder/commit/c218c4396e0db0ad32a38e734e4c23e16203efca))
* **android:** keep app data out of the automatic Google backup ([#277](https://github.com/xy36/birdbreeder/issues/277)) ([913ce3a](https://github.com/xy36/birdbreeder/commit/913ce3ab4ad77a1c8f360e86a9998c5f3220d191))
* **backup:** add the backup public key and install age 1.3 ([#224](https://github.com/xy36/birdbreeder/issues/224)) ([cde4ac5](https://github.com/xy36/birdbreeder/commit/cde4ac5e1dad995bd9aee1141609661168ed4548))
* **backup:** refuse backups whose database is newer than the app ([#152](https://github.com/xy36/birdbreeder/issues/152)) ([9d54644](https://github.com/xy36/birdbreeder/commit/9d54644ec77408dc3fe888724be19024a40ff284)), closes [#97](https://github.com/xy36/birdbreeder/issues/97)
* **backup:** store backups in any S3 service, Hetzner Object Storage first ([#225](https://github.com/xy36/birdbreeder/issues/225)) ([0ba2b78](https://github.com/xy36/birdbreeder/commit/0ba2b787a76f9535e513350408868d1042ac3ff5))
* **backup:** store every Storage file only once ([#226](https://github.com/xy36/birdbreeder/issues/226)) ([111229c](https://github.com/xy36/birdbreeder/commit/111229c0c16b9f2215c38486788ce38af7471de1))
* **bestands:** switch, join and manage shared Bestände in the app ([#213](https://github.com/xy36/birdbreeder/issues/213)) ([0bd67e5](https://github.com/xy36/birdbreeder/commit/0bd67e5e9991ccbfe308f3defeb739f08e19157b))
* **birds:** compare selected birds side by side ([#199](https://github.com/xy36/birdbreeder/issues/199)) ([465392c](https://github.com/xy36/birdbreeder/commit/465392c7b4a32f7962a96e534d58958f0ae53001))
* **birds:** filter the table through its column headers ([#266](https://github.com/xy36/birdbreeder/issues/266)) ([dabd1c0](https://github.com/xy36/birdbreeder/commit/dabd1c025842b19b83b0a4747300cfa35b67e839))
* **birds:** mark external ancestors and keep them out of lists and counts ([#145](https://github.com/xy36/birdbreeder/issues/145)) ([ce2ff05](https://github.com/xy36/birdbreeder/commit/ce2ff055a2a5ed8fc18be5ddae95d87e40e89f44))
* **birds:** show every bird with sex, color dot and ring number alike ([#58](https://github.com/xy36/birdbreeder/issues/58)) ([9366bbe](https://github.com/xy36/birdbreeder/commit/9366bbe594bca6a8fe19574cfd13c8b15b30efb9))
* **birds:** show offspring as compact rows ([#278](https://github.com/xy36/birdbreeder/issues/278)) ([df73142](https://github.com/xy36/birdbreeder/commit/df731423b16d9766b769c0fcd1544e936885ded5))
* **birds:** show the birds as a wide, sortable table on large screens ([#148](https://github.com/xy36/birdbreeder/issues/148)) ([531cf13](https://github.com/xy36/birdbreeder/commit/531cf13ab6719e3b8057f859fff26e897d76aa88)), closes [#87](https://github.com/xy36/birdbreeder/issues/87)
* **birds:** show the owner of a new bird only on request ([#267](https://github.com/xy36/birdbreeder/issues/267)) ([f1a95a2](https://github.com/xy36/birdbreeder/commit/f1a95a2bc59cf081a4ec4bc00149368665cb08d4))
* **birds:** take over birds of other owners as sold ([#268](https://github.com/xy36/birdbreeder/issues/268)) ([4ec4ce7](https://github.com/xy36/birdbreeder/commit/4ec4ce7927360ce3cfef0d5f6507d9f12a2a280d))
* **breedings:** planning board with live inbreeding coefficients ([#208](https://github.com/xy36/birdbreeder/issues/208)) ([2596e57](https://github.com/xy36/birdbreeder/commit/2596e5716642abb49681fda084ebb6012c36e577))
* **contacts:** add a photo to a contact ([#269](https://github.com/xy36/birdbreeder/issues/269)) ([d89ac82](https://github.com/xy36/birdbreeder/commit/d89ac828006769ffe65a3a904e766e96bcbafb2c))
* **dashboard:** breeding, stock and finances year by year ([#209](https://github.com/xy36/birdbreeder/issues/209)) ([7ea2c84](https://github.com/xy36/birdbreeder/commit/7ea2c8440f8b5caea9b96ee5339e0172ac1ced1b))
* **data:** file every record under a local Bestand and add a trash mark ([#150](https://github.com/xy36/birdbreeder/issues/150)) ([5191aea](https://github.com/xy36/birdbreeder/commit/5191aeae5c1df4d003267a2b3c10d314a7337370)), closes [#95](https://github.com/xy36/birdbreeder/issues/95)
* **data:** move deleted records to a 30-day trash with restore ([#151](https://github.com/xy36/birdbreeder/issues/151)) ([fec2e2e](https://github.com/xy36/birdbreeder/commit/fec2e2e3e79f37b6fb0f46a5ca6d5e327769b0e7)), closes [#98](https://github.com/xy36/birdbreeder/issues/98)
* **data:** repositories report changes and the cubit follows them live ([#137](https://github.com/xy36/birdbreeder/issues/137)) ([0c6d0b5](https://github.com/xy36/birdbreeder/commit/0c6d0b5206cc5eedfd1000f3318f4acf3e9eb7eb)), closes [#84](https://github.com/xy36/birdbreeder/issues/84)
* **data:** repository stamps created/updated reliably and issues UUIDv7 ids ([#138](https://github.com/xy36/birdbreeder/issues/138)) ([2efaf54](https://github.com/xy36/birdbreeder/commit/2efaf54cc7b664f8a33d0d90a4841069e82fdebe)), closes [#85](https://github.com/xy36/birdbreeder/issues/85)
* **demo:** show the example data in the user's language ([#289](https://github.com/xy36/birdbreeder/issues/289)) ([7ad7a9a](https://github.com/xy36/birdbreeder/commit/7ad7a9a0487aa3d6f0b193c217cf15ce71c50223))
* **finances:** offer to book purchase and sale prices ([#263](https://github.com/xy36/birdbreeder/issues/263)) ([c9dfc08](https://github.com/xy36/birdbreeder/commit/c9dfc0811b54c040733d760cca851ce1148f96cc))
* **finances:** show an overview with the category split beside the bookings on wide screens ([#206](https://github.com/xy36/birdbreeder/issues/206)) ([6fd8ba1](https://github.com/xy36/birdbreeder/commit/6fd8ba1051a34f9d649c1d310a6e8d6f87d5d922))
* **home:** hatch cards show egg of clutch, incubation progress and pair ([#59](https://github.com/xy36/birdbreeder/issues/59)) ([79aa3a2](https://github.com/xy36/birdbreeder/commit/79aa3a2df9c9602cdd72e8313c0dfd2c5f81691e))
* **home:** show today's overview in two columns on wide screens ([#205](https://github.com/xy36/birdbreeder/issues/205)) ([bb4a03b](https://github.com/xy36/birdbreeder/commit/bb4a03bfa5c9f7432ef6ef013ca18719fdce9db5))
* **home:** today's nest tasks and brood phases on the start page ([#56](https://github.com/xy36/birdbreeder/issues/56)) ([6fc08c6](https://github.com/xy36/birdbreeder/commit/6fc08c671f2e43952207a7a0996982b103f60dc4))
* **images:** make list previews of bird photos ([#143](https://github.com/xy36/birdbreeder/issues/143)) ([957fb7f](https://github.com/xy36/birdbreeder/commit/957fb7f3a6df6588912783878ba47c62bc7dc681))
* **ios:** add the privacy manifest ([#283](https://github.com/xy36/birdbreeder/issues/283)) ([bcb609e](https://github.com/xy36/birdbreeder/commit/bcb609edd5fe3fdfce090106e3ec921fda58d708))
* **layout:** keep the list beside the detail on wide screens ([#142](https://github.com/xy36/birdbreeder/issues/142)) ([1cca2d2](https://github.com/xy36/birdbreeder/commit/1cca2d2bda02bf3e547040ff3ad2ba2537d60fe9)), closes [#87](https://github.com/xy36/birdbreeder/issues/87)
* **layout:** one set of breakpoints, and two columns on a tablet in portrait ([#219](https://github.com/xy36/birdbreeder/issues/219)) ([1e72562](https://github.com/xy36/birdbreeder/commit/1e7256294096c7d3419713b921418bef95c43dad))
* **layout:** use the whole browser width for lists and details ([#204](https://github.com/xy36/birdbreeder/issues/204)) ([73ab0ee](https://github.com/xy36/birdbreeder/commit/73ab0eedfefd26c5a1723e5c00791dead808d62f))
* **more:** keep the More menu beside its pages on wide screens ([#207](https://github.com/xy36/birdbreeder/issues/207)) ([2d6a04b](https://github.com/xy36/birdbreeder/commit/2d6a04b76ad629d9feb5e9ed52a028504f683369))
* **ops:** health report, alarm workflow and runbook ([#183](https://github.com/xy36/birdbreeder/issues/183)) ([1a6b072](https://github.com/xy36/birdbreeder/commit/1a6b072d4d094e19fa5b7d2577de24a3dc00cfb7))
* **passport:** hand over birds as passport files and import them with a preview ([#144](https://github.com/xy36/birdbreeder/issues/144)) ([dfd399f](https://github.com/xy36/birdbreeder/commit/dfd399f973347eb95151bbbbb5f97b8ea6e492b9))
* **pedigree:** select, center and zoom in the pedigree with a details panel ([#201](https://github.com/xy36/birdbreeder/issues/201)) ([5c539b9](https://github.com/xy36/birdbreeder/commit/5c539b94e02814a8b247834b7516d14e9d96dac7))
* **photos:** show previews while loading and photos as they arrive ([#262](https://github.com/xy36/birdbreeder/issues/262)) ([d8df3ae](https://github.com/xy36/birdbreeder/commit/d8df3ae2246033aad5da6ead6a119c8cd7455e8f))
* **pickers:** create entries from every list and open it at the field on computers ([#258](https://github.com/xy36/birdbreeder/issues/258)) ([9ed6df5](https://github.com/xy36/birdbreeder/commit/9ed6df52d66896ef4fd0d1503ab780ab0c8c5c52))
* **platform:** put native-only code behind platform seams so the web build compiles ([#139](https://github.com/xy36/birdbreeder/issues/139)) ([19191a7](https://github.com/xy36/birdbreeder/commit/19191a70452cc6a4d586bc75aa41f466b4b086bf))
* **print:** cage cards and a sale list template ([#210](https://github.com/xy36/birdbreeder/issues/210)) ([9ea6400](https://github.com/xy36/birdbreeder/commit/9ea6400aaad63713ab40ea4b805b1272e2ee20cc))
* **privacy:** delete accepted transfer files, share the name only on request ([#276](https://github.com/xy36/birdbreeder/issues/276)) ([8e04296](https://github.com/xy36/birdbreeder/commit/8e04296caf136a566a3f9869b594660e6b829ede))
* **reminders:** remind of the tasks in every Bestand on the device ([#218](https://github.com/xy36/birdbreeder/issues/218)) ([b75e46c](https://github.com/xy36/birdbreeder/commit/b75e46cc57fadac719173bb4adc295074823e33c))
* **server:** apply RevenueCat webhook events to the buyer's plan ([#173](https://github.com/xy36/birdbreeder/issues/173)) ([04f9526](https://github.com/xy36/birdbreeder/commit/04f95264f8e86c814f334474b6f62d3b18902c86))
* **server:** full schema with plans, usage and Drift parity check ([#156](https://github.com/xy36/birdbreeder/issues/156)) ([56ba887](https://github.com/xy36/birdbreeder/commit/56ba88724a90a7b913880371fd904d8037a2622d))
* **server:** grant plans by hand and check the account's own limit ([#180](https://github.com/xy36/birdbreeder/issues/180)) ([69443cf](https://github.com/xy36/birdbreeder/commit/69443cf371af169943b6ba65c927efc14844d27e))
* **server:** nightly encrypted backup export to Cloudflare R2 ([#214](https://github.com/xy36/birdbreeder/issues/214)) ([a4dcc95](https://github.com/xy36/birdbreeder/commit/a4dcc95896777b088e44780637b11df4fc8f9ef4))
* **server:** schedule plan end, deletion, trash purge and cleanup jobs ([#169](https://github.com/xy36/birdbreeder/issues/169)) ([14d156f](https://github.com/xy36/birdbreeder/commit/14d156ff42a6e7cee4cb10e432a897e121a8e42d))
* **server:** shared Bestände with invitations and members ([#212](https://github.com/xy36/birdbreeder/issues/212)) ([0c2552a](https://github.com/xy36/birdbreeder/commit/0c2552ab1c94c3050fc92a7b5204a9a733497fbd))
* **server:** transfers with storage, expiry and a public lookup ([#157](https://github.com/xy36/birdbreeder/issues/157)) ([33729c0](https://github.com/xy36/birdbreeder/commit/33729c07b5c4c45b1268fd624b43ee09d07be14d))
* show active filters and offer an overview in the filter bar ([#264](https://github.com/xy36/birdbreeder/issues/264)) ([4b21851](https://github.com/xy36/birdbreeder/commit/4b218516db8bfeae5d6b9d8369e56c01b51e6472))
* **sync:** always sync, let the plan only limit new active birds ([#227](https://github.com/xy36/birdbreeder/issues/227)) ([780df5b](https://github.com/xy36/birdbreeder/commit/780df5b0ccad86f29f91705de19a63ae0a7dbf53))
* **sync:** link the first and further devices and sign out with a choice ([#164](https://github.com/xy36/birdbreeder/issues/164)) ([6145746](https://github.com/xy36/birdbreeder/commit/61457466876c4981180b455ec569464995747955)), closes [#112](https://github.com/xy36/birdbreeder/issues/112)
* **sync:** local Supabase and a prototype of the own sync ([#153](https://github.com/xy36/birdbreeder/issues/153)) ([c968a04](https://github.com/xy36/birdbreeder/commit/c968a041cb863a83619e33f22990a7b381a39029))
* **sync:** merge a further device's records into the account's Bestand ([#200](https://github.com/xy36/birdbreeder/issues/200)) ([8d05ae9](https://github.com/xy36/birdbreeder/commit/8d05ae9c3a4e05bf1d9abc7f96e8996b45c5d71c))
* **sync:** pause sync after the grace period and show plan usage ([#166](https://github.com/xy36/birdbreeder/issues/166)) ([c9f6e4e](https://github.com/xy36/birdbreeder/commit/c9f6e4eadf78dcc17940e7c25df2a4d494bee148)), closes [#114](https://github.com/xy36/birdbreeder/issues/114)
* **sync:** record field changes and run the sync with backoff and status ([#163](https://github.com/xy36/birdbreeder/issues/163)) ([ab8e728](https://github.com/xy36/birdbreeder/commit/ab8e7286cea2a2b93536a150493a6390705c8a50)), closes [#111](https://github.com/xy36/birdbreeder/issues/111)
* **sync:** refuse apps below the minimum version and ask to update ([#174](https://github.com/xy36/birdbreeder/issues/174)) ([b6a8b70](https://github.com/xy36/birdbreeder/commit/b6a8b70f77342e3694ad5239ccac89e9d02a68e2))
* **sync:** reload after purged deletions and keep data when the Bestand is gone ([#175](https://github.com/xy36/birdbreeder/issues/175)) ([eb93aff](https://github.com/xy36/birdbreeder/commit/eb93aff9e2ac7e8ca336bc8ce41082fc88f0f5c6))
* **sync:** show a banner when the server refuses an outdated app ([#244](https://github.com/xy36/birdbreeder/issues/244)) ([ab8237a](https://github.com/xy36/birdbreeder/commit/ab8237a14d1412fd7831ea56cd82289526dbe041))
* **sync:** sync bird photos with plan limit and storage cleanup ([#165](https://github.com/xy36/birdbreeder/issues/165)) ([3c2d2a7](https://github.com/xy36/birdbreeder/commit/3c2d2a76b35c43c13cc0644392ffb93e91e413ba)), closes [#113](https://github.com/xy36/birdbreeder/issues/113)
* **sync:** tidy records after sync and merge duplicates ([#168](https://github.com/xy36/birdbreeder/issues/168)) ([41c1bcb](https://github.com/xy36/birdbreeder/commit/41c1bcbde7bb1db3148887864a6bd35bcae63e09)), closes [#120](https://github.com/xy36/birdbreeder/issues/120)
* **transfer:** apply accepted transfers at app start, sign-in and resume ([#160](https://github.com/xy36/birdbreeder/issues/160)) ([ecede47](https://github.com/xy36/birdbreeder/commit/ecede471f11dd02659864b74adbdba34efce4e6a)), closes [#103](https://github.com/xy36/birdbreeder/issues/103)
* **transfer:** hand over birds by code and accept them in the app ([#159](https://github.com/xy36/birdbreeder/issues/159)) ([bcc4eca](https://github.com/xy36/birdbreeder/commit/bcc4ecab17d7376def15a93d9e011c7090e02a88)), closes [#103](https://github.com/xy36/birdbreeder/issues/103)
* **transfer:** link contacts to app accounts and hand over directly ([#211](https://github.com/xy36/birdbreeder/issues/211)) ([96d5eea](https://github.com/xy36/birdbreeder/commit/96d5eeabd02bb07f135eb88546c3ee40b6a3dc5c))
* **transfer:** open transfer links in the app and scan the QR code ([#162](https://github.com/xy36/birdbreeder/issues/162)) ([4dce3ff](https://github.com/xy36/birdbreeder/commit/4dce3ff28fe57443242d41804f218886d1f1a571)), closes [#105](https://github.com/xy36/birdbreeder/issues/105)
* use the filter bar for bookings and cages too ([#265](https://github.com/xy36/birdbreeder/issues/265)) ([5538a2c](https://github.com/xy36/birdbreeder/commit/5538a2c98a811f8b1b52d87b2989cbd5df36be0a))
* **ux:** add to a detail from its header on wide screens, and from an empty history ([#222](https://github.com/xy36/birdbreeder/issues/222)) ([7e1113c](https://github.com/xy36/birdbreeder/commit/7e1113c538796c7e9dacc3f446e0f226e7ceec8a))
* **ux:** logo and sync status in the rail, More opens Account on wide screens ([#221](https://github.com/xy36/birdbreeder/issues/221)) ([c6c610f](https://github.com/xy36/birdbreeder/commit/c6c610f3425b5b81947487588b1d120cfd729a7d))
* **web:** announce new deployments and allow Supabase in the CSP ([#171](https://github.com/xy36/birdbreeder/issues/171)) ([38c09b1](https://github.com/xy36/birdbreeder/commit/38c09b1410efc7863dd2f58e9183e0b1d7a0d9a6))
* **web:** bundle fonts and database files so the web app starts offline ([#140](https://github.com/xy36/birdbreeder/issues/140)) ([4a8f5d7](https://github.com/xy36/birdbreeder/commit/4a8f5d7d0b6892c5bb2b579fcb8fedf9ad3f725e)), closes [#92](https://github.com/xy36/birdbreeder/issues/92)
* **web:** download a backup and restore one in the browser ([#184](https://github.com/xy36/birdbreeder/issues/184)) ([bcce9d0](https://github.com/xy36/birdbreeder/commit/bcce9d04207943b75cc8568190e51264a3efaa2b))
* **web:** exports download in the browser; zips open in the Wasm build ([#186](https://github.com/xy36/birdbreeder/issues/186)) ([180fb01](https://github.com/xy36/birdbreeder/commit/180fb01bb1472fdbf17a1d1677490d3968139958))
* **web:** give the trash its own entry in the navigation rail ([#232](https://github.com/xy36/birdbreeder/issues/232)) ([5b18645](https://github.com/xy36/birdbreeder/commit/5b186455b6cce4dd023b42b3757ca9c85be6f2a5))
* **web:** keep photos in the browser and download them separately ([#185](https://github.com/xy36/birdbreeder/issues/185)) ([468bf9d](https://github.com/xy36/birdbreeder/commit/468bf9ddc370fecbe9459cd1da797a57327b03ff))
* **web:** link every page in the navigation rail and let it be widened ([#231](https://github.com/xy36/birdbreeder/issues/231)) ([5697908](https://github.com/xy36/birdbreeder/commit/5697908cdc52b71c4b90982ea1ebbd096c2ff914))
* **web:** menus, dialogs and lists at the button instead of sheets on computers ([#259](https://github.com/xy36/birdbreeder/issues/259)) ([de65664](https://github.com/xy36/birdbreeder/commit/de656647b9662bdfe85176f030ee8dc92adef240))
* **web:** offer to install the app on the account page ([#270](https://github.com/xy36/birdbreeder/issues/270)) ([2866a3b](https://github.com/xy36/birdbreeder/commit/2866a3b262c84b4cdc1c5bffd09e5930c34da149))
* **web:** one active tab, persistent storage and a local data reset ([#187](https://github.com/xy36/birdbreeder/issues/187)) ([8fcd1dc](https://github.com/xy36/birdbreeder/commit/8fcd1dc912ebff7b9fa297b67b45a8d4899c93db))
* **web:** select several birds, keyboard shortcuts and a full manifest ([#188](https://github.com/xy36/birdbreeder/issues/188)) ([b9ab646](https://github.com/xy36/birdbreeder/commit/b9ab646f06203ce07717bd8dffc3697631608f96))
* **website:** add pricing and FAQ pages in German and English ([#193](https://github.com/xy36/birdbreeder/issues/193)) ([2630ec9](https://github.com/xy36/birdbreeder/commit/2630ec96718efc07556df7cedb83772a2c3868ef))
* **website:** add the public site with the server-rendered transfer page ([#161](https://github.com/xy36/birdbreeder/issues/161)) ([cb61c71](https://github.com/xy36/birdbreeder/commit/cb61c7108016d1e517eaf392f595cd6206e77c2d))
* **website:** start, pricing and FAQ in all six languages ([#198](https://github.com/xy36/birdbreeder/issues/198)) ([d1dc611](https://github.com/xy36/birdbreeder/commit/d1dc61160b635bdd36860e823b8ba58f6fc534cc))
* **web:** start offline with a network-first service worker ([#189](https://github.com/xy36/birdbreeder/issues/189)) ([e6aab4a](https://github.com/xy36/birdbreeder/commit/e6aab4a8bd0f46f9e80f847aa622c793417a8b6f))


### Bug Fixes

* **a11y:** keep the names of text fields once they hold text ([#245](https://github.com/xy36/birdbreeder/issues/245)) ([67850d4](https://github.com/xy36/birdbreeder/commit/67850d4fe3327aab64d4b01851d38f0be80d224d))
* **a11y:** label every icon button and space the header editor fields ([#194](https://github.com/xy36/birdbreeder/issues/194)) ([2d5a87c](https://github.com/xy36/birdbreeder/commit/2d5a87ce4924fc69e42fe3eeb726ec8eed1be63b))
* **account:** ask again whether Google sign-in is available ([#284](https://github.com/xy36/birdbreeder/issues/284)) ([41c0a3e](https://github.com/xy36/birdbreeder/commit/41c0a3ee7dd0be76beb7362f25f22e620368c666))
* **account:** restart and drop photos when signing out with removal ([#195](https://github.com/xy36/birdbreeder/issues/195)) ([8904721](https://github.com/xy36/birdbreeder/commit/8904721d8f8892362d635c8bf9b39c30c994704e))
* **app:** open the app after onboarding and offer to switch sync on ([#179](https://github.com/xy36/birdbreeder/issues/179)) ([e6139d6](https://github.com/xy36/birdbreeder/commit/e6139d6f06d22bc6704b9c2275cafab56df0ce1e))
* **bestands:** keep photos of every Bestand and leave shared ones on sign-out ([#216](https://github.com/xy36/birdbreeder/issues/216)) ([ca9ddbf](https://github.com/xy36/birdbreeder/commit/ca9ddbfce8de7f217598662f8efdd1df5fecfcd2))
* **birds:** count and mark birds for sale without an asking price ([#241](https://github.com/xy36/birdbreeder/issues/241)) ([568eee6](https://github.com/xy36/birdbreeder/commit/568eee63c6540412b980c1c1cb91157aeae7de6f))
* **birds:** fill new birds from an egg correctly ([#285](https://github.com/xy36/birdbreeder/issues/285)) ([06f04da](https://github.com/xy36/birdbreeder/commit/06f04da0dd8b11570c5613ad6bc55c18f41d08ab))
* **birds:** name the user as breeder of home-bred birds ([#286](https://github.com/xy36/birdbreeder/issues/286)) ([07c642c](https://github.com/xy36/birdbreeder/commit/07c642c9c49f1b794257946fdae577d72ae9426a))
* **ci:** confirm hosted Supabase changes in the deploy ([#177](https://github.com/xy36/birdbreeder/issues/177)) ([71eef58](https://github.com/xy36/birdbreeder/commit/71eef58b3a2725419d19b394ecf27de610c463c1))
* **ci:** push migrations to the linked Supabase project ([#176](https://github.com/xy36/birdbreeder/issues/176)) ([9c31910](https://github.com/xy36/birdbreeder/commit/9c3191016e511c07fdbb4f0d4bb75ce1f0419806))
* **i18n:** translate the last texts that were built in ([#271](https://github.com/xy36/birdbreeder/issues/271)) ([eee9ed6](https://github.com/xy36/birdbreeder/commit/eee9ed6438167a55397214f83c21ad5d8d2db67a))
* **server:** grant reading plan limits to signed-in users ([#178](https://github.com/xy36/birdbreeder/issues/178)) ([3616036](https://github.com/xy36/birdbreeder/commit/36160364478e70ab3ac6fca460a323304d1d24e5))
* **server:** run every edge function in Frankfurt ([#246](https://github.com/xy36/birdbreeder/issues/246)) ([d03e4f2](https://github.com/xy36/birdbreeder/commit/d03e4f286d5fb391b8d5c3f6fcf09b4277057e81))
* **sync:** finish the sync with the new engine instead of hanging ([#192](https://github.com/xy36/birdbreeder/issues/192)) ([3c461a7](https://github.com/xy36/birdbreeder/commit/3c461a791cfb34109d2322c2e7e4c50a9d6c9ccf))
* **sync:** make merging the main choice when both sides have data ([#243](https://github.com/xy36/birdbreeder/issues/243)) ([f03c801](https://github.com/xy36/birdbreeder/commit/f03c80177ce2e31941b16c035b09b1057ceb7c5b))
* **ux:** readable contrast for every text color, no boxes nested in pair cards ([#223](https://github.com/xy36/birdbreeder/issues/223)) ([f43a814](https://github.com/xy36/birdbreeder/commit/f43a814ce61072949a21734a39c96e1905b3f681))
* **ux:** whole ring numbers, swipe hint on chip rows, no back arrow beside the list ([#220](https://github.com/xy36/birdbreeder/issues/220)) ([914808d](https://github.com/xy36/birdbreeder/commit/914808d275135a56d5319e1605e7b3986f3e4e4b))
* **web:** announce the update bar to screen readers ([#288](https://github.com/xy36/birdbreeder/issues/288)) ([ccd3a1e](https://github.com/xy36/birdbreeder/commit/ccd3a1ef877967dd41ac6a2de24bfb21df0c88f7))
* **web:** keep the page title, show a loading screen, add robots.txt ([#190](https://github.com/xy36/birdbreeder/issues/190)) ([d9a9758](https://github.com/xy36/birdbreeder/commit/d9a97581809e17871e4088da550720ecc3a02ed1))
* **web:** no backup calls in the browser, keep the session, readable rail ([#181](https://github.com/xy36/birdbreeder/issues/181)) ([2158ab4](https://github.com/xy36/birdbreeder/commit/2158ab496cc281f0bbd1fb7a0019523a8744cec3))
* **web:** no backup calls in the browser, keep the session, readable rail ([#182](https://github.com/xy36/birdbreeder/issues/182)) ([c0882d4](https://github.com/xy36/birdbreeder/commit/c0882d4c1bea2dd14d099798ce2547ed5821d2b6))
* **web:** reset deletes the databases of shared Bestände too ([#217](https://github.com/xy36/birdbreeder/issues/217)) ([dd00ce5](https://github.com/xy36/birdbreeder/commit/dd00ce591618660b26a5a538027de25c3be4989c))
* **web:** resetting the browser no longer hangs in Safari ([#261](https://github.com/xy36/birdbreeder/issues/261)) ([6071784](https://github.com/xy36/birdbreeder/commit/6071784191ee3124d7a0ef8c1c38a2802816e496))
* **web:** store changes in Safari before the page may reload ([#260](https://github.com/xy36/birdbreeder/issues/260)) ([71065df](https://github.com/xy36/birdbreeder/commit/71065df2c8637caf79b277c86b3570a7fa1b9b03))


### Performance Improvements

* **sync:** move photo files six at once and measure K5 with 3,000 photos ([#215](https://github.com/xy36/birdbreeder/issues/215)) ([abff69a](https://github.com/xy36/birdbreeder/commit/abff69a23a512de9cac6249618b878c071692bf1))

## [1.18.0](https://github.com/xy36/birdbreeder/compare/v1.17.0...v1.18.0) (2026-12-01)


### Features

* **birds:** health records with weight chart, medication and cause of death ([#53](https://github.com/xy36/birdbreeder/issues/53)) ([b2423f6](https://github.com/xy36/birdbreeder/commit/b2423f60bed571eb6ee896a94c9d65c35c94bfc2))
* **breedings:** breeding statistics per season and pair ([#52](https://github.com/xy36/birdbreeder/issues/52)) ([adf56d8](https://github.com/xy36/birdbreeder/commit/adf56d88989cb5d883e70eab10d9c013bbd0d724))
* **breedings:** daily reminders for candling, hatching, ringing and fledging ([#49](https://github.com/xy36/birdbreeder/issues/49)) ([1696b49](https://github.com/xy36/birdbreeder/commit/1696b4984e5c8f9ec7abc315249a88a9837863b0))
* **breedings:** show inbreeding per candidate while picking a mate ([#51](https://github.com/xy36/birdbreeder/issues/51)) ([7315ebf](https://github.com/xy36/birdbreeder/commit/7315ebfec238f715f8d415292214a84d7ba9e632))

## [1.17.0](https://github.com/xy36/birdbreeder/compare/v1.16.0...v1.17.0) (2026-12-01)


### Features

* "Nest" look, breeding calendar, pedigree preview and cage cards ([46722e3](https://github.com/xy36/birdbreeder/commit/46722e30994738313a4225276271f06a312dd333))
* **birds:** bird row with color stripe and small photo ([2d40947](https://github.com/xy36/birdbreeder/commit/2d40947064bbe6e0d1998a0b5368b48fdd81c9d1))
* **birds:** color variety as a small box on the avatar ([792ae0e](https://github.com/xy36/birdbreeder/commit/792ae0e8990d550c0a5e70f7dc87a7e7dbce394a))
* **birds:** read-only bird profile, edit sheets and origin-first create ([3636b95](https://github.com/xy36/birdbreeder/commit/3636b95f4b8c32e65ff501e3f6f5cee0f7f4256e))
* **birds:** show the sex next to the ring number ([532520a](https://github.com/xy36/birdbreeder/commit/532520a7ce6032c002316cb7a31d8a14d697d163))
* **branding:** feather app icon and moss splash screen ([c67619b](https://github.com/xy36/birdbreeder/commit/c67619b2f3aa8cdd009c2f103201ccc8724d98b8))
* **breedings:** sliding header on the breeding pair page; one header for all lists ([3baf999](https://github.com/xy36/birdbreeder/commit/3baf999836acd98c2d0d3f514434f0411daf5abc))
* **contacts:** header slides away while scrolling, like the other lists ([3196361](https://github.com/xy36/birdbreeder/commit/3196361f1358bffcd874be745c10be3ab286c8d1))
* **dev:** load a complete demo stock from the account page ([0c0fc89](https://github.com/xy36/birdbreeder/commit/0c0fc896ca0005e2eef3b3999e3c1f3029b6dc64))
* redesign navigation and unify list, filter and form styling ([271d0b0](https://github.com/xy36/birdbreeder/commit/271d0b0c6c9b49b52ad52b4e9e1f69a9a1255f02))
* **theme:** one muted color per meaning ([5503255](https://github.com/xy36/birdbreeder/commit/550325567f05b5d9d7e626f477992f60188a47b2))
* **ui:** headers slide away while scrolling and return on scroll up ([5680471](https://github.com/xy36/birdbreeder/commit/568047114ac092c44521e699fb29fd1ae9aeaa12))
* **ui:** one search-and-add capsule on every list page ([2f7c889](https://github.com/xy36/birdbreeder/commit/2f7c8898a317ece21dad4e0a5b672dae7d9c1e01))
* **ui:** Phosphor icons throughout the app ([ee25dfc](https://github.com/xy36/birdbreeder/commit/ee25dfc17966bda3d6ad6e4121f8ecbbb1519d08))


### Bug Fixes

* address findings from a full emulator walkthrough ([5279d58](https://github.com/xy36/birdbreeder/commit/5279d58a630132ae0e330b331884ab90ae6dc932))
* **backup:** keep photos of local snapshots and harden restore ([d067cf7](https://github.com/xy36/birdbreeder/commit/d067cf7a52b70daba71391034a9b2cbd4d7cf612))
* **backup:** stop the reminder from firing on fresh installs ([1491e8b](https://github.com/xy36/birdbreeder/commit/1491e8be41fda565e15f07c562ff0aec078f3e2f))
* **birds:** default new birds to the app user in local mode ([b3de3df](https://github.com/xy36/birdbreeder/commit/b3de3df1a74366aca1ed97b0c4e9477097bdf9a2))
* polish the redesign after device checks ([76e05db](https://github.com/xy36/birdbreeder/commit/76e05db77399e956f415da15d5e7d4b572f50d1f))

## [1.16.0](https://github.com/xy36/birdbreeder/compare/v1.15.0...v1.16.0) (2026-08-01)


### Features

* **species:** add a reportable flag and show both flags ([fc50d77](https://github.com/xy36/birdbreeder/commit/fc50d778b2128910be6ed612f43137cefc8d958c))

## [1.15.0](https://github.com/xy36/birdbreeder/compare/v1.14.0...v1.15.0) (2026-07-31)


### Features

* **species:** add endangered flag ([c53f3a7](https://github.com/xy36/birdbreeder/commit/c53f3a777803c87eba611ab641c647a991005f3d))
* **species:** suggest species from iNaturalist while typing ([398a9c3](https://github.com/xy36/birdbreeder/commit/398a9c372ed2439df29440fc64a58863b973970e))
* update bird document builders to handle null values and improve UI layout ([257c5fe](https://github.com/xy36/birdbreeder/commit/257c5fea61668835501ae030ba6b017156c4b067))


### Bug Fixes

* **species:** detach birds when their species is deleted ([3f0559a](https://github.com/xy36/birdbreeder/commit/3f0559a8e03b6b8857fdfb026c789e840c2afb0d))

## [1.14.0](https://github.com/xy36/birdbreeder/compare/v1.13.0...v1.14.0) (2026-07-30)


### Features

* add bird documents (profile, pedigree, transfer script) ([69ac374](https://github.com/xy36/birdbreeder/commit/69ac374d840a704a94f7f33d60e92f7954e91599))

## [1.13.0](https://github.com/xy36/birdbreeder/compare/v1.12.0...v1.13.0) (2026-07-30)


### Features

* Add csv/pdf export ([6abedd6](https://github.com/xy36/birdbreeder/commit/6abedd6d35d1ddb479a56a4940b42a73bfc21633))
* add further languages and language selector ([8d5f0c0](https://github.com/xy36/birdbreeder/commit/8d5f0c086f15409148cf6b9e7e0cb0d95f557527))
* **bird_fields:** integrate BirdSummaryHeader and enhance tab layout with NestedScrollView ([4230069](https://github.com/xy36/birdbreeder/commit/42300695ad6280220f95194638054cf9e0b707d0))
* **contacts:** implement alphabetical grouping and enhanced UI for contacts overview ([26d14b8](https://github.com/xy36/birdbreeder/commit/26d14b848aa5af3909d77a10609f53df3f3f6290))
* **i18n:** add German translations for bird summary fields ([4230069](https://github.com/xy36/birdbreeder/commit/42300695ad6280220f95194638054cf9e0b707d0))
* **icons:** update tab icons for improved clarity ([4230069](https://github.com/xy36/birdbreeder/commit/42300695ad6280220f95194638054cf9e0b707d0))
* implement currency and locale services with cubits for state management ([8d5f0c0](https://github.com/xy36/birdbreeder/commit/8d5f0c086f15409148cf6b9e7e0cb0d95f557527))


### Bug Fixes

* **bottom_dropdown_search:** set modal background color to match theme ([4230069](https://github.com/xy36/birdbreeder/commit/42300695ad6280220f95194638054cf9e0b707d0))

## [1.12.0](https://github.com/xy36/birdbreeder/compare/v1.11.0...v1.12.0) (2026-07-27)


### Features

* Implement cloud backup functionality with image indexing and rework accoutn screen ([2e18218](https://github.com/xy36/birdbreeder/commit/2e182189af2e3563c0b582fedd81ed8d7d7ea71d))
* improve cloud storage funcitonality and add image support ([8390eb7](https://github.com/xy36/birdbreeder/commit/8390eb704384fec5141f39caaa34219e02efaa29))

## [1.11.0](https://github.com/xy36/birdbreeder/compare/v1.10.0...v1.11.0) (2026-06-29)


### Features

* Add speciesId parameter to ParentPickerField and update related components for better filtering ([573e117](https://github.com/xy36/birdbreeder/commit/573e1173851ecc9446b638203cb69c45f661e9b7))

## [1.10.0](https://github.com/xy36/birdbreeder/compare/v1.9.0...v1.10.0) (2026-06-29)


### Features

* Enhance pedigree page and localization with new parent addition labels ([3d4cf75](https://github.com/xy36/birdbreeder/commit/3d4cf751d3cfab957cd221f69921bfe630e8d4d8))
* Implement inbreeding calculator and integrate into breeding pair details and pedigree ([7fe2eff](https://github.com/xy36/birdbreeder/commit/7fe2effaa6a47cec1f5da5aa8d6c3081aba268c0))
* Use sheet for depth selection feature and move tab view to bottom ([a0470a8](https://github.com/xy36/birdbreeder/commit/a0470a830b19f8831ed516f00be4af924e374804))

## [1.9.0](https://github.com/xy36/birdbreeder/compare/v1.8.0...v1.9.0) (2026-06-27)


### Features

* Add release signing configuration and update dependencies in pu… ([c7525c3](https://github.com/xy36/birdbreeder/commit/c7525c34fe411f7fccbb149ac2f5c86d5e7b5e17))
* Add release signing configuration and update dependencies in pubspec.lock ([eb27cd2](https://github.com/xy36/birdbreeder/commit/eb27cd27ecc165fa43edd0454c2d4c6001267600))


### Bug Fixes

* Add keystore properties loading and enable minification for release build ([9684e90](https://github.com/xy36/birdbreeder/commit/9684e90dfe631f3e67fd6b052e586acfdc44cf6c))

## [1.8.0](https://github.com/xy36/birdbreeder/compare/v1.7.0...v1.8.0) (2026-06-27)


### Features

* Add pedigree feature (first version) ([c9cc57c](https://github.com/xy36/birdbreeder/commit/c9cc57cb9244aaefb8a596cf3acd15d3be06897e))
* **onboarding:** implement onboarding screen and related translations ([8e3f854](https://github.com/xy36/birdbreeder/commit/8e3f854b0d73d902af70c55f24ffdaa3ae83de8a))
* Rework egg card and egg actions ([2cf87b2](https://github.com/xy36/birdbreeder/commit/2cf87b2f798e6abe0a3e79b1d0e966a0c33209ec))

## [1.7.0](https://github.com/xy36/birdbreeder/compare/v1.6.0...v1.7.0) (2026-06-20)


### Features

* **eggs:** implement 'add to stock' functionality and update egg status handling ([f423b6a](https://github.com/xy36/birdbreeder/commit/f423b6a562ebd4f9c69ceb1746844de21859833c))
* **finances:** add action menu to transaction row for enhanced user interaction (delete, duplicate, edit) ([31fbc02](https://github.com/xy36/birdbreeder/commit/31fbc0244b057d2d61e36c64e4f4994c49cadf67))
* **formatters:** replace thousands formatter with a new price formatter; update related fields and localization ([36c93b1](https://github.com/xy36/birdbreeder/commit/36c93b1d2e802ca5f1925809c9bb67cff76448e5))

## [1.6.0](https://github.com/xy36/birdbreeder/compare/v1.5.0...v1.6.0) (2026-06-18)


### Features

* add light, dark, and system mode icons to AppIcons ([f427cf1](https://github.com/xy36/birdbreeder/commit/f427cf1667e4b3deddeafc8ca3f6a577b7080377))
* add SpeciesImageSearchService for fetching species images from Wikipedia ([f58b75e](https://github.com/xy36/birdbreeder/commit/f58b75e66bc776095912dc2c07a646bef9f551a5))
* **breeding_pairs:** implement breeding pairs filter functionality and UI components ([d6239fc](https://github.com/xy36/birdbreeder/commit/d6239fc739fb438e043c5be5076ca251037ea61c))
* **database:** implement initial schema and migration strategy ([a4ba325](https://github.com/xy36/birdbreeder/commit/a4ba325a853e682ec4ecb2a618cf920aff7e96c6))
* enhance breeding and egg management with species resolution and UI updates ([7702f71](https://github.com/xy36/birdbreeder/commit/7702f711911ab58c5b3b97ff198f6c2756e18d84))
* **finances:** introduce CategoryFilterSheet and remove deprecated FinanceFilterSheet and YearChips ([7b2313e](https://github.com/xy36/birdbreeder/commit/7b2313e1264e46afc95417ca90b737c0b8609340))
* **i18n:** enhance breeding overview page ([c9e836a](https://github.com/xy36/birdbreeder/commit/c9e836acb43351f534157b7eb1e4046acded7ef7))
* **icons:** add new icons for history and calendar ([c9e836a](https://github.com/xy36/birdbreeder/commit/c9e836acb43351f534157b7eb1e4046acded7ef7))
* Refactor breeding pairs page and add mini stats component ([5de317e](https://github.com/xy36/birdbreeder/commit/5de317e7999706026c9c921820bc7bd262372973))
* refactor menu navigation by replacing Sidebar with Drawer and adding subtitles for menu items ([9cba199](https://github.com/xy36/birdbreeder/commit/9cba199fc937a15fd6b91dc3948a026e5c784183))
* remove BroodPage and BroodCubit, update routing and database schema for egg fertilization ([2f51dbf](https://github.com/xy36/birdbreeder/commit/2f51dbfa73f775232e3592fb6a89107d3a202273))
* remove LifeStage enum and related components; update references to use direct properties ([3977cda](https://github.com/xy36/birdbreeder/commit/3977cda219ae6ccd398f1217cd4011aae97d9f63))
* replace GestureDetector with IconButton in moreMenu widget for improved interaction ([ac14c69](https://github.com/xy36/birdbreeder/commit/ac14c697b87787c9100f8991b4748659573d0482))
* **sale:** enhance sale status handling and UI representation for sold birds ([3778484](https://github.com/xy36/birdbreeder/commit/37784845bb24b50e807216ea4274d4cc1a91f5a8))


### Bug Fixes

* **app_bar:** integrate drawer widget into shared app bar ([c9e836a](https://github.com/xy36/birdbreeder/commit/c9e836acb43351f534157b7eb1e4046acded7ef7))

## [1.5.0](https://github.com/xy36/birdbreeder/compare/v1.4.0...v1.5.0) (2026-05-15)


### Features

* add ActiveFiltersBar widget and enhance BirdsFilterCubit with default filter logic ([cc7a3d3](https://github.com/xy36/birdbreeder/commit/cc7a3d3b229e621fe89e698eb50ab7a145d5b706))
* enhance BirdCard layout and update icon for sale status ([fae6cc5](https://github.com/xy36/birdbreeder/commit/fae6cc55dcdb826dd00a6e639849c38d9b46e7d4))
* enhance file selection for restore, detect format by content instead of filename ([4d3a33f](https://github.com/xy36/birdbreeder/commit/4d3a33f87d73e688ee29ca1be5d208634af05aba))
* implement theme management with ThemeCubit and AppColors, add appearance section to account screen ([768753f](https://github.com/xy36/birdbreeder/commit/768753f2b7be09b098536403dabf8a1d6226b15e))
* refactor app structure, enhance account screen layout, and improve bird card details ([d587743](https://github.com/xy36/birdbreeder/commit/d587743bd9f59387f3b50bda28d4c1d389d9858e))


### Bug Fixes

* correct selection logic in FilterChip for multi-select functionality ([5eec9c5](https://github.com/xy36/birdbreeder/commit/5eec9c56910c3079a0432508f46ea7855e8d1126))

## [1.4.0](https://github.com/xy36/birdbreeder/compare/v1.3.0...v1.4.0) (2026-05-14)


### Features

* add fertilizedAt field to Egg model and DTOs ([000b412](https://github.com/xy36/birdbreeder/commit/000b412abee3fad55eda5003c8daaf37d5caed83))
* add local mode (preparation for remove cloud support) ([37ded28](https://github.com/xy36/birdbreeder/commit/37ded28459cf6b9e3207d39a6bc181bc39b2e9c8))

## [1.3.0](https://github.com/xy36/birdbreeder/compare/v1.2.0...v1.3.0) (2026-03-26)


### Features

* add breeder field to bird ([00fdbcf](https://github.com/xy36/birdbreeder/commit/00fdbcf6e35435cbe880f75091b26eabf2817038))
* add cell phone number field to contact and update related components ([16efe51](https://github.com/xy36/birdbreeder/commit/16efe51d4a47e888485b64d616a1e81d268b94ff))
* add csv import ([71361ff](https://github.com/xy36/birdbreeder/commit/71361ffd772393759c702d25190913c246ac7ad3))
* add launcher and splashscreen icon ([de17c99](https://github.com/xy36/birdbreeder/commit/de17c9928052dad3faf9396bf9b9bcb98c377268))
* Enhance bird management with user ownership and contact integration ([95c5436](https://github.com/xy36/birdbreeder/commit/95c5436d79460c0d1d326732b89e224e94c3ec48))
* Enhance FinancesCategoryPickerField with initial value selection and improved item display ([a465e8a](https://github.com/xy36/birdbreeder/commit/a465e8ad477285971661d7038eee09a37a8f3096))
* Refactor resource detail pages to use sheets instead of full pages and add search on footer ([1c9c5b5](https://github.com/xy36/birdbreeder/commit/1c9c5b568aec4e2de9f5d6f91e09c57e61df1037))
* remove remains for drift pocketbase and add contact initials field ([90c1ff8](https://github.com/xy36/birdbreeder/commit/90c1ff8cf1225c2ab00005985411af4ab2640bb8))
* Remove unused route pages and imports for details sheets in resources center ([d1dc637](https://github.com/xy36/birdbreeder/commit/d1dc637372d44e94189d73ba3870416dbe28a75a))


### Bug Fixes

* enable internet permission in  AndroidManifest.xml ([3e7a1c4](https://github.com/xy36/birdbreeder/commit/3e7a1c49e7e4815345e383dce1fee7534ccdaca8))

## [1.2.0](https://github.com/xy36/birdbreeder/compare/v1.1.0...v1.2.0) (2025-12-07)


### Features

* Improved the MaterialTheme class to utilize Google Fonts for text styling. ([4457c24](https://github.com/xy36/birdbreeder/commit/4457c242da8f4d12abebdcc3a838611529b136ea))

## [1.1.0](https://github.com/xy36/birdbreeder/compare/v1.0.0...v1.1.0) (2025-12-05)


### Features

* feat:  ([9b9dcd1](https://github.com/xy36/birdbreeder/commit/9b9dcd1b2b9ee7a36cb2ed3e555fb50318571768))
* Add AppIcons class ([7966965](https://github.com/xy36/birdbreeder/commit/7966965993dd64bcef04d5da9275c6b564551753))
* Add birth date and unknown lifecycle data to bird ([8c41e96](https://github.com/xy36/birdbreeder/commit/8c41e9621a9ce238da524b633d0aa5271404ff55))
* add brood page ([2bc718a](https://github.com/xy36/birdbreeder/commit/2bc718a3ced8d151accab83b0ee75cb0f4d282e2))
* add CustomRefreshIndicator and remove pocketbase subscriptions ([150c6c2](https://github.com/xy36/birdbreeder/commit/150c6c2e1c4b48df112a5e06ee5146bfe8b0be9e))
* add finance overview page and add finance entry ([68d96b7](https://github.com/xy36/birdbreeder/commit/68d96b7cad54ae6c9af4dfa1bf4d2ab1dc25f1e0))
* add finances and finances categories models ([e4ff339](https://github.com/xy36/birdbreeder/commit/e4ff339c661c914530cf372cba0d7f520d476f50))
* Add loading behaviour and more menu in contact and breeding pair ([d0b8f3f](https://github.com/xy36/birdbreeder/commit/d0b8f3f154cd7d692263486b39f319a98f34150f))
* add pocketbase_drift ([b4510b2](https://github.com/xy36/birdbreeder/commit/b4510b299c232e5cec092122a28bee77b86ac186))
* add search functionality to cages, species, and contacts screens ([132e4fd](https://github.com/xy36/birdbreeder/commit/132e4fd96bc0a96eab5c4cb984d0da37111dd5d5))
* Adjust focus of textfield and exchange dropdown dialog by modal bottom sheet ([0d5d239](https://github.com/xy36/birdbreeder/commit/0d5d239a47df2a9f84996c1688c9adeedd9e84a8))
* Enhance authentication flow and add clear method in PocketBaseService ([d237211](https://github.com/xy36/birdbreeder/commit/d237211fb89d91022de964803fd57aaab38ddac6))
* Enhance breeding pair details with add brood functionality and localization updates ([bfc060c](https://github.com/xy36/birdbreeder/commit/bfc060cb1c559c1d61cb584cb4e08b280847fea6))
* enhance finance category handling with improved color management and UI updates ([80a62e2](https://github.com/xy36/birdbreeder/commit/80a62e2e59769c6445a973f81c9821181c3ff397))
* Implement action menus for birds, breeding pairs, broods, and contacts with improved UI and functionality ([ec9f7e0](https://github.com/xy36/birdbreeder/commit/ec9f7e09b2c36409b06fc3c3890d1e80f9278f03))
* Implement FinancesMapper and refactor crud function of bird breeder cubit ([e656215](https://github.com/xy36/birdbreeder/commit/e6562155c6968f8f9b654145ecc5866f7cb8642f))
* Implement SnackbarService for global snackbar notifications ([880f13b](https://github.com/xy36/birdbreeder/commit/880f13ba1a2b6dfeb580e305b7ff96846f29f19d))
* Increase padding between breeding pair cards ([f86a568](https://github.com/xy36/birdbreeder/commit/f86a568336a9961624741cb76671400da09eba29))
* refactor action menus for birds, breeding pairs, broods, contacts, eggs, and finances to use centralized buildMenu methods ([ef7bd28](https://github.com/xy36/birdbreeder/commit/ef7bd28ebaf6fe611a4a2ffa69755310f66b15f7))
* Refactor bird fields and picker components ([e904a6b](https://github.com/xy36/birdbreeder/commit/e904a6b47a1462768475b0ce1f203bafca7f6cd0))
* Refactor PocketBaseService to use $PocketBase client and update collection access methods ([7df1558](https://github.com/xy36/birdbreeder/commit/7df1558a0a46e80856bd1b46b14bc0159879f970))
* refactor project structure ([e969c33](https://github.com/xy36/birdbreeder/commit/e969c33dd982b97759616790184bec7141bce051))
* reimplement auth screen (login screen previously) ([1713e6b](https://github.com/xy36/birdbreeder/commit/1713e6bdf7ac16c1e47b0578ab330f2b88bee0ec))
* This is a test ([d95ee4e](https://github.com/xy36/birdbreeder/commit/d95ee4ea0a7075b804915382926a8bbfc56e47d6))
* Use slang for language translations ([90a745d](https://github.com/xy36/birdbreeder/commit/90a745d87919905256e0aae6bd2d3889e7803a77))


### Bug Fixes

* Add eggs fetching to initial data loading in BirdBreederCubit ([f8d9b84](https://github.com/xy36/birdbreeder/commit/f8d9b8407c8599660a3ef1fdae43c29566451adb))
* add release please token ([58b760e](https://github.com/xy36/birdbreeder/commit/58b760ea994c11d6e4ca1be51143eb616dffec36))
* clean up release.yml formatting and update release type to dart ([571c698](https://github.com/xy36/birdbreeder/commit/571c6980134945b792e84a75cf113520fa7d0493))
* next try ([d061fe6](https://github.com/xy36/birdbreeder/commit/d061fe6bce6b82a7fcc1600ec4f9845ad1db23f4))
* remove pckage-name from release.yml ([e5bac7a](https://github.com/xy36/birdbreeder/commit/e5bac7a8e8d38833faea1a0b8204879114ae17d9))
* update permissions to include issues write access ([772ece0](https://github.com/xy36/birdbreeder/commit/772ece04edbcf0e546261aa3639b3a8b2baff7d1))

## 1.0.0 (2025-08-25)


### Features

* add search functionality to cages, species, and contacts screens ([132e4fd](https://github.com/xy36/birdbreeder/commit/132e4fd96bc0a96eab5c4cb984d0da37111dd5d5))
* Adjust focus of textfield and exchange dropdown dialog by modal bottom sheet ([0d5d239](https://github.com/xy36/birdbreeder/commit/0d5d239a47df2a9f84996c1688c9adeedd9e84a8))
