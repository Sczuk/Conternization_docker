package org.example;

//TIP To <b>Run</b> code, press <shortcut actionId="Run"/> or
// click the <icon src="AllIcons.Actions.Execute"/> icon in the gutter.
public class Main {
    public static void main(String[] args) {

        System.out.println("Test Docker...");
        System.out.flush();
        System.out.println("finishing in: ");
        System.out.flush();

        for (int i = 1; i <= 3; i++) {
            System.out.println(" "+i);
            System.out.flush();
        }

        System.out.println(" Test ended");

    }
}