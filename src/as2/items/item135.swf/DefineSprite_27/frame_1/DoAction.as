function tryShow()
{
   var _loc4_ = 400;
   var _loc3_ = null;
   for(var _loc5_ in scene)
   {
      c = scene[_loc5_];
      if(c._visible && c.isPlayer && c != char && c._name != "parrot" && c._name != "dog")
      {
         dx = c._x - char._x;
         dy = c._y - char._y;
         dist = Math.sqrt(dx * dx + dy * dy);
         if(dist < _loc4_)
         {
            _loc4_ = dist;
            _loc3_ = c;
         }
      }
   }
   if(_loc3_ == null)
   {
      _root.manualSay(char, "There's no one to\nshow it to right here.");
   }
   else
   {
      _loc3_.savedInteraction = _loc3_.interaction;
      _loc3_.savedTalkyText = _loc3_.talkyText;
      _loc3_.savedTargetFunction = _loc3_.targetFunction;
      _loc3_.savedSayFunction = _loc3_.sayFunction;
      _loc3_.newTalkyText = phrases[Math.floor(Math.random() * phrases.length)];
      _loc3_.targetFunction = function()
      {
         _root.takeClick._visible = true;
         this.interaction = "phrase";
         this.talkyText = this.newTalkyText;
         this.sayFunction = function()
         {
            this.sayFunction = this.savedSayFunction;
            this.interaction = this.savedInteraction;
            this.talkyText = this.savedTalkyText;
            _root.takeClick._visible = false;
         };
         this.targetFunction = this.savedTargetFunction;
      };
      _loc3_.onPress();
   }
}
scene = _root.camera.scene;
char = scene.char;
phrases = ["No, I haven't seen him.\nTry asking someone who spends\nmore time on the streets.", "Don't recognize\nthat face. Sorry.", "I've never seen\nthat man before.", "Sorry, he doesn't\nlook familiar."];
btnUse.onRelease = function()
{
   if(_root.desc == "CounterDowntown" || _root.desc == "SecurityOffice" || _root.desc == "CounterDocks" || _root.desc == "JazzCafe")
   {
      scene.interrogate();
   }
   else if(_root.island == "Counter")
   {
      tryShow();
   }
   else
   {
      _root.manualSay(char, "Nobody on this island\nwould recognize him.");
   }
   _root.popupBack.btnClose.onRelease();
};
interactive = true;
