using { sap.dks.incidents as dkserv } from '../db/schema';

/**
 * Service used by support personell, i.e. the incidents' 'processors'.
 */
service ProcessorService { 
    entity Incidents as projection on dkserv.Incidents;

    @readonly
    entity Customers as projection on dkserv.Customers;
}

annotate ProcessorService.Incidents with @odata.draft.enabled; 
annotate ProcessorService with @(requires: 'support');

/**
 * Service used by administrators to manage customers and incidents.
 */
service AdminService {
    entity Customers as projection on dkserv.Customers;
    entity Incidents as projection on dkserv.Incidents;
    }
annotate AdminService with @(requires: 'admin');