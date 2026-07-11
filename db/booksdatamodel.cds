namespace db.books ;

using { cuid ,managed } from '@sap/cds/common';


entity Books : managed {
    key ID : UUID;
    title : String ;
    author : String ;
    price : Decimal(10,2) ;
    publishedDate : Date ;
    digitalCopy : Boolean ;
    
    
}

// association (Loose Relation ) to another entity 
// Use when  --  Items are not owned by the parent entity and can exist independently.
// you want flexible relationships (like SalesOrder- Customer) and you want to be able to create and delete the child entity independently of the parent entity.


entity Header{
    key ID : UUID;
    description : String ;
    items_details : Association to many Items on items_details.headerID = $self.ID ;
}


entity Items{
    key ID : UUID;
    headerID : UUID ;
    product : String ;
    quantity : Integer ;
    
}

// Composition (Tight Relation ) to another entity
// Use when  --  Items are owned by the parent entity and cannot exist independently.

entity SalesOrderHeader {

    Key ID : UUID;
    description : String ;
    items_details_comp : Composition of many SalesOrderItems on items_details_comp.header= $self;

    
}

entity SalesOrderItems {

    key ID : UUID;
    header : Association to SalesOrderHeader;
    product : String ;
    quantity : Integer ;
   
    
}