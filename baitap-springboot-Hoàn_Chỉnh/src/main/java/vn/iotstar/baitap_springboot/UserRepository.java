package vn.iotstar.baitap_springboot;

import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;

public interface UserRepository extends JpaRepository<User, Long> {
    User findByUsername(String username);

    // Hàm tìm kiếm và phân trang cho Admin
    Page<User> findByUsernameContainingIgnoreCase(String username, Pageable pageable);
}
