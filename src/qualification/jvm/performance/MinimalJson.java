package benchmark;

import com.eclipsesource.json.Json;
import com.eclipsesource.json.JsonObject;
import com.eclipsesource.json.ParseException;

/** Times parsing and serializing the upstream minimal-json object model. */
public final class MinimalJson {
    private static final String INPUT = "{\"sensor\":[3,11,23,7],\"active\":true,\"label\":\"robot-encoder\",\"sequence\":17}";

    public static void main(String[] args) {
        try {
            Json.parse("{");
            throw new AssertionError("malformed JSON was accepted");
        } catch (ParseException expected) {
            // The invalid input exercises the Java exception path before timing.
        }

        for (int batch = 0; batch < 6; ++batch) {
            long proof = 19;
            long start = System.nanoTime();
            for (int i = 0; i < 1024; ++i) {
                JsonObject object = Json.parse(INPUT).asObject();
                object.set("sequence", i);
                JsonObject decoded = Json.parse(object.toString()).asObject();
                int sensor = decoded.get("sensor").asArray().get(i & 3).asInt();
                if (!decoded.get("active").asBoolean() || !"robot-encoder".equals(decoded.get("label").asString())) {
                    throw new AssertionError("minimal-json round trip");
                }
                proof = (proof * 1315423911L + decoded.get("sequence").asInt() + sensor) & 0x7fffffffL;
            }
            long elapsed = System.nanoTime() - start;
            System.out.println("java-minimal-json value=" + proof + " ns=" + elapsed);
        }
    }
}
