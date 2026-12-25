function startup() /*: 5 */
{
   _eventManager = new EventManager();
   _characterManager = new entity.character.CharacterManager(this, _root);
   _eventManager.add(_characterManager, "characterManager", "Loaded", Delegate.create(this, initChars));
   _characterManager.addPlayer(player);
   _characterManager.addNpc(npc, [1, "undefined", 16506827, "0x0x664125", "open", "angry", 1, "Tcumulos", "Tcumulos", "Tcumulos", "Tcumulos", 155, 1, 1, "Tcumulos"]);
   _characterManager.load();
   caurina.transitions.Tweener.addTween(popBack, {_alpha: 100, time: 0.5});
}
function showContinue() /*: 4 */
{
   caurina.transitions.Tweener.addTween(continueButton, {_alpha: 100, time: 0.5});
   caurina.transitions.Tweener.addTween(quitButton, {_alpha: 100, time: 0.5});
   caurina.transitions.Tweener.addTween(buttonBack, {_alpha: 100, time: 0.5});
   continueButton.onRelease = function()
   {
      _root.camera.gameContinue();
   };
   quitButton.onRelease = function()
   {
      _root.camera.gameGiveUp();
   };
}
function initChars()
{
   npc._xscale = -100;
   npc.coordinates.x = 0;
   npc.coordinates.y = 0;
   npc.localToGlobal(npc.coordinates);
   npc.coordinates.x += 140;
   npc.talkHeight = 200;
   npc.avatar.meanEyes();
   player.coordinates.x = 0;
   player.coordinates.y = 0;
   player.localToGlobal(player.coordinates);
   player.coordinates.x -= 30;
   player.coordinates.y += 40;
   player.talkHeight = 200;
   player.avatar.meanEyes();
   _global.setTimeout(Delegate.create(this, startConversation), 500);
}
function say(character, text, callback) /*: 11 0 8 0 */
{
   var _loc4_ = this["back_" + character._name];
   var _loc6_ = character._x;
   var _loc5_ = _loc4_._x;
   if(character._alpha == 0)
   {
      if(character._x < 320)
      {
         character._x -= 200;
         _loc4_._x -= 200;
      }
      else
      {
         character._x += 200;
         _loc4_._x += 200;
      }
   }
   caurina.transitions.Tweener.addTween(character, {_x: _loc6_, _alpha: 100, time: 0.5});
   caurina.transitions.Tweener.addTween(_loc4_, {_x: _loc5_, _alpha: 100, time: 0.5});
   _root.sayDepth = _root.getNextHighestDepth();
   _root.manualSay(character, addLineBreaks(text));
   _root["say" + character.sayDepth].line._visible = false;
   var total = text.length * 1.5 + 40;
   var counter = 0;
   this.onEnterFrame = function()
   {
      if(counter >= total)
      {
         _root.hideSay(character);
         _global.setTimeout(Delegate.create(this, removeClip, _root["say" + character.sayDepth]), 180);
         this.onEnterFrame = null;
         callback();
      }
      else
      {
         counter++;
      }
   };
}
function removeClip(clip)
{
   clip.removeMovieClip();
   clip._visible = false;
}
function startConversation()
{
   switch(_root.camera.level)
   {
      case 0:
         say(npc, "Citizens of Poptropica!  I, Dr. Cumulo Nimbus, have come to conquer your lands and rule your people!", Delegate.create(this, say, npc, "With the power of the weather and my superior blimp, I cannot be stopped!", Delegate.create(this, say, npc, "Prepare now...your DOOM is at hand!", Delegate.create(this, close))));
         break;
      case 1:
         say(npc, "What is this?!  Someone dares challenge the might of Cumulo?!", Delegate.create(this, say, player, "I've come to defend the islands and thwart your evil schemes!", Delegate.create(this, say, npc, "Whaa haa haa...what heroic nonsense!", Delegate.create(this, say, npc, "My air mines will temper your enthusiasm!", Delegate.create(this, say, player, "Umm...air what?!", Delegate.create(this, showContinue))))));
         break;
      case 2:
         say(npc, "You got lucky that time.  Let's see how you fare against my lightning mines!", Delegate.create(this, say, player, "Your weapons are no match for my flying skills!", Delegate.create(this, say, npc, "We shall see!", Delegate.create(this, showContinue))));
         break;
      case 3:
         say(npc, "Grrr!  You are a worthy foe indeed.", Delegate.create(this, say, player, "I will chase you to the ends of Poptropica if I have to!", Delegate.create(this, say, npc, "After I level this kingdom, I will take care of you personally!", Delegate.create(this, say, npc, "Until then, these new Smart Mines should keep you busy.", Delegate.create(this, showContinue)))));
         break;
      case 4:
         say(npc, "All right, hero, no more games!", Delegate.create(this, say, player, "Already?  But I was just getting warmed up!", Delegate.create(this, say, npc, "Prepare to face the awesome power of my battle station!", Delegate.create(this, say, player, "Heh heh... hehh...", Delegate.create(this, say, player, "...Uh oh...", Delegate.create(this, showContinue))))));
         break;
      case "final":
         say(npc, "No...no....NOOOOOOOOOOO!!!!", Delegate.create(this, say, player, "It's over, Cumulo...your reign of terror is at an end.", Delegate.create(this, say, npc, "You may have beaten me...but the wrath of storms will endure forever!", Delegate.create(this, say, player, "Thanks, Doc. I won't forget my rain coat.", Delegate.create(this, close)))));
         break;
   }
}
function close()
{
   _root.closePopup();
}
function addLineBreaks(str)
{
   var _loc2_ = str.split(" ");
   var _loc5_ = 20;
   var _loc3_ = 0;
   var _loc4_ = "";
   for(var _loc1_ = 0; _loc1_ < _loc2_.length; _loc1_++)
   {
      if(_loc3_ + _loc2_[_loc1_].length + 1 > _loc5_)
      {
         _loc4_ += "\n";
         _loc3_ = 0;
      }
      _loc4_ += _loc2_[_loc1_] + " ";
      _loc3_ += _loc2_[_loc1_].length + 1;
   }
   return _loc4_;
}
var _characterManager;
var _eventManager;
startup();
player._alpha = 0;
npc._alpha = 0;
back_player._alpha = 0;
back_npc._alpha = 0;
continueButton._alpha = 0;
quitButton._alpha = 0;
buttonBack._alpha = 0;
popBack._alpha = 0;
