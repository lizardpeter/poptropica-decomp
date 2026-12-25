class polis.Opponent extends polis.Competitor
{
   static var BOY_OFFSET = 1000;
   static var Girls = [[0, 16703704, 15162414, 1, 109, "freckles", 1, "sponsorcitygirl"], [0, 16441545, 16362008, 1, 126, "bangs4", 1, "sponsortinkerbell3"], [0, 13806194, 4536617, "open", 131, "bangs1", 1, "skullchinamerch"], [0, 8150334, 0, "open", 69, 1, 1, "sears1"], [0, 16703704, 16362008, "open", 98, "astroprincess", "triton", 29], [0, 16703704, 15162414, "open", 124, "freckles", "sponsormargo", 43], [0, 13806194, 4536617, "open", 128, 1, "funglasses1", 40], [0, 8150334, 0, "squint", 18, 1, "sponsor_bouncer", "sears3"], [0, 16703704, 0, "squint", 243, "bangs4", 1, "astrogossip5"], [0, 16441545, 5323563, "squint", 307, "astroprincess", 1, "soccer"]];
   static var Boys = [[1, 16703704, 15162414, "squint", 336, "freckles", "sponsorpercyjackson", "sponsorpercyjackson"], [1, 16441545, 16362008, "open", 358, "freckles", 1, "wwprisoner"], [1, 13806194, 4536617, "open", 14, 1, 1, "lc_slayton"], [1, 8150334, 0, "open", 69, 1, 1, 35], [1, 16703704, 16362008, "squint", 336, 1, "sponsor_bouncer", 10], [1, 16703704, 15162414, "open", 15, 1, "sponsorlemonademouth", "prisoner1"], [1, 13806194, 4536617, "squint", 339, 1, "nateg", "sponsorspynext"], [1, 8150334, 0, "squint", 16, 1, 1, 34], [1, 16703704, 0, "open", 339, 1, "sponsorspynext", "sponsorfarmboy"], [1, 16639926, 4536617, "squint", 16, 1, "realityteen", "realityteen"]];
   function Opponent()
   {
      super();
   }
   function encode() /*: 6 */
   {
      return {name: this.name, look: this.look_id, skill: this.skill, tribeID: this.tribe.id};
   }
   function decode(oppData)
   {
      this.name = oppData.name;
      this.look_id = oppData.look;
      this.skill = oppData.skill;
      this.tribe = polis.Poptropolis.Instance.getTribe(oppData.tribeID);
   }
   function getSkill()
   {
      return this.skill;
   }
   function setSkill(s)
   {
      this.skill = s;
   }
   function getLookId()
   {
      return this.look_id;
   }
   function getLook()
   {
      if(this.look_id >= polis.Opponent.BOY_OFFSET)
      {
         return polis.Opponent.Boys[this.look_id - polis.Opponent.BOY_OFFSET];
      }
      return polis.Opponent.Girls[this.look_id];
   }
   function applyLook(mc, x, y) /*: 7 4 6 5 */
   {
      var _loc3_ = this.tribe.getJersey();
      var _loc2_ = this.getLook();
      mc.createNPC(x, y, 0, 0, "specific", _loc2_[0], "norm", _loc2_[1], _loc2_[2], _loc2_[3], _loc2_[4], _loc2_[5], _loc2_[6], _loc2_[7], _loc3_, _loc3_, 1, 1, 1, 1);
      mc.nextFrame();
   }
   function changeLook(mc)
   {
      var _loc2_ = mc.avatar;
      var _loc4_ = this.tribe.getJersey();
      var _loc3_ = this.getLook();
      _loc2_.gender = _loc3_[0];
      _loc2_.changeSkinColor(_loc3_[1]);
      _loc2_.hairColor = _loc3_[2];
      _loc2_.eyesFrame = _loc3_[3];
      _loc2_.mouthFrame = _loc3_[4];
      _loc2_.marksFrame = _loc3_[5];
      _loc2_.pantsFrame = _loc4_;
      _loc2_.shirtFrame = _loc4_;
      _loc2_.itemFrame = 1;
      _loc2_.packFrame = 1;
      _loc2_.facialFrame = _loc3_[6];
      _loc2_.hairFrame = _loc3_[7];
      _loc2_.overshirtFrame = 1;
      _loc2_.overpantsFrame = 1;
      _loc2_.setParts();
   }
   function createRandom(myTribe, look)
   {
      this.tribe = myTribe;
      this.look_id = look;
      var _loc3_ = _root.camera.scene.char.avatar;
      this.createName(_loc3_.FunBrain_so.data.firstName, _loc3_.FunBrain_so.data.lastName, _loc3_.FirstName, _loc3_.LastName);
   }
   function createName(pFirst, pLast, firstList, lastList) /*: 7 5 6 4 3 */
   {
      var _loc2_ = undefined;
      do
      {
         _loc2_ = firstList[Math.floor(Math.random() * firstList.length)];
      }
      while(_loc2_ == pFirst);
      this.name = _loc2_;
      do
      {
         _loc2_ = lastList[Math.floor(Math.random() * lastList.length)];
      }
      while(_loc2_ == pLast);
      this.name = this.name + " " + _loc2_;
   }
   function getName()
   {
      return this.name;
   }
   static function SelectLooks(num_looks)
   {
      var _loc6_ = new Array();
      var _loc5_ = Math.floor(num_looks / 2);
      if(num_looks % 2 != 0 && Math.random() < 0.5)
      {
         _loc5_++;
      }
      var _loc4_ = undefined;
      var _loc1_ = undefined;
      var _loc2_ = polis.Opponent.Girls.length;
      var _loc3_ = new Array(_loc2_);
      for(_loc1_ = 0; _loc1_ < _loc2_; _loc1_++)
      {
         _loc3_[_loc1_] = _loc1_;
      }
      for(_loc1_ = 0; _loc1_ < _loc5_; _loc1_++)
      {
         _loc4_ = Math.floor(Math.random() * _loc2_);
         _loc6_.push(_loc3_[_loc4_]);
         _loc2_--;
         _loc3_[_loc4_] = _loc3_[_loc2_];
         _loc3_.length = _loc2_;
      }
      _loc3_.length = _loc2_ = polis.Opponent.Boys.length;
      for(_loc1_ = 0; _loc1_ < _loc2_; _loc1_++)
      {
         _loc3_[_loc1_] = polis.Opponent.BOY_OFFSET + _loc1_;
      }
      _loc5_ = num_looks - _loc5_;
      for(_loc1_ = 0; _loc1_ < _loc5_; _loc1_++)
      {
         _loc4_ = Math.floor(Math.random() * _loc2_);
         _loc6_.push(_loc3_[_loc4_]);
         _loc2_--;
         _loc3_[_loc4_] = _loc3_[_loc2_];
         _loc3_.length = _loc2_;
      }
      return _loc6_;
   }
}
