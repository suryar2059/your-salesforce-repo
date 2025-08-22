global class AutocreatedRegHandler1746739864258 implements Auth.RegistrationHandler{
global User createUser(Id portalId, Auth.UserData data){

User u = new User();

String username = data.email;
username='suryar@gmail.com.innolake';  // hardcoded for testing

List <User> userList = [Select Id, Name, Email, UserName From User Where ( UserName =: username) AND isActive = true ];

if(userList != null && userList.size() > 0) {

u = userList.get(0);

}

return u;

}

global void updateUser(Id userId, Id portalId, Auth.UserData data){

System.debug('userId is: ' + userId);

User u = new User(id=userId);

update(u);

}
}