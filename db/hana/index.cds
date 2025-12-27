//
//  Add Author.age and .lifetime with a DB-specific function
//

// add As it is from sap cds add sample

using { AdminService } from '../../srv/admin-service';

extend projection AdminService.Authors with {
  YEARS_BETWEEN(dateOfBirth, dateOfDeath)         as age: Integer,
  YEAR(dateOfBirth) || ' – ' || YEAR(dateOfDeath) as lifetime : String
}
