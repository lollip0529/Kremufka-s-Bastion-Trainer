import java.nio.file.*;
import java.util.*;
import java.util.regex.*;

/** Executes actual menu polling and cycle commands against a simulated chest. */
public class CheckBastionMenu {
    static Path functions;
    static class Item {
        int slot,count,layout; String id,action;
        boolean matches(String query) {
            Matcher m=Pattern.compile("Slot:(\\d+)b").matcher(query); if(m.find()&&slot!=Integer.parseInt(m.group(1))) return false;
            m=Pattern.compile("Count:(\\d+)b").matcher(query); if(m.find()&&count!=Integer.parseInt(m.group(1))) return false;
            m=Pattern.compile("id:\"([^\"]+)\"").matcher(query); if(m.find()&&!id.equals(m.group(1))) return false;
            m=Pattern.compile("kbt_action:\"([^\"]+)\"").matcher(query); if(m.find()&&!action.equals(m.group(1))) return false;
            m=Pattern.compile("kbt_layout:(\\d+)b").matcher(query); return !m.find()||layout==Integer.parseInt(m.group(1));
        }
    }
    static Map<String,Integer> scores;
    static Map<Integer,Item> items;
    static int clicks;
    static String key(String holder,String objective) { return holder+"/"+objective; }
    static int get(String holder,String objective) { return scores.getOrDefault(key(holder,objective),0); }
    static void set(String holder,String objective,int value) { scores.put(key(holder,objective),value); }
    static boolean range(int value,String text) {
        if(!text.contains("..")) return value==Integer.parseInt(text);
        String[] parts=text.split("\\.\\.",-1);
        return (parts[0].isEmpty()||value>=Integer.parseInt(parts[0]))&&(parts[1].isEmpty()||value<=Integer.parseInt(parts[1]));
    }
    static void run(String line) throws Exception {
        if(line.isBlank()||line.startsWith("#")) return;
        // Player token cleanup does not change the menu owner/chest simulation.
        if(line.startsWith("execute as @a[distance=..8] run clear ")) return;
        String[] t=line.split(" ");
        if(t[0].equals("execute")) {
            int i=1;
            while(!t[i].equals("run")) {
                boolean invert=t[i].equals("unless"),ok;
                if(!invert&&!t[i].equals("if")) throw new AssertionError(line);
                if(t[i+1].equals("score")) {
                    int value=get(t[i+2],t[i+3]);
                    if(t[i+4].equals("matches")) { ok=range(value,t[i+5]); i+=6; }
                    else if(t[i+4].equals("=")) { ok=value==get(t[i+5],t[i+6]); i+=7; }
                    else throw new AssertionError(line);
                } else if(t[i+1].equals("data")&&t[i+2].equals("block")) {
                    String query=t[i+6]; ok=items.values().stream().anyMatch(item->item.matches(query)); i+=7;
                } else throw new AssertionError(line);
                if(ok==invert) return;
            }
            run(line.substring(line.indexOf(" run ")+5)); return;
        }
        if(t[0].equals("function")) { invoke(t[1].substring(4)); return; }
        if(line.startsWith("scoreboard players ")) {
            String holder=t[3],objective=t[4];
            if(t[2].equals("set")) { set(holder,objective,Integer.parseInt(t[5])); return; }
            if(t[2].equals("operation")) {
                int right=get(t[6],t[7]);
                if(t[5].equals("=")) set(holder,objective,right);
                else if(t[5].equals("+=")) set(holder,objective,get(holder,objective)+right);
                else throw new AssertionError(line);
                return;
            }
            throw new AssertionError(line);
        }
        if(line.startsWith("replaceitem block ")) {
            Matcher m=Pattern.compile("container\\.(\\d+) (minecraft:[a-z_]+)\\{.*kbt_action:\"([^\"]+)\".*\\} (\\d+)$").matcher(line);
            if(!m.find()) throw new AssertionError(line);
            Item item=new Item(); item.slot=Integer.parseInt(m.group(1)); item.id=m.group(2); item.action=m.group(3); item.count=Integer.parseInt(m.group(4));
            m=Pattern.compile("kbt_layout:(\\d+)b").matcher(line); if(m.find()) item.layout=Integer.parseInt(m.group(1));
            items.put(item.slot,item); return;
        }
        if(line.startsWith("data remove block ")) { items.clear(); return; }
        if(line.startsWith("data modify block ")) {
            Matcher m=Pattern.compile("(Items\\[.*\\])\\.Count set value (\\d+)b$").matcher(line);
            if(!m.find()) throw new AssertionError(line);
            String query=m.group(1); int count=Integer.parseInt(m.group(2));
            for(Item item:items.values()) if(item.matches(query)) item.count=count;
            return;
        }
        if(line.startsWith("playsound ")) return;
        throw new AssertionError(line);
    }
    static void invoke(String function) throws Exception {
        if(function.equals("settings/click")) { clicks++; return; }
        if(function.equals("settings/render")) {
            items.clear();
            if(get("@s","kbt.page")==1) invoke("settings/pages/bastion/render");
            return;
        }
        for(String line:Files.readAllLines(functions.resolve(function+".mcfunction"))) run(line);
    }
    static void init(int bastion) throws Exception {
        scores=new HashMap<>(); items=new HashMap<>(); clicks=0;
        set("@s","kbt.page",1); set("#gp_bastion","kbt.settings",bastion); set("@s","kbt.specific",bastion);
        set("#t_decay","kbt.settings",1); invoke("settings/render");
    }
    static void click(String action,boolean right) {
        Item item=items.values().stream().filter(i->i.action.equals(action)).findFirst().orElseThrow(()->new AssertionError("Missing button "+action));
        if(right&&item.count>1) item.count--; else items.remove(item.slot);
    }
    static Map<String,Integer> choices() {
        Map<String,Integer> result=new TreeMap<>();
        for(var entry:scores.entrySet()) if(entry.getKey().startsWith("#")&&!entry.getKey().startsWith("#settings_")&&!entry.getKey().startsWith("#setting_delta/")) result.put(entry.getKey(),entry.getValue());
        return result;
    }
    static void require(boolean value,String message) { if(!value) throw new AssertionError(message); }
    public static void main(String[] args) throws Exception {
        functions=Path.of(args.length>0?args[0]:"data/kbt/functions"); int cases=0;
        for(int bastion=0;bastion<4;bastion++) for(String action:List.of("back","previous","next")) {
            init(bastion); Map<String,Integer> original=choices(); click(action,false);
            invoke("settings/pages/bastion/poll");
            require(get("@s","kbt.page")!=1,"Navigation did not leave the page");
            require(clicks==1,"Navigation fired more than once for bastion "+bastion+"/"+action+": "+clicks);
            require(choices().equals(original),"Navigation changed settings: "+bastion+"/"+action); cases++;
        }
        Map<String,Integer> counts=new LinkedHashMap<>();
        counts.put("t_center",5); counts.put("t_spawner",2); counts.put("t_left_wall",4); counts.put("t_right_wall",4); counts.put("t_wall",4); counts.put("t_back_wall",4); counts.put("t_decay",3);
        for(var choice:counts.entrySet()) for(int value=0;value<choice.getValue();value++) for(boolean right:new boolean[]{false,true}) {
            init(1); set("#"+choice.getKey(),"kbt.settings",value); invoke("settings/render");
            Map<String,Integer> expected=choices(); int next=Math.floorMod(value+(right?-1:1),choice.getValue());
            expected.put(key("#"+choice.getKey(),"kbt.settings"),next);
            click(choice.getKey(),right); invoke("settings/pages/bastion/poll");
            require(clicks==1,"Setting click fired more than once: "+choice.getKey());
            require(choices().equals(expected),"Setting changed incorrectly: "+choice.getKey()+"/"+value+"/"+right);
            click("back",false); invoke("settings/pages/bastion/poll");
            require(clicks==2 && get("@s","kbt.page")==0,"Back click fired more than once");
            require(choices().equals(expected),"Going back lost the chosen setting: "+choice.getKey()+"/"+value); cases++;
        }
        for(int value=0;value<3;value++) for(boolean right:new boolean[]{false,true}) {
            init(2);set("#housing_lava","kbt.settings",value);invoke("settings/render");
            Map<String,Integer> expected=choices();
            // Stored values remain Off=0, On=1, Random=2; forward follows the visible lore order.
            expected.put(key("#housing_lava","kbt.settings"),Math.floorMod(value+(right?1:-1),3));
            click("housing_lava",right);invoke("settings/pages/bastion/poll");
            require(clicks==1&&choices().equals(expected),"Wrong Lava Housing cycle: "+value+"/"+right);
            click("back",false);invoke("settings/pages/bastion/poll");
            require(clicks==2&&choices().equals(expected),"Back changed Lava Housing");cases++;
        }
        System.out.println("PASS: "+cases+" actual chest-menu cases: all bastions, Back/Previous/Next, every Treasure setting, Lava Housing lore order and both click directions. Navigation fires once and preserves the selected values.");
    }
}
