# Early Space Station 13, 2003 to 2005

The history of early **Space Station 13**, the BYOND game by Exadv1, as a git repository: one commit for each of ten builds, from late 2003 to August 2005.

The original source code of these builds is not available. The code here was recovered by decompiling the compiled games. Every version compiles to a **byte-for-byte copy** of its original `.dmb` (the compiled game file). In the four BYOND 341 builds, two bytes that the compiler leaves unset need [separate care](#compiling-a-version).

## The versions

| Tag | Build date | BYOND | Source repository | Changes |
|---|---|---|---|---|
| [`v2003`](https://github.com/13spacemen/ss13chrono/tree/v2003) | 2003-12-12 | 334 | [space2003](https://github.com/13spacemen/space2003/tree/bitperfect) | [description](https://github.com/13spacemen/ss13chrono/commit/57ac93c9fad897f6a158906eb82f096836b93463) |
| [`v2004apr`](https://github.com/13spacemen/ss13chrono/tree/v2004apr) | 2004-04-09 | 338 | [space2004apr](https://github.com/13spacemen/space2004apr) | [log and diff](https://github.com/13spacemen/ss13chrono/commit/b6352957bc86405bf3d06197388ee5922e837c59) |
| [`v40.70`](https://github.com/13spacemen/ss13chrono/tree/v40.70) | 2004-06-05 | 338 | [space4070](https://github.com/13spacemen/space4070) | [log and diff](https://github.com/13spacemen/ss13chrono/commit/cdde845fb6e83ca7e5850e71f6c553b6af4417fd) |
| [`v40.76`](https://github.com/13spacemen/ss13chrono/tree/v40.76) | 2004-06-19 | 339 | [space4076](https://github.com/13spacemen/space4076) | [log and diff](https://github.com/13spacemen/ss13chrono/commit/fe2f805daa263bea46a4af2c46f2b488cdc63945) |
| [`v40.833`](https://github.com/13spacemen/ss13chrono/tree/v40.833) | 2004-07-03 | 339 | [space40833](https://github.com/13spacemen/space40833) | [log and diff](https://github.com/13spacemen/ss13chrono/commit/f65cdbe19757ed08622af24a8be95292eab09104) |
| [`v40.84.9`](https://github.com/13spacemen/ss13chrono/tree/v40.84.9) | 2004-07-23 | 338 | [space40849](https://github.com/13spacemen/space40849) | [log and diff](https://github.com/13spacemen/ss13chrono/commit/7f81cb316b042dd134b0374ce16b1868c9e04186) |
| [`v40.87.1`](https://github.com/13spacemen/ss13chrono/tree/v40.87.1) | 2004-10-30 | 341 | [space40871](https://github.com/13spacemen/space40871) | [log and diff](https://github.com/13spacemen/ss13chrono/commit/80cd0f5d8ccf8a2a419fc1da45334b8009ddb441) |
| [`v40.91.08`](https://github.com/13spacemen/ss13chrono/tree/v40.91.08) | 2005-03-13 | 341 | [space409108](https://github.com/13spacemen/space409108) | [log and diff](https://github.com/13spacemen/ss13chrono/commit/9008d48a7cc4b69b395be55e25a19c85e28d76e7) |
| [`v40.93.0`](https://github.com/13spacemen/ss13chrono/tree/v40.93.0) | 2005-07-18 | 341 | [space40930](https://github.com/13spacemen/space40930) | [log and diff](https://github.com/13spacemen/ss13chrono/commit/f09eff6f0f2b0b25354db69e52d17f49e4235fe8) |
| [`v40.93.2`](https://github.com/13spacemen/ss13chrono/tree/v40.93.2) | 2005-08-24 | 341 | [space40932](https://github.com/13spacemen/space40932) | [log and diff](https://github.com/13spacemen/ss13chrono/commit/155560d637d7a3c1edb32b69a74709800f54fc53) |

These are the builds this project has, not every build that was made. The exact version of the April 2004 build is unknown, so it is called "40.something" here.

## Reading the history

Each commit message is a change log in two parts: what the author announced inside the game, and what was found by comparing the code. The logs come from reading the code, not from playing the builds, and they cover the main changes rather than every small one.

To see how one file changed over time:

```
git log -p -- code/mob.dm
```

To compare any two versions:

```
git diff v40.70 v40.93.2 -- code
```

Commit dates are the build dates. For some builds only the day is known; their commit time is a 12:00 placeholder, and the message says so.

## What is original and what is not

**Exact:** the compiled result. The code's behavior, names, texts, map and icons are those of the original builds.

**Reconstructed:** whatever the compiled game doesn't record.

- The author's comments are gone.
- Where several spellings compile to the same bytes, the one used here is a choice. To keep the differences between versions small and readable, a line keeps the previous version's spelling wherever the build allows it.
- The short keys in the map files are chosen so that they stay the same from version to version.
- The empty-looking folders `dir1` to `dir4` in some versions stand in for four folders whose real names are unknown.

## Compiling a version

1. Check out the tag you want, for example `git checkout v40.70`.
2. Open the `.dme` file in the Dream Maker of the BYOND version in the table and compile.
3. Compare the md5 of the `.dmb` with the one in the commit message.

Things to know:

- **Another BYOND version won't give the same file.**
- **Old BYOND on current Windows:** BYOND 334 and 338 crash at startup there. The [space2003](https://github.com/13spacemen/space2003/tree/bitperfect) repository has start files that make 334 run.
- **BYOND 341** leaves two bytes of the file unset, and they hold whatever was in memory. For 40.91.08 and 40.93.2, compiling again until the md5 matches is enough. For 40.87.1 and 40.93.0, a plain compile practically never gives the original's two bytes, so they have to be filled in. The `compile_bitperfect.py` script in each of the four source repositories takes care of this.
- The `.rsc` file (packed icons) is not byte-identical, but the files inside it are.

## Credits

Space Station 13 was made by Exadv1. The in-game notes also thank Spuzzum for the job selection. This repository is a reconstruction for preservation and study, and is not an official release.
