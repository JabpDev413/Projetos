import { useState } from "react";

interface InputAddProps {
  onAdd(value: string): void;
}

export const InputAdd = (props: InputAddProps) => {
  const [inputValue, setInputValue] = useState("");

  const onClickAdd = () => {
    if (inputValue.trim().length === 0) {
      return;
    }
    props.onAdd(inputValue);
    setInputValue("");
  };

  const onChanged = (e: React.ChangeEvent<HTMLInputElement>) => {
    setInputValue(e.target.value);
  };

  return (
    <div
      style={{
        display: "flex",
        flexDirection: "row",
        alignItems: "center",
      }}
    >
      <input
        type="text"
        id="inputLista"
        value={inputValue}
        onChange={onChanged}
      />
      <button onClick={onClickAdd}>Add</button>
    </div>
  );
};
