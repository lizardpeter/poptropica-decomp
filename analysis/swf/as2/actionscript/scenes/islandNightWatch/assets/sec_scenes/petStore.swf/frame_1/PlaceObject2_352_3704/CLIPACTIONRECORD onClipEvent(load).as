onClipEvent(load){
   function reset()
   {
      f = 0;
      iFreq = random(120) + 1;
      this.onEnterFrame = cycle;
   }
   function cycle()
   {
      f++;
      var _loc2_;
      if(f == iFreq)
      {
         _loc2_ = random(2);
         if(_loc2_ == 0)
         {
            gotoAndStop("squak");
            play();
         }
         else
         {
            gotoAndStop("Shuffleidle");
            play();
         }
         delete this.onEnterFrame;
      }
   }
   function contact()
   {
      if(contact == false)
      {
         contact = true;
         delete this.onEnterFrame;
         gotoAndStop("Flapwingswhenclicked");
         play();
      }
   }
   function click()
   {
      delete this.onEnterFrame;
      gotoAndStop("Flapwingswhenclicked");
      play();
   }
   var iFreq;
   var f;
   var contact = false;
   reset();
}
