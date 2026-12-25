// Write the original ActionScript 1/2 byte code of every script to one file.
//
//   java -cp <ffdec>/lib/ffdec_lib.jar tools/swf/Extract.java <game folder> <movies> <output>
//
// <movies>: one path per line. Output, per script: movie TAB script TAB Flash version TAB byte code in hex. FFDec only finds
// and names the scripts; the bytes are the movie's own.
import com.jpexs.decompiler.flash.SWF;
import java.io.*;
import java.nio.file.*;
import java.util.*;
import java.util.logging.*;

public class Extract {
	public static void main(String[] args) throws Exception {
		Logger.getLogger("").setLevel(Level.OFF);
		try (PrintWriter out = new PrintWriter(args[2], "UTF-8")) {
			for (String movie : Files.readAllLines(Path.of(args[1]))) {
				SWF swf;
				try (InputStream in = new BufferedInputStream(new FileInputStream(args[0] + "/" + movie))) {
					swf = new SWF(in, false);
				}
				for (var e : swf.getASMs(true).entrySet()) {
					String name = e.getKey().replace('\\', '/').replaceFirst("^/", "").replaceAll("\\[(\\d+)\\]", "_$1") + ".as";
					out.println(movie + "\t" + name + "\t" + swf.version + "\t"
						+ HexFormat.of().formatHex(e.getValue().getActionBytes().getRangeData()));
				}
			}
		}
		System.exit(0);  // FFDec leaves a thread waiting
	}
}
