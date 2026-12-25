class game.entities.FinalBoss extends game.entities.Entity implements game.entities.IEntity
{
   var frameCount = 0;
   var actionFrame = 0;
   var actionNext = null;
   var state = "nuetral";
   var stopChasing = false;
   var MAX_DAMAGE = 750;
   var BIG_HIT_DAMAGE = 100;
   var hitPoints = 0;
   var malfunctioning = false;
   var _readyToDie = false;
   static var dying = false;
   static var attacking = false;
   static var haveRock = false;
   static var angry = false;
   static var rageNum = 0;
   static var buildRage = true;
   static var superThrow = false;
   static var moving = false;
   static var startMove = false;
   static var hurting = false;
   static var dieFCount = 0;
   function FinalBoss($char)
   {
      super($char);
      game.entities.FinalBoss.__instance = this;
      game.entities.FinalBoss.origX = this.char._x;
      this.Init();
      this._scene = this.char._parent;
      this._base = this._scene._parent._parent;
      this.hitPoints = this.MAX_DAMAGE;
      this._dialogs = new Object();
      this._charManager = new entity.character.CharacterManager(this._scene, this._base);
      this._charManager.addEventListener("DialogComplete", Delegate.create(this, this.dialogCompleted));
      this._pyro = new fx.Pyro(this._scene);
   }
   function Init()
   {
      this.SetState("init");
      this.InitAction();
   }
   function Activate()
   {
   }
   static function ActivateStatic()
   {
      game.entities.FinalBoss.__instance.SetState("intro");
   }
   function InitAggro()
   {
   }
   function InitAction()
   {
      this.char.avatar.onEnterFrame = Delegate.create(this, this.Action);
   }
   function get hit()
   {
      return this.char.avatar.hit;
   }
   function SetState($state)
   {
      if(this.state == "die" && $state != "finale")
      {
         return;
      }
      this.state = $state;
      this.actionNext = null;
      switch($state)
      {
         case "init":
            this.char.avatar.gotoAndStop("collapsedMode");
            this.char.avatar.eyeLid.gotoAndStop(1);
            break;
         case "intro":
            _root.takeClick._visible = true;
            _global.setTimeout(Delegate.create(this, this.openEye), 2800);
            _global.setTimeout(Delegate.create(this, this.hideBat), 4000);
            _global.setTimeout(Delegate.create(this, this.restoreControl), 7500);
            this.showBat();
            game.gui.BossHealth.SetHealth(this.hitPoints);
            game.gui.BossHealth.ShowMC();
            break;
         case "ready":
            if(this.hitPoints / this.MAX_DAMAGE > 0.4)
            {
               this.char.avatar.gotoAndStop("stance");
            }
            else
            {
               this.char.avatar.gotoAndStop("stanceTired");
            }
            this.showVulnerableAreas();
            this.char.avatar.play();
            this.startAttackCycle();
            break;
         case "follow":
            this.showVulnerableAreas(true);
            this.char.avatar.gotoAndPlay("RollSideways");
            break;
         case "taunt":
            this.char.avatar.gotoAndPlay("angryTaunt");
            this.NextAction("attack", 32);
            break;
         case "attack":
            this.char.avatar.gotoAndPlay("smash");
            break;
         case "hitReact":
            this.showVulnerableAreas(true);
            this.char.avatar.gotoAndPlay("bellyHitReaction");
            break;
         case "malfunction":
            this.char.avatar.gotoAndPlay("bodyShock");
            break;
         case "die":
            this.char.avatar.gotoAndPlay("explode");
            break;
         case "hitAboveReact":
            this.showVulnerableAreas(true);
            this.char.avatar.gotoAndPlay("headTopHitReact");
            this.TakeDamage(this.BIG_HIT_DAMAGE);
            break;
         case "hitBelowReact":
            this.showVulnerableAreas(true);
            this.char.avatar.gotoAndPlay("headBottomHitReact");
            this.TakeDamage(this.BIG_HIT_DAMAGE);
            break;
         case "dazed":
            this.char.avatar.gotoAndStop("dazed");
            this.showVulnerableAreas();
            this.char.avatar.play();
            this.startAttackCycle();
            break;
      }
      this.eObject.state = $state;
   }
   function showVulnerableAreas(hide)
   {
      this.showVulnerableArea(this.char.avatar.top.color, hide);
      this.showVulnerableArea(this.char.avatar.gauge.color, hide);
   }
   function showVulnerableArea(clip, hide) /*: 5 2 4 */
   {
      com.greensock.TweenLite.killTweensOf(clip);
      if(hide)
      {
         com.greensock.TweenLite.to(clip, 0, {tint: null});
      }
      else
      {
         this.pulse(clip, true);
      }
   }
   function pulse(clip, turnOn) /*: 6 2 5 */
   {
      if(turnOn)
      {
         com.greensock.TweenLite.to(clip, 0.25, {tint: 16711680, onComplete: Delegate.create(this, this.pulse, clip, false)});
      }
      else
      {
         com.greensock.TweenLite.to(clip, 0.25, {tint: null, onComplete: Delegate.create(this, this.pulse, clip, true)});
      }
   }
   function startAttackCycle()
   {
      this.NextAction("follow", 80);
   }
   function setCameraTarget(target)
   {
      this._scene.panChar = target;
   }
   function Strike()
   {
      if(this.hitPoint.hitTest(game.entities.EntityManager.player.char))
      {
         this.hitPoint.hitType = "bossStrike";
         this.hitPoint.dir = 1;
         if(this.FaceChar() == "right")
         {
            this.hitPoint.dir = -1;
         }
         game.entities.EntityManager.player.Stun(this.hitPoint);
      }
      else if(game.entities.EntityManager.player.char.currentHit != null && Math.abs(game.entities.EntityManager.player.char._y - this.char._y) < 25)
      {
         this.hitPoint.hitType = "bossStun";
         this.hitPoint.dir = 1;
         if(this.FaceChar() == "right")
         {
            this.hitPoint.dir = -1;
         }
         game.entities.EntityManager.player.Stun(this.hitPoint);
      }
   }
   function Hit() /*: 3 */
   {
      com.greensock.TweenLite.to(this.char, 0, {tint: 16777215});
      com.greensock.TweenLite.to(this.char, 0.2, {tint: null});
      if(this.state == "init")
      {
      }
      else if(this.state == "ready")
      {
         this.SetState("hitReact");
      }
   }
   function openEye()
   {
      this.char.avatar.eyeLid.play();
      this.char.avatar.gotoAndPlay("collapsedMode");
   }
   function showEvile() /*: 5 */
   {
      this._evileClip = this._scene.evile;
      this._evileChar = new entity.character.Character(this._evileClip.art.char);
      this._charManager.add(this._evileChar);
      this._evileChar.__set__look(new entity.character.NpcLook(1, 16441545, 6710886, "squint", "fisherman", 1, "EVile", "mtEdison", "mtEdison", "mtEdison"));
      this._evileChar.addEventListener("Loaded", Delegate.create(this, this.setupEvileCharacter));
      this._evileChar.load();
      this._evileClip.period = 0;
      this.setCameraTarget(this._evileClip);
      com.greensock.TweenLite.to(this._evileClip, 5, {_x: game.entities.EntityManager.player.char._x - 160, _y: game.entities.EntityManager.player.char._y - 75, onComplete: Delegate.create(this, this.evileInPlace)});
   }
   function exitEvile() /*: 5 */
   {
      com.greensock.TweenLite.to(this._evileClip, 5, {_x: 0, _y: -1000, onComplete: Delegate.create(this, this.evileGone)});
   }
   function hideEvile() /*: 4 */
   {
      com.greensock.TweenLite.to(this._evileChar.__get__clip(), 0.5, {_alpha: 0, onComplete: Delegate.create(this, this.evileHidden)});
   }
   function evileHidden()
   {
      this._evileClip.art.gotoAndPlay("close");
   }
   function evileGone()
   {
      this.state = "ending";
      this.setCameraTarget(game.entities.EntityManager.player.GetChar());
      _root.camera.scene.LandShip();
   }
   function setupEvileCharacter()
   {
      this._evileChar.__get__clip()._alpha = 0;
      for(var _loc2_ in this._evileChar.__get__clip().avatar)
      {
         this._evileChar.__get__clip().avatar[_loc2_]._visible = false;
      }
      this._evileChar.__get__clip().avatar.head._visible = true;
      this._evileChar.__get__clip().avatar.head._xscale = this._evileChar.__get__clip().avatar.head._yscale = 190;
      var _loc4_ = new flash.filters.GlowFilter(10014956, 1, 100, 100, 1.2, 1, true);
      var _loc3_ = new flash.filters.GlowFilter(6930174, 1, 20, 20, 1);
      var _loc5_ = new flash.filters.GlowFilter(14610686, 1, 6, 6, 4, 1, true);
      this._evileChar.__get__clip().filters = [_loc4_, _loc3_, _loc5_];
   }
   function evileInPlace()
   {
      this._evileClip.art.gotoAndPlay("open");
   }
   function startEvileSpeech()
   {
      this._dialogs.evilIntro1 = this._charManager.say(this._evileChar, "Well, well! Looks like Poptropica has a new protector.", this._evileClip._x, this._evileClip._y - 150);
   }
   function dialogCompleted(event)
   {
      trace("dialog complete : " + event.id);
      switch(event.id)
      {
         case this._dialogs.evilIntro1:
            this._base.manualSay(game.entities.EntityManager.player.char, "E.Vile!");
            _loc6_ = function()
            {
               this._dialogs.evilIntro2 = this._charManager.say(this._evileChar, "You're starting to become a real thorn in my side. Give up while you still can!", this._evileClip._x, this._evileClip._y - 150);
            };
            _global.setTimeout(Delegate.create(this, _loc6_), 1600);
            break;
         case this._dialogs.evilIntro2:
            this._base.manualSay(game.entities.EntityManager.player.char, "Never! Now come and\nface me yourself!");
            _loc4_ = function()
            {
               this._dialogs.evilIntro3 = this._charManager.say(this._evileChar, "You may have delayed my plans, but the invasion of Poptropica will still come to pass!", this._evileClip._x, this._evileClip._y - 150);
            };
            _global.setTimeout(Delegate.create(this, _loc4_), 4000);
            break;
         case this._dialogs.evilIntro3:
            this._base.manualSay(game.entities.EntityManager.player.char, "When I find you\nI'll stop you and\nyour entire robot army!");
            _loc7_ = function()
            {
               this._dialogs.evilIntro4 = this._charManager.say(this._evileChar, "Brave words, hero, but you'll live to regret them!", this._evileClip._x, this._evileClip._y - 150);
            };
            _global.setTimeout(Delegate.create(this, _loc7_), 4500);
            break;
         case this._dialogs.evilIntro4:
            this._base.manualSay(game.entities.EntityManager.player.char, "You're going down!");
            _loc5_ = function()
            {
               _root.trc("HIDE EVILE!");
               this.hideEvile();
            };
            _global.setTimeout(Delegate.create(this, _loc5_), 3000);
            break;
      }
   }
   function showBat() /*: 4 */
   {
      this._batClip = this._scene.bat;
      this._batClip._x = this.char._x - 500;
      this._batClip._y = this.char._y - 500;
      this._batClip.period = 0;
      this.setCameraTarget(this._batClip);
      com.greensock.TweenLite.to(this._batClip, 5, {_x: this.char._x, _y: this.char._y - 250});
   }
   function hideBat()
   {
      this._batClip.removeMovieClip();
      this._batClip._visible = false;
   }
   function restoreControl()
   {
      _root.takeClick._visible = false;
      this.setCameraTarget(game.entities.EntityManager.player.GetChar());
      _root.camera.scene.Comment3();
   }
   function FaceChar()
   {
      var _loc2_ = this.char._x - game.entities.EntityManager.player.char._x;
      if(_loc2_ > 0)
      {
         this.char._xscale = 100;
         return "right";
      }
      else
      {
         this.char._xscale = -100;
         return "left";
      }
   }
   function DirFromChar()
   {
      var _loc2_ = this.char._x - game.entities.EntityManager.player.char._x;
      if(_loc2_ > 0)
      {
         return "right";
      }
      else
      {
         return "left";
      }
   }
   function NextAction($actionNext, $framesTillAction)
   {
      _root.trc("NextAction:" + $actionNext);
      this.frameCount = 0;
      this.actionFrame = $framesTillAction;
      this.actionNext = $actionNext;
   }
   function ScanForPlayer()
   {
      if(game.util.FromPlayer.Distance(this.char) <= 200)
      {
      }
   }
   function Action()
   {
      if(this.actionNext != null)
      {
         this.frameCount++;
         if(this.frameCount >= this.actionFrame)
         {
            this.SetState(this.actionNext);
         }
      }
      switch(this.state)
      {
         case "intro":
            if(this._batClip._visible && this._batClip)
            {
               this._batClip.art._y += Math.sin(this._batClip.period) * 1.5;
               this._batClip.period += 0.2;
            }
            break;
         case "finale":
            if(this._evileClip._visible && this._evileClip)
            {
               this._evileClip.art._y += Math.sin(this._evileClip.period) * 1.5;
               this._evileClip.period += 0.2;
               if(this._evileClip._x > game.entities.EntityManager.player.char._x)
               {
                  this._evileClip._xscale = 100;
                  game.entities.EntityManager.player.char._xscale = -game.entities.EntityManager.player.char.charScale;
               }
               else
               {
                  this._evileClip._xscale = -100;
                  game.entities.EntityManager.player.char._xscale = game.entities.EntityManager.player.char.charScale;
               }
            }
            break;
         case "follow":
            this.follow();
            break;
      }
      this._pyro.updateParticleBurst();
   }
   function follow()
   {
      if(game.util.FromPlayer.XDistance(this.char) > 150)
      {
         if(this.FaceChar() == "left")
         {
            this.char._x += 5;
         }
         else
         {
            this.char._x -= 5;
         }
      }
      else
      {
         this.SetState("taunt");
      }
   }
   function WhoAmI()
   {
      _root.trc("Who are you?");
   }
   function Stun()
   {
   }
   function KnockBack()
   {
   }
   function TakeDamage($amount)
   {
      if(this.hitPoints >= 0)
      {
         if(this.hitPoints - $amount < 0)
         {
            this.hitPoints = 0;
         }
         else
         {
            this.hitPoints -= $amount;
         }
         this.Hit();
      }
      game.gui.BossHealth.UpdateHealth(this.hitPoints);
      _root.trc("BOSS HEALTH: " + this.hitPoints);
      if(this.hitPoints <= 0 && this.state != "die")
      {
         if(this.malfunctioning)
         {
            if(this._readyToDie)
            {
               this._readyToDie = false;
               this.Die();
            }
         }
         else
         {
            this.Malfunction();
         }
      }
   }
   function makeDizzy()
   {
      game.entities.EntityManager.player.char.action("dizzy");
   }
   function animationComplete(animation) /*: 4 2 */
   {
      if(animation == "pound")
      {
         fx.FullScreen.shake(true, this._scene, [-10, 10], 0.05, true);
         return;
      }
      switch(this.state)
      {
         case "intro":
            this.SetState("ready");
            break;
         case "attack":
            if(animation == "smashHit")
            {
               this.hitPoint = this.char.avatar.strike;
               this.removePlayerPlatform();
               this.Strike();
               fx.FullScreen.shake(true, this._scene, [-30, 30], 0.1, true);
            }
            else if(Math.random() > 0.5)
            {
               this.SetState("ready");
            }
            else
            {
               this.SetState("follow");
            }
            break;
         case "hitReact":
            if(Math.random() > 0.6)
            {
               this.SetState("ready");
            }
            else
            {
               this.SetState("follow");
            }
            break;
         case "malfunction":
            this._readyToDie = true;
            this.char.avatar.gotoAndPlay("bodyShock");
            break;
         case "die":
            this.remove();
            break;
         case "hitAboveReact":
         case "hitBelowReact":
            this.SetState("dazed");
            break;
         case "finale":
            if(animation == "evileOpen")
            {
               this.startEvileSpeech();
            }
            else if(animation == "evileFullyOpen")
            {
               trace("evile fully open : " + this._evileChar.__get__clip());
               com.greensock.TweenLite.to(this._evileChar.__get__clip(), 0.5, {_alpha: 80});
            }
            else if(animation == "evileClose")
            {
               this.exitEvile();
            }
            break;
      }
   }
   function Malfunction()
   {
      this.SetState("malfunction");
      this.malfunctioning = true;
      this.showVulnerableAreas();
      this.char.onEnterFrame = Delegate.create(this, this.EnsureDie);
   }
   function remove()
   {
      this.char.avatar.stop();
      this.char.charState = null;
      game.entities.EntityManager.RemoveEnemy(this);
      this.showFinale();
   }
   function EnsureDie()
   {
      game.entities.FinalBoss.dieFCount++;
      if(game.entities.FinalBoss.dieFCount >= 90)
      {
         this.Die();
      }
   }
   function Die()
   {
      this.char.charState = null;
      this.actionNext = null;
      this.state = "die";
      delete this.char.onEnterFrame;
      this.char.onEnterFrame = null;
      this.char.avatar.gotoAndPlay("explode");
   }
   function hitFromAbove(clip, flip) /*: 9 4 8 */
   {
      if(this.state != "dazed" && this.state != "die" && this.state != "malfunction" && this.state != "taunt")
      {
         this._pyro.createParticleBurst(this.char._x, this.char._y - 450, 10, "rockChunk", undefined, {gravity: 0.7}, 8);
         if(flip)
         {
            com.greensock.TweenMax.to(clip.art, 0.3, {_rotation: -25, ease: com.greensock.easing.Sine.easeInOut, yoyo: true, repeat: 1});
         }
         else
         {
            com.greensock.TweenMax.to(clip.art, 0.3, {_rotation: 25, ease: com.greensock.easing.Sine.easeInOut, yoyo: true, repeat: 1});
         }
         this.SetState("hitAboveReact");
         return true;
      }
      else
      {
         return false;
      }
   }
   function hitFromBelow(clip, flip) /*: 9 4 8 */
   {
      if(this.state != "dazed" && this.state != "die" && this.state != "malfunction" && this.state != "taunt")
      {
         this._pyro.createParticleBurst(this.char._x, this.char._y - 450, 10, "rockChunk", undefined, {gravity: 0.7}, 8);
         if(flip)
         {
            com.greensock.TweenMax.to(clip.art, 0.3, {_rotation: 25, ease: com.greensock.easing.Sine.easeInOut, yoyo: true, repeat: 1});
         }
         else
         {
            com.greensock.TweenMax.to(clip.art, 0.3, {_rotation: -25, ease: com.greensock.easing.Sine.easeInOut, yoyo: true, repeat: 1});
         }
         this.SetState("hitBelowReact");
         return true;
      }
      else
      {
         return false;
      }
   }
   function showFinale()
   {
      this.SetState("finale");
      _root.takeClick._visible = true;
      _root.camera.scene.char.mouseFollow = false;
      game.entities.EntityManager.player.char.speed = 0;
      game.entities.EntityManager.player.char.vSpeed = 0;
      _global.setTimeout(Delegate.create(this, this.showEvile), 3000);
   }
   function removePlayerPlatform()
   {
      if(game.entities.EntityManager.player.char.currentHit)
      {
         if(utils.ArrayUtils.searchArray(game.entities.EntityManager.player.char.currentHit._name, [this._scene.plat1._name, this._scene.plat2._name, this._scene.plat3._name, this._scene.plat4._name, this._scene.mp1._name, this._scene.mp2._name]))
         {
            this._savedPlayerPlatform = game.entities.EntityManager.player.char.currentHit;
            game.entities.EntityManager.player.char.currentHit.id = null;
            game.entities.EntityManager.player.char.platformOff();
            _global.setTimeout(Delegate.create(this, this.restorePlayerPlatform), 1000);
         }
      }
   }
   function restorePlayerPlatform()
   {
      if(this._savedPlayerPlatform)
      {
         this._savedPlayerPlatform.id = "hit";
      }
   }
}
