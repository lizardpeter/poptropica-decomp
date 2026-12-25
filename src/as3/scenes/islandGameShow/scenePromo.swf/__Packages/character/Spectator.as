class character.Spectator extends entity.MapEntity
{
   static var IDLE = "idle";
   function Spectator(container, x, y, asset, silhouette, row, isRobot) /*: 10 7 8 6 5 9 4 3 */
   {
      super(container, x, y, asset);
      this._silhouette = silhouette;
      this._row = row;
      if(isRobot == undefined)
      {
         isRobot = false;
      }
      this._robot = isRobot;
      this.display();
      this.__set__emotion("normal");
      this._headPosition = super.__get__clip().head._y;
   }
   function display()
   {
      super.display();
      if(this._silhouette)
      {
         utils.ColorUtils.setClipColor(super.__get__clip(), 1842995);
      }
      if(this._robot)
      {
         super.__get__clip()._xscale = -100;
      }
      utils.ImageUtils.convertToBitmap(super.__get__clip().head.art);
      utils.ImageUtils.convertToBitmap(super.__get__clip().body);
      if(!this._silhouette && utils.Rnd.bool(this._row / 5))
      {
         super.__get__clip().head.face._alpha = 15 * this._row;
      }
      else
      {
         super.__get__clip().head.face._visible = false;
      }
   }
   function animate(state) /*: 8 7 */
   {
      switch(state)
      {
         case character.Spectator.IDLE:
            if(!com.greensock.TweenMax.isTweening(super.__get__clip().head))
            {
               if(this._emotion != "normal")
               {
                  com.greensock.TweenMax.to(super.__get__clip().head, 0.15, {delay: utils.Utils.getRandomNumber(0, 1), _y: this._headPosition + 6, yoyo: true, repeat: 9});
               }
               else
               {
                  com.greensock.TweenMax.to(super.__get__clip().head, 0.35, {delay: utils.Utils.getRandomNumber(0, 0.5), _y: this._headPosition + 2, yoyo: true, repeat: 3});
               }
            }
            break;
      }
   }
   function set emotion(emotion)
   {
      this._emotion = emotion;
      super.__get__clip().head.face.gotoAndStop(this._emotion);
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
