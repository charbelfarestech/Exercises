trigger ResourceReservationTrigger on Resource_reservation__c (before insert, before update) {


        new ResourceTriggerHandler().run();
    } 