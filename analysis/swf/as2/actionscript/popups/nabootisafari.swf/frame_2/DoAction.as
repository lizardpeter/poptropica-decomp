function grow()
{
   this._xscale = this._yscale += (100 - this._xscale) / 4;
   this._x += (viewX - this._x) / 4;
   this._y += (viewY - this._y) / 4;
   if(this._xscale > 99.8)
   {
      this._xscale = this._yscale = 100;
      this._x = viewX;
      this._y = viewY;
      delete this.onEnterFrame;
   }
}
function shrink()
{
   this._xscale = this._yscale += (thumbScale - this._xscale) / 4;
   this._x += (this.startX - this._x) / 4;
   this._y += (this.startY - this._y) / 4;
   if(this._xscale < 25.2)
   {
      this._xscale = this._yscale = 25;
      this._x = this.startX;
      this._y = this.startY;
      delete this.onEnterFrame;
   }
}
stop();
photoDepth = 0;
row = 0;
col = 0;
thumbScale = 37.5;
w = 320 * thumbScale / 100;
h = 240 * thumbScale / 100;
var curPhoto;
viewX = 160;
viewY = 20;
photosTaken = false;
overlay.swapDepths(50000);
bg.onRollOver = function()
{
};
btnClose.onRelease = function()
{
   overlay.onRollOver = function()
   {
      _root.pointer.gotoAndStop("loading");
   };
   overlay.onEnterFrame = function()
   {
      this._alpha += 4;
      if(this._alpha >= 100)
      {
         nextFrame();
         this.onEnterFrame = function()
         {
            this._alpha -= 2;
            if(this._alpha <= 0)
            {
               if(!_root.camera.scene.char.avatar.checkItem(85))
               {
                  if(gotGiraffe && gotBird && gotZebra && gotCrocodile && gotLion && gotGazelle && gotElephant)
                  {
                     _root.camera.scene.win();
                  }
                  else
                  {
                     _root.camera.scene.lose();
                  }
               }
               _root.unPauseGame();
               _root.popupClip.removeMovieClip();
            }
         };
      }
   };
};
btnClose.onRollOver = _root.useArrow;
btnZoomIn.onPress = function()
{
   camera.onEnterFrame = function()
   {
      if(this._xscale < 280)
      {
         this._xscale = this._yscale *= 1.05;
      }
      else
      {
         this._xscale = this._yscale = 280;
      }
   };
};
btnZoomIn.onRelease = btnZoomIn.onReleaseOutside = function()
{
   delete camera.onEnterFrame;
};
btnZoomOut.onPress = function()
{
   camera.onEnterFrame = function()
   {
      if(this._xscale > 100)
      {
         this._xscale = this._yscale *= 0.95;
      }
      else
      {
         this._xscale = this._yscale = 100;
      }
   };
};
btnZoomOut.onRelease = btnZoomIn.onReleaseOutside = function()
{
   delete camera.onEnterFrame;
};
camera.scene.onPress = function()
{
   sndCamera.play();
   photoFlash._alpha = 0;
   photoFlash.onEnterFrame = function()
   {
      this._alpha += 50;
      if(this._alpha >= 100)
      {
         this.onEnterFrame = function()
         {
            this._alpha -= 20;
            if(this._alpha <= 0)
            {
               delete this.onEnterFrame;
            }
         };
      }
   };
   var _loc2_ = new flash.geom.Matrix();
   var _loc3_ = new flash.display.BitmapData(320,240,false,4294967295);
   photoDepth++;
   col++;
   if(col > 4)
   {
      col = 1;
      row++;
   }
   photo = attachMovie("Photo","photo" + photoDepth,photoDepth);
   photo.attachBitmap(_loc3_,0,"never",false);
   photo.sX = camera._xscale / 100;
   photo.sY = camera._yscale / 100;
   _loc2_.translate(160 / photo.sX,120 / photo.sY);
   _loc2_.scale(photo.sX,photo.sY);
   _loc3_.draw(camera,_loc2_);
   photo._xscale = photo._yscale = thumbScale;
   photo._x = photo.startX = 80 + w * (col - 1);
   photo._y = photo.startY = 270 + h * row;
   photo.onPress = function()
   {
      if(curPhoto != this && photosTaken)
      {
         curPhoto.onEnterFrame = shrink;
         this.onEnterFrame = grow;
         curPhoto = this;
         if(clickPhoto._visible)
         {
            clickPhoto.onEnterFrame = function()
            {
               if(this._alpha > 0)
               {
                  this._alpha -= 20;
               }
               else
               {
                  delete this.onEnterFrame;
                  this._visible = false;
               }
            };
         }
      }
   };
   if(photoDepth == 8)
   {
      photosTaken = true;
      delete camera.scene.onPress;
      camera.scene.onEnterFrame = crosshairs.onEnterFrame = function()
      {
         if(this._alpha > 0)
         {
            this._alpha = btnZoomIn._alpha = btnZoomOut._alpha -= 10;
         }
         else
         {
            this._visible = btnZoomIn._visible = btnZoomOut._visible = false;
            delete this.onEnterFrame;
         }
      };
   }
   if(crosshairs.hitTest(camera.scene.a2.giraffe.hit1) && crosshairs.hitTest(camera.scene.a2.giraffe.hit2) && crosshairs.hitTest(camera.scene.a2.giraffe.hit3))
   {
      photo.border.gotoAndStop("giraffe");
      gotGiraffe = true;
   }
   if(crosshairs.hitTest(camera.scene.a2.bird.hit1) && crosshairs.hitTest(camera.scene.a2.bird.hit2) && crosshairs.hitTest(camera.scene.a2.bird.hit3))
   {
      photo.border.gotoAndStop("bird");
      gotBird = true;
   }
   if(crosshairs.hitTest(camera.scene.a2.zebra.hit1) && crosshairs.hitTest(camera.scene.a2.zebra.hit2) && crosshairs.hitTest(camera.scene.a2.zebra.hit3) && camera.scene.a2.zebra._x > -450)
   {
      photo.border.gotoAndStop("zebra");
      gotZebra = true;
   }
   if(crosshairs.hitTest(camera.scene.a2.crocodile.hit1) && crosshairs.hitTest(camera.scene.a2.crocodile.hit2) && crosshairs.hitTest(camera.scene.a2.crocodile.hit3) && camera.scene.a2.crocodile._y < 425)
   {
      photo.border.gotoAndStop("crocodile");
      gotCrocodile = true;
   }
   if(crosshairs.hitTest(camera.scene.a1.lion.hit1) && crosshairs.hitTest(camera.scene.a1.lion.hit2) && crosshairs.hitTest(camera.scene.a1.lion.hit3) && camera.scene.a1.lion._x < -1100)
   {
      photo.border.gotoAndStop("lion");
      gotLion = true;
   }
   if(crosshairs.hitTest(camera.scene.a1.gazelle.hit1) && crosshairs.hitTest(camera.scene.a1.gazelle.hit2) && crosshairs.hitTest(camera.scene.a1.gazelle.hit3))
   {
      photo.border.gotoAndStop("gazelle");
      gotGazelle = true;
   }
   if(crosshairs.hitTest(camera.scene.a3.elephant.hit1) && crosshairs.hitTest(camera.scene.a3.elephant.hit2) && crosshairs.hitTest(camera.scene.a3.elephant.hit3) && camera.scene.a3.elephant._x < 0)
   {
      photo.border.gotoAndStop("elephant");
      gotElephant = true;
   }
};
