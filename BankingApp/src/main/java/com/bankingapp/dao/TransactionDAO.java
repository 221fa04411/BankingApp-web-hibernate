package com.bankingapp.dao;

import com.bankingapp.entity.Transaction;
import com.bankingapp.util.HibernateUtil;
import org.hibernate.Session;
import org.hibernate.Transaction as HibernateTx;
import java.util.List;

public class TransactionDAO {
    public void save(Transaction t) {
        HibernateTx tx = null;
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            tx = session.beginTransaction();
            session.save(t);
            tx.commit();
        } catch (Exception e) {
            if (tx != null) tx.rollback();
            e.printStackTrace();
        }
    }

    public List<Transaction> getAll() {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            return session.createQuery("from Transaction", Transaction.class).list();
        }
    }
}
