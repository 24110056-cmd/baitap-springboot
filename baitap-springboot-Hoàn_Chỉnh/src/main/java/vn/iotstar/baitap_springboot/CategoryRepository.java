package vn.iotstar.baitap_springboot;

import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;

public interface CategoryRepository extends JpaRepository<Category, Long> {
    // Tìm kiếm theo tên có phân trang
    Page<Category> findByNameContainingIgnoreCase(String name, Pageable pageable);
}
