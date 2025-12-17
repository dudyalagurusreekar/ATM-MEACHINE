import javax.swing.*;
import java.awt.event.*;
import org.bson.Document;

public class ATM extends JFrame {

    DBConnect db = new DBConnect();
    Document currentUser;
    double balance;

    public ATM() {
        setTitle("Mini ATM");
        setSize(400, 300);
        setLayout(null);

        JLabel lblCard = new JLabel("Card Number:");
        lblCard.setBounds(50, 30, 100, 30);
        add(lblCard);

        JTextField txtCard = new JTextField();
        txtCard.setBounds(160, 30, 150, 30);
        add(txtCard);

        JLabel lblPin = new JLabel("PIN:");
        lblPin.setBounds(50, 70, 100, 30);
        add(lblPin);

        JPasswordField txtPin = new JPasswordField();
        txtPin.setBounds(160, 70, 150, 30);
        add(txtPin);

        JButton btnLogin = new JButton("Login");
        btnLogin.setBounds(150, 120, 100, 30);
        add(btnLogin);

        btnLogin.addActionListener(new ActionListener() {
            public void actionPerformed(ActionEvent e) {
                currentUser = db.login(txtCard.getText(), new String(txtPin.getPassword()));
                if (currentUser != null) {
                    balance = currentUser.getDouble("balance");
                    showDashboard();
                } else {
                    JOptionPane.showMessageDialog(null, "Invalid Card or PIN");
                }
            }
        });

        setDefaultCloseOperation(EXIT_ON_CLOSE);
        setVisible(true);
    }

    public void showDashboard() {
        getContentPane().removeAll();
        repaint();

        JLabel lblWelcome = new JLabel("Welcome " + currentUser.getString("name"));
        lblWelcome.setBounds(120, 20, 200, 30);
        add(lblWelcome);

        JButton btnBalance = new JButton("Balance");
        JButton btnDeposit = new JButton("Deposit");
        JButton btnWithdraw = new JButton("Withdraw");

        btnBalance.setBounds(50, 80, 100, 30);
        btnDeposit.setBounds(150, 80, 100, 30);
        btnWithdraw.setBounds(250, 80, 100, 30);

        add(btnBalance);
        add(btnDeposit);
        add(btnWithdraw);

        btnBalance.addActionListener(ae -> {
            JOptionPane.showMessageDialog(null, "Your Balance: ₹" + balance);
        });

        btnDeposit.addActionListener(ae -> {
            String amtStr = JOptionPane.showInputDialog("Enter Deposit Amount:");
            double amt = Double.parseDouble(amtStr);
            balance += amt;
            db.updateBalance(currentUser.getString("cardNumber"), balance, "Deposit: " + amt);
            JOptionPane.showMessageDialog(null, "Deposited ₹" + amt);
        });

        btnWithdraw.addActionListener(ae -> {
            String amtStr = JOptionPane.showInputDialog("Enter Withdraw Amount:");
            double amt = Double.parseDouble(amtStr);
            if (amt <= balance) {
                balance -= amt;
                db.updateBalance(currentUser.getString("cardNumber"), balance, "Withdraw: " + amt);
                JOptionPane.showMessageDialog(null, "Withdrawn ₹" + amt);
            } else {
                JOptionPane.showMessageDialog(null, "Insufficient Balance");
            }
        });

        repaint();
    }

    public static void main(String[] args) {
        new ATM();
    }
}
