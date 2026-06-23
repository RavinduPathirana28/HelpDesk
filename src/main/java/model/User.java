// Source code is decompiled from a .class file using FernFlower decompiler.
package model;

public class User {
   private int uid;
   private String firstname;
   private String lastname;
   private String email;
   private String password;
   private String phone;
   private String address;
   private String role;
   

   public User() {
   }

   public String getAddress() {
      return this.address;
   }

   public void setAddress(String address) {
      this.address = address;
   }

   public int getUid() {
      return this.uid;
   }

   public void setUid(int uid) {
      this.uid = uid;
   }

   public String getPassword() {
      return this.password;
   }

   public String getRole() {
	return role;
}

public void setRole(String role) {
	this.role = role;
}

public void setPassword(String password) {
      this.password = password;
   }

   public String getFirstname() {
      return this.firstname;
   }

   public void setFirstname(String firstname) {
      this.firstname = firstname;
   }

   public String getLastname() {
      return this.lastname;
   }

   public void setLastname(String lastname) {
      this.lastname = lastname;
   }

   public String getEmail() {
      return this.email;
   }

   public void setEmail(String email) {
      this.email = email;
   }

   public String getPhone() {
      return this.phone;
   }

   public void setPhone(String phone) {
      this.phone = phone;
   }
}
