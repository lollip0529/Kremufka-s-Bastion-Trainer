import java.nio.file.*;
import java.util.*;
import java.util.regex.*;

/** Executes actual Treasure part-selection commands; placement functions are recorded. */
public class CheckTreasureWalls {
    static Path root;
    static List<String> program;
    static class Result {
        Map<String,Integer> scores = new HashMap<>();
        List<String> calls = new ArrayList<>();
        int get(String key) { return scores.getOrDefault(key,0); }
    }
    static boolean range(int value,String text) {
        if(!text.contains("..")) return value==Integer.parseInt(text);
        String[] parts=text.split("\\.\\.",-1);
        return (parts[0].isEmpty()||value>=Integer.parseInt(parts[0])) && (parts[1].isEmpty()||value<=Integer.parseInt(parts[1]));
    }
    static void command(Result state,String line) throws Exception {
        if(line.isBlank()||line.startsWith("#")) return;
        String[] tokens=line.split(" ");
        if(tokens[0].equals("execute")) {
            int i=1;
            while(!tokens[i].equals("run")) {
                if(tokens[i].equals("positioned")) { i+=4; continue; }
                boolean invert=tokens[i].equals("unless");
                if((!invert&&!tokens[i].equals("if"))||!tokens[i+1].equals("score")) throw new AssertionError(line);
                int left=state.get(tokens[i+2]); boolean ok;
                if(tokens[i+4].equals("matches")) { ok=range(left,tokens[i+5]); i+=6; }
                else if(tokens[i+4].equals("=")) { ok=left==state.get(tokens[i+5]); i+=7; }
                else throw new AssertionError(line);
                if(ok==invert) return;
            }
            command(state,line.substring(line.indexOf(" run ")+5));
        } else if(line.startsWith("scoreboard players set ")) {
            state.scores.put(tokens[3],Integer.parseInt(tokens[5]));
        } else if(line.startsWith("scoreboard players operation ")) {
            int right=state.get(tokens[6]),left=state.get(tokens[3]);
            int value=switch(tokens[5]) { case "="->right;case "%="->left%right;case "/="->left/right;default->throw new AssertionError(line); };
            state.scores.put(tokens[3],value);
        } else if(tokens[0].equals("function")) {
            String name=tokens[1];
            Path file=root.resolve("data/"+name.replace(':','/') .replace("bastionbuilder/","bastionbuilder/functions/")+".mcfunction");
            if(!Files.exists(file)) throw new AssertionError("Missing placement: "+file);
            state.calls.add(name);
        } else throw new AssertionError(line);
    }
    static Result apply(int encoded,int left,int right,boolean cached,Result previous) throws Exception {
        return apply(encoded,left,right,0,cached,previous);
    }
    static Result apply(int encoded,int left,int right,int back,boolean cached,Result previous) throws Exception {
        Result state=new Result();
        if(previous!=null) state.scores.putAll(previous.scores);
        state.scores.put("#bb_lo0",encoded);
        state.scores.put("#bb_clean_fixed",cached?1:0);
        state.scores.put("#t_left_wall",left); state.scores.put("#t_right_wall",right);
        state.scores.put("#t_back_wall",back);
        for(String line:program) command(state,line);
        return state;
    }
    static void checkInvalidation(int encoded,int left,int right,int back,Result previous,Result next) throws Exception {
        Result state=new Result(); state.scores.putAll(previous.scores);
        state.scores.put("#bb_lo0",encoded); state.scores.put("#bb_t_same",1);
        state.scores.put("#t_left_wall",left); state.scores.put("#t_right_wall",right);
        state.scores.put("#t_back_wall",back);
        // The helper's select call maps the current seed to this same encoded value.
        for(String line:Files.readAllLines(root.resolve("data/bastionbuilder/functions/internal/fast/tr/check_sidewalls.mcfunction"))) command(state,line);
        boolean same=previous.get("#last_tr_4")==next.get("#last_tr_4") && previous.get("#last_tr_18")==next.get("#last_tr_18") && previous.get("#last_tr_12")==next.get("#last_tr_12");
        require(state.get("#bb_t_same")== (same?1:0),"Changed wall did not invalidate extension cleanup");
    }
    static String wall(Result state,int rotation) {
        var matches=state.calls.stream().filter(s->s.matches(".*/walls_mid_wall_[012]_"+rotation)).toList();
        if(matches.size()!=1) throw new AssertionError("Expected one wall at rotation "+rotation+": "+matches);
        return matches.getFirst();
    }
    static int variant(String wall) { return Integer.parseInt(wall.substring(wall.length()-3,wall.length()-2)); }
    static void require(boolean value,String message) { if(!value) throw new AssertionError(message); }
    static void check(Result baseline,Result actual,int left,int right,int back,boolean cached) {
        int expectedLeft=left==0?variant(wall(baseline,2)):left-1;
        int expectedRight=right==0?variant(wall(baseline,0)):right-1;
        require(variant(wall(actual,2))==expectedLeft,"Wrong left variant");
        require(variant(wall(actual,0))==expectedRight,"Wrong right variant");
        require(wall(actual,2).contains(cached?"/pc/":"/p/"),"Wrong left placement/cache branch");
        require(wall(actual,0).contains(cached?"/pc/":"/p/"),"Wrong right placement/cache branch");
        int expectedBack=back==0?variant(wall(baseline,3)):back-1;
        require(variant(wall(actual,3))==expectedBack,"Wrong back variant");
        require(wall(actual,3).contains(cached?"/pc/":"/p/"),"Wrong back placement/cache branch");
        for(String key:baseline.scores.keySet()) if(key.startsWith("#last_tr_") && !Set.of("#last_tr_4","#last_tr_18","#last_tr_12").contains(key))
            require(actual.get(key)==baseline.get(key),"Side selection changed another part: "+key);
        require(actual.get("#bb_lo0")==baseline.get("#bb_lo0"),"Side selection changed packed layout decoding");
    }
    public static void main(String[] args) throws Exception {
        root=Path.of(args.length>0?args[0]:".");
        Path generator=root.resolve("data/bastionbuilder/functions/internal/fast/tr");
        program=Files.readAllLines(generator.resolve("apply.mcfunction"));
        Map<Integer,Integer> layouts=new TreeMap<>();
        Pattern layout=Pattern.compile("treasure_lower bastion.temp matches (\\d+) run scoreboard players set #bb_lo0 bastion.temp (\\d+)");
        for(int group=0;group<10;group++) for(String line:Files.readAllLines(generator.resolve("sel_"+group+".mcfunction"))) {
            Matcher match=layout.matcher(line); if(match.find()) layouts.put(Integer.parseInt(match.group(1)),Integer.parseInt(match.group(2)));
        }
        require(layouts.size()==100,"Expected all 100 seeded layouts"); int cases=0;
        for(var entry:layouts.entrySet()) {
            int encoded=entry.getValue(); Result baseline=apply(encoded,0,0,false,null);
            for(int left=0;left<=3;left++) for(int right=0;right<=3;right++) for(int back=0;back<=3;back++) {
                Result first=apply(encoded,left,right,back,false,null); check(baseline,first,left,right,back,false); cases++;
                Result same=apply(encoded,left,right,back,true,first); check(baseline,same,left,right,back,true); cases++;
                checkInvalidation(encoded,left,right,back,first,same);
                int nextLeft=(left+1)%4; Result changed=apply(encoded,nextLeft,right,back,true,first);
                int nextVariant=nextLeft==0?variant(wall(baseline,2)):nextLeft-1;
                require(variant(wall(changed,2))==nextVariant,"Left wall failed to change");
                require(variant(wall(changed,0))==variant(wall(first,0)) && wall(changed,0).contains("/pc/"),"Changing left rebuilt/changed right");
                boolean leftSame=variant(wall(first,2))==nextVariant;
                require(wall(changed,2).contains(leftSame?"/pc/":"/p/"),"Changed wall incorrectly reused previous geometry");
                require(changed.get("#last_tr_11")==baseline.get("#last_tr_11"),"Center Wall changed"); cases++;
                require(changed.get("#last_tr_12")==first.get("#last_tr_12"),"Left selection changed back wall");
                checkInvalidation(encoded,nextLeft,right,back,first,changed);
                int nextRight=(right+1)%4; Result changedRight=apply(encoded,left,nextRight,back,true,first);
                int rightVariant=nextRight==0?variant(wall(baseline,0)):nextRight-1;
                require(variant(wall(changedRight,0))==rightVariant,"Right wall failed to change");
                require(variant(wall(changedRight,2))==variant(wall(first,2)) && wall(changedRight,2).contains("/pc/"),"Changing right rebuilt/changed left");
                boolean rightSame=variant(wall(first,0))==rightVariant;
                require(wall(changedRight,0).contains(rightSame?"/pc/":"/p/"),"Changed right wall incorrectly reused geometry");
                require(changedRight.get("#last_tr_11")==baseline.get("#last_tr_11"),"Right selection changed Center Wall");
                require(changedRight.get("#last_tr_12")==first.get("#last_tr_12"),"Right selection changed back wall");
                checkInvalidation(encoded,left,nextRight,back,first,changedRight); cases++;
                int nextBack=(back+1)%4; Result changedBack=apply(encoded,left,right,nextBack,true,first);
                int backVariant=nextBack==0?variant(wall(baseline,3)):nextBack-1;
                require(variant(wall(changedBack,3))==backVariant,"Back wall failed to change");
                for(int rotation:new int[]{0,1,2}) require(wall(changedBack,rotation).equals(wall(same,rotation)),"Back selection changed another wall");
                boolean backSame=variant(wall(first,3))==backVariant;
                require(wall(changedBack,3).contains(backSame?"/pc/":"/p/"),"Changed back wall incorrectly reused geometry");
                checkInvalidation(encoded,left,right,nextBack,first,changedBack); cases++;
            }
        }
        for(int family=0;family<3;family++) for(String line:Files.readAllLines(generator.resolve("wall_"+family+"_pick.mcfunction"))) {
            Matcher match=Pattern.compile("set treasure_lower bastion.temp (\\d+)$").matcher(line);
            if(match.find()) require(apply(layouts.get(Integer.parseInt(match.group(1))),0,0,false,null).get("#last_tr_11")==family,"Center Wall family mapping changed");
        }
        System.out.println("PASS: "+cases+" actual generator-selection cases across 100 seeds and all 64 left/right/back combinations; names match Center Front Wall, other parts stay unchanged, cached regeneration follows the selected variant. Physical placement needs an in-game check.");
    }
}
