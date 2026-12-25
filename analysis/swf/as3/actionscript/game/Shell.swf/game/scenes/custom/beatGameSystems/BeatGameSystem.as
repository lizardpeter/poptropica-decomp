package game.scenes.custom.beatGameSystems
{
   import ash.core.Node;
   import flash.display.Bitmap;
   import flash.display.MovieClip;
   import flash.utils.getTimer;
   import game.scenes.custom.BeatGamePower;
   import game.systems.GameSystem;
   
   public class BeatGameSystem extends GameSystem
   {
      
      private var _threshold:Number = 640;
      
      private var _startTime:Number = getTimer();
      
      private var _secs:Number = 0;
      
      private var _droppers:Array = [];
      
      private var _game:BeatGamePower;
      
      private var _notes:Array;
      
      private var _gameClip:MovieClip;
      
      private var _targetY:Number;
      
      private var _finalY:Number;
      
      public function BeatGameSystem(game:BeatGamePower, notes:Array)
      {
         var i:int = 0;
         var note:Array = null;
         var j:int = 0;
         _game = game;
         _notes = notes;
         _gameClip = game.screen;
         _targetY = game.targetY;
         _finalY = game.targetY;
         for(i = notes.length - 1; i != -1; )
         {
            note = notes[i];
            for(j = note.length - 1; j != -1; )
            {
               if(note[j] < _threshold)
               {
                  createDrop(i,_targetY - note[j]);
                  note.splice(j,1);
               }
               j--;
            }
            i--;
         }
         super(Node,updateNode);
      }
      
      private function createDrop(noteNum:int, y:Number) : void
      {
         var drop:Object = null;
         var bmp:Bitmap = null;
         var dropper:Object = null;
         if(_game.playing)
         {
            drop = _game.bitmaps[noteNum];
            if(drop)
            {
               bmp = new Bitmap(drop.bd);
               bmp = Bitmap(_gameClip.addChild(bmp));
               bmp.x = drop.x;
               bmp.y = y;
               dropper = {
                  "num":noteNum,
                  "bm":bmp,
                  "startY":y,
                  "currY":y
               };
               _droppers.push(dropper);
               _gameClip.swapChildren(bmp,_gameClip.border);
            }
         }
      }
      
      public function checkDrum(num:int, overlap:Number) : Boolean
      {
         var i:int = 0;
         var dropper:Object = null;
         for(i = _droppers.length - 1; i != -1; )
         {
            dropper = _droppers[i];
            if(dropper.num == num && _finalY - dropper.currY < overlap)
            {
               _gameClip.removeChild(dropper.bm);
               _droppers.splice(i,1);
               return true;
            }
            i--;
         }
         return false;
      }
      
      private function updateNode(node:Node, eTime:Number) : void
      {
         var currTime:Number = NaN;
         var scale:Number = NaN;
         var elapsedTime:Number = NaN;
         var distance:Number = NaN;
         var i:int = 0;
         var note:Array = null;
         var j:int = 0;
         var dropper:Object = null;
         if(_game.playing)
         {
            currTime = getTimer();
            if(_game.largeDrop)
            {
               scale = _game._buttonScale * (1 - (currTime - _game.largeDrop.start) / _game.largeDrop.time);
               if(scale < 1)
               {
                  scale = 1;
               }
               _game.largeDrop.scaleX = _game.largeDrop.scaleY = scale;
               _game.largeDrop.x = _game.largeDrop.centerX - _game.largeDrop.width / 2;
               _game.largeDrop.y = _game.largeDrop.centerY - _game.largeDrop.height / 2;
               if(scale == 1)
               {
                  _game.largeDrop = null;
               }
            }
            elapsedTime = currTime - _startTime;
            if(elapsedTime >= _game._timeout * 1000)
            {
               _game.endGame();
               return;
            }
            if(_gameClip.meter)
            {
               _gameClip.meter.bar.height = _game.barLength * elapsedTime / _game._timeout / 1000;
            }
            distance = _game._speed * elapsedTime / 1000;
            for(i = _notes.length - 1; i != -1; )
            {
               note = _notes[i];
               for(j = note.length - 1; j != -1; )
               {
                  if(note[j] < _threshold)
                  {
                     createDrop(i,_targetY - note[j] - distance);
                     note.splice(j,1);
                  }
                  j--;
               }
               i--;
            }
            _targetY = _finalY + distance;
            _threshold = 640 + distance;
            for(i = _droppers.length - 1; i != -1; )
            {
               dropper = _droppers[i];
               dropper.currY = dropper.startY + distance;
               dropper.bm.y = dropper.currY;
               if(dropper.currY >= _finalY)
               {
                  _gameClip.removeChild(dropper.bm);
                  _game.missHit();
                  _droppers.splice(i,1);
               }
               i--;
            }
         }
      }
   }
}

