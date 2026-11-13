const sound2 = document.getElementById('sound2');
sound2.volume = 0.3;

const gta_keys = {
    '~INPUT_WEAPON_SPECIAL_TWO~': 'E',
    '~INPUT_PICKUP~': 'E',
    '~INPUT_CONTEXT~': 'E',
    '~INPUT_DETONATE~': 'G',
    '~INPUT_VEH_FLY_ROLL_LEFT_ONLY~': '4',
    '~INPUT_VEH_FLY_ROLL_RIGHT_ONLY~': '6',
    '~INPUT_VEH_EXIT~': 'F',
    '~INPUT_RELOAD~': 'R',
    '~INPUT_JUMP~': 'ESPACIO',
    '~INPUT_VEH_HEADLIGHT~': 'H'
};

$('document').ready(function () {
    ZyraNotify = {};
    window.addEventListener('message', function (event) {
        switch (event.data.action) {
            case 'SendNotification':
                showNotification(event.data.text, event.data.type, event.data.timeout);
                break;
				case 'CreateHelp':
					// Verifica si ya existe un elemento con el mismo id y elimínalo
					if ($(`#help-${event.data.id}`).length) {
						$(`#help-${event.data.id}`).remove();
					}
					let keyHtml = "";
					if(event.data.key == "arrows"){
						keyHtml = `<div class="tecla tecla-arrow"><span>↓</span></div><div class="tecla tecla-arrow"><span>↑</span></div>`;
					} else if(event.data.key == "scroll"){
						keyHtml = `<div class="tecla">
							<img src="images/scroll-bottom.png" style="max-width: 40%; height:auto;">
						</div>`;
					} else if(event.data.key == "backspace"){
						keyHtml = `<div class="tecla">
							<img src="images/backspace.png" style="max-width: 90%;height: 3vh;position: absolute;top: -0.15vh;">
						</div>`;
					} else if(event.data.key == "enter"){
						keyHtml = `<div class="tecla">
							<img src="images/enter.png" style="max-width: 90%;position: absolute;">
						</div>`;
					} else if(event.data.key == "left"){
						keyHtml = `<div class="tecla">
							<span>
								<img src="https://cdn-icons-png.flaticon.com/512/507/507257.png" style="
								filter: invert(1);
								width: 70%;
								padding: 0.3vh;
								color: white;
								">
							</span>
						</div>`;
					} else if(event.data.key == "right") {
						keyHtml = `<div class="tecla">
							<span>
								<img src="https://cdn-icons-png.flaticon.com/512/507/507257.png" style="
								filter: invert(1);
								width: 70%;
								padding: 0.3vh;
								color: white;
								transform: rotate(180deg);
								">
							</span>
						</div>`;
					} else {
						keyHtml = `<div class="tecla">
							<span>${event.data.key}</span>
						</div>`;
					}
					$('.teclas').append(`
						<div class="flex" id="help-${event.data.id}">
							${keyHtml}
							<div class="texto">
								${event.data.text || ''}
							</div>
						</div>
					`);
					this.setTimeout(() => {
						$('#help-' + event.data.id).addClass('show');
					}, 100);
					const s_help = new Audio('./sounds/helpnoti.ogg');
					s_help.volume = 0.5;
					s_help.play();
					break;
            case 'RemoveHelp':
                $('.flex#help-' + event.data.id).removeClass('show');
                this.setTimeout(() => {
                    $('.flex#help-' + event.data.id).remove();
                }, 500);
                break;
            case 'ClearAllHelps':
                $('.teclas').empty();
                break;
            case 'UpdateHelp':
                $('.flex#help-' + event.data.id + ' .tecla').html('<span>' + event.data.key + '</span>');
                $('.flex#help-' + event.data.id + ' .texto').html(event.data.text || '');
                break;
            case 'TickHelp':
                if (event.data.hide) {
                    $('.teclas').fadeOut(300);
                } else {
                    $('.teclas').fadeIn(300);
                }
                break;
        }
    });
});

function parallaxIt(target, movement, xCoord, yCoord) {
    var $this = $('body');
    var relX = xCoord * 2 - $this.offset().left;
    var relY = yCoord * 2 - $this.offset().top;
    TweenMax.to(target, 1, {
        x: ((relX - $this.width() / 2) / $this.width()) * movement,
        y: ((relY - $this.height() / 2) / $this.height()) * (movement - 10)
    });
}

var queue = [];
var maxNotifications = 5;

function showNotification(text, type, timeout) {
    if ($('.notify').children().length >= maxNotifications) {
        queue.push(text);
        return;
    }

    let classType = '';
    let icon = '<i class="fa-regular fa-bell"></i>';

    if (type == 'success') {
        classType = 'success';
        icon = '<i class="fa-solid fa-check"></i>';
    }

    if (type == 'error') {
        classType = 'error';
        icon = '<i class="fa-solid fa-xmark"></i>';
    }

    if (type == 'warning') {
        classType = 'warning';
        icon = '<i class="fa-solid fa-triangle-exclamation"></i>';
    }

    if (type == 'business') {
        classType = 'business';
        icon = '<i class="fa-solid fa-shop"></i>';
    }

    var notification = $(`
        <div class="notify">
            <div class="notify-body ${classType}">
                <div class="icon ${!type ? 'anim' : ''}">${icon}</div>
                <div class="message-content">
                    <div class="message">
                        ${text}
                    </div>
                </div>
            </div>
        </div>
    `);
    $('.notify-content').append(notification);
    sound2.play();

    setTimeout(function () {
        notification.find('.notify-body').addClass('expand');
    }, 500);

    setTimeout(function () {
        notification.find('.notify-body').removeClass('expand');
        setTimeout(() => {
            notification.addClass('out');
            setTimeout(() => {
                notification.remove();
                if (
                    queue.length > 0 &&
                    $('.notify').children().length < maxNotifications
                ) {
                    showNotification(queue.shift());
                }
            }, 500);
        }, 500);
    }, timeout || 5000);
}