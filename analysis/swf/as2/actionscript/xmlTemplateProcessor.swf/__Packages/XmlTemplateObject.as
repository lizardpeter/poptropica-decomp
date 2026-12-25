class XmlTemplateObject
{
   var _beingProcessed;
   var _loadedSuccessfully;
   var _parentContainer;
   var _templateType;
   var _xmlFile;
   var _xmlFileLocation;
   static var TEMPLATE_TYPE_SNEAK_IMAGE = "sneakImage";
   static var TEMPLATE_TYPE_SNEAK_VIDEO = "sneakVideo";
   static var TEMPLATE_TYPE_CREATOR_CLIP_VACATION = "creatorClipVacation";
   static var TEMPLATE_TYPE_CREATOR_CLIP_FUNNYTHING = "creatorClipFunnyThing";
   static var TEMPLATE_TYPE_CREATOR_CLIP_BESTGIFT = "creatorClipBestGift";
   static var TEMPLATE_TYPE_CREATOR_CLIP_CHECKTHISOUT = "creatorClipCheckThisOut";
   static var TEMPLATE_TYPE_CREATOR_CLIP_FUNNYCLASSROOM = "creatorClipFunnyClassroom";
   static var TEMPLATE_TYPE_CREATOR_CLIP_MOSTEMBARRASSING = "creatorClipMostEmbarrassing";
   static var TEMPLATE_TYPE_CREATOR_CLIP_NEVERTOLD = "creatorClipNeverTold";
   static var TEMPLATE_TYPE_CREATOR_CLIP_SCARYTHING = "creatorClipScaryThing";
   static var TEMPLATE_TYPE_CREATOR_CLIP_WORSTJOB = "creatorClipWorstJob";
   static var TEMPLATE_TYPE_CREATOR_CLIP_ULTIMATESHOWDOWN = "creatorClipUltimateShowdown";
   static var TEMPLATE_TYPE_CREATOR_CLIP_FILLINTHEBLANK = "creatorClipFillInTheBlank";
   static var TEMPLATE_TYPE_CREATOR_CLIP_RANDOMPHOTO = "creatorClipRandomPhoto";
   function XmlTemplateObject(xmlFileLocation, parentContainer)
   {
      if(undefined == parentContainer)
      {
         this._parentContainer = _root;
      }
      else
      {
         this._parentContainer = parentContainer;
      }
      this._beingProcessed = true;
      this._loadedSuccessfully = false;
      this._xmlFileLocation = xmlFileLocation;
      this._xmlFile = new XML();
      this._xmlFile.ignoreWhite = true;
      this._xmlFile.onLoad = mx.utils.Delegate.create(this,this.processXmlFile);
      this._xmlFile.load(this._xmlFileLocation);
   }
   function processXmlFile(loaded)
   {
      this._beingProcessed = false;
      if(!loaded)
      {
         throw new Error("Dagnabit. This Sneak Peek has sneaked away. Try again later.");
      }
      this._templateType = this._xmlFile.childNodes[0].attributes.type;
      this._loadedSuccessfully = true;
   }
   function getTemplateType()
   {
      return this._templateType;
   }
   function getTemplateProperties()
   {
      return this._xmlFile.firstChild.childNodes;
   }
   function get beingProcessed()
   {
      return this._beingProcessed;
   }
   function get loadedSuccessfully()
   {
      return this._loadedSuccessfully;
   }
}
