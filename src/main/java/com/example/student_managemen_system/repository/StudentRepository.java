package com.example.student_managemen_system.repository;

import com.example.student_managemen_system.model.Student;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Optional;

@Repository
public interface StudentRepository extends JpaRepository<Student, Long> {

    // Find students by name (case-insensitive)
    List<Student> findByNameContainingIgnoreCase(String name);

    // Find students by email
    Optional<Student> findByEmail(String email);

    // Find students by phone
    List<Student> findByPhone(String phone);

    // Custom query to search students by name or email
    @Query("SELECT s FROM Student s WHERE LOWER(s.name) LIKE LOWER(CONCAT('%', :searchTerm, '%')) " +
           "OR LOWER(s.email) LIKE LOWER(CONCAT('%', :searchTerm, '%'))")
    List<Student> searchStudents(String searchTerm);
}

