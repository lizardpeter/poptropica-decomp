class GlyphCanvas extends MovieClip
{
   var curStroke;
   var drawGlyph;
   var onPress;
   var onRelease;
   var onReleaseOutside;
   var user;
   function GlyphCanvas()
   {
      super();
      this.drawGlyph = this.attachMovie("UserGlyph","drawGlyph",1);
      this.drawGlyph._x = this.drawGlyph._y = 0;
   }
   function setUser(u)
   {
      this.user = u;
   }
   function doClear()
   {
      this.curStroke = null;
      this.drawGlyph.doClear();
   }
   function enableDraw()
   {
      this.onPress = this.startStroke;
   }
   function disableDraw()
   {
      delete this.onPress;
      delete this.onRelease;
      this.onReleaseOutside;
   }
   function startStroke()
   {
      this.onRelease = this.onReleaseOutside = this.endStroke;
      this.curStroke = this.drawGlyph.newStroke();
      this.curStroke._x = this.drawGlyph._xmouse;
      this.curStroke._y = this.drawGlyph._ymouse;
      this.curStroke.doStart();
   }
   function endStroke()
   {
      this.curStroke.doEnd();
      this.user.strokeDone(this.curStroke);
      this.curStroke = null;
   }
   function undoStroke()
   {
      this.drawGlyph.popStroke();
   }
   function getGlyph()
   {
      return this.drawGlyph;
   }
}
