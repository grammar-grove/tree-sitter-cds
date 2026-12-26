context shop {
//      ^ definition.module
  entity Books { key ID : Integer; };
  //     ^ definition.class
  type Money : Decimal;
  //   ^ definition.type
  entity V as select from Books { ID };
  //                      ^ reference.class
};
service Catalog {
//      ^ definition.module
  action submit();
  //     ^ definition.function
}
