class character.Spectator extends entity.MapEntity
{
   var _emotion;
   var _headPosition;
   var _robot;
   var _row;
   var _silhouette;
   static var IDLE = "idle";
   function Spectator(container, x, y, asset, silhouette, row, isRobot)
   {
      super(container,x,y,asset);
      this._silhouette = silhouette;
      this._row = row;
      if(isRobot == undefined)
      {
         isRobot = false;
      }
      this._robot = isRobot;
      this.display();
      this.emotion = "normal";
      this._headPosition = super.clip.head._y;
   }
   function display()
   {
      super.display();
      if(this._silhouette)
      {
         utils.ColorUtils.setClipColor(super.clip,1842995);
      }
      if(this._robot)
      {
         super.clip._xscale = -100;
      }
      utils.ImageUtils.convertToBitmap(super.clip.head.art);
      utils.ImageUtils.convertToBitmap(super.clip.body);
      if(!this._silhouette && utils.Rnd.bool(this._row / 5))
      {
         super.clip.head.face._alpha = 15 * this._row;
      }
      else
      {
         super.clip.head.face._visible = false;
      }
   }
   function animate(state)
   {
      var _loc0_;
      if((_loc0_ = state) === IDLE)
      {
         if(!com.greensock.TweenMax.isTweening(super.clip.head))
         {
            if(this._emotion != "normal")
            {
               com.greensock.TweenMax.to(super.clip.head,0.15,{delay:utils.Utils.getRandomNumber(0,1),_y:this._headPosition + 6,yoyo:true,repeat:9});
            }
            else
            {
               com.greensock.TweenMax.to(super.clip.head,0.35,{delay:utils.Utils.getRandomNumber(0,0.5),_y:this._headPosition + 2,yoyo:true,repeat:3});
            }
         }
      }
   }
   function set emotion(emotion)
   {
      this._emotion = emotion;
      super.clip.head.face.gotoAndStop(this._emotion);
   }
   function get robot()
   {
      return this._robot;
   }
   function get row()
   {
      return this._row;
   }
}
