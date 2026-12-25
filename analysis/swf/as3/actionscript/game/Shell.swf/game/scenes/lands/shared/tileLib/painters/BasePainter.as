package game.scenes.lands.shared.tileLib.painters
{
   public class BasePainter
   {
      
      protected var renderContext:RenderContext;
      
      protected var _drawHits:Boolean = false;
      
      public function BasePainter(rc:RenderContext = null)
      {
         super();
         this.setRenderContext(rc);
      }
      
      public function setRenderContext(rc:RenderContext) : void
      {
         this.renderContext = rc;
      }
      
      public function set drawHits(b:Boolean) : void
      {
         this._drawHits = b;
      }
   }
}

