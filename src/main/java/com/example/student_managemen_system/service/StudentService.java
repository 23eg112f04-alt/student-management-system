package com.example.student_managemen_system.service;

import com.example.student_managemen_system.model.Student;
import com.example.student_managemen_system.repository.StudentRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.Optional;

@Service
public class StudentService {

    @Autowired
    private StudentRepository studentRepository;

    /**
     * Get all students
     */
    public List<Student> getAllStudents() {
        return studentRepository.findAll();
    }

    /**
     * Get student by ID
     */
    public Optional<Student> getStudentById(Long id) {
        return studentRepository.findById(id);
    }

    /**
     * Create a new student
     */
    public Student createStudent(Student student) {
        return studentRepository.save(student);
    }

    /**
     * Update an existing student
     */
    public Optional<Student> updateStudent(Long id, Student studentDetails) {
        return studentRepository.findById(id).map(student -> {
            student.setName(studentDetails.getName());
            student.setEmail(studentDetails.getEmail());
            student.setPhone(studentDetails.getPhone());
            student.setAddress(studentDetails.getAddress());
            student.setEnrollmentDate(studentDetails.getEnrollmentDate());
            return studentRepository.save(student);
        });
    }

    /**
     * Delete a student
     */
    public boolean deleteStudent(Long id) {
        return studentRepository.findById(id).map(student -> {
            studentRepository.delete(student);
            return true;
        }).orElse(false);
    }

    /**
     * Search students by name or email
     */
    public List<Student> searchStudents(String searchTerm) {
        if (searchTerm == null || searchTerm.trim().isEmpty()) {
            return getAllStudents();
        }
        return studentRepository.searchStudents(searchTerm);
    }

    /**
     * Find students by name
     */
    public List<Student> findByName(String name) {
        return studentRepository.findByNameContainingIgnoreCase(name);
    }

    /**
     * Find student by email
     */
    public Optional<Student> findByEmail(String email) {
        return studentRepository.findByEmail(email);
    }
}

