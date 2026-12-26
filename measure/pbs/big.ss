#lang :std/encoding/protobuf/lang
syntax = "proto3";
package big;
message Sub { string x = 1; }
enum E { E0 = 0; E1 = 1; E2 = 2; }
message Big {
  string f1 = 1;
  int32 f2 = 2;
  uint64 f3 = 3;
  bool f4 = 4;
  bytes f5 = 5;
  double f6 = 6;
  sint32 f7 = 7;
  fixed64 f8 = 8;
  float f9 = 9;
  int64 f10 = 10;
  string f11 = 11;
  int32 f12 = 12;
  uint64 f13 = 13;
  bool f14 = 14;
  bytes f15 = 15;
  double f16 = 16;
  sint32 f17 = 17;
  fixed64 f18 = 18;
  float f19 = 19;
  int64 f20 = 20;
  repeated string r21 = 21;
  repeated int32 r22 = 22;
  repeated uint64 r23 = 23;
  repeated bool r24 = 24;
  Sub s25 = 25;
  repeated Sub rs26 = 26;
  E e27 = 27;
  map<string, string> m28 = 28;
  oneof o { string oa = 29; Sub ob = 30; }
}
