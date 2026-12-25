class Question
{
   function Question()
   {
   }
   function getPrompt()
   {
      return this.prompt;
   }
   function getResponses()
   {
      if(this.noShuffle != true)
      {
         this.doShuffle(this.responses);
      }
      return this.responses;
   }
   function getDifficulty()
   {
      return this.difficulty;
   }
   function getFinalResponses()
   {
      this.doShuffle(this.responses);
      var _loc3_ = Math.floor(Math.random() * 4);
      var _loc4_ = this.responses[_loc3_];
      for(var _loc2_ = 0; _loc2_ < this.responses.length; _loc2_++)
      {
         if(this.responses[_loc2_].isCorrect())
         {
            this.responses[_loc3_] = this.responses[_loc2_];
            this.responses[_loc2_] = _loc4_;
            break;
         }
      }
      return this.responses;
   }
   function doShuffle(responses)
   {
      var _loc5_ = undefined;
      var _loc4_ = undefined;
      var _loc3_ = responses.length;
      for(var _loc1_ = 0; _loc1_ < _loc3_; _loc1_++)
      {
         _loc4_ = (_loc1_ + 1 + Math.floor(Math.random() * _loc3_)) % _loc3_;
         _loc5_ = responses[_loc1_];
         responses[_loc1_] = responses[_loc4_];
         responses[_loc4_] = _loc5_;
      }
   }
}
