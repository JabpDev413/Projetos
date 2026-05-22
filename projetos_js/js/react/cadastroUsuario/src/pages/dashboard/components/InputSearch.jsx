export function InputSearch({ placeholder, type, name, value, onChange }) {
  return (
    <input
      className="input-search"
      placeholder={placeholder}
      type={type}
      name={name}
      value={value}
      onChange={onChange}
    />
  );
}
