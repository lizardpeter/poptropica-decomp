function loadBackdrop()
{
   onEnterFrame = function()
   {
      var _loc3_;
      var _loc2_;
      if(_parent.char.loadingFinished)
      {
         delete onEnterFrame;
         if(_parent.char.avatar.checkEvent("train_caughtTesla"))
         {
            backdropNum = 3;
         }
         else if(_parent.char.avatar.checkEvent("train_startedInvestigation"))
         {
            backdropNum = 2;
         }
         else
         {
            backdropNum = 1;
         }
         createEmptyMovieClip("bdMovingVector",getNextHighestDepth());
         _loc3_ = new MovieClipLoader();
         _loc2_ = new Object();
         _loc2_.onLoadInit = function()
         {
            startWait();
         };
         _loc3_.addListener(_loc2_);
         _loc3_.loadClip("scenes/islandTrain/assets/backdrops/backdrop" + backdropNum + ".swf",bdMovingVector);
      }
   };
}
function startWait()
{
   onEnterFrame = function()
   {
      if(_root.sceneIsVisible)
      {
         delete onEnterFrame;
         setBackdrop();
      }
   };
}
function setBackdrop()
{
   bdMovingVector.sizeGuide._visible = false;
   sizeX = Math.floor(bdMovingVector.sizeGuide._width);
   sizeY = Math.floor(bdMovingVector.sizeGuide._height);
   bdMovingBMD = new flash.display.BitmapData(sizeX,sizeY,false,4294967295);
   bdMovingBMD.draw(bdMovingVector);
   numLoops = Math.ceil(_parent.rightLimit / sizeX);
   i = 0;
   while(i <= numLoops)
   {
      curLoop = createEmptyMovieClip("loop" + i,i);
      curLoop._x = i * sizeX;
      curLoop.attachBitmap(bdMovingBMD,1);
      i++;
   }
   removeMovieClip(bdMovingVector);
   maxTrainSpeed = 15;
   if(_parent.char.avatar.checkEvent("train_arrivedAtFair"))
   {
      trainSpeed = 0;
      holdStill = true;
   }
   else if(_parent.char.avatar.FunBrain_so.data.TrainIsMoving)
   {
      trainSpeed = maxTrainSpeed;
   }
   else
   {
      trainSpeed = 0;
      _parent.char.avatar.FunBrain_so.data.TrainIsMoving = true;
   }
   maxShakeMag = 3;
   _X = 0;
   _Y = _parent.downLimit - sizeY;
   shakeWait = 0;
   shakeMag = 0;
   shakeT = 0;
   onEnterFrame = function()
   {
      if(stopping)
      {
         lurchT += 0.07;
         _parent._x = lurchMag * Math.sin(lurchT);
         if(lurchMag > 0)
         {
            lurchMag -= 0.2;
         }
         else
         {
            lurchMag = 0;
         }
         trainSpeed -= 0.1;
         if(trainSpeed <= 0)
         {
            delete onEnterFrame;
            if(_parent.stopTrainFunction != undefined)
            {
               _parent.char.avatar.FunBrain_so.data.TrainIsMoving = false;
               _parent.stopTrainFunction();
            }
         }
      }
      else if(!holdStill && trainSpeed < maxTrainSpeed)
      {
         trainSpeed += 0.1;
      }
      _X = _X - trainSpeed;
      if(_X < - sizeX)
      {
         _X = _X + sizeX;
      }
      shakeT += 0.39269908169872414;
      _parent._y = maxShakeMag - Math.abs(shakeMag * Math.sin(shakeT));
      if(shakeMag > 0)
      {
         shakeMag -= 0.1;
      }
      else
      {
         shakeMag = 0;
      }
      shakeWait += trainSpeed / maxTrainSpeed;
      if(shakeWait > 50)
      {
         shakeWait = 0;
         shakeMag = maxShakeMag;
      }
   };
}
function stopTrain()
{
   _root.takeClick._visible = true;
   stopping = true;
   trainSpeed -= 5;
   lurchT = 0;
   lurchMag = 18;
}
