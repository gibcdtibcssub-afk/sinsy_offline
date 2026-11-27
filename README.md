[How To Use.txt](https://github.com/user-attachments/files/35530094/How.To.Use.txt)
================================================================
  SINSY OFFLINE — PORTABLE BUILD FOR SINGING SYNTHESIS
================================================================

Build version: 1.0
Date: 27.11.2026
Build author: KumoKa4V
----------------------------------------------------------------
1. WHAT THIS IS
----------------------------------------------------------------

Sinsy Offline is a portable build of the open-source singing
synthesizer Sinsy. It allows you to convert XML scores
(uncompressed MusicXML format) into WAV files with singing
without an internet connection.

The build includes:
  - Sinsy.exe (compiled from open source code)
  - dictionaries (dic folder)
  - voice models (model folder)
  - a ready-made bat script for launching (run.bat)
  - licenses (license folder)

----------------------------------------------------------------
2. FOLDER STRUCTURE
----------------------------------------------------------------

  run.bat        — synthesis launch script
  Sinsy.exe         — synthesis engine
  dic\              — pronunciation dictionaries
  model\            — voice models
      Yoko.htsvoice     — female voice (NIT SONG070 F001)
      Male.htsvoice     — male voice (NIT ATR503 M001)*
  score\            — XML scores go here
  out\              — finished WAV files are saved here
  license\          — license texts for the program and voices

  * WARNING: the Male voice (NIT ATR503 M001) was originally
    designed for SPEECH synthesis (Open JTalk), not singing.
    When used for singing, quality may be poor.
    The Yoko voice is recommended for singing.

----------------------------------------------------------------
3. HOW TO USE
----------------------------------------------------------------

STEP 1. Place your score in the score\ folder
        The file must have the .xml extension
        (uncompressed MusicXML format supported by Sinsy).

STEP 2. Open run.bat in any text editor (e.g. Notepad)
       (either right-click the file → "Edit", or "Open with" → "Notepad")
       and specify the file name WITHOUT .xml:

            set "FILE=song"

        For example, if the file is named mysong.xml,
        write:  set "FILE=mysong"

STEP 3. (Optional) Choose a voice.
        Yoko is used by default:

            set "VOICE=model\Yoko.htsvoice"

        For the male voice (if desired), replace with:

            set "VOICE=model\Male.htsvoice"

STEP 4. Save run.bat (click "File" in the top-left window, then "Save")
       and launch it by double-clicking.

STEP 5. The finished file will appear in the out\ folder.
        If a file with the same name already exists, the build
        will automatically add a suffix: song(2).wav, song(3).wav, etc.

----------------------------------------------------------------
4. INPUT FILE FORMAT
----------------------------------------------------------------

Sinsy accepts scores in uncompressed MusicXML (.xml) format.
The file must contain:
  - notes with pitch and duration
  - song lyrics (required; must be in kana (hiragana or katakana); romaji is not accepted),
    attached to the notes

Ready-made MusicXML examples can be found in open sources
or created in any notation editor (MuseScore, Finale, etc.)
with export to uncompressed MusicXML.

----------------------------------------------------------------
5. POSSIBLE PROBLEMS
----------------------------------------------------------------

- "Sinsy.exe is not recognized as an internal or external command"
  → Make sure Sinsy.exe is in the same folder as run.bat.

- Synthesis takes a very long time
  → This is normal for long scores. Do not close the window.

- The Male voice sounds bad
  → This is expected: the model was created for speech, not singing.
    Use Yoko.

----------------------------------------------------------------
6. LICENSES
----------------------------------------------------------------

=== Sinsy (engine) ===
Sinsy is distributed under the Creative Commons
Attribution 3.0 (CC BY 3.0) license.
Official website: http://www.sinsy.jp/
Source code: https://github.com/sinsy-project/sinsy

=== Voice models ===
The NIT SONG070 F001 (Yoko) and NIT ATR503 M001 (Male) voices
are distributed under the Creative Commons
Attribution 3.0 (CC BY 3.0) license.
Authors: Nagoya Institute of Technology (NIT).

When distributing and using the voices, you MUST
credit the authors (NIT) and the CC BY 3.0 license.

=== Dictionaries ===
The dictionaries in the dic folder are distributed as part of Sinsy
under the terms of CC BY 3.0 (see the engine license).

=== This build ===
This portable build (folder structure, run.bat,
prepared configurations) is distributed under the
CC BY 3.0 license. You may freely use, modify and
distribute it provided that you credit the authors
of the original components (Sinsy, NIT) and the CC BY 3.0 license.

Full license texts are located in the license\ folder.

----------------------------------------------------------------
7. ACKNOWLEDGMENTS
----------------------------------------------------------------

- The Sinsy project for the open-source singing synthesis engine
- Nagoya Institute of Technology for the voice models
- All developers of open dictionaries and tools

================================================================
