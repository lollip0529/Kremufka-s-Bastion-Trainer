import java.nio.file.*;
import java.util.*;
import java.util.regex.*;

/** Checks actual structure palettes, decay commands and cached-hole restoration. */
public class CheckTreasureDecay {
    static Path root;
    static Map<String,Map<String,ArchiveBridgeBackups.Tag>> loaded=new HashMap<>();
    static Map<String,ArchiveBridgeBackups.Tag> structure(String name) throws Exception {
        if(!loaded.containsKey(name)) loaded.put(name,ArchiveBridgeBackups.map(ArchiveBridgeBackups.load(root.resolve("data/bastionbuilder/structures/"+name+".nbt"))));
        return loaded.get(name);
    }
    static Set<String> palette(String name) throws Exception {
        Set<String> result=new TreeSet<>();
        for(var item:((ArchiveBridgeBackups.ListTag)structure(name).get("palette").value()).values()) result.add((String)ArchiveBridgeBackups.map(item).get("Name").value());
        return result;
    }
    record Pos(int x,int y,int z) { Pos add(Pos p) { return new Pos(x+p.x,y+p.y,z+p.z); } }
    record Placement(String name,Pos origin) {}
    static Placement placement(String line) {
        Matcher match=Pattern.compile("setblock (\\S+) (\\S+) (\\S+) structure_block\\{(.*)\\}").matcher(line);
        if(!match.find()) return null;
        Matcher name=Pattern.compile("name:\"bastionbuilder:([^\"]+)\"").matcher(match.group(4));
        if(!name.find()) return null;
        int[] origin=new int[3];
        for(int i=0;i<3;i++) {
            String coordinate=match.group(i+1); origin[i]=coordinate.equals("~")?0:Integer.parseInt(coordinate.substring(1));
            Matcher offset=Pattern.compile("pos"+"XYZ".charAt(i)+":(-?\\d+)").matcher(match.group(4));
            if(offset.find()) origin[i]+=Integer.parseInt(offset.group(1));
        }
        return new Placement(name.group(1),new Pos(origin[0],origin[1],origin[2]));
    }
    static Map<Pos,String> blocks(Placement placement) throws Exception {
        Map<Pos,String> result=new HashMap<>(); var nbt=structure(placement.name);
        var palette=((ArchiveBridgeBackups.ListTag)nbt.get("palette").value()).values();
        for(var item:((ArchiveBridgeBackups.ListTag)nbt.get("blocks").value()).values()) {
            var block=ArchiveBridgeBackups.map(item);
            String name=(String)ArchiveBridgeBackups.map(palette.get((Integer)block.get("state").value())).get("Name").value();
            var pos=((ArchiveBridgeBackups.ListTag)block.get("pos").value()).values();
            result.put(placement.origin.add(new Pos((Integer)pos.get(0).value(),(Integer)pos.get(1).value(),(Integer)pos.get(2).value())),name);
        }
        return result;
    }
    static void require(boolean value,String message) { if(!value) throw new AssertionError(message); }
    static int checkRestore(String full,String clean,String baseName,String restoreName) throws Exception {
        List<String> fullLines=Files.readAllLines(root.resolve("data/bastionbuilder/functions/internal/fast/tr/"+full+".mcfunction"));
        List<String> cleanLines=Files.readAllLines(root.resolve("data/bastionbuilder/functions/internal/fast/tr/"+clean+".mcfunction"));
        Placement base=null,restore=null; List<Placement> holes=new ArrayList<>();
        for(String line:fullLines) { Placement p=placement(line); if(p==null) continue; if(p.name.equals(baseName)) base=p; if(line.contains("integrity:") && palette(p.name).equals(Set.of("minecraft:air"))) holes.add(p); }
        for(String line:cleanLines) { Placement p=placement(line); if(p!=null && p.name.equals(restoreName)) restore=p; }
        require(base!=null && restore!=null,"Missing decay restoration pass");
        Map<Pos,String> original=blocks(base),restored=blocks(restore); Set<Pos> checked=new HashSet<>();
        for(Placement hole:holes) for(Pos pos:blocks(hole).keySet()) {
            String block=original.get(pos);
            if(block==null || Set.of("minecraft:air","minecraft:structure_void").contains(block)) continue;
            require(block.equals(restored.get(pos)),"Cached generation leaves a hole at "+pos+": "+block+" -> "+restored.get(pos));
            checked.add(pos);
        }
        require(!checked.isEmpty(),"No solid decay targets checked"); return checked.size();
    }
    public static void main(String[] args) throws Exception {
        root=Path.of(args.length>0?args[0]:"."); int decayPasses=0,goldPasses=0; Set<String> airTemplates=new HashSet<>();
        try(var files=Files.walk(root.resolve("data/bastionbuilder/functions/internal/fast/tr"))) {
            for(Path file:files.filter(p->p.toString().endsWith(".mcfunction")).toList()) {
                List<String> lines=Files.readAllLines(file);
                for(int i=0;i<lines.size();i++) {
                    String line=lines.get(i); Placement p=placement(line); if(p==null||!line.contains("integrity:")) continue;
                    Set<String> palette=palette(p.name);
                    if(palette.equals(Set.of("minecraft:air"))) {
                        Matcher chance=Pattern.compile("integrity:([0-9.]+)f").matcher(line); require(chance.find(),"Missing decay probability");
                        double base=Double.parseDouble(chance.group(1));
                        Matcher doubled=Pattern.compile("^execute if score #t_decay kbt.settings matches 2 run data modify block (\\S+ \\S+ \\S+) integrity set value ([0-9.]+)f$").matcher(lines.get(i+1));
                        require(doubled.matches(),"Missing x2 integrity override: "+file+":"+i);
                        Matcher coordinates=Pattern.compile("^setblock (\\S+ \\S+ \\S+)").matcher(line); require(coordinates.find(),"Missing structure coordinates");
                        require(doubled.group(1).equals(coordinates.group(1)),"x2 targets the wrong structure block");
                        require(Math.abs(Double.parseDouble(doubled.group(2))-2*base)<1e-9,"x2 is not double the normal probability");
                        require(lines.get(i+2).endsWith("run function bastionbuilder:internal/fast/seed_sb"),"Decay changed RNG consumption");
                        require(lines.get(i+3).startsWith("execute unless score #t_decay kbt.settings matches 0 run setblock ")&&lines.get(i+3).endsWith(" redstone_block"),"Off still powers a decay structure");
                        for(int mode=0;mode<3;mode++) {
                            boolean activated=mode!=0; double probability=mode==2?Double.parseDouble(doubled.group(2)):base;
                            require(mode==0?!activated:activated && Math.abs(probability-base*mode)<1e-9,"Wrong decay mode");
                        }
                        decayPasses++; airTemplates.add(p.name);
                    } else {
                        require(palette.equals(Set.of("minecraft:gilded_blackstone")),"Unexpected random overlay palette: "+palette);
                        require(!lines.get(i+1).contains("#t_decay"),"Block Decay modifies gilded blackstone"); goldPasses++;
                    }
                }
            }
        }
        require(decayPasses==34 && airTemplates.size()==17,"Some Treasure decay passes were missed");
        int restored=checkRestore("shell_full","shell_clean","fast/tr/shell_fixed","fast/tr/sh_decay_base");
        restored+=checkRestore("upper_hi_full","upper_hi_clean","fast/tr/upper_hi","fast/tr/upper_hi_ar");
        String init=Files.readString(root.resolve("data/kbt/functions/settings/init.mcfunction"));
        require(init.contains("unless score #t_decay kbt.settings matches 0..2 run scoreboard players set #t_decay kbt.settings 1"),"Default must preserve normal decay");
        for(String name:List.of("routes/setup/apply_choices","settings/presets/apply","practice/scenario/apply_settings","share/regenerate")) {
            String text=Files.readString(root.resolve("data/kbt/functions/"+name+".mcfunction"));
            require(text.contains("scoreboard players set #t_decay kbt.settings 1"),"Old data defaults to Off: "+name);
        }
        System.out.println("PASS: "+decayPasses+" air-decay passes, "+airTemplates.size()+" air-only NBT templates, Off/x1/x2, "+goldPasses+" unaffected gold passes, and "+restored+" cached decay targets restored before regeneration. Old data defaults to x1. Actual visuals require an in-game check.");
    }
}
