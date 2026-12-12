# Java helpers for the embedded dex

`AsyncBackend.java` and `LivePreview.java` are the two helper classes that are
not present in the original decompiled dex. Their compiled smali lives in
`tools/dex-extra/wq/facemask/` and is merged by `tools/rebuild_dex.py`.

The stubs under `stubs/` match the public signatures of the real dex classes;
they exist only to let `ecj` compile the helpers outside Android.

Maintainer build (Java 8 compiler, Android SDK `android.jar`, d8 from build-tools):

```text
java -jar ecj.jar -1.8 -nowarn -d stubclasses stubs/wq/facemask/*.java
java -jar ecj.jar -1.8 -nowarn -bootclasspath android.jar -cp stubclasses \
     -d classes AsyncBackend.java LivePreview.java
java -cp <d8.jar> com.android.tools.r8.D8 --min-api 21 --lib android.jar \
     --classpath stubclasses --output dexout classes/wq/facemask/*.class
java -cp <smali jars> org.jf.baksmali.Main d dexout/classes.dex -o out
cp out/wq/facemask/*.smali ../../dex-extra/wq/facemask/
```

`d8` from build-tools 34+ needs Java 11+ to run; `ecj` 3.15 and baksmali 2.5.2
run on Java 8. CI does not compile these helpers; it only verifies the already
embedded dex and builds the raw-Python plugin.
