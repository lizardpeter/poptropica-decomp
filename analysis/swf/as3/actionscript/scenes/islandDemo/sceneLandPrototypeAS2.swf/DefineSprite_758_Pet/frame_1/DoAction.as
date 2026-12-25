function dust()
{
   i = 0;
   var _loc3_;
   while(i < 1)
   {
      _loc3_ = _parent.attachMovie("Dust","dust" + _parent.getNextHighestDepth(),_parent.getNextHighestDepth());
      _loc3_.xVel = Math.random() * 4 - 2;
      _loc3_.yVel = (- Math.random()) * 2 - 2;
      _loc3_._x = this._x + Math.random() * this._width - this._width / 2;
      _loc3_._y = this._y;
      _loc3_._xscale = _loc3_._yscale = Math.random() * 50 + 50;
      i++;
   }
}
function movement()
{
   vAccel = _parent.gravity + gravityOffset;
   if(diving)
   {
      diveWait++;
      speed *= 0.9;
      vSpeed *= 0.9;
   }
   if(_parent.pausedGame == false)
   {
      if(currentHit != null)
      {
         ground = currentHit._y + (this._x - currentHit._x) * Math.tan(currentHit._rotation * 3.141592653589793 / 180);
         this._x += speed * Math.cos(currentHit._rotation * 3.141592653589793 / 180);
         if(Math.abs(currentHit.speed) > 0)
         {
            this._x += currentHit.speed;
            groundClip.speed = speed + currentHit.speed;
         }
         else
         {
            groundClip.speed = speed;
         }
         this._rotation += (currentHit._rotation - this._rotation) / 4;
      }
      else
      {
         this._x += speed;
         groundClip.speed = speed;
      }
      if(this._y + vSpeed < ground - 15)
      {
         if(vSpeed + vAccel < 30)
         {
            vSpeed += vAccel;
         }
         this._y += vSpeed;
      }
      else
      {
         this._y = ground;
         vSpeed = 0;
         speed *= drag;
         if(showDust && Math.abs(speed) > 2)
         {
            dust();
         }
      }
      if(Math.abs(speed) < 0.1)
      {
         speed = 0;
      }
      groundClip._x = this._x + (this.hit._height + 2) * Math.sin(this._rotation * 3.141592653589793 / 180);
      groundClip._y = this._y - (this.hit._height + 2) * Math.cos(this._rotation * 3.141592653589793 / 180);
      groundClip._rotation = this._rotation;
   }
}
function splash(offset, num)
{
   i = 0;
   var _loc3_;
   while(i < num)
   {
      _loc3_ = _parent.bg.attachMovie("Drip","splash" + _parent.bg.getNextHighestDepth(),_parent.bg.getNextHighestDepth());
      _loc3_.xVel = Math.random() * 10 - 5;
      _loc3_.yVel = (- Math.abs(vSpeed)) / 3 + Math.random() * 8 - 8;
      _loc3_._x = this._x + Math.random() * 20 - 10;
      _loc3_._y = _loc3_.startY = this._y - offset + Math.random() * offset / 2 - offset / 4;
      _loc3_._xscale = _loc3_._yscale = Math.random() * 50 + 50;
      _loc3_._alpha = Math.random() * 50 + 25;
      _loc3_.onEnterFrame = doDrip;
      i++;
   }
}
function doDrip()
{
   this.yVel += 1;
   this._x += this.xVel;
   this._y += this.yVel;
   this._xscale = this._yscale -= 4;
   if(this._xscale < 0)
   {
      this.removeMovieClip();
   }
}
function hitTests()
{
   var _loc3_;
   if(_parent.pausedGame == false && (Math.abs(speed) > 0 || Math.abs(vSpeed) > 0 || Math.abs(currentHit.speed) > 0) || isPlayer && _parent.useMouse != true || init)
   {
      for(var _loc4_ in _parent)
      {
         _loc3_ = _parent[_loc4_];
         if(_loc3_.xHitOffset == undefined)
         {
            _loc3_.xHitOffset = 0;
         }
         if(_loc3_.yHitOffset == undefined)
         {
            _loc3_.yHitOffset = 0;
         }
         if(_loc3_.id == "hit" && _loc3_ != this)
         {
            switch(_loc3_.funcName)
            {
               case "ceilingHit":
                  ceilingHit(_loc3_);
                  break;
               case "enemyHit":
                  enemyHit(_loc3_,_loc3_.hitSpin,_loc3_.hitVSpeed,_loc3_.hitSpeed,_loc3_.comicSound);
                  break;
               case "itemHit":
                  itemHit(_loc3_);
                  break;
               case "objectHit":
                  objectHit(_loc3_);
                  break;
               case "springLineHit":
                  springLineHit(_loc3_,_loc3_.radius,_loc3_.lineColor);
                  break;
               case "wallHit":
                  wallHit(_loc3_);
                  break;
               default:
                  if(_loc3_.hitTest(this.coordinates.x + _loc3_.xHitOffset,this.coordinates.y + _loc3_.yHitOffset,true))
                  {
                     switch(_loc3_.funcName)
                     {
                        case "climbHit":
                           climbHit(_loc3_);
                           break;
                        case "climbTopHit":
                           climbTopHit(_loc3_);
                           break;
                        case "cloudHit":
                           cloudHit(_loc3_,_loc3_.friction);
                           break;
                        case "exitHit":
                           exitHit(_loc3_);
                           break;
                        case "floatHit":
                           floatHit(_loc3_);
                           break;
                        case "groundHit":
                           groundHit(_loc3_,_loc3_.friction);
                           break;
                        case "platformHit":
                           platformHit(_loc3_,_loc3_.friction);
                           break;
                        case "platformMovingHit":
                           platformHit(_loc3_,_loc3_.friction);
                           break;
                        case "riverHit":
                           riverHit(_loc3_);
                           break;
                        case "splashHit":
                           splashHit(_loc3_,_loc3_.offset,_loc3_.num);
                           break;
                        case "springHit":
                           springHit(_loc3_,_loc3_.vSpeed);
                           break;
                        case "swimHit":
                           swimHit(_loc3_);
                           break;
                        case "diveHit":
                           diveHit(_loc3_);
                           break;
                        case "teleportHit":
                           teleportHit(_loc3_,_loc3_.xPos,_loc3_.yPos);
                           break;
                        case "wallAngleHit":
                           wallAngleHit(_loc3_);
                           break;
                        case "windColumnHit":
                           windColumnHit(_loc3_);
                     }
                  }
                  else if(currentHit == _loc3_)
                  {
                     switch(_loc3_.funcName)
                     {
                        case "cloudHit":
                           cloudOff();
                           break;
                        case "groundHit":
                           platformOff();
                           break;
                        case "platformHit":
                           platformOff();
                           break;
                        case "platformMovingHit":
                           platformMovingOff(_loc3_);
                           break;
                        case "platformTurningHit":
                           platformOff();
                           break;
                        case "swimHit":
                           platformOff();
                     }
                  }
                  else if(currentSpecialHit == _loc3_)
                  {
                     switch(_loc3_.funcName)
                     {
                        case "climbHit":
                           climbOff();
                           break;
                        case "cloudHit":
                           cloudOff();
                           break;
                        case "floatHit":
                           floatOff();
                           break;
                        case "riverHit":
                           floatOff();
                           break;
                        case "splashHit":
                           currentSpecialHit = null;
                           break;
                        case "springLineHit":
                           springLineOff();
                           break;
                        case "windColumnHit":
                           floatOff();
                           break;
                        case "diveHit":
                           diveOff();
                     }
                  }
            }
         }
      }
   }
}
function ceilingHit(hitClip)
{
   if(this.vSpeed < 0)
   {
      if(Math.abs(hitClip._rotation) > 0)
      {
         if(hitClip.hitTest(this.coordinates.x,this.coordinates.y - 90,true))
         {
            this.vSpeed = 5;
            thud();
         }
      }
      else if(hitClip.hitTest(this.hit))
      {
         this.vSpeed = 5;
         thud();
      }
   }
}
function climbHit(hitClip)
{
   if(!this.hurting && !this.dontClimb && (this.rolling || this.jumping || this.upIsDown || this.downIsDown || hitClip._rotation != 0))
   {
      if(hitClip.base)
      {
         this.climbBase = true;
      }
      else
      {
         this.climbBase = false;
      }
      currentSpecialHit = hitClip;
      this.canClimb = true;
      hitClip.climbX = hitClip._x - (this._y - hitClip._y) * Math.tan(hitClip._rotation * 3.141592653589793 / 180);
      this.avatar._rotation = this.charScale / this._xscale * hitClip._rotation;
      if(this.upIsDown || this.downIsDown || hitClip._rotation != 0)
      {
         this._x += (hitClip.climbX - this._x) / 4;
      }
      if(this.jumping && this.climbBase == false)
      {
         this.climb();
         this._x = hitClip.climbX;
      }
      if(this.rolling)
      {
         this.climbDown();
         this._x = hitClip.climbX;
      }
   }
}
function climbOff()
{
   currentSpecialHit = null;
   this.canClimb = false;
   this.climbing = false;
   if(this.charState == "climb" || this.charState == "climbDown")
   {
      this.charState = null;
   }
}
function cloudHit(hitClip, friction)
{
   if(this.vSpeed > 18 && this.springing == false)
   {
      this.springing = true;
      this.avatar.gotoAndPlay("falling");
   }
   if(springing)
   {
      currentSpecialHit = hitClip;
      this.vSpeed *= 0.8;
      hitClip.delY = this._y - hitClip._y;
      this.vAccel = (- hitClip.delY) / 20 - _parent.gravity;
   }
   else if(this.vSpeed >= 0)
   {
      currentHit = hitClip;
      this.drag = friction;
   }
}
function cloudOff(hitClip)
{
   currentSpecialHit = null;
   currentHit = null;
   this.ground = _parent.baseGround;
   this.vAccel = _parent.gravity;
   this.springing = false;
}
function climbTopHit(hitClip)
{
   if(this.jumping == false && this.dropping == false)
   {
      this.climbing = false;
      this.ground = _parent.baseGround;
      this.jumping = true;
      this.charState = "jump";
      this.avatar.gotoAndPlay("climbtop");
      this.vSpeed = -15;
   }
}
function enemyHit(hitClip, hitSpin, hitVSpeed, hitSpeed, comicSound)
{
   if(this.isPlayer && this.charState != "smashed" && !this.hurting && hitClip.hit.hitTest(this.avatar.hit))
   {
      hitClip.chooseTarget();
      this.hurting = true;
      this.ground = _parent.baseGround;
      this.jumping = true;
      this.charState = "jump";
      this.avatar.gotoAndPlay("hurt");
      if(hitSpin != 0)
      {
         this.spin = hitSpin;
      }
      if(hitVSpeed != 0)
      {
         this.vSpeed = hitVSpeed;
      }
      if(this._x < hitClip._x + hitClip.hit._x)
      {
         this.speed = - hitSpeed;
      }
      else
      {
         this.speed = hitSpeed;
      }
      if(comicSound != null && comicSound != undefined)
      {
         _root.showSound(comicSound,this._x,this._y - 50);
      }
   }
}
function hitChar(hitSpin, hitVSpeed, hitSpeed, comicSound)
{
   this.hurting = true;
   this.ground = _parent.baseGround;
   this.jumping = true;
   this.charState = "jump";
   this.avatar.gotoAndPlay("hurt");
   if(hitSpin != 0)
   {
      this.spin = hitSpin;
   }
   if(hitVSpeed != 0)
   {
      this.vSpeed = hitVSpeed;
   }
   this.speed = hitSpeed;
   if(comicSound != null && comicSound != undefined)
   {
      _root.showSound(comicSound,this._x,this._y - 50);
   }
}
function loadScene(sceneName, xPos, yPos, islandName)
{
   trace("AS3Embassy :: LoadScene : " + arguments);
   if(!_root.gWaitingOnServer)
   {
      if(islandName == undefined)
      {
         islandName = _root.island;
      }
      if(this.avatar.isRegistred())
      {
         this.avatar.updateIslandData(islandName,Delegate.create(this,loadSceneInternal,sceneName,xPos,yPos,islandName));
      }
      else
      {
         loadSceneInternal(sceneName,xPos,yPos,islandName);
      }
   }
   else
   {
      _root.gServerOperationComplete = Delegate.create(this,loadScene,sceneName,xPos,yPos,islandName);
   }
}
function loadSceneInternal(sceneName, xPos, yPos, islandName)
{
   trace("AS3Embassy :: loadSceneInternal : " + arguments);
   this.avatar.checkLSOStoreResult(this.avatar.FunBrain_so.flush(),"SceneLoad");
   var _loc6_ = "POST";
   var _loc7_ = "base.php";
   if(_root._url.substr(0,_root._url.indexOf(":")) == "file" || _root._url.substr(0,_root._url.indexOf(".")) == "http://feta" || _root._url.substr(0,_root._url.indexOf(".")) == "http://localhost/pop/base")
   {
      _loc6_ = "GET";
      _loc7_ = "base.html";
   }
   this.avatar.FunBrain_so.data[sceneName + "xPos"] = xPos;
   this.avatar.FunBrain_so.data[sceneName + "yPos"] = yPos;
   this.createEmptyMovieClip("loader_mc",this.getNextHighestDepth());
   if(islandName == undefined)
   {
      islandName = _root.island;
   }
   loader_mc.room = sceneName;
   loader_mc.island = islandName;
   loader_mc.getURL(_loc7_,"_self",_loc6_);
   this.avatar.checkForNewIslandStart(islandName,sceneName);
}
function exitRoom(clip)
{
   if(this.avatar.FunBrain_so.data.dontReturn == true)
   {
      this.avatar.FunBrain_so.data.dontReturn = false;
      this.avatar.FunBrain_so.flush();
   }
   trace("exitRoom: desc " + clip.desc);
   var _loc4_;
   if(!_root.gWaitingOnServer)
   {
      if(this.avatar.isRegistred())
      {
         _root.logWWW("avatar is registered, clipisle is " + clip.island + ", rootisle is " + _root.island);
         _loc4_ = clip.island;
         if(_loc4_ == undefined)
         {
            _loc4_ = _root.island;
         }
         this.avatar.updateIslandData(_loc4_,Delegate.create(this,exitRoomInternal,clip));
      }
      else
      {
         exitRoomInternal(clip);
      }
   }
   else
   {
      _root.gServerOperationComplete = Delegate.create(this,exitRoom,clip);
      trace("server op active, storing callback : " + _root.gServerOperationComplete);
   }
}
function exitRoomInternal(clip)
{
   _root.logWWW("exitRoomInternal() clipisle " + clip.island + ", rootisle " + _root.island + " desc : " + clip.desc + " desctype: " + typeof desc);
   var _loc4_;
   var _loc5_;
   var _loc8_;
   var _loc9_;
   var _loc6_;
   var _loc11_;
   var _loc10_;
   var _loc7_;
   var _loc13_;
   var _loc14_;
   var _loc12_;
   if(this.isPlayer)
   {
      _loc4_ = SharedObject.getLocal("Backup","/");
      this.avatar.checkLSOStoreResult(this.avatar.FunBrain_so.flush(),"ExitRoom");
      if(_root.server)
      {
         _root.server.close();
      }
      if(!_root.camera.scene.pausedGame)
      {
         _root.pauseGame();
      }
      _root.takeClick._visible = true;
      _loc5_ = clip.island;
      if(_loc5_ == undefined)
      {
         _loc5_ = _root.island;
      }
      _loc8_ = "POST";
      _loc9_ = "base.php";
      if(_root._url.substr(0,_root._url.indexOf(":")) == "file" || _root._url.substr(0,_root._url.indexOf(".")) == "http://feta" || _root._url.substr(0,_root._url.indexOf(".")) == "http://localhost/pop/base")
      {
         _loc8_ = "GET";
         _loc9_ = "base.html";
      }
      if(clip.desc == "leftAd")
      {
         _loc6_ = this.avatar.FunBrain_so.data.leftExit[0];
         _loc11_ = this.avatar.FunBrain_so.data.leftExit[1];
         _loc10_ = this.avatar.FunBrain_so.data.leftExit[2];
         if(utils.Utils.isNull(_loc6_))
         {
            if(!utils.Utils.isNull(_loc4_.data.leftExit))
            {
               _loc6_ = _loc4_.data.leftExit;
               _root.trackCampaign("","Debugging","LeftExitRecovered");
            }
            else
            {
               _root.trackCampaign("","Debugging","LeftExitLost");
            }
         }
         if(utils.Utils.isNull(_loc11_))
         {
            if(!utils.Utils.isNull(_loc4_.data.leftExitX))
            {
               _loc11_ = _loc4_.data.leftExitX;
            }
         }
         if(utils.Utils.isNull(_loc10_))
         {
            if(!utils.Utils.isNull(_loc4_.data.leftExitY))
            {
               _loc10_ = _loc4_.data.leftExitY;
            }
         }
         this.avatar.FunBrain_so.data[_loc6_ + "xPos"] = _loc11_;
         this.avatar.FunBrain_so.data[_loc6_ + "yPos"] = _loc10_;
         checkStatusBeforeLoad(_loc8_,_loc9_,_loc6_,_loc5_);
      }
      else if(clip.desc == "rightAd")
      {
         _loc7_ = this.avatar.FunBrain_so.data.rightExit[0];
         _loc13_ = this.avatar.FunBrain_so.data.rightExit[1];
         _loc14_ = this.avatar.FunBrain_so.data.rightExit[2];
         if(utils.Utils.isNull(_loc7_))
         {
            if(!utils.Utils.isNull(_loc4_.data.rightExit))
            {
               _loc7_ = _loc4_.data.rightExit;
               _root.trackCampaign("","Debugging","RightExitRecovered");
            }
            else
            {
               _root.trackCampaign("","Debugging","RightExitLost");
            }
         }
         if(utils.Utils.isNull(_loc13_))
         {
            if(!utils.Utils.isNull(_loc4_.data.rightExitX))
            {
               _loc13_ = _loc4_.data.rightExitX;
            }
         }
         if(utils.Utils.isNull(_loc14_))
         {
            if(!utils.Utils.isNull(_loc4_.data.rightExitY))
            {
               _loc14_ = _loc4_.data.rightExitY;
            }
         }
         this.avatar.FunBrain_so.data[_loc7_ + "xPos"] = _loc13_;
         this.avatar.FunBrain_so.data[_loc7_ + "yPos"] = _loc14_;
         checkStatusBeforeLoad(_loc8_,_loc9_,_loc7_,_loc5_);
      }
      else if(clip.desc[0].substr(0,2) != "Ad")
      {
         this.avatar.FunBrain_so.data[_root.desc + "xPos"] = clip._x;
         this.avatar.FunBrain_so.data[_root.desc + "yPos"] = clip._y - 30;
         if(clip.desc[1] != undefined)
         {
            this.avatar.FunBrain_so.data[clip.desc[0] + "xPos"] = clip.desc[1];
            this.avatar.FunBrain_so.data[clip.desc[0] + "yPos"] = clip.desc[2];
         }
         trace("AS3Embassy :: exitting to scene!!!!!!! : " + clip.desc[0]);
         checkStatusBeforeLoad(_loc8_,_loc9_,clip.desc[0],_loc5_);
      }
      else
      {
         this.avatar.FunBrain_so.data[clip.desc[0] + "xPos"] = clip.desc[1];
         this.avatar.FunBrain_so.data[clip.desc[0] + "yPos"] = clip.desc[2];
         this.avatar.FunBrain_so.data.leftExit = clip.leftExit;
         this.avatar.FunBrain_so.data.rightExit = clip.rightExit;
         _loc4_.data.leftExit = clip.leftExit[0];
         _loc4_.data.leftExitX = clip.leftExit[1];
         _loc4_.data.leftExitY = clip.leftExit[2];
         _loc4_.data.rightExit = clip.rightExit[0];
         _loc4_.data.rightExitX = clip.rightExit[1];
         _loc4_.data.rightExitY = clip.rightExit[2];
         _loc4_.flush();
         _root.logWWW("exitRoomInternal() checking status before load");
         checkStatusBeforeLoad(_loc8_,_loc9_,clip.desc[0],_loc5_);
      }
      this.avatar.FunBrain_so.data.dir = Math.abs(this._xscale) / this._xscale;
      _loc12_ = loader_mc.room;
      if(_loc12_ == undefined)
      {
         _loc12_ = clip.desc[0];
      }
      _root.logWWW("checking for new island start");
      this.avatar.checkForNewIslandStart(_loc5_,_loc12_);
   }
}
function checkStatusBeforeLoad(method, url, room, island)
{
   var _loc2_ = com.poptropica.models.PopModel.getInstance().isRegistered;
   var _loc3_;
   if(_loc2_)
   {
      _loc3_ = com.poptropica.util.StatusManager.getInstance();
      _loc3_.checkStatus(Delegate.create(this,doNewSceneLoad,method,url,room,island));
   }
   else
   {
      doNewSceneLoad(method,url,room,island);
   }
}
function doNewSceneLoad(method, url, room, island)
{
   _root.logWWW("doNewSceneLoad(), room = " + room + ", island = " + island + " loadSceneAS3 method : " + _root.loadSceneAS3 + " : " + loadSceneAS3);
   var _loc7_ = this.createEmptyMovieClip("loader_mc",this.getNextHighestDepth());
   if(island == undefined)
   {
      island = _root.island;
   }
   var _loc3_;
   if(room.indexOf(".") == -1)
   {
      trace("doNewSceneLoad() loading pop1 scene : " + room + " island : " + island);
      _loc3_ = SharedObject.getLocal("TransitToken","/");
      trace("hits.as changes token since new scene is also AS2");
      trace("token before");
      for(var _loc4_ in _loc3_.data)
      {
         trace(_loc4_ + " equalto " + _loc3_.data[_loc4_]);
      }
      if(_loc3_.data.nextScene)
      {
         _loc3_.data.nextScene = room;
      }
      if(_loc3_.data.nextIsland)
      {
         _loc3_.data.nextIsland = island;
      }
      trace("token after");
      for(_loc4_ in _loc3_.data)
      {
         trace(_loc4_ + " equalto " + _loc3_.data[_loc4_]);
      }
      trace("now post isle (from _root) and scene (from door) " + island + " " + room);
      _loc7_.room = room;
      _loc7_.island = island;
      _loc7_.getURL(url,"_self",method);
   }
   else
   {
      trace("doNewSceneLoad()  loading as3 scene : " + room + " island : " + island + " method : " + _root.loadSceneAS3);
      _root.loadSceneAS3(room,avatar.FunBrain_so.data[room + "xPos"],avatar.FunBrain_so.data[room + "yPos"],_root.char._xscale >= 0 ? "right" : "left");
   }
}
function exitHit(hitClip)
{
   if(currentExitHit != hitClip)
   {
      currentExitHit = hitClip;
      trace("exitHit " + hitClip.desc);
      exitRoom(hitClip);
   }
}
function floatHit(hitClip)
{
   currentSpecialHit = hitClip;
   this.ground = _parent.baseGround;
   this.jumping = true;
   if(this.charState != "jump")
   {
      this.charState = "jump";
      if(Math.abs(this.spin) > 0)
      {
         this.avatar.gotoAndStop("spinning");
      }
      else
      {
         this.avatar.gotoAndPlay("falling");
      }
   }
   this.vAccel = _parent.gravity - (hitClip._height - (hitClip._y - this._y)) / 200 - this.vSpeed / 40;
}
function floatOff()
{
   currentSpecialHit = null;
   this.vAccel = _parent.gravity;
   this.ground = _parent.baseGround;
}
function groundHit(hitClip, friction)
{
   if(this.vSpeed >= 0)
   {
      currentHit = hitClip;
      this.drag = friction;
   }
}
function itemHit(hitClip)
{
   var _loc4_;
   if(_root.sceneIsVisible)
   {
      if(hitClip.hit.hitTest(this.hit) && !this.npc && this.isChar)
      {
         this.speed = 0;
         this.vSpeed = 0;
         _loc4_ = hitClip.item;
         this.avatar.getItem(_loc4_);
         _root.pickedItem = _loc4_;
         _root.popup("getcard.swf");
         if(hitClip.getItemFunction)
         {
            hitClip.getItemFunction();
         }
         if(_loc4_ == 5)
         {
            this.avatar.packFrame = "jet";
            this.avatar.setParts();
            this.avatar.savePartsToSO();
         }
         hitClip._visible = false;
         hitClip.id = null;
         hitClip.removeMovieClip();
      }
   }
}
function objectHit(hitClip)
{
   if(currentHit != hitClip.groundClip && hitClip.hit.hitTest(this.hit))
   {
      currentObjectHit = hitClip;
      if(this._x > hitClip._x && this.speed < 0)
      {
         this._x += (hitClip._x + (hitClip.hit._width / 2 - 1) + (this.hit._width / 2 - 1) - this._x) / 4;
         this.pushLeft = true;
         hitClip.speed = this.speed;
      }
      else if(this._x <= hitClip._x && this.speed > 0)
      {
         this._x += (hitClip._x - (hitClip.hit._width / 2 - 1) - (this.hit._width / 2 - 1) - this._x) / 4;
         this.pushRight = true;
         hitClip.speed = this.speed;
      }
   }
   else if(currentObjectHit == hitClip)
   {
      currentObjectHit = null;
      this.pushLeft = this.pushRight = false;
   }
}
function platformHit(hitClip, friction)
{
   if((this.vSpeed >= 0 || this.vSpeed > -1 && this.diving) && !this.dropping)
   {
      currentHit = hitClip;
      if(!this.targetPlayer.engaged)
      {
         this.drag = friction;
      }
      this.swimming = false;
   }
}
function platformOff()
{
   currentHit = null;
   this.ground = _parent.baseGround;
   this.swimming = false;
}
function platformMovingOff(hitClip)
{
   currentHit = null;
   this.speed += hitClip.speed;
   this.ground = _parent.baseGround;
}
function riverHit(hitClip)
{
   if(currentSpecialHit != hitClip)
   {
      splash(40,30);
      currentSpecialHit = hitClip;
      this.ground = _parent.baseGround;
      this.jumping = true;
      this.avatar.gotoAndPlay("falling");
      this.vAccel = 0;
      this.spin = 0;
   }
   this.speed += (hitClip.speed - this.speed) / 4;
   this._rotation += (10 * Math.cos(0.02 * (this._x - hitClip._x)) - this._rotation) / 8;
   this.avatar._rotation += (- this.avatar._rotation) / 8;
   if(this.upIsDown)
   {
      this.vSpeed = -22;
      this.avatar.gotoAndPlay("falling");
      this.airControl = true;
   }
   else
   {
      this.airControl = false;
      this.vSpeed = 0;
      this._y += (4 * (this.hit._height - 55) - 20 + hitClip._y + 10 * Math.sin(0.02 * (this._x - hitClip._x)) - this._y) / 8;
   }
}
function splashHit(hitClip, offset, num)
{
   if(currentSpecialHit != hitClip)
   {
      splash(offset,num);
      currentSpecialHit = hitClip;
   }
}
function springHit(hitClip, bounce)
{
   if(this.vSpeed >= 0)
   {
      this.ground = _parent.baseGround;
      this.jumping = true;
      this.charState = "jump";
      if(Math.abs(this.spin) > 0)
      {
         this.avatar.gotoAndStop("spinning");
      }
      else
      {
         this.avatar.gotoAndPlay("falling");
      }
      this._y = hitClip._y + (this._x - hitClip._x) * Math.tan(hitClip._rotation * 3.141592653589793 / 180);
      if(hitClip._rotation == 0)
      {
         this.vSpeed = bounce;
      }
      else
      {
         this.airControl = false;
         hitClip.radians = 3.141592653589793 * hitClip._rotation / 180 + 1.5707963267948966;
         this.vSpeed = bounce * Math.sin(hitClip.radians);
         this.speed = bounce * Math.cos(hitClip.radians);
      }
      hitClip.bounceFunction();
   }
}
function springLineHit(hitClip, radius, lineColor)
{
   if(radius == undefined)
   {
      radius = 100;
   }
   if(lineColor == undefined)
   {
      lineColor = 16777215;
   }
   var _loc5_;
   if(hitClip.hit.hitTest(this.coordinates.x,this.coordinates.y,true))
   {
      falling = true;
      currentSpecialHit = hitClip;
      hitClip.delX = this._x - hitClip._x;
      hitClip.delY = this._y - hitClip._y;
      this.vAccel = (- hitClip.delY) / 20 - _parent.gravity;
      hitClip.spinChange = 90 - Math.abs(Math.abs(this.avatar._rotation) - 90);
      this.avatar._y = this.avatarStartY + hitClip.spinChange / 3;
      if(this.avatar._rotation > 0 && this.spin + hitClip.spinChange / 30 < 30)
      {
         this.spin += hitClip.spinChange / 30;
      }
      else if(this.avatar._rotation < 0 && this.spin - hitClip.spinChange / 30 > -30)
      {
         this.spin -= hitClip.spinChange / 30;
      }
      else if(this.avatar._rotation == 0)
      {
         this.spin += Math.random() * 2 - 1;
      }
      if(this.springing == false)
      {
         this.springing = true;
         this.avatar.gotoAndPlay("falling");
      }
      if(Math.abs(this.avatar._rotation) > 0)
      {
         hitClip.spread = 10 + hitClip.spinChange / 3;
      }
      else
      {
         hitClip.spread = 10;
      }
      hitClip.hit.clear();
      hitClip.hit.lineStyle(3,lineColor);
      hitClip.hit.beginFill(lineColor,0);
      hitClip.hit.moveTo(- radius,0);
      hitClip.hit.lineTo((hitClip.delX - hitClip.spread - radius) / 2,(hitClip.delY + 2) / 2);
      hitClip.hit.curveTo(hitClip.delX - hitClip.spread,hitClip.delY + 2,hitClip.delX,hitClip.delY + 2);
      hitClip.hit.curveTo(hitClip.delX + hitClip.spread,hitClip.delY + 2,(hitClip.delX + hitClip.spread + radius) / 2,(hitClip.delY + 2) / 2);
      hitClip.hit.lineTo(radius,0);
      hitClip.hit.lineStyle(3,lineColor,0);
      hitClip.hit.endFill();
      for(var _loc6_ in hitClip)
      {
         _loc5_ = hitClip[_loc6_];
         if(_loc5_ instanceof MovieClip && _loc5_ != hitClip.hit)
         {
            if(_loc5_._x < hitClip.delX)
            {
               _loc5_._y = hitClip.delY * (_loc5_._x + radius) / (hitClip.delX + radius);
               _loc5_._rotation = Math.atan(hitClip.delY / (hitClip.delX + radius)) * 180 / 3.141592653589793;
            }
            else
            {
               _loc5_._y = hitClip.delY * (_loc5_._x - radius) / (hitClip.delX - radius);
               _loc5_._rotation = Math.atan(hitClip.delY / (hitClip.delX - radius)) * 180 / 3.141592653589793;
            }
         }
      }
   }
   else if(currentSpecialHit == hitClip)
   {
      currentSpecialHit = null;
      this.vAccel = _parent.gravity;
      this.springing = false;
      hitClip.hit.clear();
      hitClip.hit.lineStyle(3,lineColor);
      hitClip.hit.moveTo(- radius,0);
      hitClip.hit.lineTo(radius,0);
      for(_loc6_ in hitClip)
      {
         _loc5_ = hitClip[_loc6_];
         if(_loc5_ instanceof MovieClip && _loc5_ != hitClip.hit)
         {
            _loc5_._y = 0;
            _loc5_._rotation = 0;
         }
      }
   }
}
function swimHit(hitClip)
{
   if(currentHit != hitClip)
   {
      splash(40,30);
      currentHit = hitClip;
      this.swimming = true;
      this.drag = baseDrag;
   }
}
function diveHit(hitClip)
{
   if(currentSpecialHit != hitClip)
   {
      hitClip.doHit(this);
      splash(40,30);
      currentSpecialHit = hitClip;
      this.diveWait = 0;
      this.diving = true;
      if(this.buoyancy == undefined)
      {
         this.buoyancy = 0;
      }
      this.gravityOffset = this.buoyancy;
      this.vSpeed *= 0.2;
      if(!this.currentHit)
      {
         this.avatar.gotoAndStop("spinning");
         this.avatar.head.eyes.gotoAndStop("closed");
         this.avatar.head.mouth.gotoAndPlay("ooh");
      }
   }
}
function diveOff()
{
   if(this.diveWait != undefined && this.diveWait < 10)
   {
      return undefined;
   }
   currentSpecialHit = null;
   this.diving = false;
   this.gravityOffset = 0;
   splash(20,30);
   if(upIsDown)
   {
      vSpeed = -12;
   }
   if(!this.currentHit)
   {
      this.avatar.gotoAndPlay("falling");
      this.avatar._rotation = 0;
   }
}
function teleportHit(hitClip, xPos, yPos)
{
   this._x = xPos;
   this._y = yPos;
   this.speed = 0;
   this.vSpeed = 1;
   this.airControl = false;
}
function wallAngleHit(hitClip)
{
   radians = hitClip._rotation * 3.141592653589793 / 180;
   tangent = Math.tan(radians);
   if((this.speed < 0 || this.jumping) && this._x > hitClip._x - (this._y - hitClip._y) * tangent)
   {
      this._x = hitClip._x - (this._y - hitClip._y) * tangent + hitClip._xscale / 2 / Math.cos(radians) + (4 * (this.mouseX > 0) - 2);
      this.pushLeft = true;
      this.speed = 0;
      this.accel = 0;
   }
   else if((this.speed > 0 || this.jumping) && this._x <= hitClip._x - (this._y - hitClip._y) * tangent)
   {
      this._x = hitClip._x - (this._y - hitClip._y) * tangent - hitClip._xscale / 2 / Math.cos(radians) + (4 * (this.mouseX > 0) - 2);
      this.pushRight = true;
      this.speed = 0;
      this.accel = 0;
   }
}
function wallHit(hitClip)
{
   if(hitClip.hitTest(this.hit))
   {
      currentWallHit = hitClip;
      if(this._x > hitClip._x && (this.speed < 0 || currentHit.speed < 0))
      {
         this._x = hitClip._x + (hitClip._width / 2 - 1) + (this.hit._width / 2 - 1);
         this.pushLeft = true;
         this.speed = 0;
         this.accel = 0;
      }
      else if(this._x <= hitClip._x && (this.speed > 0 || currentHit.speed > 0))
      {
         this._x = hitClip._x - (hitClip._width / 2 - 1) - (this.hit._width / 2 - 1);
         this.pushRight = true;
         this.speed = 0;
         this.accel = 0;
      }
      if(jumping)
      {
         avatar.head._x = avatar.neck._x - 17;
         avatar.hair._x = avatar.head._x + 11;
      }
   }
   else if(currentWallHit == hitClip)
   {
      currentWallHit = null;
      this.pushLeft = this.pushRight = false;
   }
}
function windColumnHit(hitClip)
{
   currentSpecialHit = hitClip;
   this.ground = _parent.baseGround;
   this.jumping = true;
   if(this.charState != "jump")
   {
      this.charState = "jump";
      if(Math.abs(this.spin) > 0)
      {
         this.avatar.gotoAndStop("spinning");
      }
      else
      {
         this.avatar.gotoAndPlay("falling");
      }
   }
   if(currentHit != null)
   {
      this.vSpeed = -10;
   }
   this.vAccel = _parent.gravity - 3 + (hitClip._y - this._y) / hitClip._height * 3;
}
vSpeed = 0;
gravityOffset = 0;
buoyancy = -0.8;
vAccel = _parent.gravity + gravityOffset;
if(startFalling)
{
   ground = _parent.baseGround;
}
else
{
   ground = this._y;
}
var isObject = true;
dropping = false;
speed = 0;
drag = baseDrag;
var coordinates = new Object();
var currentHit = null;
var currentHit = null;
var currentSpecialHit = null;
var currentExitHit = null;
var currentObjectHit = null;
var currentWallHit = null;
var statusManager = com.poptropica.util.StatusManager.getInstance();
id = "hit";
stop();
isPet = true;
if(baseScale == undefined)
{
   baseScale = Math.random() * 75 + 25;
   this._xscale = this._yscale = baseScale;
}
dir = 1;
vStretch = 0;
aStretch = 0;
dampStretch = 0.8;
jumping = true;
skinColor = _parent.petColorsBMD.getPixel(Math.floor(Math.random() * _parent.petColorsBMD.width),0);
var myColor = new Color(body.colorShape);
myColor.setRGB(skinColor);
myColor = new Color(ear1.colorShape);
myColor.setRGB(skinColor);
myColor = new Color(ear2.colorShape);
myColor.setRGB(skinColor);
myColor = new Color(fur);
myColor.setRGB(skinColor);
ear2._xscale = ear2._yscale = Math.random() * 150;
ear1._xscale = ear1._yscale = ear2._xscale * 1.15;
earOffset = Math.random() * 20;
ear1._y += earOffset;
ear2._y += earOffset;
eyes._y += Math.random() * 20;
eyes._yscale = Math.random() * 50 + 75;
mouth._xscale = Math.random() * 50 + 50;
mouth._y = Math.random() * (eyes._y + 20) - 10;
targetMouthScale = mouth._yscale = Math.random() * 200 - 100;
body._xscale = Math.random() * 75 + 75;
fur._xscale = fur._yscale = Math.random() * 100 + 25;
if(_parent.curPropNum != 16 && Math.random() * 20 < 1)
{
   id = "hit";
   funcName = "enemyHit";
   hitSpin = -6;
   hitVSpeed = -10;
   hitSpeed = 10;
   comicSound = "chomp";
   body.nextFrame();
   mouth._visible = false;
   eyes._visible = false;
   ear1._visible = false;
   ear2._visible = false;
   isMonster = true;
}
this.onEnterFrame = function()
{
   this._x += speed;
   if(currentHit != null)
   {
      ground = currentHit._y + (this._x - currentHit._x) * Math.tan(currentHit._rotation * 3.141592653589793 / 180);
   }
   if(this._y + vSpeed < ground - 15)
   {
      if(vSpeed + vAccel < 30)
      {
         vSpeed += vAccel;
      }
      this._y += vSpeed;
   }
   else
   {
      this._y = ground;
      vSpeed = 0;
      speed *= drag;
      jumping = false;
   }
   if(Math.abs(speed) < 0.1)
   {
      speed = 0;
   }
   if(speed < 0)
   {
      dir = 1;
   }
   else if(speed > 0)
   {
      dir = -1;
   }
   if(this._x < _parent.leftLimit)
   {
      this._x = _parent.leftLimit;
   }
   else if(this._x > _parent.rightLimit)
   {
      this._x = _parent.rightLimit;
   }
   this._rotation += (- speed - this._rotation) / 2;
   this._yscale += Math.abs(this.vSpeed * 0.5);
   aStretch = (baseScale - this._yscale) / 5;
   vStretch += aStretch;
   vStretch *= dampStretch;
   this._yscale += vStretch;
   this._xscale = dir * (baseScale * 2 - this._yscale);
   if(!jumping)
   {
      if(isTreasure && Math.abs(_parent.char._x - this._x) < 150)
      {
         jumping = true;
         this.speed = (2 * (this._x > _parent.char._x) - 1) * 15;
         this.vSpeed = Math.random() * -2 - 20;
      }
      else if(Math.random() * 90 < 1)
      {
         jumping = true;
         this.speed = Math.random() * 20 - 10;
         this.vSpeed = Math.random() * -10 - 15;
      }
      else if(Math.abs(_parent.char._x - this._x) < 150 && Math.random() * 10 < 1)
      {
         targetMouthScale = 100;
         jumping = true;
         this.speed = (2 * (this._x > _parent.char._x) - 1) * 10;
         if(isMonster && Math.random() < 0.8)
         {
            this.speed *= -1;
         }
         this.vSpeed = Math.random() * -2 - 15;
      }
      if(this._x <= _parent.leftLimit)
      {
         jumping = true;
         this.speed = 10;
         this.vSpeed = Math.random() * -2 - 15;
      }
      else if(this._x >= _parent.rightLimit)
      {
         jumping = true;
         this.speed = -10;
         this.vSpeed = Math.random() * -2 - 15;
      }
   }
   if(Math.random() * 90 < 1)
   {
      targetMouthScale = Math.random() * 200 - 100;
   }
   mouth._yscale += (targetMouthScale - mouth._yscale) / 4;
   hitTests();
   if(isTreasure && _parent.char.avatar.hit.hitTest(hit))
   {
      _root.propsTray.gold += 100;
      _root.char.avatar.FunBrain_so.data.UGC_gold = _root.propsTray.gold;
      delete this.onEnterFrame;
      this.removeMovieClip();
   }
};
