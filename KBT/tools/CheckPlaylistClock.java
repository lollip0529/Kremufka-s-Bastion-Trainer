import java.nio.file.*;
import java.util.*;
import java.util.regex.*;

/** Executes actual clock/first-action functions; layout loading is a stub boundary. */
public class CheckPlaylistClock {
    static Path functions;
    static Map<String,Integer> scores;
    static Set<String> tags;
    static double x,z;
    static boolean mined,hasNext;
    static String mode;
    static int finishedAt;
    static String key(String holder,String objective) { return holder+"/"+objective; }
    static int get(String holder,String objective) { return scores.getOrDefault(key(holder,objective),0); }
    static int value(String holder) { return get(holder,"kbt.settings"); }
    static void set(String holder,String objective,int value) { scores.put(key(holder,objective),value); }
    static void global(String holder,int value) { set(holder,"kbt.settings",value); }
    static boolean range(int value,String text) {
        if(!text.contains("..")) return value==Integer.parseInt(text);
        String[] parts=text.split("\\.\\.",-1);
        return (parts[0].isEmpty()||value>=Integer.parseInt(parts[0]))&&(parts[1].isEmpty()||value<=Integer.parseInt(parts[1]));
    }
    static boolean entity(String selector) {
        for(var match:Pattern.compile("tag=(!?)([a-zA-Z0-9_.]+)").matcher(selector).results().toList()) if(tags.contains(match.group(2))==match.group(1).equals("!")) return false;
        Matcher gm=Pattern.compile("gamemode=(\\w+)").matcher(selector); if(gm.find()&&!mode.equals(gm.group(1))) return false;
        for(var match:Pattern.compile("(kbt\\.[a-z_]+)=([0-9.]+)").matcher(selector).results().toList()) if(!range(get("@s",match.group(1)),match.group(2))) return false;
        return true;
    }
    static int run(String line) throws Exception {
        if(line.isBlank()||line.startsWith("#")) return 0;
        // Mob activation and released ground items do not change clock state.
        if(line.contains("as @e[")||line.contains("route.start_items[0]")) return 0;
        String[] t=line.split(" ");
        if(t[0].equals("execute")) {
            int i=1; String storeHolder=null,storeObjective=null;
            while(!t[i].equals("run")) {
                if(t[i].equals("store")) {
                    if(t[i+2].equals("score")) { storeHolder=t[i+3];storeObjective=t[i+4];i+=5; }
                    else if(t[i+2].equals("storage")) i+=7;
                    else throw new AssertionError(line);
                    continue;
                }
                if(t[i].equals("in")) { i+=2;continue; }
                boolean invert=t[i].equals("unless"),ok;
                if(!invert&&!t[i].equals("if")) throw new AssertionError(line);
                switch(t[i+1]) {
                    case "score" -> {
                        int left=get(t[i+2],t[i+3]);
                        if(t[i+4].equals("matches")) {ok=range(left,t[i+5]);i+=6;}
                        else if(t[i+4].equals("=")) {ok=left==get(t[i+5],t[i+6]);i+=7;}
                        else throw new AssertionError(line);
                    }
                    case "entity" -> {ok=entity(t[i+2]);i+=3;}
                    case "predicate" -> {if(!t[i+2].equals("kbt:mined_since_arm")) throw new AssertionError(line);ok=mined;i+=3;}
                    case "data" -> {if(!t[i+4].equals("session.remaining[0]")) throw new AssertionError(line);ok=hasNext;i+=5;}
                    default -> throw new AssertionError(line);
                }
                if(ok==invert) return 0;
            }
            int result=run(line.substring(line.indexOf(" run ")+5));
            if(storeHolder!=null) set(storeHolder,storeObjective,result);
            return result;
        }
        if(t[0].equals("function")) { invoke(t[1].substring(4)); return 1; }
        if(line.startsWith("scoreboard players ")) {
            int current=get(t[3],t[4]);
            switch(t[2]) {
                case "set" -> set(t[3],t[4],Integer.parseInt(t[5]));
                case "add" -> set(t[3],t[4],current+Integer.parseInt(t[5]));
                case "remove" -> set(t[3],t[4],current-Integer.parseInt(t[5]));
                case "get" -> {return current;}
                case "operation" -> {if(!t[5].equals("=")) throw new AssertionError(line);set(t[3],t[4],get(t[6],t[7]));}
                default -> throw new AssertionError(line);
            }
            return 1;
        }
        if(line.startsWith("data get entity @s Pos[")) return (int)Math.floor((line.contains("Pos[0]")?x:z)*1000);
        if(line.equals("data get storage kbt:movement_playlist session.completed")) return 1;
        if(line.startsWith("data modify ")||line.startsWith("advancement ")||line.startsWith("tellraw ")) return 1;
        if(line.startsWith("tag ")) { if(t[2].equals("remove")) tags.remove(t[3]); else tags.add(t[3]); return 1; }
        throw new AssertionError(line);
    }
    static void invoke(String function) throws Exception {
        if(function.equals("movement/playlist/next")) {global("#rp_active",0);global("#rt_state",0);set("@s","kbt.run",0);tags.remove("kbt.rp_runner");return;}
        if(function.equals("movement/playlist/finish")) {finishedAt=value("#mv_total");invoke("movement/playlist/cancel");return;}
        for(String line:Files.readAllLines(functions.resolve(function+".mcfunction"))) run(line);
    }
    static void init() {
        scores=new HashMap<>(); tags=new HashSet<>(Set.of("kbt.rp_runner","kbt.mv_playlist"));x=1000.5;z=1000.5;mined=false;mode="survival";hasNext=true;finishedAt=-1;
        global("#mv_playlist",1);global("#rp_active",1);global("#rt_state",2);global("#rt_finished",1);global("#rt_eligible",1);global("#mv_pb_eligible",1);global("#mv_clock_started",1);global("#mv_total",1234);
        set("@s","kbt.run",2);set("@s","kbt.hp",20);
    }
    static void arm() throws Exception {
        global("#rp_active",1);global("#rt_state",1);set("@s","kbt.run",1);tags.add("kbt.rp_runner");mined=false;
        for(String line:Files.readAllLines(functions.resolve("practice/movement/arm.mcfunction"))) if(line.contains("kbt.start_")||line.startsWith("scoreboard players set @s kbt.jump")||line.startsWith("scoreboard players set @s kbt.climb")) run(line);
    }
    static void require(boolean value,String message) {if(!value) throw new AssertionError(message);}
    public static void main(String[] args) throws Exception {
        functions=Path.of(args.length>0?args[0]:"data/kbt/functions");int cases=0;
        for(String kind:List.of("default","saved")) for(String action:List.of("walk_x","walk_z","jump","climb","mine","place")) {
            init();invoke("movement/playlist/completed");
            require(value("#mv_clock_started")==0,"Completion did not pause the clock");
            for(int i=0;i<900;i++) invoke("movement/playlist/tick");
            require(value("#mv_total")==1234,"Layout loading counted toward playlist time");
            arm();for(int i=0;i<600;i++) {invoke("practice/movement/check");invoke("movement/playlist/tick");}
            require(value("#mv_total")==1234,"Waiting at the next spawn counted toward time");
            switch(action) {
                case "walk_x" -> x+=0.1;case "walk_z" -> z+=0.1;
                case "jump" -> set("@s","kbt.jump",1);case "climb" -> set("@s","kbt.climb",1);
                case "mine" -> mined=true;case "place" -> invoke("debug/info/placed_block");
            }
            if(!action.equals("place")) invoke("practice/movement/check");
            require(value("#mv_clock_started")==1&&value("#rt_state")==2&&get("@s","kbt.run")==2,"First action did not resume: "+kind+"/"+action);
            invoke("routes/practice/progress/mark_done");
            require(value("#rt_eligible")==1&&value("#mv_pb_eligible")==1,"First action invalidated PB eligibility");
            for(int i=0;i<20;i++) invoke("movement/playlist/tick");
            require(value("#mv_total")==1254,"Resume reset the cumulative time or counted incorrectly");
            invoke("movement/playlist/cancel");invoke("movement/playlist/tick");
            require(value("#mv_clock_started")==0&&value("#mv_total")==1254,"Cancel lost or advanced accumulated time");cases++;
        }
        for(String guard:List.of("not_playlist","loading","already_running","not_runner","dead","creative")) {
            init();global("#mv_clock_started",0);arm();
            switch(guard) {
                case "not_playlist" -> global("#mv_playlist",0);case "loading" -> global("#rp_active",0);
                case "already_running" -> global("#rt_state",2);case "not_runner" -> tags.remove("kbt.rp_runner");
                case "dead" -> set("@s","kbt.hp",0);case "creative" -> mode="creative";
            }
            invoke("debug/info/placed_block");require(value("#mv_clock_started")==0,"Unrelated placement resumed the playlist: "+guard);cases++;
        }
        init();hasNext=false;invoke("movement/playlist/completed");
        require(finishedAt==1234&&value("#mv_clock_started")==0,"Final completion lost the total");cases++;
        List<String> progress=Files.readAllLines(functions.resolve("routes/practice/progress/tick.mcfunction"));
        require(String.join("\n",progress).indexOf("run function kbt:practice/movement/check")<String.join("\n",progress).indexOf("run function kbt:routes/practice/progress/active"),"Tasks checked before first mining action");
        System.out.println("PASS: "+cases+" playlist-clock cases: loading/idle pauses, all first-action triggers, preserved cumulative time/PB eligibility, default/saved playlists, cancellation, final result and unrelated-placement guards. Actual gameplay needs an in-game check.");
    }
}
