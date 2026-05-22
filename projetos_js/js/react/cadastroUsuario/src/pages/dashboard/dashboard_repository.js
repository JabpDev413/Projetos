import restClientAxios from "../../services/restClient.js";

export async function buscarProdutosDashboard() {
  try {
    const response = await restClientAxios.get(
      "/customer/findProductsToCustomer",
    );
    return response.data;
  } catch (error) {
    console.error("Erro ao registrar usuario:", error);
    throw error;
  }
}
