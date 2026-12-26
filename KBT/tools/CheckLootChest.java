import java.nio.file.*;
import java.util.*;
import java.util.regex.*;

/** Executes real open-stat polling and event selection commands; chest GUI and
 * the existing positional loot/open completion function are modeled boundaries. */
public class CheckLootChest {
    static Path functions;
    static class Entity {
        double x; boolean player;
        Set<String> tags=new HashSet<>(); Map<String,Integer> scores=new HashMap<>();
        Entity(double x,boolean player) { this.x=x; this.player=player; }
    }
    record Context(Entity self,double x) {}
    static List<Entity> entities;
    static Map<String,Integer> globals;
    static Entity player;
    static int openings,checks;
    static boolean range(int n,String text) {
        String[] parts=text.split("\\.\\.",-1);
        return parts.length==1?n==Integer.parseInt(text):
            (parts[0].isEmpty()||n>=Integer.parseInt(parts[0]))&&(parts[1].isEmpty()||n<=Integer.parseInt(parts[1]));
    }
    static List<Entity> select(String query,Context c) {
        List<Entity> result=new ArrayList<>(query.startsWith("@s")?List.of(c.self):entities);
        if(query.startsWith("@a")) result.removeIf(e->!e.player);
        if(query.contains("type=minecraft:armor_stand")) result.removeIf(e->e.player);
        Matcher m=Pattern.compile("(?:\\[|,)tag=([^,\\]]+)").matcher(query);
        while(m.find()) {
            String tag=m.group(1); boolean negative=tag.startsWith("!"); String name=negative?tag.substring(1):tag;
            result.removeIf(e->e.tags.contains(name)==negative);
        }
        m=Pattern.compile("scores=\\{([^}]+)}").matcher(query);
        if(m.find()) for(String criterion:m.group(1).split(",")) {
            String[] kv=criterion.split("="); result.removeIf(e->!e.scores.containsKey(kv[0])||!range(e.scores.get(kv[0]),kv[1]));
        }
        if(query.contains("sort=nearest")) result.sort(Comparator.comparingDouble(e->Math.abs(e.x-c.x)));
        if(query.contains("limit=1")&&result.size()>1) return result.subList(0,1);
        return result;
    }
    static void invoke(String name,Context c) throws Exception {
        if(name.equals("settings/open/start")) return; // unrelated settings GUI ray
        if(name.equals("routes/practice/loot/open")) {
            openings++;
            for(Entity e:entities) if(!e.player&&Math.abs(e.x-c.x)<.1&&e.scores.get("kbt.rp_type")==23&&e.scores.get("kbt.rp_done")==0)
                e.scores.put("kbt.rp_done",1);
            return;
        }
        for(String line:Files.readAllLines(functions.resolve(name+".mcfunction"))) run(line,c);
    }
    static void run(String line,Context c) throws Exception {
        if(line.isBlank()||line.startsWith("#")) return;
        String[] t=line.split(" ");
        if(t[0].equals("function")) { invoke(t[1].substring(4),c); return; }
        if(t[0].equals("execute")) { execute(t,1,c); return; }
        if(t[0].equals("tag")) {
            for(Entity e:select(t[1],c)) { if(t[2].equals("add")) e.tags.add(t[3]); else e.tags.remove(t[3]); } return;
        }
        if(line.startsWith("scoreboard players set ")) {
            for(Entity e:select(t[3],c)) e.scores.put(t[4],Integer.parseInt(t[5])); return;
        }
        throw new AssertionError(line);
    }
    static void execute(String[] t,int i,Context c) throws Exception {
        if(t[i].equals("run")) { run(String.join(" ",Arrays.copyOfRange(t,i+1,t.length)),c); return; }
        if(t[i].equals("if")||t[i].equals("unless")) {
            boolean ok; int next;
            if(t[i+1].equals("score")) { ok=range(globals.getOrDefault(t[i+2],0),t[i+5]); next=i+6; }
            else if(t[i+1].equals("entity")) { ok=!select(t[i+2],c).isEmpty(); next=i+3; }
            else throw new AssertionError("Opening must not depend on blocks or view direction: "+String.join(" ",t));
            if(ok!=t[i].equals("unless")) execute(t,next,c); return;
        }
        if(t[i].equals("as")||t[i].equals("at")) {
            for(Entity e:select(t[i+1],c)) execute(t,i+2,t[i].equals("as")?new Context(e,c.x):new Context(c.self,e.x)); return;
        }
        throw new AssertionError(String.join(" ",t));
    }
    static void reset() {
        entities=new ArrayList<>(); globals=new HashMap<>(); openings=0;
        player=new Entity(0,true); player.tags.add("kbt.rp_runner"); entities.add(player); globals.put("#rp_active",1);
    }
    static Entity task(double x,int type,int done) {
        Entity e=new Entity(x,false); e.tags.add("kbt.rp_marker"); e.scores.put("kbt.rp_type",type); e.scores.put("kbt.rp_done",done); entities.add(e); return e;
    }
    static void tick(boolean opened) throws Exception {
        if(opened) player.scores.put("kbt.open_chest",1);
        invoke("settings/open/tick",new Context(player,player.x));
    }
    static void expect(Entity task,int done,int count) {
        if(task.scores.get("kbt.rp_done")!=done||openings!=count) throw new AssertionError(task.scores+" / openings="+openings);
        checks++;
    }
    public static void main(String[] args) throws Exception {
        functions=Path.of(args.length==0?".":args[0]).resolve("data/kbt/functions");
        reset(); Entity first=task(1,23,0),second=task(3,23,0);
        tick(false); expect(first,0,0);
        tick(true); expect(first,1,1); expect(second,0,1);
        tick(false); expect(second,0,1);
        tick(true); expect(second,1,2);
        if(player.scores.get("kbt.open_chest")!=0||player.tags.contains("kbt.chest_opened")) throw new AssertionError("Event not consumed");
        // Player position chooses the next task, without requiring the same look direction or a clear ray.
        reset(); first=task(1,23,0); second=task(3,23,0); player.x=4;
        tick(true); expect(second,1,1); expect(first,0,1);
        for(boolean active:List.of(false,true)) {
            reset(); first=task(1,23,0);
            if(active) player.tags.remove("kbt.rp_runner"); else globals.put("#rp_active",0);
            tick(true); expect(first,0,0);
        }
        reset(); Entity old=task(.1,23,1),other=task(.2,4,0); first=task(3,23,0);
        tick(true); expect(first,1,1); expect(old,1,1); expect(other,0,1);
        reset(); tick(true); if(openings!=0) throw new AssertionError("No task should be selected"); checks++;
        // No ray function may complete a second task after the event was consumed.
        for(String file:List.of("start","ray","target","nearest"))
            if(Files.readString(functions.resolve("settings/open/"+file+".mcfunction")).contains("routes/practice/loot/"))
                throw new AssertionError("Loot Chest is still coupled to the settings ray");
        System.out.println("PASS: "+checks+" opening-event checks; one pending task per opening, no raycast dependency. Client GUI not simulated.");
    }
}
