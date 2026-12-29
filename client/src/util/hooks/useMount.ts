import { useRef } from "react";

/**
 * calls a function once per mount, BEFORE the component renders
 */
export default function useMount(f: () => void): void {
  const called = useRef(false);
  // oxlint-disable-next-line react/refs -- we expect the ref to be empty
  if (!called.current) {
    f();
    called.current = true;
  }
}
