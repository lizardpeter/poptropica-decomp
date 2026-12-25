function initFloats()
{
   walls = [];
   floats = [];
   var _loc1_ = undefined;
   for(p in scene)
   {
      _loc1_ = scene[p];
      if(_loc1_.id == "hit" && (_loc1_.funcName == "platformHit" || _loc1_.funcName == "wallHit" || _loc1_.funcName == "wallAngleHit"))
      {
         walls.push(_loc1_);
      }
   }
}
function addFloat(mc, canPush)
{
   if(mc.buoyancy == null)
   {
      mc.buoyancy = 0;
   }
   if(mc.vx == null)
   {
      mc.vx = 0;
   }
   if(mc.vy == null)
   {
      mc.vy = 0;
   }
   if(mc.platform != null)
   {
      mc.platTheta = mc.platform._rotation - mc._rotation;
      mc.platX = mc.platform._x - mc._x;
      mc.platY = mc.platform._y - mc._y;
      for(_loc1_ = walls.length - 1; _loc1_ >= 0; _loc1_--)
      {
         if(walls[_loc1_] == mc.platform)
         {
            walls.splice(_loc1_, 1);
         }
      }
   }
   if(canPush == null)
   {
      mc.canPush = false;
   }
   else
   {
      mc.canPush = canPush;
   }
   mc.halfw = mc._width / 2;
   var _loc3_ = undefined;
   var _loc4_ = undefined;
   var _loc5_ = Math.floor(mc._x / water.spacing);
   if(_loc5_ < 0)
   {
      _loc4_ = water.waterPoints[0];
      _loc3_ = pts[1];
   }
   else if(_loc5_ + 1 >= water.waterPoints.length)
   {
      _loc4_ = _loc3_ = water.waterPoints[water.waterPoints.length - 1];
   }
   else
   {
      _loc4_ = water.waterPoints[_loc5_];
      _loc3_ = water.waterPoints[_loc5_ + 1];
   }
   var _loc6_ = (_loc4_.py + _loc3_.py) / 2;
   if(mc._y > _loc6_)
   {
      mc._rotation = DEG_PER_RAD * Math.atan2(_loc3_.py - _loc4_.py, _loc3_.px - _loc4_.px) / 2;
      mc._y = _loc6_;
   }
   floatHorz(mc);
   floats.push(mc);
}
function doFloats()
{
   var _loc2_ = water.waterPoints;
   var _loc5_ = undefined;
   var _loc7_ = undefined;
   var _loc4_ = undefined;
   var _loc3_ = undefined;
   var _loc1_ = undefined;
   if(char.currentHit != floatHit)
   {
      floatHit = null;
   }
   for(var _loc6_ = floats.length - 1; _loc6_ >= 0; _loc6_--)
   {
      _loc1_ = floats[_loc6_];
      _loc5_ = Math.floor(_loc1_._x / water.spacing);
      if(_loc5_ < 0)
      {
         _loc4_ = _loc2_[0];
         _loc3_ = _loc2_[1];
      }
      else if(_loc5_ + 1 >= _loc2_.length)
      {
         _loc4_ = _loc3_ = _loc2_[_loc2_.length - 1];
      }
      else
      {
         _loc4_ = _loc2_[_loc5_];
         _loc3_ = _loc2_[_loc5_ + 1];
      }
      _loc7_ = _loc1_._y - (_loc4_.py + _loc3_.py + _loc1_.buoyancy) / 2;
      if(_loc7_ > -4)
      {
         _loc1_.vy += -0.1 * _loc7_;
         _loc1_._rotation = 0.3 * DEG_PER_RAD * Math.atan2(_loc3_.py - _loc4_.py, _loc3_.px - _loc4_.px);
         _loc1_.vy *= 0.6;
      }
      else
      {
         _loc1_.vy += scene.gravity;
         _loc1_.vy *= 0.98;
      }
      _loc1_._y += _loc1_.vy;
      if(_loc1_.canPush && Math.abs(char._x - _loc1_._x) < _loc1_.halfw)
      {
         if(char._y - 4 > _loc1_._y)
         {
            if(Math.abs(char._y - 50 - _loc1_._y) < _loc1_._height / 2)
            {
               if(char._x > _loc1_._x)
               {
                  _loc1_.vx -= 2;
                  if(char.speed < 0)
                  {
                     char.speed *= 0.4;
                  }
               }
               else
               {
                  _loc1_.vx += 2;
                  if(char.speed > 0)
                  {
                     char.speed *= 0.4;
                  }
               }
            }
         }
      }
      if(_loc1_.vx != 0)
      {
         floatHorz(_loc1_);
      }
      if(_loc1_.platform != null)
      {
         if(char.currentHit == _loc1_.platform)
         {
            _loc1_.vy += 2;
         }
         _loc1_.platform._rotation = _loc1_._rotation + _loc1_.platTheta;
         _loc1_.platform._x = _loc1_._x + _loc1_.platX;
         _loc1_.platform._y = _loc1_._y + _loc1_.platY;
         _loc1_.platform.speed = _loc1_.vx;
      }
   }
}
function floatHorz(mc)
{
   var _loc2_ = undefined;
   var _loc3_ = undefined;
   var _loc5_ = undefined;
   mc._x += mc.vx;
   for(var _loc4_ = walls.length - 1; _loc4_ >= 0; _loc4_--)
   {
      _loc2_ = walls[_loc4_];
      _loc5_ = mc._y + mc._height / 2 - _loc2_._y;
      if(Math.abs(_loc5_) > _loc2_._height / 2)
      {
      }
      else
      {
         if(_loc2_._rotation % 90 == 0)
         {
            _loc3_ = mc._x - _loc2_._x;
         }
         else if(_loc2_.funcName != "platformHit")
         {
            _loc3_ = mc._x - (_loc2_._x + _loc5_ * Math.tan(RAD_PER_DEG * _loc2_._rotation));
         }
         else
         {
            _loc3_ = mc._x - (_loc2_._x + _loc5_ / Math.tan(RAD_PER_DEG * _loc2_._rotation));
         }
         if(Math.abs(_loc3_) <= mc.halfw)
         {
            if(_loc3_ >= 0)
            {
               mc._x += -_loc3_ + mc.halfw;
               if(mc.vx < 0)
               {
                  mc.vx = -mc.vx;
               }
            }
            else
            {
               mc._x += -_loc3_ - mc.halfw;
               if(mc.vx > 0)
               {
                  mc.vx = -mc.vx;
               }
            }
            break;
         }
      }
   }
   mc.vx *= 0.8;
   if(Math.abs(mc.vx) < 0.5)
   {
      mc.vx = 0;
   }
}
function makeWater(waterLevel, waterClip, waterColor, waterLineColor, waterAlpha, waterLineAlpha) /*: 8 5 7 2 4 6 3 */
{
   if(waterLevel == undefined)
   {
      waterLevel = 0;
   }
   if(waterClip == undefined)
   {
      water = scene.createEmptyMovieClip("water", scene.getNextHighestDepth());
   }
   else
   {
      water = waterClip;
      water._x = 0;
      water._y = 0;
   }
   if(waterColor == undefined)
   {
      waterColor = 3497896;
   }
   if(waterLineColor == undefined)
   {
      waterLineColor = 7906032;
   }
   if(waterAlpha == undefined)
   {
      waterAlpha = 70;
   }
   if(waterLineAlpha == undefined)
   {
      waterLineAlpha = 75;
   }
   water.id = "hit";
   water.funcName = "diveHit";
   water.yHitOffset = -30;
   water.padding = 200;
   water.waterLevel = waterLevel;
   water.spacing = 50;
   water.damp = 0.97;
   water.aFactor = 0.05;
   water.waterPoints = new Array();
   water.numPoints = Math.ceil(scene.rightLimit / water.spacing);
   for(i = 0; i <= water.numPoints; i++)
   {
      _loc1_ = new Object();
      _loc1_.px = i * water.spacing;
      _loc1_.py = water.waterLevel;
      _loc1_.vy = 0;
      _loc1_.ay = 0;
      water.waterPoints.push(_loc1_);
   }
   water.t = 0;
   water.waterColor = waterColor;
   water.waterLineColor = waterLineColor;
   water.waterAlpha = waterAlpha;
   water.waterLineAlpha = waterLineAlpha;
   water.doHit = function(targetClip)
   {
      doWaterHit(targetClip);
   };
   addOxygenBar();
   if(water.waterLevel > 0)
   {
      water.onEnterFrame = drawWater;
   }
   else
   {
      drawStaticWater();
   }
   if(floats == null)
   {
      initFloats();
   }
}
function doWaterHit(clip)
{
   char.lastWaterX = char._x;
   char.lastWaterY = char._y;
   charWaterX = Math.round(clip._x / water.spacing);
   curPoint = water.waterPoints[charWaterX];
   curPoint.vy += clip.vSpeed;
}
function drawWater()
{
   this.t += 0.2;
   for(i = 0; i < this.waterPoints.length; i++)
   {
      curPoint = this.waterPoints[i];
      if(i > 0)
      {
         leftAY = (this.waterPoints[i - 1].py - curPoint.py) * this.aFactor / 2;
      }
      else
      {
         leftAY = 0;
      }
      if(i < this.numPoints - 1)
      {
         rightAY = (this.waterPoints[i + 1].py - curPoint.py) * this.aFactor / 2;
      }
      else
      {
         rightAY = 0;
      }
      curPoint.ay = (this.waterLevel - curPoint.py) * this.aFactor + leftAY + rightAY;
      curPoint.vy += curPoint.ay;
      curPoint.vy += 0.1 * Math.sin(this.t + i);
      curPoint.vy *= this.damp;
      curPoint.py += curPoint.vy;
   }
   this.clear();
   this.lineStyle(2, this.waterLineColor, this.waterLineAlpha);
   this.beginFill(this.waterColor, this.waterAlpha);
   this.moveTo(-this.padding, scene.downLimit + this.padding);
   this.lineTo(-this.padding, this.waterLevel);
   this.lineTo(0, this.waterPoints[0].py);
   for(i = 0; i < this.waterPoints.length; i++)
   {
      curPoint = this.waterPoints[i];
      nextPoint = this.waterPoints[i + 1];
      if(nextPoint == undefined)
      {
         nextPoint = curPoint;
      }
      this.curveTo(curPoint.px, curPoint.py, (nextPoint.px + curPoint.px) / 2, (nextPoint.py + curPoint.py) / 2);
   }
   this.lineTo(scene.rightLimit + this.padding, this.waterLevel);
   this.lineTo(scene.rightLimit + this.padding, scene.downLimit + this.padding);
   this.endFill();
   doFloats();
}
function drawStaticWater()
{
   water.lineStyle(2, water.waterLineColor, water.waterLineAlpha);
   water.beginFill(water.waterColor, water.waterAlpha);
   water.moveTo(-water.padding, scene.downLimit + water.padding);
   water.lineTo(-water.padding, water.waterLevel - water.padding);
   water.lineTo(scene.rightLimit + water.padding, water.waterLevel - water.padding);
   water.lineTo(scene.rightLimit + water.padding, scene.downLimit + water.padding);
   water.endFill();
}
function addOxygenBar()
{
   _root.createEmptyMovieClip("oxygenBar", _root.gameMenuDepth + 350);
   var _loc4_ = new MovieClipLoader();
   var _loc3_ = new Object();
   _loc4_.addListener(_loc3_);
   _loc4_.loadClip("scenes/islandShipwreck/assets/oxygenMeter.swf", _root.oxygenBar);
   _loc3_.onLoadInit = function()
   {
      if(stageNumber != 6)
      {
         _root.oxygenBar.oxygenLevel = 100;
      }
      else
      {
         _loc2_ = char.avatar.FunBrain_so.data.s6oxygen;
         if(_loc2_ == undefined)
         {
            _loc2_ = 100;
         }
         _root.oxygenBar.oxygenLevel = _loc2_;
      }
      _root.oxygenBar.onEnterFrame = doOxygen;
   };
}
function doOxygen()
{
   if(char._y > water.waterLevel + 100)
   {
      if(this._alpha < 100)
      {
         this._alpha += 20;
      }
      if(Math.random() * 20 < 1)
      {
         makeBubble();
      }
      if(!_root.takeClick._visible && !scene.pausedGame && _root.sceneIsVisible)
      {
         if(char.avatar.facialFrame == "SRhazmat")
         {
            oxygenUse = 0.005;
         }
         else
         {
            oxygenUse = 0.2;
         }
         this.oxygenLevel -= oxygenUse;
         if(this.oxygenLevel <= 0)
         {
            savedCharEnterFrame = char.onEnterFrame;
            delete char.onEnterFrame;
            _root.takeClick._visible = true;
            this.overlay._alpha = 0;
            this.overlay._visible = true;
            this.onEnterFrame = showOxygenOverlay;
         }
      }
   }
   else
   {
      if(this._alpha > 0)
      {
         this._alpha -= 20;
      }
      this.oxygenLevel = 100;
   }
   if(this.oxygenLevel > 100)
   {
      this.oxygenLevel = 100;
   }
   else if(this.oxygenLevel < 0)
   {
      this.oxygenLevel = 0;
   }
   this.oxygenBar._xscale = this.oxygenLevel;
   if(char.hurting && char.diving)
   {
      char.divingHurtWait++;
      if(char.divingHurtWait > 60)
      {
         char.hurting = false;
      }
   }
   else
   {
      char.divingHurtWait = 0;
   }
}
function showOxygenOverlay()
{
   this.overlay._alpha += 2;
   if(this.overlay._alpha > 150)
   {
      if(stageNumber != 6 || _root.desc == "Icebergs" || _root.desc == "ShipwreckMain")
      {
         if(water.waterLevel <= 0)
         {
            char._x = char.lastWaterX;
            char._y = char.lastWaterY;
         }
         else
         {
            char._x = char.lastWaterX;
            char._y = water.waterLevel + 50;
         }
         _root.camera._x = -char._x - 320;
         _root.camera._y = -char._y - 240;
         if(_root.camera._x < gameWidth - scene.rightLimit)
         {
            _root.camera._x = gameWidth - scene.rightLimit;
         }
         else if(_root.camera._x > 0)
         {
            _root.camera._x = 0;
         }
         if(_root.camera._y < gameHeight - scene.downLimit)
         {
            _root.camera._y = gameHeight - scene.downLimit;
         }
         else if(_root.camera._y > 0)
         {
            _root.camera._y = 0;
         }
         char.avatar.gotoAndPlay("swim");
         this.oxygenLevel = 100;
         this.oxygenBar._xscale = this.oxygenLevel;
         this.onEnterFrame = hideOxygenOverlay;
      }
      else
      {
         char.avatar.FunBrain_so.data.s6Spills = "00000000000";
         char.avatar.FunBrain_so.data.s6oxygen = 100;
         char.loadScene("SeaFloor", 4750, 1130);
      }
   }
}
function hideOxygenOverlay()
{
   this.overlay._alpha -= 2;
   if(this.overlay._alpha <= 0)
   {
      this.overlay._visible = false;
      this.oxygenLevel = 100;
      this.onEnterFrame = doOxygen;
      char.onEnterFrame = savedCharEnterFrame;
      _root.takeClick._visible = false;
   }
}
function addOxygenBubble(px, py) /*: 3 2 1 */
{
   oxygenBubble = attachMovie("OxygenBubble", "oxygenBubble" + getNextHighestDepth(), getNextHighestDepth());
   oxygenBubble._x = px;
   oxygenBubble._y = oxygenBubble.by = py;
   oxygenBubble.t = Math.random() * 6;
   oxygenBubble.onEnterFrame = moveOxygenBubble;
}
function moveOxygenBubble()
{
   if(this._alpha < 100)
   {
      this._alpha += 10;
      this._xscale = this._yscale = this._alpha;
   }
   else if(this.hitTest(char.avatar.hit))
   {
      _root.oxygenBar.oxygenLevel = 100;
      this._alpha = -1200;
      for(b = 1; b <= 5; b++)
      {
         makeBubble(this._x + Math.random() * 40 - 20, this._y + Math.random() * 40 - 20);
      }
   }
   this.t += 0.1;
   this._y = this.by + 4 * Math.sin(this.t);
}
function addOxygenStream(px, py, vx, vy) /*: 5 4 3 2 1 */
{
   if(vx == undefined)
   {
      vx = 0;
   }
   if(vy == undefined)
   {
      vy = 0;
   }
   oxygenStream = attachMovie("OxygenBubble", "oxygenStream" + getNextHighestDepth(), getNextHighestDepth());
   oxygenStream._alpha = 0;
   oxygenStream._x = px;
   oxygenStream._y = py;
   oxygenStream.vx = vx;
   oxygenStream.vy = vy;
   oxygenStream.onEnterFrame = runOxygenStream;
}
function runOxygenStream()
{
   if(this.hitTest(char.avatar.hit))
   {
      _root.oxygenBar.oxygenLevel += 1;
   }
   if(Math.random() < 0.5)
   {
      makeBubble(this._x, this._y, this.vx + Math.random() * 2 - 1, this.vy + Math.random() * 2 - 1);
   }
}
function makeBubble(px, py, vx, vy) /*: 5 4 3 2 1 */
{
   if(px == undefined)
   {
      px = char._x;
   }
   if(py == undefined)
   {
      py = char._y - 70;
   }
   if(vx == undefined)
   {
      vx = 0;
   }
   if(vy == undefined)
   {
      vy = 0;
   }
   bubble = attachMovie("Bubble", "bubble" + getNextHighestDepth(), getNextHighestDepth());
   bubble._xscale = bubble._yscale = Math.random() * 50 + 50;
   bubble._x = px;
   bubble._y = py;
   bubble.vx = vx;
   bubble.vy = vy;
   bubble.onEnterFrame = moveBubble;
}
function moveBubble()
{
   this.vx *= 0.95;
   this.vy += -0.5;
   this._x += this.vx;
   this._y += this.vy;
   this._alpha -= 5;
   if(this._alpha <= 0 || this._y < water.waterLevel)
   {
      this.removeMovieClip();
   }
}
function completeStage()
{
   _root.takeClick._visible = true;
   this.swapDepths(this._parent.getNextHighestDepth());
   switch(_root.desc)
   {
      case "Cabin":
         stageToComplete = 1;
         break;
      case "BallroomS2":
         stageToComplete = 2;
         break;
      case "EngineRoomS3":
         stageToComplete = 3;
         break;
      case "GalleyS4":
         stageToComplete = 4;
         break;
      case "BridgeS5":
         stageToComplete = 5;
         break;
      default:
         stageToComplete = stageNumber;
         break;
   }
   var _loc3_ = "shipwreck_stage" + stageToComplete + "Complete";
   char.avatar.completeEvent(_loc3_);
   var fade = this.attachMovie("FadeOut", "fade", this.getNextHighestDepth());
   fade._width = scene._width;
   fade._height = scene._height;
   fade._alpha = 0;
   fade.onEnterFrame = function()
   {
      if(fade._alpha < 100)
      {
         fade._alpha += 2;
      }
      else
      {
         delete this.onEnterFrame;
         char.loadScene("Icebergs", 900, 900);
      }
   };
}
function addOilLeakCounter()
{
   _root.createEmptyMovieClip("oilLeakCounter", _root.gameMenuDepth + 360);
   var _loc7_ = new MovieClipLoader();
   var _loc6_ = new Object();
   _loc7_.addListener(_loc6_);
   _loc7_.loadClip("scenes/islandShipwreck/assets/oilLeakCounter.swf", _root.oilLeakCounter);
   _loc6_.onLoadInit = function(oLC)
   {
      var _loc2_ = char.avatar.FunBrain_so.data.s6Spills;
      if(_loc2_ == undefined)
      {
         _loc2_ = "00000000000";
      }
      var _loc3_ = 0;
      var _loc4_ = 0;
      for(var _loc1_ = 0; _loc1_ < _loc2_.length; _loc1_++)
      {
         if(_loc2_.charAt(_loc1_) == 0)
         {
            _loc3_++;
         }
         else
         {
            _loc4_++;
         }
      }
      oLC.hud.leakCounter.text = _loc3_;
      if(_loc3_ == 1)
      {
         oLC.hud.leakText.text = "LEAK LEFT";
      }
      else
      {
         oLC.hud.leakText.text = "LEAKS LEFT";
      }
      if(_loc4_ == 0)
      {
         oLC.hud._visible = false;
         oLC.overlay._visible = true;
         var wait = 0;
         oLC.overlay.onEnterFrame = function()
         {
            wait++;
            if(wait > 150)
            {
               oLC.overlay._alpha--;
               if(oLC.overlay._alpha < 1)
               {
                  oLC.overlay._visible = false;
                  oLC.hud._visible = true;
                  oLC.play();
                  delete oLC.overlay.onEnterFrame;
               }
            }
         };
      }
   };
}
function setNumOilLeaks()
{
   var _loc2_ = _root.oilLeakCounter.hud.leakCounter.text;
   _loc2_--;
   _root.oilLeakCounter.hud.leakCounter.text = _loc2_;
   if(_loc2_ == 1)
   {
      _root.oilLeakCounter.hud.leakText.text = "LEAK LEFT";
   }
   else
   {
      _root.oilLeakCounter.hud.leakText.text = "LEAKS LEFT";
   }
   _root.oilLeakCounter.play();
   if(_loc2_ < 1)
   {
      completeStage();
   }
}
function addOilSpill(px, py, scale, spillNum) /*: 10 7 6 4 3 */
{
   if(scale == undefined)
   {
      scale = 100;
   }
   if(spillNum == undefined)
   {
      spillNum = 0;
   }
   if(char.avatar.FunBrain_so.data.s6Spills == undefined)
   {
      char.avatar.FunBrain_so.data.s6Spills = "00000000000";
   }
   var _loc5_ = char.avatar.FunBrain_so.data.s6Spills;
   if(_loc5_.charAt(spillNum) == "0")
   {
      oilSpill = scene.spillContainer.attachMovie("OilSpill", "oilSpill" + scene.spillContainer.getNextHighestDepth(), scene.spillContainer.getNextHighestDepth(), {patched: false, sNum: spillNum});
      oilSpill._xscale = oilSpill._yscale = scale;
      oilSpill._x = px;
      oilSpill._y = py;
      oilSpill.spillNum = spillNum;
      s = scene.shadowContainer.attachMovie("SpillShadow", "spillShadow" + scene.shadowContainer.getNextHighestDepth(), scene.shadowContainer.getNextHighestDepth());
      s._x = px;
      s._y = py;
      oilSpill.shad = s;
      oilSpill.hit.onRelease = function()
      {
         this._parent.suckOil(this._parent.shad);
      };
      oilSpill.hit.onRollOver = function()
      {
         _root.useArrow();
         aquireTarget(this._parent);
      };
      oilSpill.hit.onRollOut = function()
      {
         delete scene.water.onEnterFrame;
         alphaDown(_root.oilLeakCounter.oilMeter);
         this._parent.shad.onEnterFrame = function()
         {
            if(Math.abs(20 - char.avatar.hand1._y) > 1)
            {
               char.avatar.hand1._y += (20 - char.avatar.hand1._y) * 0.06;
            }
            else
            {
               delete this._parent.shad.onEnterFrame;
            }
         };
      };
   }
   else
   {
      oilSpill = scene.spillContainer.attachMovie("OilSpill", "oilSpill" + scene.spillContainer.getNextHighestDepth(), scene.spillContainer.getNextHighestDepth(), {patched: true});
      oilSpill._xscale = oilSpill._yscale = scale;
      oilSpill._x = px;
      oilSpill._y = py;
      oilSpill.spillNum = spillNum;
   }
}
function aquireTarget(oil) /*: 3 0 */
{
   var targetX;
   alphaUp(_root.oilLeakCounter.oilMeter);
   scene.water.onEnterFrame = function()
   {
      _root.oilLeakCounter.oilMeter.oilBar._width = oil.getSpillIntensity();
      if(char._x < oil._x)
      {
         targetX = oil._x - 90;
         if(char._xscale == 100)
         {
            char._xscale = -100;
         }
      }
      else
      {
         targetX = oil._x + 90;
         if(char._xscale == -100)
         {
            char._xscale = 100;
         }
      }
      var _loc2_ = oil._y;
      char._x += (targetX - char._x) * 0.06;
      char._y += (_loc2_ - char._y) * 0.06;
      oil.shad.onEnterFrame = function()
      {
         if(Math.abs(-60 - char.avatar.hand1._y) > 1)
         {
            char.avatar.hand1._y += (-60 - char.avatar.hand1._y) * 0.06;
         }
         else
         {
            delete oil.shad.onEnterFrame;
         }
      };
   };
}
function alphaUp(mc)
{
   if(mc._alpha < 100)
   {
      mc.onEnterFrame = function()
      {
         if(mc._alpha < 100)
         {
            mc._alpha += 4;
         }
         else
         {
            delete mc.onEnterFrame;
         }
      };
   }
}
function alphaDown(mc)
{
   if(mc._alpha > 0)
   {
      mc.onEnterFrame = function()
      {
         if(mc._alpha > 0)
         {
            mc._alpha -= 2;
         }
         else
         {
            delete mc.onEnterFrame;
         }
      };
   }
}
var DEG_PER_RAD = 57.29577951308232;
var RAD_PER_DEG = 0.017453292519943295;
var floatHit;
var floats;
var walls;
_root.nextFrame();
camera = _parent._parent;
scene = _parent;
char = _parent.char;
gameWidth = 640;
gameHeight = 480;
if(char.avatar.checkEvent("shipwreck_stage6Complete"))
{
   stageNumber = 7;
}
else if(char.avatar.checkEvent("shipwreck_stage5Complete"))
{
   stageNumber = 6;
}
else if(char.avatar.checkEvent("shipwreck_stage4Complete"))
{
   stageNumber = 5;
}
else if(char.avatar.checkEvent("shipwreck_stage3Complete"))
{
   stageNumber = 4;
}
else if(char.avatar.checkEvent("shipwreck_stage2Complete"))
{
   stageNumber = 3;
}
else if(char.avatar.checkEvent("shipwreck_stage1Complete"))
{
   stageNumber = 2;
}
else
{
   stageNumber = 1;
}
stageNum = stageNumber;
if(_root.desc == "BridgeS5")
{
   if(!char.avatar.checkItem(400))
   {
      char.avatar.getItem(400);
   }
   if(!char.avatar.checkItem(401))
   {
      char.avatar.getItem(401);
   }
}
var oxygenUse;
if(stageNumber == 6)
{
   if(_root.camera.scene.isOilGame)
   {
      addOilLeakCounter();
   }
}
