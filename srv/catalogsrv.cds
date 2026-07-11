using { db.books as mybooks } from '../db/booksdatamodel';

service LibrarySrv {
    entity Books as projection on mybooks.Books;
}

service MyRelSrv{
    entity Header as projection on mybooks.Header;
    entity Items as projection on mybooks.Items;


}

service MyCompSrv {

    entity SalesOrderHeader as projection on mybooks.SalesOrderHeader;
    entity SalesOrderItems as projection on mybooks.SalesOrderItems;
    

}
