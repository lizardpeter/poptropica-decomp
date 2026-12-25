class polis.Matches
{
   static var ByName;
   static var Types;
   static var NUM_TYPES = 10;
   static var NONE = -1;
   static var ARCHERY = 0;
   static var DIVING = 1;
   static var HURDLES = 2;
   static var JAVELIN = 3;
   static var LONG_JUMP = 4;
   static var POLE_VAULT = 5;
   static var POWER_LIFTING = 6;
   static var SHOT_PUT = 7;
   static var TRIPLE_JUMP = 8;
   static var WRESTLING = 9;
   function Matches()
   {
   }
   static function InitTypes()
   {
      var _loc1_;
      Types = new Array(NUM_TYPES);
      ByName = {};
      _loc1_ = new polis.MatchType(ARCHERY,"Archery",100,0,"pts");
      ByName[_loc1_.instName.toLowerCase()] = _loc1_;
      Types[ARCHERY] = _loc1_;
      _loc1_ = new polis.MatchType(DIVING,"Diving",45,0,"pts",5);
      ByName[_loc1_.instName.toLowerCase()] = _loc1_;
      Types[DIVING] = _loc1_;
      _loc1_ = new polis.MatchType(HURDLES,"Hurdles",36,29,"sec",0.1);
      _loc1_.invertScore = true;
      ByName[_loc1_.instName.toLowerCase()] = _loc1_;
      Types[HURDLES] = _loc1_;
      _loc1_ = new polis.MatchType(JAVELIN,"Javelin",200,0);
      ByName[_loc1_.instName.toLowerCase()] = _loc1_;
      Types[JAVELIN] = _loc1_;
      _loc1_ = new polis.MatchType(LONG_JUMP,"Long Jump",115,0,null,0.1);
      ByName[_loc1_.instName.toLowerCase()] = _loc1_;
      Types[LONG_JUMP] = _loc1_;
      _loc1_ = new polis.MatchType(POLE_VAULT,"Pole Vault",41,18,null,0.1);
      ByName[_loc1_.instName.toLowerCase()] = _loc1_;
      Types[POLE_VAULT] = _loc1_;
      _loc1_ = new polis.MatchType(POWER_LIFTING,"Power Lifting",530,0,"kg");
      ByName[_loc1_.instName.toLowerCase()] = _loc1_;
      Types[POWER_LIFTING] = _loc1_;
      _loc1_ = new polis.MatchType(SHOT_PUT,"Shot Put",128,0);
      ByName[_loc1_.instName.toLowerCase()] = _loc1_;
      Types[SHOT_PUT] = _loc1_;
      _loc1_ = new polis.MatchType(TRIPLE_JUMP,"Triple Jump",125,30,null,0.1);
      ByName[_loc1_.instName.toLowerCase()] = _loc1_;
      Types[TRIPLE_JUMP] = _loc1_;
      _loc1_ = new polis.MatchType(WRESTLING,"Wrestling",4,0);
      ByName[_loc1_.instName.toLowerCase()] = _loc1_;
      Types[WRESTLING] = _loc1_;
   }
   static function getMatchType(id)
   {
      return Types[id];
   }
   static function getMatchName(id)
   {
      return Types[id].name;
   }
   static function getMatchId(s)
   {
      if(ByName[s] != null)
      {
         return ByName[s].id;
      }
      return NONE;
   }
   static function MakeRankList()
   {
      var _loc2_ = new Array(NUM_TYPES);
      var _loc1_ = 0;
      while(_loc1_ < NUM_TYPES)
      {
         _loc2_[_loc1_] = -1;
         _loc1_ = _loc1_ + 1;
      }
      return _loc2_;
   }
}
