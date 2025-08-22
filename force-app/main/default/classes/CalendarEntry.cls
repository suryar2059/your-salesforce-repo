public class CalendarEntry {
    
    // TBD Optimize by utilizing the hour/date into a class 
    // TBD Year, Month
    @InvocableMethod(label='Create Calendar Entry' description='Create a Calendar Entry for the current user')
    public static void createCalendarEntry() {
        Event newEvent = new Event();
        newEvent.Subject = 'Nutritionist Appointment';
        newEvent.StartDateTime = DateTime.newInstanceGmt(2023, 6, 7, 16, 0, 0); // Set the start date and time of the event
        newEvent.EndDateTime = DateTime.newInstanceGmt(2023, 6, 7, 17, 0, 0); // Set the end date and time of the event

		        
        newEvent.OwnerId = UserInfo.getUserId(); 
        
        newEvent.Location = 'Virtual';
        newEvent.Description = 'Nutritionist Appointment';
        
        insert newEvent;
    }
}