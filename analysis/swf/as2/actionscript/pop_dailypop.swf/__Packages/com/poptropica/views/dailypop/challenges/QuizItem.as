class com.poptropica.views.dailypop.challenges.QuizItem
{
   var _id;
   var _quiz_mc;
   var _thumbLoader;
   var _thumbnailPath;
   var _title;
   static var _CALLER;
   static var _ON_ITEM_CLICK_CBF;
   var _isActive = false;
   var _thumbLoadCompleted = false;
   function QuizItem(pQuizMC, pId, pTitle, qThumbPath)
   {
      this._quiz_mc = pQuizMC;
      this._id = pId;
      this._title = pTitle;
      this._thumbnailPath = qThumbPath;
      this._thumbLoader = new MovieClipLoader();
      this._thumbLoader.addListener(this);
      this._thumbLoader.loadClip(this._thumbnailPath,this._quiz_mc.canvas);
   }
   function clear()
   {
      for(var _loc2_ in this)
      {
         if(typeof this[_loc2_] == "movieclip")
         {
            MovieClip(this[_loc2_]).removeMovieClip();
         }
         else
         {
            delete this[_loc2_];
         }
      }
   }
   function activate()
   {
      if(this._quiz_mc.canvas.button_mc)
      {
         com.poptropica.util.CursorViewChanger.getInstance().addElement(this._quiz_mc.canvas.button_mc,2);
         this._quiz_mc.canvas.button_mc.onRelease = com.poptropica.util.EventDelegate.create(this,this.onItemClick);
      }
      else
      {
         this._quiz_mc.canvas.onRelease = com.poptropica.util.EventDelegate.create(this,this.onItemClick);
      }
   }
   function rollOverHandler()
   {
      this._quiz_mc.canvas.button_mc.gotoAndStop(2);
   }
   function rollOutHandler()
   {
      this._quiz_mc.canvas.button_mc.gotoAndStop(1);
   }
   function deActivate()
   {
      delete this._quiz_mc.onRelease;
   }
   function onItemClick()
   {
      ON_ITEM_CLICK_CBF.apply(CALLER,[this.id]);
   }
   function get id()
   {
      return this._id;
   }
   function get title()
   {
      return this._title;
   }
   function get quiz_mc()
   {
      return this._quiz_mc;
   }
   function get isActive()
   {
      return this._isActive;
   }
   function set isActive(value)
   {
      this._isActive = value;
      if(this._isActive && this._thumbLoadCompleted)
      {
         this.activate();
      }
      else
      {
         this.deActivate();
      }
   }
   static function get CALLER()
   {
      return _CALLER;
   }
   static function set CALLER(value)
   {
      _CALLER = value;
   }
   static function get ON_ITEM_CLICK_CBF()
   {
      return _ON_ITEM_CLICK_CBF;
   }
   static function set ON_ITEM_CLICK_CBF(value)
   {
      _ON_ITEM_CLICK_CBF = value;
   }
   function onLoadInit(target_mc)
   {
      this._quiz_mc.canvas._lockroot = true;
      this._thumbLoadCompleted = true;
      this.activate();
   }
}
