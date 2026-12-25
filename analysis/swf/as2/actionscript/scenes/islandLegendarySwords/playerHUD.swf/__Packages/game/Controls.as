class game.Controls
{
   static var strikeX;
   static var strikeY;
   static var keyListener = {};
   static var keyLock = false;
   static var action = "attack";
   static var lastState = "";
   static var s = 0;
   function Controls()
   {
   }
   static function InitKeys()
   {
      _root.trc("---- Init Controls ----");
      keyListener.onKeyDown = function()
      {
         if(Key.isDown(32) && keyLock == false)
         {
            Swing();
         }
         _root.camera.scene.keyDown = true;
      };
      keyListener.onKeyUp = function()
      {
         if(_root.camera.scene.superSlashReady == true)
         {
            game.entities.EntityManager.player.char.avatar.gotoAndPlay("releaseSuperSlash");
            _root.camera.scene.superSlashReady = false;
            _root.camera.scene.superSlashStart = false;
         }
         else if(_root.camera.scene.superSlashStart == true)
         {
            game.entities.EntityManager.player.char.avatar.gotoAndPlay("swordSwish07");
            _root.camera.scene.superSlashStart = false;
         }
         _root.camera.scene.keyDown = false;
      };
      Key.addListener(keyListener);
   }
   static function KillKeys()
   {
      Key.removeListener(keyListener);
      delete keyListener;
   }
   static function Swing()
   {
      if(game.entities.EntityManager.player.char.charState != lastState && game.entities.EntityManager.player.char.charState != "action" && keyLock == false && _root.camera.scene.keyDown == false)
      {
         _root.camera.scene.swings = 0;
         lastState = game.entities.EntityManager.player.char.charState;
      }
      if(game.entities.EntityManager.player.char.charState == "stand" || game.entities.EntityManager.player.char.charState == "action" || game.entities.EntityManager.player.char.charState == "skid" && keyLock == false)
      {
         if(_root.camera.scene.swings <= 0)
         {
            _root.camera.scene.swings++;
            game.entities.EntityManager.player.char.action("swordSwish05");
            game.entities.EntityManager.player.char.charState = "action";
            _root.camera.scene.onEnterFrame = mx.utils.Delegate.create(_root.camera.scene,CheckCharAction);
         }
         else
         {
            _root.camera.scene.swings++;
         }
      }
      else if(game.entities.EntityManager.player.char.charState == "run" && keyLock == false)
      {
         if(_root.camera.scene.swings <= 0)
         {
            _root.camera.scene.swings++;
            game.entities.EntityManager.player.char.avatar.gotoAndPlay("runSwordSwish");
            _root.camera.scene.onEnterFrame = mx.utils.Delegate.create(_root.camera.scene,CheckCharRun);
         }
         else
         {
            _root.camera.scene.swings++;
         }
      }
      else if(game.entities.EntityManager.player.char.charState == "walk" && keyLock == false)
      {
         if(_root.camera.scene.swings <= 0)
         {
            _root.camera.scene.swings++;
            game.entities.EntityManager.player.char.avatar.gotoAndPlay("walkSwordSwish");
            _root.camera.scene.onEnterFrame = mx.utils.Delegate.create(_root.camera.scene,CheckCharWalk);
         }
         else
         {
            _root.camera.scene.swings++;
         }
      }
      else if(game.entities.EntityManager.player.char.charState == "jump" && keyLock == false)
      {
         if(game.entities.EntityManager.player.char.vSpeed > 0 || game.entities.EntityManager.player.char.vSpeed < 0)
         {
            if(_root.camera.scene.swings <= 0)
            {
               _root.camera.scene.swings++;
               game.entities.EntityManager.player.char.spin = 0;
               com.greensock.TweenLite.to(game.entities.EntityManager.player.char.avatar,0.5,{_rotation:0});
               game.entities.EntityManager.player.char.avatar.gotoAndPlay("jumpSwordSwish");
               _root.camera.scene.onEnterFrame = mx.utils.Delegate.create(_root.camera.scene,CheckCharJump);
            }
            else
            {
               _root.camera.scene.swings++;
            }
         }
      }
      else if(game.entities.EntityManager.player.char.charState == "duck" && keyLock == false)
      {
         game.entities.EntityManager.player.char.spin = 0;
         game.entities.EntityManager.player.char.avatar._rotation = 0;
         game.entities.EntityManager.player.char.avatar.gotoAndPlay("upperCutSlash");
         keyLock = true;
         game.entities.EntityManager.player.char.charState = "action";
         _root.camera.scene.onEnterFrame = mx.utils.Delegate.create(_root.camera.scene,CheckCharDuck);
      }
   }
   static function Strike($type)
   {
      _root.trc("SWORD TYPE:" + _root.camera.scene.swordType);
      _root.trc("SWORD RATING:" + _root.camera.scene.swordRating);
      strikeX = game.entities.EntityManager.player.char._x;
      strikeY = game.entities.EntityManager.player.char._y - 50;
      var _loc5_;
      if($type == "normal" || $type == "hard")
      {
         _loc5_ = _root.camera.scene.attachMovie("StrikePoint",String("strike" + s),_root.camera.scene.getNextHighestDepth());
      }
      else if($type == "normalT" || $type == "hardT")
      {
         _loc5_ = _root.camera.scene.attachMovie("StrikePointT",String("strike" + s),_root.camera.scene.getNextHighestDepth());
      }
      else if($type == "normalL")
      {
         _loc5_ = _root.camera.scene.attachMovie("StrikePointL",String("strike" + s),_root.camera.scene.getNextHighestDepth());
      }
      else if($type == "normalB")
      {
         _loc5_ = _root.camera.scene.attachMovie("StrikePointB",String("strike" + s),_root.camera.scene.getNextHighestDepth());
      }
      else if($type == "aerialHard")
      {
         _loc5_ = _root.camera.scene.attachMovie("StrikePointA",String("strike" + s),_root.camera.scene.getNextHighestDepth());
      }
      else if($type == "uppercut")
      {
         _loc5_ = _root.camera.scene.attachMovie("StrikePointUC",String("strike" + s),_root.camera.scene.getNextHighestDepth());
      }
      else if($type == "super")
      {
         if(_root.camera.scene.swordType == "pSwish02")
         {
            _loc5_ = _root.camera.scene.attachMovie("StrikePointLightning",String("strike" + s),_root.camera.scene.getNextHighestDepth());
         }
         else
         {
            _loc5_ = _root.camera.scene.attachMovie("StrikePoint",String("strike" + s),_root.camera.scene.getNextHighestDepth());
         }
      }
      _loc5_._x = strikeX;
      _loc5_._y = strikeY;
      if(game.entities.EntityManager.player.char.dir == 1)
      {
         _loc5_._xscale = -100;
      }
      var _loc2_;
      var _loc4_ = 0;
      while(_loc4_ < game.entities.EntityManager.enemies.length)
      {
         if($type == "normal" || $type == "hard" || $type == "normalT" || $type == "hardT" || $type == "normalL" || $type == "normalB")
         {
            if(_loc5_.hitTest(game.entities.EntityManager.enemies[_loc4_].hit))
            {
               if($type == "normal" || $type == "normalT" || $type == "normalL" || $type == "normalB")
               {
                  if(_root.camera.scene.swordType == "pSwish02")
                  {
                     _loc2_ = _root.camera.scene.attachMovie("HitSpark2",String("spark" + s),_root.camera.scene.getNextHighestDepth());
                  }
                  else
                  {
                     _loc2_ = _root.camera.scene.attachMovie("HitSpark",String("spark" + s),_root.camera.scene.getNextHighestDepth());
                  }
                  _loc2_._x = game.entities.EntityManager.enemies[_loc4_].char._x;
                  _loc2_._y = strikeY;
                  if(game.entities.EntityManager.enemies[_loc4_].smallSpider != true)
                  {
                     Debris(1,_loc2_._x,_loc2_._y);
                  }
                  if(_root.camera.scene.swordType == "pSwish02")
                  {
                     Sparks(2,_loc2_._x,_loc2_._y);
                  }
                  s++;
                  game.entities.EntityManager.enemies[_loc4_].Stun();
                  game.entities.EntityManager.enemies[_loc4_].TakeDamage(10 + (_root.camera.scene.swordRating - 2) * 3);
               }
               else if($type == "hard" || $type == "hardT")
               {
                  if(_root.camera.scene.swordType == "pSwish02")
                  {
                     _loc2_ = _root.camera.scene.attachMovie("HitSpark2",String("spark" + s),_root.camera.scene.getNextHighestDepth());
                  }
                  else
                  {
                     _loc2_ = _root.camera.scene.attachMovie("HitSpark",String("spark" + s),_root.camera.scene.getNextHighestDepth());
                  }
                  _loc2_._x = game.entities.EntityManager.enemies[_loc4_].char._x;
                  _loc2_._y = strikeY;
                  if(game.entities.EntityManager.enemies[_loc4_].smallSpider != true)
                  {
                     Debris(3,_loc2_._x,_loc2_._y);
                  }
                  s++;
                  game.entities.EntityManager.enemies[_loc4_].KnockBack();
                  game.entities.EntityManager.enemies[_loc4_].TakeDamage(20 + (_root.camera.scene.swordRating - 2) * 9);
               }
            }
         }
         else if($type == "aerialHard")
         {
            if(_loc5_.hitTest(game.entities.EntityManager.enemies[_loc4_].hit))
            {
               if(_root.camera.scene.swordType == "pSwish02")
               {
                  _loc2_ = _root.camera.scene.attachMovie("HitSpark2",String("spark" + s),_root.camera.scene.getNextHighestDepth());
               }
               else
               {
                  _loc2_ = _root.camera.scene.attachMovie("HitSpark",String("spark" + s),_root.camera.scene.getNextHighestDepth());
               }
               _loc2_._x = game.entities.EntityManager.enemies[_loc4_].char._x;
               _loc2_._y = strikeY;
               if(game.entities.EntityManager.enemies[_loc4_].smallSpider != true)
               {
                  Debris(1,_loc2_._x,_loc2_._y);
               }
               if(_root.camera.scene.swordType == "pSwish02")
               {
                  Sparks(2,_loc2_._x,_loc2_._y);
               }
               s++;
               if(game.entities.EntityManager.enemies[_loc4_].char.vSpeed == 0)
               {
                  game.entities.EntityManager.enemies[_loc4_].KnockBack();
                  game.entities.EntityManager.enemies[_loc4_].TakeDamage(20 + (_root.camera.scene.swordRating - 2) * 3);
               }
               else
               {
                  game.entities.EntityManager.enemies[_loc4_].SuperKnockBack();
                  game.entities.EntityManager.enemies[_loc4_].TakeDamage(25 + (_root.camera.scene.swordRating - 2) * 10);
               }
            }
         }
         else if($type == "uppercut")
         {
            if(_loc5_.hitTest(game.entities.EntityManager.enemies[_loc4_].hit))
            {
               if(_root.camera.scene.swordType == "pSwish02")
               {
                  _loc2_ = _root.camera.scene.attachMovie("HitSpark2",String("spark" + s),_root.camera.scene.getNextHighestDepth());
               }
               else
               {
                  _loc2_ = _root.camera.scene.attachMovie("HitSpark",String("spark" + s),_root.camera.scene.getNextHighestDepth());
               }
               _loc2_._x = game.entities.EntityManager.enemies[_loc4_].char._x;
               _loc2_._y = strikeY;
               if(game.entities.EntityManager.enemies[_loc4_].smallSpider != true)
               {
                  Debris(1,_loc2_._x,_loc2_._y);
               }
               if(_root.camera.scene.swordType == "pSwish02")
               {
                  Sparks(2,_loc2_._x,_loc2_._y);
               }
               s++;
               game.entities.EntityManager.enemies[_loc4_].KnockUp();
               game.entities.EntityManager.enemies[_loc4_].TakeDamage(10 + (_root.camera.scene.swordRating - 2) * 3);
            }
         }
         else if($type == "super")
         {
            if(_loc5_.hitTest(game.entities.EntityManager.enemies[_loc4_].hit))
            {
               if(_root.camera.scene.swordType == "pSwish02")
               {
                  _loc2_ = _root.camera.scene.attachMovie("HitSpark2",String("spark" + s),_root.camera.scene.getNextHighestDepth());
               }
               else
               {
                  _loc2_ = _root.camera.scene.attachMovie("HitSpark",String("spark" + s),_root.camera.scene.getNextHighestDepth());
               }
               _loc2_._x = game.entities.EntityManager.enemies[_loc4_].char._x;
               _loc2_._y = strikeY;
               if(game.entities.EntityManager.enemies[_loc4_].smallSpider != true)
               {
                  Debris(4,_loc2_._x,_loc2_._y);
               }
               if(_root.camera.scene.swordType == "pSwish02")
               {
                  Sparks(2,_loc2_._x,_loc2_._y);
               }
               s++;
               game.entities.EntityManager.enemies[_loc4_].SuperKnockBack();
               game.entities.EntityManager.enemies[_loc4_].TakeDamage(20 + (_root.camera.scene.swordRating - 2) * 5);
            }
         }
         _loc4_ = _loc4_ + 1;
      }
      var _loc7_;
      if(_root.camera.scene.swordType == "pSwish02" && $type == "hardT")
      {
         _root.trc("-------- SHOW ARC!");
         _loc7_ = _root.camera.scene.attachMovie("SwishArc2",String("sArc" + s),_root.camera.scene.getNextHighestDepth());
         _loc7_._x = game.entities.EntityManager.player.char._x;
         _loc7_._y = strikeY;
         if(game.entities.EntityManager.player.char.dir == -1)
         {
            _loc7_._xscale = -100;
         }
      }
      var _loc6_;
      if(_root.camera.scene.swordType == "pSwish02" && $type == "super")
      {
         _root.trc("-------- SHOW LIGHTNING!");
         _loc6_ = _root.camera.scene.attachMovie("Lightning",String("lightning" + s),_root.camera.scene.getNextHighestDepth());
         _loc6_._x = game.entities.EntityManager.player.char._x;
         _loc6_._y = strikeY;
         if(game.entities.EntityManager.player.char.dir == -1)
         {
            _loc6_._xscale = -100;
         }
      }
      _loc4_ = 0;
      while(_loc4_ < game.entities.EntityManager.destructables.length)
      {
         if(_loc5_.hitTest(game.entities.EntityManager.destructables[_loc4_].mc))
         {
            game.entities.EntityManager.destructables[_loc4_].TakeDamage();
            if(_root.camera.scene.swordType == "pSwish02")
            {
               _loc2_ = _root.camera.scene.attachMovie("HitSpark2",String("spark" + s),_root.camera.scene.getNextHighestDepth());
            }
            else
            {
               _loc2_ = _root.camera.scene.attachMovie("HitSpark",String("spark" + s),_root.camera.scene.getNextHighestDepth());
            }
            _loc2_._x = game.entities.EntityManager.destructables[_loc4_].mc._x;
            _loc2_._y = strikeY;
            Shards(3,_loc2_._x,_loc2_._y);
            if(_root.camera.scene.swordType == "pSwish02")
            {
               Sparks(2,_loc2_._x,_loc2_._y);
            }
            s++;
         }
         _loc4_ = _loc4_ + 1;
      }
      s++;
   }
   static function Debris($amount, $emitX, $emitY)
   {
      var _loc4_ = 0;
      var _loc2_;
      var _loc3_;
      while(_loc4_ < $amount)
      {
         _loc2_ = _root.camera.scene.attachMovie("NutBolt",String("nutBolt" + s + "_" + _loc4_),_root.camera.scene.getNextHighestDepth());
         _loc2_._x = $emitX;
         _loc2_._y = $emitY;
         if(game.entities.EntityManager.player.char._x < _loc2_._x)
         {
            _loc3_ = new flash.geom.Point($emitX + random(100),$emitY - random(50));
            com.greensock.TweenMax.to(_loc2_,0.8,{bezierThrough:[{_x:_loc3_.x,_y:_loc3_.y},{_x:_loc3_.x + 50,_y:_loc3_.y + random(30) + 70}],ease:com.greensock.easing.Linear.easeNone,onComplete:destroy,onCompleteParams:[_loc2_],onUpdate:rotate,onUpdateParams:[_loc2_,random(10) - 5]});
         }
         else
         {
            _loc3_ = new flash.geom.Point($emitX - random(100),$emitY - random(50));
            com.greensock.TweenMax.to(_loc2_,0.8,{bezierThrough:[{_x:_loc3_.x,_y:_loc3_.y},{_x:_loc3_.x - 50,_y:_loc3_.y + random(30) + 70}],ease:com.greensock.easing.Linear.easeNone,onComplete:destroy,onCompleteParams:[_loc2_],onUpdate:rotate,onUpdateParams:[_loc2_,random(10) - 5]});
         }
         _loc4_ = _loc4_ + 1;
      }
   }
   static function Shards($amount, $emitX, $emitY)
   {
      var _loc4_ = 0;
      var _loc3_;
      var _loc2_;
      while(_loc4_ < $amount)
      {
         _loc3_ = _root.camera.scene.attachMovie("CrystalShard",String("shard" + s + "_" + _loc4_),_root.camera.scene.getNextHighestDepth());
         _loc3_._x = $emitX;
         _loc3_._y = $emitY;
         if(game.entities.EntityManager.player.char._x < _loc3_._x)
         {
            _loc2_ = new flash.geom.Point($emitX + random(100),$emitY - random(50));
            com.greensock.TweenMax.to(_loc3_,0.8,{bezierThrough:[{_x:_loc2_.x,_y:_loc2_.y},{_x:_loc2_.x + 50,_y:_loc2_.y + random(30) + 70}],ease:com.greensock.easing.Linear.easeNone,onComplete:destroy,onCompleteParams:[_loc3_],onUpdate:rotate,onUpdateParams:[_loc3_,random(10) - 5]});
         }
         else
         {
            _loc2_ = new flash.geom.Point($emitX - random(100),$emitY - random(50));
            com.greensock.TweenMax.to(_loc3_,0.8,{bezierThrough:[{_x:_loc2_.x,_y:_loc2_.y},{_x:_loc2_.x - 50,_y:_loc2_.y + random(30) + 70}],ease:com.greensock.easing.Linear.easeNone,onComplete:destroy,onCompleteParams:[_loc3_],onUpdate:rotate,onUpdateParams:[_loc3_,random(10) - 5]});
         }
         _loc4_ = _loc4_ + 1;
      }
   }
   static function Sparks($amount, $emitX, $emitY)
   {
      var _loc4_ = 0;
      var _loc3_;
      var _loc2_;
      while(_loc4_ < $amount)
      {
         _loc3_ = _root.camera.scene.attachMovie("ChargeParticle",String("staticSpark" + s + "_" + _loc4_),_root.camera.scene.getNextHighestDepth());
         _loc3_._x = $emitX;
         _loc3_._y = $emitY;
         if(game.entities.EntityManager.player.char._x < _loc3_._x)
         {
            _loc2_ = new flash.geom.Point($emitX + random(100),$emitY - random(50));
            com.greensock.TweenMax.to(_loc3_,0.8,{bezierThrough:[{_x:_loc2_.x,_y:_loc2_.y},{_x:_loc2_.x + 50,_y:_loc2_.y + random(30) + 70}],ease:com.greensock.easing.Linear.easeNone,onComplete:destroy,onCompleteParams:[_loc3_],onUpdate:rotate,onUpdateParams:[_loc3_,random(10) - 5]});
         }
         else
         {
            _loc2_ = new flash.geom.Point($emitX - random(100),$emitY - random(50));
            com.greensock.TweenMax.to(_loc3_,0.8,{bezierThrough:[{_x:_loc2_.x,_y:_loc2_.y},{_x:_loc2_.x - 50,_y:_loc2_.y + random(30) + 70}],ease:com.greensock.easing.Linear.easeNone,onComplete:destroy,onCompleteParams:[_loc3_],onUpdate:rotate,onUpdateParams:[_loc3_,random(10) - 5]});
         }
         _loc4_ = _loc4_ + 1;
      }
   }
   static function rotate($nutBolt, $amount)
   {
      $nutBolt._rotation += $amount;
   }
   static function destroy($nutBolt)
   {
      removeMovieClip($nutBolt);
   }
   static function CheckCharAction()
   {
      if(game.entities.EntityManager.player.char.charState != "action")
      {
         _root.camera.scene.ResetSword();
         delete _root.camera.scene.onEnterFrame;
      }
   }
   static function CheckCharRun()
   {
      if(game.entities.EntityManager.player.char.charState != "run")
      {
         _root.camera.scene.ResetSword();
         delete _root.camera.scene.onEnterFrame;
      }
   }
   static function CheckCharWalk()
   {
      if(game.entities.EntityManager.player.char.charState != "walk")
      {
         _root.camera.scene.ResetSword();
         delete _root.camera.scene.onEnterFrame;
      }
   }
   static function CheckCharJump()
   {
      if(game.entities.EntityManager.player.char.charState != "jump" || game.entities.EntityManager.player.char.vSpeed == 0 || game.entities.EntityManager.player.char.avatar.airSword == null)
      {
         _root.trc("end Jump");
         _root.camera.scene.ResetSword();
         delete _root.camera.scene.onEnterFrame;
      }
   }
   static function CheckCharDuck()
   {
      if(game.entities.EntityManager.player.char.charState != "action")
      {
         _root.camera.scene.ResetSword();
         delete _root.camera.scene.onEnterFrame;
      }
   }
}
