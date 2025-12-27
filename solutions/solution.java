import java.io.*;
import java.util.*;

public class solution {
    public static void main(String[] args) throws IOException {
        int position = 50;
        int count = 0;
        
        Scanner sc = new Scanner(new File("../data/input.txt"));
        
        while (sc.hasNextLine()) {
            String line = sc.nextLine();
            char direction = line.charAt(0);
            int distance = Integer.parseInt(line.substring(1));
            
            if (direction == 'L') {
                position = (position - distance + 100) % 100;
            } else {
                position = (position + distance) % 100;
            }
            
            if (position == 0) {
                count++;
            }
        }
        
        sc.close();
        System.out.println(count);
    }
}
