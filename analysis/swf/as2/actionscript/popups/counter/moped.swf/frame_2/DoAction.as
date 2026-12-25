function init()
{
   char.avatar.gotoAndPlay("ride");
   char1.avatar.gotoAndPlay("ride");
   START_X = bike._x;
   bike.swapDepths(R_DEPTH);
   bike.oldY = bike._y - road._y;
   badguy.swapDepths(R_DEPTH + 1);
   badguy.goal = badguy._y;
   badguy.vx = 20;
   badguy.vy = 0;
   Cycle.User = this;
   objs = new Array();
   scenery = new Array();
   v_scroll = 0;
   ax = 0;
   initWalk();
   mkTree();
   initSky();
   gStatus.RATE = gStatus._width / MAX_D;
   gStatus.len = gStatus._width;
   gStatus.char._x = gStatus.len;
   gStatus.onEnterFrame = doStatus;
   gStatus.swapDepths(900000);
   sky.onEnterFrame = doBG;
   this.onEnterFrame = doUpdate;
   _root.popupBack.bg.onRollOver = function()
   {
      _root.pointer.gotoAndStop("target");
   };
}
function doUpdate()
{
   var _loc1_ = _ymouse;
   if(_loc1_ < sidewalk._y)
   {
      _loc1_ = sidewalk._y;
   }
   if(control == true)
   {
      bike._x += (START_X - bike._x) / 8;
      bike.vy = (_loc1_ - bike._y) / 8;
      if(bike.vy > 26)
      {
         bike.vy = 26;
      }
      bike._y += bike.vy;
      _loc1_ = bike._y - road._y;
      if(_loc1_ * bike.oldY < 0)
      {
         bike.shock(-8);
      }
      bike.oldY = _loc1_;
   }
   else
   {
      bike.vy *= 0.9;
      bike._y += bike.vy;
   }
   doAI();
   if(disabled != true)
   {
      if(v_scroll < 10)
      {
         ax = 0.8;
      }
      else
      {
         ax = 0.2;
      }
      v_scroll += ax;
      if(v_scroll > MAX_V)
      {
         v_scroll = MAX_V;
      }
      bike.vx = v_scroll;
   }
   dtot += bike.vx;
   if(dtot >= MAX_D)
   {
      doWin();
      return undefined;
   }
   if(dtot >= objd)
   {
      objd = dtot + 800 + 120 * Math.random();
      makeItems();
   }
   else
   {
      makeSmoke(badguy);
      makeSmoke(bike);
      delItem();
   }
   if(jumping == false)
   {
      bike.swapDepths(Math.floor(R_DEPTH + 1000 * bike._y));
      bike._yscale = bike._xscale = 90 + 10 * (bike._y - sidewalk._y) / (stageHeight - sidewalk._y);
      testHits();
   }
}
function doStatus()
{
   var _loc2_ = bike._x - badguy._x;
   this.char._x = this.len - this.RATE * dtot;
   this.npc._x = this.len - this.RATE * (dtot + _loc2_);
}
function makeItems()
{
   var _loc1_ = Math.random();
   if(_loc1_ < 0.6)
   {
      doRoad();
   }
   else
   {
      doWalk();
   }
   doGrass();
}
function mkGround(sym, back, f)
{
   var _loc2_ = this.attachMovie(sym,"obj" + objCount++,objCount);
   if(_loc2_._totalframes > 1)
   {
      _loc2_.gotoAndStop(Math.floor(_loc2_._totalframes * Math.random()) + 1);
   }
   _loc2_._y = back._y + (back._height - _loc2_._height) * Math.random();
   _loc2_._x = - _loc2_._width;
   _loc2_.swapDepths(Math.floor(G_DEPTH + _loc2_._x + 1000 * _loc2_._y));
   if(f != null)
   {
      _loc2_.onHit = f;
      _loc2_.objType = G_OBJ;
      objs.unshift(_loc2_);
   }
   else
   {
      scenery.unshift(_loc2_);
   }
   if(back == grass)
   {
      _loc2_.onEnterFrame = gScroll;
   }
   else
   {
      _loc2_.onEnterFrame = doScroll;
   }
}
function delItem()
{
   var _loc1_ = objs.length - 1;
   var _loc2_ = stageWidth + 200;
   if(objs[_loc1_]._x > _loc2_)
   {
      objs.pop().removeMovieClip();
   }
   _loc1_ = scenery.length - 1;
   if(scenery[_loc1_]._x > _loc2_)
   {
      scenery.pop().removeMovieClip();
   }
}
function mkObject(sym, back, f)
{
   var _loc2_ = this.attachMovie(sym,"obj" + objCount++,objCount);
   if(_loc2_._totalframes > 1)
   {
      _loc2_.gotoAndStop(Math.floor(_loc2_._totalframes * Math.random()) + 1);
   }
   _loc2_._y = back._y + back._height * Math.random();
   _loc2_._x = - _loc2_._width;
   var _loc3_ = this.createEmptyMovieClip("bm" + objCount,R_DEPTH + _loc2_._x + 1000 * _loc2_._y);
   doBitmap(_loc2_,_loc3_);
   if(f != null)
   {
      _loc3_.onHit = f;
      _loc3_.objType = R_OBJ;
      objs.unshift(_loc3_);
   }
   else
   {
      scenery.unshift(_loc3_);
   }
   if(back == grass)
   {
      _loc3_.onEnterFrame = gScroll;
   }
   else
   {
      _loc3_.onEnterFrame = doScroll;
   }
}
function mkMime(back)
{
   mime.used = true;
   mime._y = back._y + back._height * Math.random();
   mime._x = - mime._width;
   mime._yscale = mime._xscale = 90 + 10 * (mime._y - sidewalk._y) / (stageHeight - sidewalk._y);
   mime.swapDepths(R_DEPTH + mime._x + 1000 * mime._y);
   mime.action(MimeActs[Math.floor(Math.random() * MimeActs.length)]);
   mime.onEnterFrame = doMime;
}
function doMime()
{
   this._x += v_scroll;
   if(mime.hitTest(bike.h1))
   {
      if(bike._y > mime._y + 4 || bike._y < mime._y - 10)
      {
         return undefined;
      }
      hitMime(this);
   }
   else if(mime._x > 800)
   {
      resetMime();
   }
}
function resetMime()
{
   mime._x = -1000;
   mime.action("stand");
   mime.used = false;
   delete mime.onEnterFrame;
}
function hitMime(mc)
{
   mime.action("dizzy");
   bike._x = mc._x + mc._width + bike._width / 2 + 6;
   v_scroll = bike._vx = -0.5 * v_scroll;
   bike.bounce(bike.w1,10);
   bike.bounce(bike.w2,-16);
   if(rec_id == -1)
   {
      control = false;
      rec_id = setInterval(this,"recover",200);
   }
}
function initWalk()
{
   var _loc1_;
   var _loc2_ = stageWidth;
   do
   {
      _loc2_ -= 260;
      _loc1_ = sidewalk.attachMovie("Line","l" + lines,lines++);
      _loc1_._x = _loc2_;
      _loc1_.onEnterFrame = doScroll;
      scenery.unshift(_loc1_);
   }
   while(_loc1_._x > 260);
   sidewalk.prevLine = _loc1_;
   sidewalk.onEnterFrame = makeLines;
}
function initSky()
{
   var _loc2_ = -100;
   var _loc1_;
   do
   {
      _loc1_ = sky.attachMovie("Building","b" + bgCount++,bgCount);
      _loc1_.gotoAndStop(Math.floor(_loc1_._totalframes * Math.random()) + 1);
      _loc1_._y = grass._y;
      _loc1_._x = _loc2_;
      scenery.unshift(_loc1_);
      _loc1_.onEnterFrame = bgScroll;
      _loc2_ += _loc1_._width + 40 + 100 * Math.random();
   }
   while(_loc2_ < stageWidth);
   prevBuild = _loc1_;
}
function makeLines()
{
   var _loc2_;
   if(this.prevLine._x >= 260)
   {
      _loc2_ = this.attachMovie("Line","l" + lines,lines++);
      _loc2_.onEnterFrame = doScroll;
      this.prevLine = _loc2_;
      scenery.unshift(_loc2_);
   }
}
function doRoad()
{
   var _loc1_ = Math.random();
   if(_loc1_ < 0.1)
   {
      mkGround("Hole",road,doHole);
   }
   else if(_loc1_ < 0.3)
   {
      mkGround("Dirt",road,doDirt);
   }
   else if(_loc1_ < 0.6)
   {
      mkObject("Jump",road,doJump);
   }
   else if(_loc1_ < 0.7)
   {
      mkGround("Oil",road,doOil);
   }
   else if(_loc1_ < 0.8)
   {
      mkObject("Barrel",road,doBlock);
   }
   else
   {
      mkGround("Spots",road);
   }
   doDodge(objs[0]);
}
function doWalk()
{
   var _loc1_ = Math.random();
   if(_loc1_ < 0.15)
   {
      mkObject("Box",sidewalk,doBlock);
   }
   else if(_loc1_ < 0.25)
   {
      mkObject("Barrel",sidewalk,doBlock);
   }
   else if(_loc1_ < 0.45)
   {
      mkObject("Jump",sidewalk,doJump);
   }
   else if(_loc1_ < 0.5)
   {
      mkObject("Hydrant",sidewalk,doBlock);
   }
   else if(_loc1_ < 0.7)
   {
      if(mime.used == false)
      {
         mkMime(sidewalk);
      }
   }
   else
   {
      mkGround("Spots",sidewalk);
   }
   if(mc != null)
   {
      doDodge(objs[0]);
   }
}
function testHits()
{
   var _loc4_ = objs.length;
   var _loc3_;
   var _loc2_ = 0;
   while(_loc2_ < _loc4_)
   {
      _loc3_ = objs[_loc2_];
      if(_loc3_.hitTest(bike.h1))
      {
         _loc3_.onHit.call(this,_loc3_,bike.w1);
         break;
      }
      _loc2_ = _loc2_ + 1;
   }
}
function doJump(mc, w)
{
   var _loc5_ = mc._y + mc._height;
   var _loc6_ = mc._x + mc._width;
   var _loc4_ = bike._x + w._x;
   if(Math.abs(_loc5_ - bike._y) > 16)
   {
      return undefined;
   }
   var _loc3_ = _loc6_ - _loc4_;
   if(_loc3_ > 0 && _loc3_ < 16)
   {
      return undefined;
   }
   delete mc.onHit;
   bike.vy = 0;
   this.control = false;
   this.disable = true;
   bike.oil._visible = false;
   jumping = true;
   bike.doJump(mc,_loc3_);
}
function jumpDone()
{
   this.control = true;
   this.disable = false;
   this.jumping = false;
   bike.shock(-10);
}
function doHole(mc, w)
{
   if(mc.hit.hitTest(bike.h1) == false)
   {
      return undefined;
   }
   delete mc.onHit;
   if(v_scroll <= 18)
   {
      bike.bounce(bike.w1,6);
      bike.bounce(bike.w2,-6);
      bike.vx = v_scroll *= 0.6;
      return undefined;
   }
   doLose();
   bike.doHole(w);
}
function doDirt(mc, w)
{
   bike.doRumble();
   v_scroll *= 0.4;
   delete mc.onHit;
}
function doOil(mc, w)
{
   bike.doSlip();
   oilLine();
   disabled = true;
   control = false;
}
function doBlock(mc, w)
{
   var _loc3_ = mc._y + mc._height - bike._y;
   if(_loc3_ < -2 || _loc3_ > 16)
   {
      return undefined;
   }
   bike._x = mc._x + mc._width + bike._width / 2 + 6;
   v_scroll = bike._vx = -0.5 * v_scroll;
   bike.bounce(bike.w1,10);
   bike.bounce(bike.w2,-16);
   if(rec_id == -1)
   {
      control = false;
      rec_id = setInterval(this,"recover",200);
   }
}
function doGrass()
{
   var _loc1_ = Math.random();
   if(_loc1_ < 0.4)
   {
      mkObject("Tree",grass);
   }
   else if(_loc1_ < 0.7)
   {
      mkObject("Bush",grass);
   }
   else if(_loc1_ < 0.75)
   {
      mkObject("Bench",grass);
   }
   else
   {
      mkObject("Shrub",grass);
   }
}
function doScroll()
{
   this._x += v_scroll;
}
function gScroll()
{
   this._x += 0.7 * v_scroll;
}
function bgScroll()
{
   this._x += 0.5 * v_scroll;
}
function doBG()
{
   if(prevTree._x > 0)
   {
      if(Math.random() < 0.04)
      {
         mkTree();
         return undefined;
      }
   }
   if(prevBuild._x < 0)
   {
      return undefined;
   }
   if(Math.random() < 0.12)
   {
      mkBuilding();
   }
}
function makeSmoke(moped)
{
   function puff()
   {
      this._x += this.vx;
      this.vx *= 0.8;
      this._y -= 1.2;
      this._xscale = this._yscale += 8;
      this._alpha -= 7;
      if(this._alpha <= 10)
      {
         this.removeMovieClip();
      }
   }
   var _loc3_ = moped.body;
   var _loc4_ = moped.getNextHighestDepth();
   var _loc2_ = moped.attachMovie("Smoke","s" + _loc4_,_loc4_);
   _loc2_._x = _loc3_._x + _loc3_._width / 2;
   _loc2_._y = _loc3_._y;
   _loc2_.vx = v_scroll / 2 - 2 * Math.random();
   _loc2_._xscale = _loc2_._yscale = 20 + 40 * Math.random();
   _loc2_._alpha = 40;
   _loc2_._rotation = 180 * Math.random();
   _loc2_.onEnterFrame = puff;
}
function mkTree()
{
   var _loc1_ = sky.attachMovie("BackTree","t" + bgCount,1);
   _loc1_.gotoAndStop(Math.floor(_loc1_._totalframes * Math.random()) + 1);
   _loc1_._y = grass._y + 2;
   _loc1_._x = - _loc1_._width;
   var _loc2_ = sky.createEmptyMovieClip("bm" + bgCount,10000 + bgCount++);
   doBitmap(_loc1_,_loc2_);
   prevTree = _loc2_;
   _loc2_.onEnterFrame = bgScroll;
   scenery.unshift(_loc2_);
}
function mkBuilding()
{
   var _loc1_ = sky.attachMovie("Building","b" + bgCount,1);
   _loc1_.gotoAndStop(Math.floor(_loc1_._totalframes * Math.random()) + 1);
   _loc1_._y = grass._y - 1;
   _loc1_._x = - _loc1_._width;
   var _loc2_ = sky.createEmptyMovieClip("bm" + bgCount,bgCount++);
   doBitmap(_loc1_,_loc2_);
   prevBuild = _loc2_;
   _loc2_.onEnterFrame = bgScroll;
   scenery.unshift(_loc2_);
}
function recover()
{
   clearInterval(rec_id);
   rec_id = -1;
   disabled = false;
   control = true;
}
function oilLine()
{
   function fadeIn()
   {
      this._alpha += 8;
      if(this._alpha >= 100)
      {
         this.onEnterFrame = fadeOut;
      }
   }
   function fadeOut()
   {
      this._alpha -= 2;
      if(this._alpha <= 0)
      {
         delete this.onEnterFrame;
         this._visible = false;
         if(rec_id == -1)
         {
            disabled = false;
            control = true;
         }
      }
   }
   var _loc2_ = bike.oil;
   _loc2_._alpha = 0;
   _loc2_._visible = true;
   _loc2_.onEnterFrame = fadeIn;
}
function doAI()
{
   badguy._y += badguy.vy + (badguy.goal - badguy._y) / 8;
   badguy.vy *= 0.9;
   if(badguy._y <= sidewalk._y)
   {
      badguy._y = sidewalk._y + 1;
   }
   else if(badguy._y >= 480)
   {
      badguy._y = 479;
   }
   badguy.swapDepths(R_DEPTH + badguy._x + 1000 * badguy._y);
   badguy._yscale = badguy._xscale = 90 + 10 * (badguy._y - sidewalk._y) / (stageHeight - sidewalk._y);
   var _loc1_ = START_X - badguy._x;
   if(_loc1_ > 3000)
   {
      doLose();
   }
   else if(_loc1_ > 350)
   {
      if(badguy.vx > 18)
      {
         badguy.vx -= _loc1_ / 800;
      }
   }
   else if(_loc1_ < 250)
   {
      if(badguy.vx < MAX_V)
      {
         badguy.vx += 20 / _loc1_;
      }
   }
   var _loc2_ = bike._y - badguy._y;
   if(Math.abs(_loc2_) < 26)
   {
      _loc1_ = Math.abs(bike._x - badguy._x);
      if(_loc1_ < 120)
      {
         badguy.vy += - _loc2_;
         badguy._y += badguy.vy / 2;
         badguy.vx += 6;
         bike._y -= badguy.vy / 2;
         bike.shock(6);
         badguy.shock(6);
      }
      else if(_loc1_ < 146)
      {
         badguy._x -= 4;
         badguy.vx += 6;
         bike._x += 1;
         v_scroll -= 4;
         badguy.bounce(badguy.w2,6);
         bike.bounce(bike.w1,6);
      }
   }
   badguy._x += bike.vx - badguy.vx;
}
function doDodge(mc)
{
   var _loc2_;
   var _loc1_;
   if(mc.objType == R_OBJ)
   {
      _loc2_ = mc._y - 24;
      _loc1_ = mc._y;
   }
   else
   {
      _loc2_ = mc._y - 4;
      _loc1_ = mc._y + mc._height + 4;
   }
   if(badguy._y < _loc2_ || badguy._y > _loc1_)
   {
      badguy.goal = badguy.goal - 50 + 100 * Math.random();
      return undefined;
   }
   if(_loc2_ <= sidewalk._y)
   {
      badguy.goal = _loc1_;
   }
   else if(_loc1_ >= stageHeight)
   {
      badguy.goal = _loc2_;
   }
   else if(Math.random() > 0.5)
   {
      badguy.goal = _loc2_;
   }
   else
   {
      badguy.goal = _loc1_;
   }
}
function doBitmap(src, dest)
{
   var _loc3_ = new flash.display.BitmapData(src._width,src._height,true,16777215);
   dest.attachBitmap(_loc3_,1);
   var _loc5_ = new flash.geom.Matrix(1,0,0,1,0,src._height - 1);
   _loc3_.draw(src,_loc5_);
   dest._x = src._x;
   dest._y = src._y - src._height;
   var _loc4_;
   if(src.hit != null)
   {
      _loc4_ = dest.attachMovie("HitClip","hit",2);
      _loc4_._x = src.hit._x;
      _loc4_._y = dest._height + src.hit._y;
   }
   src.removeMovieClip();
}
function doLose()
{
   function fadeIn()
   {
      this._alpha += 5;
      if(this._alpha >= 100)
      {
         delete this.onEnterFrame;
      }
   }
   stopAll();
   var _loc3_ = this.attachMovie("LoseScreen","myLose",this.getNextHighestDepth());
   _loc3_._x = 326;
   _loc3_._y = 250;
   _loc3_._alpha = 0;
   _loc3_.onEnterFrame = fadeIn;
   _loc3_.btnReplay.onRelease = doReplay;
   _loc3_.btnClose.onRelease = doClose;
   _loc3_.btnReplay.onRollOver = _root.useArrow;
   _loc3_.btnClose.onRollOver = _root.useArrow;
}
function stopAll()
{
   delete this.onEnterFrame;
   delete sky.onEnterFrame;
   delete sidewalk.onEnterFrame;
   var _loc3_ = scenery.length;
   var _loc2_ = 0;
   while(_loc2_ < _loc3_)
   {
      delete scenery[_loc2_].onEnterFrame;
      _loc2_ = _loc2_ + 1;
   }
   _loc3_ = objs.length;
   _loc2_ = 0;
   while(_loc2_ < _loc3_)
   {
      delete objs[_loc2_].onEnterFrame;
      _loc2_ = _loc2_ + 1;
   }
}
function doReplay()
{
   _root.camera.scene.doReplay();
}
function doClose()
{
   _root.char.avatar.FunBrain_so.data.cf_chasingThief = false;
   _root.char.loadScene("JazzCafe",440,420);
}
function doWin()
{
   stopAll();
   _root.char.loadScene("CounterDocks",3900,960);
}
var G_DEPTH = 1000;
var R_DEPTH = 480000;
var START_X;
var MAX_D = 40000;
var MAX_V = 28;
var G_OBJ = 1;
var R_OBJ = 2;
var TRAILING = 100;
var MimeActs = ["walk","run","push","laugh","cry","proud","stomp","grief","wave","think","drink2"];
var prevTree;
var prevBuild;
var bgCount = 1;
var objCount = 1;
var objs;
var scenery;
var dtot = 0;
var objd = 0;
var v_scroll;
var ax;
var jumping = false;
var disabled = false;
var control = true;
var rec_id = -1;
var lines = 0;
init();
