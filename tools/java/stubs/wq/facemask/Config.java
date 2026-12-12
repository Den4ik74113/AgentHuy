package wq.facemask;

public class Config {
    public String detector;
    public int cascadeEvery;
    public int aa;

    public static Config parse(String value) {
        return new Config();
    }
}
