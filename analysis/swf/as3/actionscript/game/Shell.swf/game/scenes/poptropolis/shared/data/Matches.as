package game.scenes.poptropolis.shared.data
{
   import flash.utils.Dictionary;
   
   public class Matches
   {
      
      public static const NUM_TYPES:int = 11;
      
      public static const NONE:int = -1;
      
      public static const ARCHERY:int = 0;
      
      public static const DIVING:int = 1;
      
      public static const HURDLES:int = 2;
      
      public static const JAVELIN:int = 3;
      
      public static const LONG_JUMP:int = 4;
      
      public static const POLE_VAULT:int = 5;
      
      public static const POWER_LIFTING:int = 6;
      
      public static const SHOT_PUT:int = 7;
      
      public static const TRIPLE_JUMP:int = 8;
      
      public static const SKIING:int = 9;
      
      public static const VOLLEYBALL:int = 10;
      
      public static const WRESTLING:int = 11;
      
      public static var ByName:Dictionary;
      
      public static var Types:Vector.<MatchType>;
      
      public function Matches()
      {
         super();
      }
      
      public static function InitTypes() : void
      {
         var m:MatchType = null;
         if(Matches.Types != null)
         {
            return;
         }
         var types:* = Matches.Types = new Vector.<MatchType>(11);
         var byName:Dictionary = Matches.ByName = new Dictionary();
         m = new MatchType(0,"Archery","archery",95,0,"pts");
         byName[m.eventName] = m;
         types[0] = m;
         m = new MatchType(1,"Diving","diving",45,0,"pts",5);
         byName[m.eventName] = m;
         types[1] = m;
         m = new MatchType(2,"Hurdles","hurdles",36,29,"sec",0.1);
         m.invertScore = true;
         byName[m.eventName] = m;
         types[2] = m;
         m = new MatchType(3,"Javelin","javelin",185,0);
         byName[m.eventName] = m;
         types[3] = m;
         m = new MatchType(4,"Long Jump","long_jump",115,0,"",0.1);
         byName[m.eventName] = m;
         types[4] = m;
         m = new MatchType(5,"Pole Vault","pole_vault",45,30,"",0.1);
         byName[m.eventName] = m;
         types[5] = m;
         m = new MatchType(6,"Power Lifting","weight_lifting",530,0,"kg");
         byName[m.eventName] = m;
         types[6] = m;
         m = new MatchType(7,"Shot Put","shotput",126,0);
         byName[m.eventName] = m;
         types[7] = m;
         m = new MatchType(8,"Triple Jump","triple_jump",110,40,"",0.1);
         byName[m.eventName] = m;
         types[8] = m;
         m = new MatchType(9,"Volcano Race","skiing",34,16,"sec",0.1);
         m.invertScore = true;
         byName[m.eventName] = m;
         types[9] = m;
         m = new MatchType(10,"Volleyball","volleyball",6,1,"pts");
         byName[m.eventName] = m;
         types[10] = m;
         m = new MatchType(11,"Wrestling","wrestling",4,0);
         byName[m.eventName] = m;
         types[11] = m;
      }
      
      public static function getMatchType(id:int) : MatchType
      {
         return Matches.Types[id];
      }
      
      public static function getMatchName(id:int) : String
      {
         return Matches.Types[id].displayName;
      }
      
      public static function getMatchId(s:String) : int
      {
         if(Matches.ByName[s] != null)
         {
            return Matches.ByName[s].id;
         }
         return -1;
      }
      
      public static function MakeRankList() : Vector.<int>
      {
         var i:int = 0;
         var none:int = -1;
         var ranks:Vector.<int> = new Vector.<int>(11);
         for(i = ranks.length - 1; i >= 0; )
         {
            ranks[i] = none;
            i--;
         }
         return ranks;
      }
   }
}

