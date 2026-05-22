import axios from "axios";
import { useNavigate } from "react-router-dom";

// export function ImageBaseURL() {
//   return "http://172.16.251.22:9090/api/uploads";
// }

export const ImageBaseUrl = "http://172.16.251.22:9090/api/uploads";

const restClientAxios = axios.create({
  baseURL: "http://172.16.251.22:9090/api",
});

restClientAxios.interceptors.request.use((config) => {
  let token = localStorage.getItem("token");
  if (token) {
    config.headers.Authorization = `Bearer ${token}`;
  }
  return config;
});

restClientAxios.interceptors.response.use(
  (response) => response,
  (error) => {
    const navigate = useNavigate();
    if (
      (error.response && error.response.status === 401) ||
      (error.response && error.response.status === 403)
    ) {
      localStorage.removeItem("token");
      navigate("/");
    }
    return Promise.reject(error);
  },
);

export default restClientAxios;
