import { useState } from "react";
import ValidChild from "../../types/ValidChild.ts";

type openDialogParams<Input, Result> = {
  input: Input;
  onClose?: (result: Result) => void;
};

type RenderProps<Input, Result> = {
  input: Input;
  confirm: (result: Result) => void;
  cancel: () => void;
};

type State<Input, Result> = 
| { open: false }
| { open: true, input: Input, onCloseFn?: ((v: Result) => void) }

/**
 * 
 * @param render a component to render given the current modal state
 * @returns the modal itself, and a function to open it. The open function
 * takes some input that will be provided to the render fn.
 */
export default function useModal<Input, Result>(
  render: (renderProps: RenderProps<Input, Result>) => ValidChild,
) {
  const [state, setState] = useState<State<Input, Result>>({ open: false });

  const openModal = ({ input, onClose }: openDialogParams<Input, Result>) => {
    setState({
      open: true,
      input: input,
      onCloseFn: onClose
    });
  }; 

  const closeModal = () => {
    setState({ open: false });
  };

  const confirm = (result: Result) => {
    if (state.open && state.onCloseFn) {
      state.onCloseFn(result);
    }
    closeModal();
  };

  let modal = null;
  if (state.open) {
    modal = render({ input: state.input, confirm, cancel: closeModal });
  }

  return { openModal, modal };
}
