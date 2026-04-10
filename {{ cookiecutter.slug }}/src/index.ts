/**
 * Say hello to the world.
 * @param to - The name of the person to say hello to.
 * @param from - The name of the person who is saying hello.
 * @returns void
 */
export function hello(to: string = "World", from: string = "localhost") {
  console.log(`Hello, ${to}! Sincerely, ${from}`);
}
