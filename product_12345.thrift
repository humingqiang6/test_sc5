namespace java com.example.thrift
namespace py product_service

struct Product {
  1: i64 id,
  2: string name,
  3: string description,
  4: double price,
  5: i32 quantity,
  6: string category,
  7: list<string> tags,
  8: bool isActive = true
}