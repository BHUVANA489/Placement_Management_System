
import java.sql.Connection;
import com.placement.util.DBConnection;

public class DBTest {

    public static void main(String[] args) {

        try {
            Connection con = DBConnection.getConnection();

            if (con != null) {
                System.out.println("JDBC CONNECTION SUCCESS!");

                System.out.println("Database: "
                        + con.getCatalog());

                con.close();

            } else {
                System.out.println("DATABASE CONNECTION FAILED!");
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
