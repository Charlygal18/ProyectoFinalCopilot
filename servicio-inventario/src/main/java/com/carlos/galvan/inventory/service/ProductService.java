package com.carlos.galvan.inventory.service;

import com.carlos.galvan.inventory.model.Product;
import com.carlos.galvan.inventory.repository.ProductRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;
import java.util.Optional;

@Service
@RequiredArgsConstructor
@Transactional
public class ProductService {

    private final ProductRepository productRepository;

    public Product createProduct(Product product) {
        return productRepository.save(product);
    }

    public Optional<Product> getProductById(Long id) {
        return productRepository.findById(id);
    }

    public List<Product> getAllProducts() {
        return productRepository.findAll();
    }

    public Product updateProduct(Long id, Product productDetails) {
        return productRepository.findById(id).map(product -> {
            product.setNombre(productDetails.getNombre());
            product.setCantidad(productDetails.getCantidad());
            product.setPrecio(productDetails.getPrecio());
            return productRepository.save(product);
        }).orElseThrow(() -> new RuntimeException("Producto no encontrado con id: " + id));
    }

    public void deleteProduct(Long id) {
        productRepository.deleteById(id);
    }

}
