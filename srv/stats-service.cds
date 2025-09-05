// its protect the order entity coming from schema.cds and exposes as a entity called OrderInfo.
// we exclude certain fields from managed aspect

// using my.bookshop as stats from '../db/schema';
using my from '../db/schema';

service Stats {
    @readonly
    entity OrderInfo as projection on my.bookshop.Orders excluding {   //no artifact has been found with [my] so have to use it from schema.
        createdAt, createdBy, modifiedAt, modifiedBy, book
    }
}
