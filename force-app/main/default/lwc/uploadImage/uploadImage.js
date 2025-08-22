import {
	LightningElement,
	api
} from 'lwc';
// import {
// 	getQueryParameters
// } from 'c/utils';
import publishFileSave from "@salesforce/apex/UploadImageCtrl.publishFileSave";

export default class UploadImage extends LightningElement {

	@api
	UID = '';

	handleUploadFinished(evt) {
		debugger;
		if (evt.detail.files) {
			const fileId = evt.detail.files[0].documentId;
			//const UID = this.getUID();
			if (this.UID)
				this.sendFileUploadEvent(fileId, this.UID);
		}
	}

	sendFileUploadEvent(fileId, UID) {
		console.log(fileId + 'sadsa' + UID);
		publishFileSave({
			fileId,
			UID
		}).then(result => {
			console.log(result);
		}).catch(err => {
			console.log(JSON.stringify(err));
		})
	}

	// getUID() {
	// 	let queryParams = getQueryParameters();
	// 	if (queryParams)
	// 		if (queryParams.UID) {
	// 			return queryParams.UID;
	// 		}
	// 	return '';
	// }
}