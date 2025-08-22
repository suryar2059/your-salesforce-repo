({
	doInit : function(component, event, helper) {
		const parameters = helper.getQueryParameters();
        if(!$A.util.isEmpty(parameters.PageName) && !$A.util.isEmpty(parameters.UID)){            
            component.set('v.showUpload',parameters.PageName === 'Upload_Image');
            component.set('v.UID',parameters.UID);
            component.set('v.TemplateId',parameters.TemplateId);
            console.log(parameters.TemplateId+parameters.UID);
            component.set('v.showComponents',true);
        }
	}
})