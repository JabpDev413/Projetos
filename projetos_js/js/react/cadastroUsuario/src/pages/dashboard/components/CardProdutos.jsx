export function CardProdutos({ name, description, price, imageUrl }) {
  return (
    <div className="card-produtos">
      <div className="card-image-container">
        <img src={imageUrl} alt={name} className="card-image" />
      </div>

      <div className="card-content">
        <p className="card-name">{name}</p>

        <p className="card-description">{description}</p>

        <div className="card-footer">
          <p className="card-price">R$ {price}</p>

          <button className="card-button">+</button>
        </div>
      </div>
    </div>
  );
}
