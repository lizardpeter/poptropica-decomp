class polis.Rankings
{
   function Rankings()
   {
   }
   function assignScores(match, opponents) /*: 6 4 3 */
   {
      var _loc1_ = undefined;
      var _loc5_ = undefined;
      for(var _loc2_ = opponents.length - 1; _loc2_ >= 0; _loc2_--)
      {
         _loc1_ = opponents[_loc2_];
         if(_loc1_.tempScore != null)
         {
            _loc1_.tempScore = match.roundScore(_loc1_.tempScore);
         }
         else
         {
            _loc1_.tempScore = match.getRandScore(_loc1_.skill);
         }
      }
   }
   function assignRanks(match, player, opponents)
   {
      var _loc4_ = opponents.concat(player);
      var _loc9_ = match.id;
      var _loc11_ = Array.NUMERIC;
      if(match.invertScore != true)
      {
         _loc11_ |= Array.DESCENDING;
      }
      _loc4_.sortOn("tempScore", _loc11_);
      var _loc1_ = undefined;
      var _loc6_ = undefined;
      var _loc5_ = _loc4_[0];
      _loc5_.setRank(_loc9_, 0);
      var _loc8_ = _loc4_.length;
      var _loc3_ = undefined;
      for(var _loc2_ = 1; _loc2_ < _loc8_; _loc2_++)
      {
         _loc1_ = _loc4_[_loc2_];
         if(match.isBetter(_loc5_.tempScore, _loc1_.tempScore))
         {
            _loc1_.setRank(_loc9_, _loc2_);
            _loc5_ = _loc1_;
         }
         else
         {
            if(_loc1_ == player)
            {
               _loc5_.tempScore = match.scoreDown(_loc1_.tempScore);
               _loc4_[_loc2_ - 1] = _loc1_;
               _loc4_[_loc2_] = _loc5_;
               _loc1_.setRank(_loc9_, _loc2_ - 1);
               _loc5_ = _loc1_;
               _loc1_ = _loc4_[_loc2_];
            }
            else
            {
               _loc1_.tempScore = match.scoreDown(_loc5_.tempScore);
            }
            for(_loc3_ = _loc2_ + 1; _loc3_ < _loc8_; _loc3_++)
            {
               _loc6_ = _loc4_[_loc3_];
               if(match.isBetter(_loc6_.tempScore, _loc1_.tempScore))
               {
                  _loc4_[_loc3_ - 1] = _loc6_;
               }
               else
               {
                  break;
               }
            }
            _loc4_[_loc3_ - 1] = _loc1_;
            _loc2_--;
         }
      }
   }
   function getRankings(match_id, player, opponents) /*: 11 7 10 9 */
   {
      var _loc2_ = opponents.concat(player);
      var _loc8_ = _loc2_.length;
      var _loc5_ = undefined;
      var _loc6_ = undefined;
      var _loc4_ = undefined;
      for(var _loc3_ = 1; _loc3_ < _loc8_; _loc3_++)
      {
         _loc5_ = _loc2_[_loc3_];
         _loc6_ = _loc5_.getRank(match_id);
         _loc4_ = _loc3_;
         for(_loc1_ = _loc3_ - 1; _loc1_ >= 0; _loc1_--)
         {
            if(_loc2_[_loc1_].getRank(match_id) < _loc6_)
            {
               break;
            }
            _loc2_[_loc4_] = _loc2_[_loc1_];
            _loc4_ = _loc1_;
         }
         _loc2_[_loc4_] = _loc5_;
      }
      return _loc2_;
   }
   function getLeaders(player, opponents) /*: 10 9 8 */
   {
      var _loc2_ = undefined;
      if(player == null)
      {
         _loc2_ = opponents.slice();
      }
      else
      {
         _loc2_ = opponents.concat(player);
      }
      var _loc7_ = _loc2_.length;
      var _loc5_ = undefined;
      var _loc6_ = undefined;
      var _loc4_ = undefined;
      for(var _loc3_ = 1; _loc3_ < _loc7_; _loc3_++)
      {
         _loc5_ = _loc2_[_loc3_];
         _loc6_ = _loc5_.getTotalRank();
         _loc4_ = _loc3_;
         for(_loc1_ = _loc3_ - 1; _loc1_ >= 0; _loc1_--)
         {
            if(_loc2_[_loc1_].getTotalRank() <= _loc6_)
            {
               break;
            }
            _loc2_[_loc4_] = _loc2_[_loc1_];
            _loc4_ = _loc1_;
         }
         _loc2_[_loc4_] = _loc5_;
      }
      return _loc2_;
   }
   function assignSkills(opponents)
   {
      var _loc4_ = opponents.length;
      var _loc3_ = undefined;
      var _loc1_ = new Array(_loc4_);
      for(var _loc2_ = 2; _loc2_ < _loc4_; _loc2_++)
      {
         _loc1_[_loc2_] = 50 + 5 * _loc2_;
      }
      _loc1_[0] = 30;
      _loc1_[1] = 40;
      for(_loc2_ = 0; _loc2_ < _loc4_; _loc2_++)
      {
         _loc3_ = Math.floor(Math.random() * _loc1_.length);
         opponents[_loc2_].setSkill(_loc1_[_loc3_]);
         _loc1_[_loc3_] = _loc1_[_loc1_.length - 1];
         _loc1_.length--;
      }
   }
}
