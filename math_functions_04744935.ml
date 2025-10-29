(* OCaml数学函数模块 *)
module Math = struct
  (* 基本运算 *)
  let add x y = x +. y
  let subtract x y = x -. y
  let multiply x y = x *. y
  let divide x y = 
    if y = 0.0 then 
      failwith "Division by zero"
    else 
      x /. y

  (* 幂运算 *)
  let power base exponent = base ** exponent
  
  (* 平方根 *)
  let sqrt x = 
    if x < 0.0 then 
      failwith "Square root of negative number"
    else 
      sqrt x

  (* 绝对值 *)
  let abs x = if x >= 0.0 then x else -. x

  (* 最大值和最小值 *)
  let max x y = if x >= y then x else y
  let min x y = if x <= y then x else y

  (* 三角函数 *)
  let sin x = sin x
  let cos x = cos x
  let tan x = tan x
  let asin x = asin x
  let acos x = acos x
  let atan x = atan x
  let atan2 y x = atan2 y x

  (* 指数和对数 *)
  let exp x = exp x
  let log x = log x  (* 自然对数 *)
  let log10 x = log10 x  (* 以10为底的对数 *)

  (* 圆周率和欧拉数 *)
  let pi = 3.14159265358979323846
  let e = 2.71828182845904523536

  (* 角度转换 *)
  let degrees_to_radians deg = deg *. pi /. 180.0
  let radians_to_degrees rad = rad *. 180.0 /. pi

  (* 双曲函数 *)
  let sinh x = sinh x
  let cosh x = cosh x
  let tanh x = tanh x
end