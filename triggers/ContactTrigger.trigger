trigger ContactTrigger on Contact (after insert, after update, after delete, after undelete) {
        switch on Trigger.operationType {
            when AFTER_INSERT {
                for(Contact con: Trigger.new){
                    if(String.isNotBlank(con.AccountId)){
                        String accountId = con.AccountId;
                        List<AggregateResult> results = [SELECT AccountId, COUNT(Id) totalContats from Contact WHERE Active__c = true AND AccountID = :accountId GROUP BY AccountID];
                    for(AggregateResult result :results){
                        String accID = String.valueOf(result.get('AccountId'));
                        Integer totalContats = Integer.valueOf(result.get('totalContats'));
                        Account acc = new Account(Id=accID, Active_Contacts__C = totalContats);
                        update acc;
                    }
                    
                    }
                }
                
            }
            
        }
}