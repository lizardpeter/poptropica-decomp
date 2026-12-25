class polis.Matches
{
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
      var _loc1_ = undefined;
      polis.Matches.Types = new Array(polis.Matches.NUM_TYPES);
      polis.Matches.ByName = {};
      _loc1_ = new polis.MatchType(polis.Matches.ARCHERY, "Archery", 100, 0, "pts");
      polis.Matches.ByName[_loc1_.instName.toLowerCase()] = _loc1_;
      polis.Matches.Types[polis.Matches.ARCHERY] = _loc1_;
      _loc1_ = new polis.MatchType(polis.Matches.DIVING, "Diving", 45, 0, "pts", 5);
      polis.Matches.ByName[_loc1_.instName.toLowerCase()] = _loc1_;
      polis.Matches.Types[polis.Matches.DIVING] = _loc1_;
      _loc1_ = new polis.MatchType(polis.Matches.HURDLES, "Hurdles", 36, 29, "sec", 0.1);
      _loc1_.invertScore = true;
      polis.Matches.ByName[_loc1_.instName.toLowerCase()] = _loc1_;
      polis.Matches.Types[polis.Matches.HURDLES] = _loc1_;
      _loc1_ = new polis.MatchType(polis.Matches.JAVELIN, "Javelin", 200, 0);
      polis.Matches.ByName[_loc1_.instName.toLowerCase()] = _loc1_;
      polis.Matches.Types[polis.Matches.JAVELIN] = _loc1_;
      _loc1_ = new polis.MatchType(polis.Matches.LONG_JUMP, "Long Jump", 115, 0, null, 0.1);
      polis.Matches.ByName[_loc1_.instName.toLowerCase()] = _loc1_;
      polis.Matches.Types[polis.Matches.LONG_JUMP] = _loc1_;
      _loc1_ = new polis.MatchType(polis.Matches.POLE_VAULT, "Pole Vault", 41, 18, null, 0.1);
      polis.Matches.ByName[_loc1_.instName.toLowerCase()] = _loc1_;
      polis.Matches.Types[polis.Matches.POLE_VAULT] = _loc1_;
      _loc1_ = new polis.MatchType(polis.Matches.POWER_LIFTING, "Power Lifting", 530, 0, "kg");
      polis.Matches.ByName[_loc1_.instName.toLowerCase()] = _loc1_;
      polis.Matches.Types[polis.Matches.POWER_LIFTING] = _loc1_;
      _loc1_ = new polis.MatchType(polis.Matches.SHOT_PUT, "Shot Put", 128, 0);
      polis.Matches.ByName[_loc1_.instName.toLowerCase()] = _loc1_;
      polis.Matches.Types[polis.Matches.SHOT_PUT] = _loc1_;
      _loc1_ = new polis.MatchType(polis.Matches.TRIPLE_JUMP, "Triple Jump", 125, 30, null, 0.1);
      polis.Matches.ByName[_loc1_.instName.toLowerCase()] = _loc1_;
      polis.Matches.Types[polis.Matches.TRIPLE_JUMP] = _loc1_;
      _loc1_ = new polis.MatchType(polis.Matches.WRESTLING, "Wrestling", 4, 0);
      polis.Matches.ByName[_loc1_.instName.toLowerCase()] = _loc1_;
      polis.Matches.Types[polis.Matches.WRESTLING] = _loc1_;
   }
   static function getMatchType(id)
   {
      return polis.Matches.Types[id];
   }
   static function getMatchName(id)
   {
      return polis.Matches.Types[id].name;
   }
   static function getMatchId(s)
   {
      if(polis.Matches.ByName[s] != null)
      {
         return polis.Matches.ByName[s].id;
      }
      return polis.Matches.NONE;
   }
   static function MakeRankList()
   {
      var _loc2_ = new Array(polis.Matches.NUM_TYPES);
      for(var _loc1_ = 0; _loc1_ < polis.Matches.NUM_TYPES; _loc1_++)
      {
         _loc2_[_loc1_] = -1;
      }
      return _loc2_;
   }
}
