import 'dart:io';

void main() {
    const double passingGradeThreshold = 60.0;
    const double maxScore = 100.0;
    const double assignmentWeight = 0.2;
    const double midtermWeight = 0.3;
    const double finalExamWeight = 0.5;

    stdout.write("Enter student's name: ");
    String studentName = stdin.readLineSync() ?? "Unknown";

    double assignmentScore;
    double midtermScore;
    double finalExamScore;

    try {
        stdout.write("Enter assignment score (0-$maxScore): ");
        assignmentScore = double.parse(stdin.readLineSync()!);

        stdout.write("Enter midterm score (0-$maxScore): ");
        midtermScore = double.parse(stdin.readLineSync()!);

        stdout.write("Enter final exam score (0-$maxScore): ");
        finalExamScore = double.parse(stdin.readLineSync()!);

    } 
    catch (e) {
        print("Error: Invalid input. Please enter valid numeric scores only.");
        return;
    }

    double finalGrade = (assignmentScore * assignmentWeight) +
    (midtermScore * midtermWeight) +
    (finalExamScore * finalExamWeight);

    String resultMessage =
    (finalGrade >= passingGradeThreshold) ? "Passed" : "Failed";

    print("\n===== Student Grade Report =====");
    print("Student Name: $studentName");
    print("Assignment Score: ${assignmentScore.toStringAsFixed(1)}");
    print("Passing Grade for Assignment is 60");
    print("Midterm Score: ${midtermScore.toStringAsFixed(1)}");
    print("Passing Grade for Midterm is 60");
    print("Final Exam Score: ${finalExamScore.toStringAsFixed(1)}");
    print("Final Grade: ${finalGrade.toStringAsFixed(1)}");
    print("Passing Grade for Final Exam is 60");
    print("Result: $resultMessage");
}