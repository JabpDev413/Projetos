import { FaMagnifyingGlass } from "react-icons/fa6";

export function InputSearch({ placeholder, type, name, value, onChange }) {
  return (
    <div className="container-search">
      <input
        className="input-search"
        placeholder={placeholder}
        type={type}
        name={name}
        value={value}
        onChange={onChange}
      />
      <FaMagnifyingGlass className="icone-search" />
    </div>
  );
}
