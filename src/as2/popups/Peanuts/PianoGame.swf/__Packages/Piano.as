class Piano
{
   var mTotalBlackKeys = 0;
   var mTotalWhiteKeys = 0;
   static var WHITE_KEY = "whiteKey";
   static var BLACK_KEY = "blackKey";
   var WIDTH_WHITE_KEY = 30;
   var HEIGHT_WHITE_KEY = 90;
   var WIDTH_BLACK_KEY = 20;
   var HEIGHT_BLACK_KEY = 60;
   var TOTAL_WHITE_KEYS = 14;
   function Piano(scope)
   {
      utils.Logger.log("Keyboard :: init : " + scope, utils.Logger.ALL);
      this.mScope = scope;
      this.mContainer = this.mScope.createEmptyMovieClip("pianoContainer", this.mScope.getNextHighestDepth());
      this.mGroup = new GroupManager();
      this.mGroup.allowElementOverwrite(true);
      mx.events.EventDispatcher.initialize(this);
   }
   function create(position)
   {
      this.mPosition = position;
      var _loc2_ = position;
      this.add(new Note("C", 0), Piano.WHITE_KEY, "1.wav", undefined, true);
      this.add(new Note("D", 0), Piano.WHITE_KEY, "3.wav", undefined, true);
      this.add(new Note("E", 0), Piano.WHITE_KEY, "5.wav", undefined, true);
      this.add(new Note("F", 0), Piano.WHITE_KEY, "6.wav", undefined, true);
      this.add(new Note("G", 0), Piano.WHITE_KEY, "8.wav", undefined, true);
      this.add(new Note("A", 0), Piano.WHITE_KEY, "10.wav", undefined, true);
      this.add(new Note("B", 0), Piano.WHITE_KEY, "12.wav", undefined, true);
      this.add(new Note("Db", 0), Piano.BLACK_KEY, "2.wav", undefined, true);
      this.add(new Note("Eb", 0), Piano.BLACK_KEY, "4.wav", undefined, true);
      this.add(new Note("Gb", 0), Piano.BLACK_KEY, "7.wav", undefined, true);
      this.add(new Note("Ab", 0), Piano.BLACK_KEY, "9.wav", undefined, true);
      this.add(new Note("Bb", 0), Piano.BLACK_KEY, "11.wav", undefined, true);
      this.add(new Note("C", 1), Piano.WHITE_KEY, "13.wav", undefined, true);
      this.add(new Note("D", 1), Piano.WHITE_KEY, "15.wav", undefined, true);
      this.add(new Note("E", 1), Piano.WHITE_KEY, "17.wav", undefined, true);
      this.add(new Note("F", 1), Piano.WHITE_KEY, "18.wav", undefined, true);
      this.add(new Note("G", 1), Piano.WHITE_KEY, "20.wav", undefined, true);
      this.add(new Note("A", 1), Piano.WHITE_KEY, "22.wav", undefined, true);
      this.add(new Note("B", 1), Piano.WHITE_KEY, "24.wav", undefined, true);
      this.add(new Note("Db", 1), Piano.BLACK_KEY, "14.wav", undefined, true);
      this.add(new Note("Eb", 1), Piano.BLACK_KEY, "16.wav", undefined, true);
      this.add(new Note("Gb", 1), Piano.BLACK_KEY, "19.wav", undefined, true);
      this.add(new Note("Ab", 1), Piano.BLACK_KEY, "21.wav", undefined, true);
      this.add(new Note("Bb", 1), Piano.BLACK_KEY, "23.wav", undefined, true);
      this.add(new Note("C", 2), Piano.WHITE_KEY, "25.wav", new flash.geom.Point(_loc2_.x, _loc2_.y));
      this.add(new Note("D", 2), Piano.WHITE_KEY, "27.wav");
      this.add(new Note("E", 2), Piano.WHITE_KEY, "29.wav");
      this.add(new Note("F", 2), Piano.WHITE_KEY, "30.wav");
      this.add(new Note("G", 2), Piano.WHITE_KEY, "32.wav");
      this.add(new Note("A", 2), Piano.WHITE_KEY, "34.wav");
      this.add(new Note("B", 2), Piano.WHITE_KEY, "36.wav");
      this.add(new Note("Db", 2), Piano.BLACK_KEY, "26.wav", new flash.geom.Point(_loc2_.x + this.WIDTH_BLACK_KEY, _loc2_.y));
      this.add(new Note("Eb", 2), Piano.BLACK_KEY, "28.wav");
      this.add(new Note("Gb", 2), Piano.BLACK_KEY, "31.wav");
      this.add(new Note("Ab", 2), Piano.BLACK_KEY, "33.wav");
      this.add(new Note("Bb", 2), Piano.BLACK_KEY, "35.wav");
      this.add(new Note("C", 3), Piano.WHITE_KEY, "37.wav");
      this.add(new Note("D", 3), Piano.WHITE_KEY, "39.wav");
      this.add(new Note("E", 3), Piano.WHITE_KEY, "41.wav");
      this.add(new Note("F", 3), Piano.WHITE_KEY, "42.wav");
      this.add(new Note("G", 3), Piano.WHITE_KEY, "44.wav");
      this.add(new Note("A", 3), Piano.WHITE_KEY, "46.wav");
      this.add(new Note("B", 3), Piano.WHITE_KEY, "48.wav");
      this.add(new Note("Db", 3), Piano.BLACK_KEY, "38.wav");
      this.add(new Note("Eb", 3), Piano.BLACK_KEY, "40.wav");
      this.add(new Note("Gb", 3), Piano.BLACK_KEY, "43.wav");
      this.add(new Note("Ab", 3), Piano.BLACK_KEY, "45.wav");
      this.add(new Note("Bb", 3), Piano.BLACK_KEY, "47.wav");
   }
   function getKey(note)
   {
      return this.mGroup.getElementByID(note.getName(), note.getOctave());
   }
   function destroy()
   {
      this.mGroup.applyToAll("destroy");
      this.mContainer.removeMovieClip();
      delete this.mContainer;
      this.mGroup.deleteAllElements();
      this.mContainer = null;
      this.mScope = null;
      this.mGroup = null;
      this.mLastWhiteKeyPosition = null;
      this.mLastBlackKeyPosition = null;
      this.mTotalBlackKeys = 0;
      this.mTotalWhiteKeys = 0;
      this.mPosition = null;
   }
   function clear()
   {
      this.mGroup.applyToAll("destroy");
      this.mContainer.removeMovieClip();
      this.mGroup.deleteAllElements();
      this.mContainer = this.mScope.createEmptyMovieClip("container", this.mScope.getNextHighestDepth());
   }
   function playKey(note)
   {
      var _loc2_ = this.mGroup.getElementByID(note.getName(), note.getOctave());
      _loc2_.autoPlay();
   }
   function add(note, type, sound, position, audioOnly) /*: 8 4 6 7 2 5 */
   {
      if(!audioOnly)
      {
         switch(type)
         {
            case Piano.BLACK_KEY:
               if(position == undefined)
               {
                  position = this.mLastBlackKeyPosition = new flash.geom.Point(this.mLastBlackKeyPosition.x + this.WIDTH_BLACK_KEY * 1.5, this.mLastBlackKeyPosition.y);
               }
               else
               {
                  this.mLastBlackKeyPosition = position;
               }
               if(this.mTotalBlackKeys == 2 || this.mTotalBlackKeys == 5 || this.mTotalBlackKeys == 7 || this.mTotalBlackKeys == 10 || this.mTotalBlackKeys == 12 || this.mTotalBlackKeys == 15 || this.mTotalBlackKeys == 17 || this.mTotalBlackKeys == 20 || this.mTotalBlackKeys == 22 || this.mTotalBlackKeys == 25 || this.mTotalBlackKeys == 27 || this.mTotalBlackKeys == 30 || this.mTotalBlackKeys == 32 || this.mTotalBlackKeys == 35 || this.mTotalBlackKeys == 37 || this.mTotalBlackKeys == 40 || this.mTotalBlackKeys == 42 || this.mTotalBlackKeys == 45 || this.mTotalBlackKeys == 47 || this.mTotalBlackKeys == 50)
               {
                  this.mLastBlackKeyPosition.x += this.WIDTH_BLACK_KEY * 1.5;
               }
               this.mTotalBlackKeys++;
               break;
            case Piano.WHITE_KEY:
               if(position == undefined)
               {
                  position = this.mLastWhiteKeyPosition = new flash.geom.Point(this.mLastWhiteKeyPosition.x + this.WIDTH_WHITE_KEY, this.mLastWhiteKeyPosition.y);
               }
               else
               {
                  this.mLastWhiteKeyPosition = position;
               }
               this.mTotalWhiteKeys++;
               break;
         }
      }
      var _loc3_ = new PianoKey(this.mContainer, note, type, sound, position);
      _loc3_.create(audioOnly);
      _loc3_.addEventListener("KeyPressed", Delegate.create(this, this.keyPressedEvent));
      this.mGroup.addElement(_loc3_, note.getName(), note.getOctave());
      return _loc3_;
   }
   function getClip()
   {
      return this.mContainer;
   }
   function getPosition()
   {
      return this.mPosition;
   }
   function getWidth()
   {
      return this.TOTAL_WHITE_KEYS * this.WIDTH_WHITE_KEY;
   }
   function getHeight()
   {
      return this.HEIGHT_WHITE_KEY;
   }
   function keyPressedEvent(event) /*: 5 4 */
   {
      this.dispatchEvent({type: "KeyPressed", note: event.note});
   }
}
