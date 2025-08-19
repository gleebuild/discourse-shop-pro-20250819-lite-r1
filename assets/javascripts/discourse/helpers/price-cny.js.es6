import { registerUnbound } from "discourse-common/lib/helpers";
export default registerUnbound("price-cny", function (cents) {
  if (typeof cents !== "number") return "";
  return (cents / 100).toFixed(2);
});
