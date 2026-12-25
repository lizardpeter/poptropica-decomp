function checkXmlStatus()
{
   if(!xtoInstance.beingProcessed)
   {
      delete this.onEnterFrame;
      if(xtoInstance.loadedSuccessfully)
      {
         switch(xtoInstance.getTemplateType())
         {
            case XmlTemplateObject.TEMPLATE_TYPE_SNEAK_IMAGE:
               clipLoaderInstance = new SneakPeekLoader(this,xtoInstance.getTemplateProperties(),false);
               break;
            case XmlTemplateObject.TEMPLATE_TYPE_SNEAK_VIDEO:
               clipLoaderInstance = new SneakPeekLoader(this,xtoInstance.getTemplateProperties(),true);
               break;
            default:
               clipLoaderInstance = new CreatorClipLoader(this,xtoInstance.getTemplateProperties(),xtoInstance.getTemplateType());
         }
         titleText = clipLoaderInstance.getTitleText();
      }
   }
}
function getTitle()
{
   return titleText;
}
function clear()
{
   if(xtoInstance.loadedSuccessfully)
   {
      switch(xtoInstance.getTemplateType())
      {
         case XmlTemplateObject.TEMPLATE_TYPE_SNEAK_VIDEO:
            SneakPeekLoader(clipLoaderInstance).stopVideo();
            break;
         case XmlTemplateObject.TEMPLATE_TYPE_CREATOR_CLIP_CHECKTHISOUT:
            CreatorClipLoader(clipLoaderInstance).stopVideo();
         default:
            return;
      }
   }
}
var titleText = "Clip Not Loaded";
var clipLoaderInstance;
var xtoInstance = new XmlTemplateObject(this.data,this);
this.onEnterFrame = mx.utils.Delegate.create(this,checkXmlStatus);
