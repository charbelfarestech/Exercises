//Charbel Fares 19 June 2026 
/**
@Description: This Apex Class is the logic fro the resource reservation 
@Company: EI-Technologies
@Last Modified : 19 6 2026
@Last Modified By  : Charbel Fares 
@Test Class: 
*/
public with sharing class ResourceReservationCheck {
    public static void ResourceReservationCheck(List<Resource_reservation__c> newList, Map<Id,Resource_reservation__c> oldMap) {
        Set<String> SetOfResources= new Set<String>() ; 
// we want to check in our existing records if the fields that we will use are null or not
// looping over the new list to check all requied fields are not null 

        DateTime MinStartdate;
        DateTime MaxEndDate;
        for(Resource_reservation__c res : newList) {
            if ( oldMap == null || oldMap.get(res.id).Start_date_of_use__c==null || oldMap.get(res.id).End_date_of_use__c ==null || oldMap.get(res.id).Reserved_resource__c ==null) 
            {
                SetOfResources.add(res.Reserved_resource__c);
                if (MinStartdate==null || MinStartdate >= res.Start_date_of_use__c ){
                    MinStartdate = res.Start_date_of_use__c;
                }
                 if (MaxEndDate==null || MaxEndDate <= res.End_date_of_use__c ){
                    MaxEndDate = res.End_date_of_use__c;
                }



            }
        }
            //map of string (rsrvd rsource => list of Resource_reservation__c)
        // If set of string isn't empty
        if(!SetOfResources.isEmpty()) {
            // for(Resource_reservation__c res_query : [SELECT Id, Start_date_of_use, End_date_of_use, Reserved_resource,Description FROM Resource_reservation__c WHERE Reserved_resource IN : SetOfResources AND Start_date_of_use => MinStartDate AND End_date_of_use <= MinEndDate  ]) {

            //     }
            // }
            List<Resource_reservation__c > res_query = [SELECT Id, Start_date_of_use__c, End_date_of_use__c, Reserved_resource__c,Description__c FROM Resource_reservation__c WHERE Reserved_resource__c IN : SetOfResources AND (Start_date_of_use__c >= :MinStartDate) AND (End_date_of_use__c <= :MaxEndDate)] ; 
            for(Resource_reservation__c newRes : newList) { 
                for(Resource_reservation__c res: res_query ) { 
                    if(newRes.Reserved_resource__c == res.Reserved_resource__c) {
                       if( res.Start_date_of_use__c <= newRes.End_date_of_use__c && res.End_date_of_use__c >= newRes.Start_date_of_use__c){
                        newRes.addError('');
                       }
                    }

                }
            }

            } 

//if(reserving.Start_Date_Of_Use__c <= reserve.End_Date_Of_Use__c && reserving.End_Date_Of_Use__c >= reserve.Start_Date_Of_Use__c){
                        //reserving.addError('already reserved');
                 //   }







        }
}