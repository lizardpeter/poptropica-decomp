class game.Controls
{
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
      game.Controls.keyListener.onKeyDown = function()
      {
         if(Key.isDown(32) && game.Controls.keyLock == false)
         {
            game.Controls.Swing();
         }
         _root.camera.scene.keyDown = true;
      };
      game.Controls.keyListener.onKeyUp = function()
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
      Key.addListener(game.Controls.keyListener);
   }
   static function KillKeys()
   {
      Key.removeListener(game.Controls.keyListener);
      delete game.Controls.keyListener;
   }
   static function Swing() /*: 3 */
   {
      if(game.entities.EntityManager.player.char.charState != game.Controls.lastState && game.entities.EntityManager.player.char.charState != "action" && game.Controls.keyLock == false && _root.camera.scene.keyDown == false)
      {
         _root.camera.scene.swings = 0;
         game.Controls.lastState = game.entities.EntityManager.player.char.charState;
      }
      if(game.entities.EntityManager.player.char.charState == "stand" || game.entities.EntityManager.player.char.charState == "action" || game.entities.EntityManager.player.char.charState == "skid" && game.Controls.keyLock == false)
      {
         if(_root.camera.scene.swings <= 0)
         {
            _root.camera.scene.swings++;
            game.entities.EntityManager.player.char.action("swordSwish05");
            game.entities.EntityManager.player.char.charState = "action";
            _root.camera.scene.onEnterFrame = mx.utils.Delegate.create(_root.camera.scene, game.Controls.CheckCharAction);
         }
         else
         {
            _root.camera.scene.swings++;
         }
      }
      else if(game.entities.EntityManager.player.char.charState == "run" && game.Controls.keyLock == false)
      {
         if(_root.camera.scene.swings <= 0)
         {
            _root.camera.scene.swings++;
            game.entities.EntityManager.player.char.avatar.gotoAndPlay("runSwordSwish");
            _root.camera.scene.onEnterFrame = mx.utils.Delegate.create(_root.camera.scene, game.Controls.CheckCharRun);
         }
         else
         {
            _root.camera.scene.swings++;
         }
      }
      else if(game.entities.EntityManager.player.char.charState == "walk" && game.Controls.keyLock == false)
      {
         if(_root.camera.scene.swings <= 0)
         {
            _root.camera.scene.swings++;
            game.entities.EntityManager.player.char.avatar.gotoAndPlay("walkSwordSwish");
            _root.camera.scene.onEnterFrame = mx.utils.Delegate.create(_root.camera.scene, game.Controls.CheckCharWalk);
         }
         else
         {
            _root.camera.scene.swings++;
         }
      }
      else if(game.entities.EntityManager.player.char.charState == "jump" && game.Controls.keyLock == false)
      {
         if(game.entities.EntityManager.player.char.vSpeed > 0 || game.entities.EntityManager.player.char.vSpeed < 0)
         {
            if(_root.camera.scene.swings <= 0)
            {
               _root.camera.scene.swings++;
               game.entities.EntityManager.player.char.spin = 0;
               com.greensock.TweenLite.to(game.entities.EntityManager.player.char.avatar, 0.5, {_rotation: 0});
               game.entities.EntityManager.player.char.avatar.gotoAndPlay("jumpSwordSwish");
               _root.camera.scene.onEnterFrame = mx.utils.Delegate.create(_root.camera.scene, game.Controls.CheckCharJump);
            }
            else
            {
               _root.camera.scene.swings++;
            }
         }
      }
      else if(game.entities.EntityManager.player.char.charState == "duck" && game.Controls.keyLock == false)
      {
         game.entities.EntityManager.player.char.spin = 0;
         game.entities.EntityManager.player.char.avatar._rotation = 0;
         game.entities.EntityManager.player.char.avatar.gotoAndPlay("upperCutSlash");
         game.Controls.keyLock = true;
         game.entities.EntityManager.player.char.charState = "action";
         _root.camera.scene.onEnterFrame = mx.utils.Delegate.create(_root.camera.scene, game.Controls.CheckCharDuck);
      }
   }
   static function Strike($type)
   {
      _root.trc("SWORD TYPE:" + _root.camera.scene.swordType);
      _root.trc("SWORD RATING:" + _root.camera.scene.swordRating);
      game.Controls.strikeX = game.entities.EntityManager.player.char._x;
      game.Controls.strikeY = game.entities.EntityManager.player.char._y - 50;
      var _loc5_ = undefined;
      if($type == "normal" || $type == "hard")
      {
         _loc5_ = _root.camera.scene.attachMovie("StrikePoint", String("strike" + game.Controls.s), _root.camera.scene.getNextHighestDepth());
      }
      else if($type == "normalT" || $type == "hardT")
      {
         _loc5_ = _root.camera.scene.attachMovie("StrikePointT", String("strike" + game.Controls.s), _root.camera.scene.getNextHighestDepth());
      }
      else if($type == "normalL")
      {
         _loc5_ = _root.camera.scene.attachMovie("StrikePointL", String("strike" + game.Controls.s), _root.camera.scene.getNextHighestDepth());
      }
      else if($type == "normalB")
      {
         _loc5_ = _root.camera.scene.attachMovie("StrikePointB", String("strike" + game.Controls.s), _root.camera.scene.getNextHighestDepth());
      }
      else if($type == "aerialHard")
      {
         _loc5_ = _root.camera.scene.attachMovie("StrikePointA", String("strike" + game.Controls.s), _root.camera.scene.getNextHighestDepth());
      }
      else if($type == "uppercut")
      {
         _loc5_ = _root.camera.scene.attachMovie("StrikePointUC", String("strike" + game.Controls.s), _root.camera.scene.getNextHighestDepth());
      }
      else if($type == "super")
      {
         if(_root.camera.scene.swordType == "pSwish02")
         {
            _loc5_ = _root.camera.scene.attachMovie("StrikePointLightning", String("strike" + game.Controls.s), _root.camera.scene.getNextHighestDepth());
         }
         else
         {
            _loc5_ = _root.camera.scene.attachMovie("StrikePoint", String("strike" + game.Controls.s), _root.camera.scene.getNextHighestDepth());
         }
      }
      _loc5_._x = game.Controls.strikeX;
      _loc5_._y = game.Controls.strikeY;
      if(game.entities.EntityManager.player.char.dir == 1)
      {
         _loc5_._xscale = -100;
      }
      var _loc2_ = undefined;
      for(var _loc4_ = 0; _loc4_ < game.entities.EntityManager.enemies.length; _loc4_++)
      {
         if($type == "normal" || $type == "hard" || $type == "normalT" || $type == "hardT" || $type == "normalL" || $type == "normalB")
         {
            if(_loc5_.hitTest(game.entities.EntityManager.enemies[_loc4_].hit))
            {
               if($type == "normal" || $type == "normalT" || $type == "normalL" || $type == "normalB")
               {
                  if(_root.camera.scene.swordType == "pSwish02")
                  {
                     _loc2_ = _root.camera.scene.attachMovie("HitSpark2", String("spark" + game.Controls.s), _root.camera.scene.getNextHighestDepth());
                  }
                  else
                  {
                     _loc2_ = _root.camera.scene.attachMovie("HitSpark", String("spark" + game.Controls.s), _root.camera.scene.getNextHighestDepth());
                  }
                  _loc2_._x = game.entities.EntityManager.enemies[_loc4_].char._x;
                  _loc2_._y = game.Controls.strikeY;
                  if(game.entities.EntityManager.enemies[_loc4_].smallSpider != true)
                  {
                     game.Controls.Debris(1, _loc2_._x, _loc2_._y);
                  }
                  if(_root.camera.scene.swordType == "pSwish02")
                  {
                     game.Controls.Sparks(2, _loc2_._x, _loc2_._y);
                  }
                  game.Controls.s++;
                  game.entities.EntityManager.enemies[_loc4_].Stun();
                  game.entities.EntityManager.enemies[_loc4_].TakeDamage(10 + (_root.camera.scene.swordRating - 2) * 3);
               }
               else if($type == "hard" || $type == "hardT")
               {
                  if(_root.camera.scene.swordType == "pSwish02")
                  {
                     _loc2_ = _root.camera.scene.attachMovie("HitSpark2", String("spark" + game.Controls.s), _root.camera.scene.getNextHighestDepth());
                  }
                  else
                  {
                     _loc2_ = _root.camera.scene.attachMovie("HitSpark", String("spark" + game.Controls.s), _root.camera.scene.getNextHighestDepth());
                  }
                  _loc2_._x = game.entities.EntityManager.enemies[_loc4_].char._x;
                  _loc2_._y = game.Controls.strikeY;
                  if(game.entities.EntityManager.enemies[_loc4_].smallSpider != true)
                  {
                     game.Controls.Debris(3, _loc2_._x, _loc2_._y);
                  }
                  game.Controls.s++;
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
                  _loc2_ = _root.camera.scene.attachMovie("HitSpark2", String("spark" + game.Controls.s), _root.camera.scene.getNextHighestDepth());
               }
               else
               {
                  _loc2_ = _root.camera.scene.attachMovie("HitSpark", String("spark" + game.Controls.s), _root.camera.scene.getNextHighestDepth());
               }
               _loc2_._x = game.entities.EntityManager.enemies[_loc4_].char._x;
               _loc2_._y = game.Controls.strikeY;
               if(game.entities.EntityManager.enemies[_loc4_].smallSpider != true)
               {
                  game.Controls.Debris(1, _loc2_._x, _loc2_._y);
               }
               if(_root.camera.scene.swordType == "pSwish02")
               {
                  game.Controls.Sparks(2, _loc2_._x, _loc2_._y);
               }
               game.Controls.s++;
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
                  _loc2_ = _root.camera.scene.attachMovie("HitSpark2", String("spark" + game.Controls.s), _root.camera.scene.getNextHighestDepth());
               }
               else
               {
                  _loc2_ = _root.camera.scene.attachMovie("HitSpark", String("spark" + game.Controls.s), _root.camera.scene.getNextHighestDepth());
               }
               _loc2_._x = game.entities.EntityManager.enemies[_loc4_].char._x;
               _loc2_._y = game.Controls.strikeY;
               if(game.entities.EntityManager.enemies[_loc4_].smallSpider != true)
               {
                  game.Controls.Debris(1, _loc2_._x, _loc2_._y);
               }
               if(_root.camera.scene.swordType == "pSwish02")
               {
                  game.Controls.Sparks(2, _loc2_._x, _loc2_._y);
               }
               game.Controls.s++;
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
                  _loc2_ = _root.camera.scene.attachMovie("HitSpark2", String("spark" + game.Controls.s), _root.camera.scene.getNextHighestDepth());
               }
               else
               {
                  _loc2_ = _root.camera.scene.attachMovie("HitSpark", String("spark" + game.Controls.s), _root.camera.scene.getNextHighestDepth());
               }
               _loc2_._x = game.entities.EntityManager.enemies[_loc4_].char._x;
               _loc2_._y = game.Controls.strikeY;
               if(game.entities.EntityManager.enemies[_loc4_].smallSpider != true)
               {
                  game.Controls.Debris(4, _loc2_._x, _loc2_._y);
               }
               if(_root.camera.scene.swordType == "pSwish02")
               {
                  game.Controls.Sparks(2, _loc2_._x, _loc2_._y);
               }
               game.Controls.s++;
               game.entities.EntityManager.enemies[_loc4_].SuperKnockBack();
               game.entities.EntityManager.enemies[_loc4_].TakeDamage(20 + (_root.camera.scene.swordRating - 2) * 5);
            }
         }
      }
      if(_root.camera.scene.swordType == "pSwish02" && $type == "hardT")
      {
         _root.trc("-------- SHOW ARC!");
         _loc7_ = _root.camera.scene.attachMovie("SwishArc2", String("sArc" + game.Controls.s), _root.camera.scene.getNextHighestDepth());
         _loc7_._x = game.entities.EntityManager.player.char._x;
         _loc7_._y = game.Controls.strikeY;
         if(game.entities.EntityManager.player.char.dir == -1)
         {
            _loc7_._xscale = -100;
         }
      }
      if(_root.camera.scene.swordType == "pSwish02" && $type == "super")
      {
         _root.trc("-------- SHOW LIGHTNING!");
         _loc6_ = _root.camera.scene.attachMovie("Lightning", String("lightning" + game.Controls.s), _root.camera.scene.getNextHighestDepth());
         _loc6_._x = game.entities.EntityManager.player.char._x;
         _loc6_._y = game.Controls.strikeY;
         if(game.entities.EntityManager.player.char.dir == -1)
         {
            _loc6_._xscale = -100;
         }
      }
      for(_loc4_ = 0; _loc4_ < game.entities.EntityManager.destructables.length; _loc4_++)
      {
         if(_loc5_.hitTest(game.entities.EntityManager.destructables[_loc4_].mc))
         {
            game.entities.EntityManager.destructables[_loc4_].TakeDamage();
            if(_root.camera.scene.swordType == "pSwish02")
            {
               _loc2_ = _root.camera.scene.attachMovie("HitSpark2", String("spark" + game.Controls.s), _root.camera.scene.getNextHighestDepth());
            }
            else
            {
               _loc2_ = _root.camera.scene.attachMovie("HitSpark", String("spark" + game.Controls.s), _root.camera.scene.getNextHighestDepth());
            }
            _loc2_._x = game.entities.EntityManager.destructables[_loc4_].mc._x;
            _loc2_._y = game.Controls.strikeY;
            game.Controls.Shards(3, _loc2_._x, _loc2_._y);
            if(_root.camera.scene.swordType == "pSwish02")
            {
               game.Controls.Sparks(2, _loc2_._x, _loc2_._y);
            }
            game.Controls.s++;
         }
      }
      game.Controls.s++;
   }
   static function Debris($amount, $emitX, $emitY) /*: 16 15 6 5 */
   {
      for(var _loc4_ = 0; _loc4_ < $amount; _loc4_++)
      {
         _loc2_ = _root.camera.scene.attachMovie("NutBolt", String("nutBolt" + game.Controls.s + "_" + _loc4_), _root.camera.scene.getNextHighestDepth());
         _loc2_._x = $emitX;
         _loc2_._y = $emitY;
         _loc3_ = undefined;
         if(game.entities.EntityManager.player.char._x < _loc2_._x)
         {
            _loc3_ = new flash.geom.Point($emitX + random(100), $emitY - random(50));
            com.greensock.TweenMax.to(_loc2_, 0.8, {bezierThrough: [{_x: _loc3_.x, _y: _loc3_.y}, {_x: _loc3_.x + 50, _y: _loc3_.y + random(30) + 70}], ease: com.greensock.easing.Linear.easeNone, onComplete: game.Controls.destroy, onCompleteParams: [_loc2_], onUpdate: game.Controls.rotate, onUpdateParams: [_loc2_, random(10) - 5]});
         }
         else
         {
            _loc3_ = new flash.geom.Point($emitX - random(100), $emitY - random(50));
            com.greensock.TweenMax.to(_loc2_, 0.8, {bezierThrough: [{_x: _loc3_.x, _y: _loc3_.y}, {_x: _loc3_.x - 50, _y: _loc3_.y + random(30) + 70}], ease: com.greensock.easing.Linear.easeNone, onComplete: game.Controls.destroy, onCompleteParams: [_loc2_], onUpdate: game.Controls.rotate, onUpdateParams: [_loc2_, random(10) - 5]});
         }
      }
   }
   static function Shards($amount, $emitX, $emitY) /*: 16 15 6 5 */
   {
      for(var _loc4_ = 0; _loc4_ < $amount; _loc4_++)
      {
         _loc3_ = _root.camera.scene.attachMovie("CrystalShard", String("shard" + game.Controls.s + "_" + _loc4_), _root.camera.scene.getNextHighestDepth());
         _loc3_._x = $emitX;
         _loc3_._y = $emitY;
         _loc2_ = undefined;
         if(game.entities.EntityManager.player.char._x < _loc3_._x)
         {
            _loc2_ = new flash.geom.Point($emitX + random(100), $emitY - random(50));
            com.greensock.TweenMax.to(_loc3_, 0.8, {bezierThrough: [{_x: _loc2_.x, _y: _loc2_.y}, {_x: _loc2_.x + 50, _y: _loc2_.y + random(30) + 70}], ease: com.greensock.easing.Linear.easeNone, onComplete: game.Controls.destroy, onCompleteParams: [_loc3_], onUpdate: game.Controls.rotate, onUpdateParams: [_loc3_, random(10) - 5]});
         }
         else
         {
            _loc2_ = new flash.geom.Point($emitX - random(100), $emitY - random(50));
            com.greensock.TweenMax.to(_loc3_, 0.8, {bezierThrough: [{_x: _loc2_.x, _y: _loc2_.y}, {_x: _loc2_.x - 50, _y: _loc2_.y + random(30) + 70}], ease: com.greensock.easing.Linear.easeNone, onComplete: game.Controls.destroy, onCompleteParams: [_loc3_], onUpdate: game.Controls.rotate, onUpdateParams: [_loc3_, random(10) - 5]});
         }
      }
   }
   static function Sparks($amount, $emitX, $emitY) /*: 16 15 6 5 */
   {
      for(var _loc4_ = 0; _loc4_ < $amount; _loc4_++)
      {
         _loc3_ = _root.camera.scene.attachMovie("ChargeParticle", String("staticSpark" + game.Controls.s + "_" + _loc4_), _root.camera.scene.getNextHighestDepth());
         _loc3_._x = $emitX;
         _loc3_._y = $emitY;
         _loc2_ = undefined;
         if(game.entities.EntityManager.player.char._x < _loc3_._x)
         {
            _loc2_ = new flash.geom.Point($emitX + random(100), $emitY - random(50));
            com.greensock.TweenMax.to(_loc3_, 0.8, {bezierThrough: [{_x: _loc2_.x, _y: _loc2_.y}, {_x: _loc2_.x + 50, _y: _loc2_.y + random(30) + 70}], ease: com.greensock.easing.Linear.easeNone, onComplete: game.Controls.destroy, onCompleteParams: [_loc3_], onUpdate: game.Controls.rotate, onUpdateParams: [_loc3_, random(10) - 5]});
         }
         else
         {
            _loc2_ = new flash.geom.Point($emitX - random(100), $emitY - random(50));
            com.greensock.TweenMax.to(_loc3_, 0.8, {bezierThrough: [{_x: _loc2_.x, _y: _loc2_.y}, {_x: _loc2_.x - 50, _y: _loc2_.y + random(30) + 70}], ease: com.greensock.easing.Linear.easeNone, onComplete: game.Controls.destroy, onCompleteParams: [_loc3_], onUpdate: game.Controls.rotate, onUpdateParams: [_loc3_, random(10) - 5]});
         }
      }
   }
   static function rotate($nutBolt, $amount) /*: 3 2 1 */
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
