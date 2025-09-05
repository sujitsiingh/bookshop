using my.bookshop as my from '../db/schema';

service CatalogService @(impl: 'srv/cat-service.js') {
    @Capabilities : { Insertable: false, Deletable: true }
    @readonly entity Books as projection on my.Books;
    @readonly entity Authors as projection on my.Authors;
    entity Orders as projection on my.Orders;
}

// service CatalogService {
//     entity Books as projection on my.Books;
//     entity Authors as projection on my.Authors;
//     entity Orders as projection on my.Orders;
// }

