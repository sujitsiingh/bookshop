using from './catalog-service';

// start adding some annotations to that odata service
// the elements,the entities, the properties in our own odata services and
// with annotate we can drive these fiori ui's.

annotate CatalogService.Books with @(
  UI: { 
    Identification: [ {value: title} ], 
    SelectionFields: [ title ], 
    LineItem: [ 
      {Value: ID}, 
      {Value: title}, 
      {Value: author.name}, 
      {Value: author_ID}, 
      {Value: stock} 
    ],  
    HeaderInfo: {
      TypeName:'{i18n>Book}',  
      TypeNamePlural:'{i18n>Books}',  
      Title:{Value:title},  
      Description:{Value:author.name}  
    }   
  }   
);  

// we can extend beyond, if there's a navigation property bcz here we r listing the name property of author entity i.e linked from the books entity with an assosiation.

annotate CatalogService.Books with {
  ID @title:'{i18n>ID}' @UI.HiddenFilter;  
  title @title:'{i18n>Title}';  
  author @title:'{i18n>AuthorID}';  
  stock @title:'{i18n>Stock}';   
};  

annotate CatalogService.Authors with {
  ID @title:'{i18n>ID}' @UI.HiddenFilter;   
  name @title:'{i18n>AuthorName}';    
};
