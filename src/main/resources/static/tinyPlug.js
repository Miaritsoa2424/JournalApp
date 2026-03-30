 
    tinymce.init({
        selector: '#contenuHtml',
        height: 400,

        plugins: 'image media link code',
        toolbar: 'undo redo | bold italic | alignleft aligncenter alignright | image media link | code',

        automatic_uploads: true,
        images_upload_url: '/upload/image',

        file_picker_types: 'image media',

        file_picker_callback: function(callback, value, meta) {
            let input = document.createElement('input');
            input.setAttribute('type', 'file');

            if (meta.filetype === 'image') {
                input.setAttribute('accept', 'image/*');
            } else if (meta.filetype === 'media') {
                input.setAttribute('accept', 'video/*');
            }

            input.onchange = function() {
                let file = this.files[0];
                let formData = new FormData();
                formData.append("file", file);

                fetch('/upload/file', {
                    method: 'POST',
                    body: formData
                })
                .then(response => response.json())
                .then(result => {
                    callback(result.location);
                });
            };

            input.click();
        }
    });
    