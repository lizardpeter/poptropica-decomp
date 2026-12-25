class com.poptropica.models.vo.AdvertisementVO
{
   var _campaign_file1;
   var _campaign_file2;
   var _campaign_name;
   var _click_through_URL;
   var _impression_URL;
   var _campaign_cap_count = 0;
   var _campaign_cap_period = 0;
   var _campaign_cap_num_visits = 0;
   var _campaign_cap_first_visit = 0;
   var _campaign_cap_group = 0;
   function AdvertisementVO(pCam, pClickThru, pImpression, pCampFile1, pCampFile2, pCampaignCapCount, pCampaignCapPeriod, pCampaignCapGroup, pCampaignCapNumVisits, pCampaignCapFirstVisit)
   {
      this._campaign_name = pCam;
      this._click_through_URL = pClickThru;
      this._impression_URL = pImpression;
      this._campaign_file1 = pCampFile1;
      this._campaign_file2 = pCampFile2;
      this._campaign_cap_count = this.getNumber(pCampaignCapCount);
      this._campaign_cap_period = this.getNumber(pCampaignCapPeriod);
      this._campaign_cap_group = this.getNumber(pCampaignCapGroup);
      this._campaign_cap_num_visits = this.getNumber(pCampaignCapNumVisits);
      this._campaign_cap_first_visit = this.getNumber(pCampaignCapFirstVisit);
   }
   function get campaign_name()
   {
      return this._campaign_name;
   }
   function get click_through_URL()
   {
      return this._click_through_URL;
   }
   function get impression_URL()
   {
      return this._impression_URL;
   }
   function get campaign_file1()
   {
      return this._campaign_file1;
   }
   function get campaign_file2()
   {
      return this._campaign_file2;
   }
   function get campaign_cap_count()
   {
      return this._campaign_cap_count;
   }
   function get campaign_cap_period()
   {
      return this._campaign_cap_period;
   }
   function get campaign_cap_num_visits()
   {
      return this._campaign_cap_num_visits;
   }
   function get campaign_cap_first_visit()
   {
      return this._campaign_cap_first_visit;
   }
   function get campaign_cap_group()
   {
      return this._campaign_cap_group;
   }
   function set campaign_name(p)
   {
      this._campaign_name = p;
   }
   function set click_through_URL(p)
   {
      this._click_through_URL = p;
   }
   function set impression_URL(p)
   {
      this._impression_URL = p;
   }
   function set campaign_file1(p)
   {
      this._campaign_file1 = p;
   }
   function set campaign_file2(p)
   {
      this._campaign_file2 = p;
   }
   function set campaign_cap_count(p)
   {
      this._campaign_cap_count = p;
   }
   function set campaign_cap_period(p)
   {
      this._campaign_cap_period = p;
   }
   function set campaign_cap_num_visits(p)
   {
      this._campaign_cap_num_visits = p;
   }
   function set campaign_cap_first_visit(p)
   {
      this._campaign_cap_first_visit = p;
   }
   function set campaign_cap_group(p)
   {
      this._campaign_cap_group = p;
   }
   function getNumber(value)
   {
      if(value == null || value == undefined || isNaN(value))
      {
         return 0;
      }
      return value;
   }
}
