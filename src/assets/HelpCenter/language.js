//let language = getUrlVal("language")?getUrlVal("language"):"zh";
let language;
if (navigator.language.split('-')[0] == 'zh') {
	language = navigator.language == 'zh' || navigator.language == 'zh-CN' ? 'zh' : 'hk';
} else {
	language = navigator.language.split('-')[0];
}
let version = 'V 1.0.2.0';
let dataObjLanguage = {
	zh: { //简体中文
		header: '帮助中心',
		tableOne: '使用指南',
		tableTwo: '常见问题',
		Android: {
			tableArrA: [{
					title: 'AutoDo支持的手机系统',
					content: [{
						title: 'Android手机支持8.0及以上版本',
						content: '',
					}]
				},
				{
					title: '如何连接AutoDo',
					content: [{
							title: '防断连设置',
							image: 'src/and/01.png',
							view: true,
							content: '为了确保AutoDo使用稳定，建议您进行防断连设置<br/>设置方法请参见“使用指南-AutoDo防断连设置”',
						},
						{
							title: '连接蓝牙',
							image: 'src/and/02.png',
							view: true,
							content: '在车机蓝牙列表连接，并确保多媒体为勾选状态',
						},
						{
							title: '连接车机',
							image: 'src/and/03.png',
							view: true,
							content: '在AutoDo中点击连接',
						},
						{
							title: '投屏',
							image: 'src/and/04.png',
							view: true,
							content: '点击开始投屏',
						}
					]
				},
				{
					title: 'AutoDo防断连设置',
					content: [{
							title: '1.将应用加入到后台清理白名单',
							content: '(1)vivo手机：打开多任务切换界面-->点击AutoDo右上角的锁图标使其变为锁定状态，或者将AutoDo向下拖动即可<br/>(2)OPPO手机：打开多任务切换界面-->点击AutoDo右上角图标后会出现“锁定”按钮，点击锁定即可<br/>(3)小米手机：打开多任务切换界面-->长按AutoDo视图会出现锁图标，点击锁图标即可<br/>(4)华为手机：打开多任务切换界面-->将AutoDo向下拖动即可出现锁定图标<br/>(5)三星手机：打开多任务切换界面-->点击AutoDo上方应用图标，点击锁定此应用程序即可<br/>(6)Motorola手机：打开多任务切换界面-->点击AutoDo上方应用图标，点击锁定此应用程序即可<br/>(7)其他手机设置方法请参考以下流程：从手机底部向上滑动或点击“多任务”按钮，进入多任务界面，在AutoDo视图中选择锁定<br/>*部分手机型号的设置方式可能有所不同，请以手机自身情况为准',
						},
						{
							title: '2.允许app后台运行',
							content: '(1)vivo手机：打开手机系统设置-->点击“电池”选项-->再点击“后台高耗电”-->开启AutoDo的高耗电开关<br/>(2)OPPO手机：打开手机系统设置-->点击“电池”选项-->关闭“智能耗电保护”开关-->再点击“自定义耗电保护”-->找到AutoDo-->选中允许后台运行<br/>(3)小米手机：打开手机系统设置-->点击“电池”选项-->点击右上角设置图标-->再点击“应用智能省电”-->找到AutoDo-->选中无限制<br/>(4)华为手机：打开手机系统设置-->点击“电池”选项-->再点击“耗电排行”-->找到AutoDo-->点击应用启动管理-->关闭自动管理-->打开允许后台活动<br/>(5)三星手机：打开手机系统设置-->点击“应用程序信息”-->找到AutoDo-->点击“电池”选项-->选择“不受限制”选项即可<br/>(6)Motorola手机：打开手机系统设置-->点击“应用”模块-->找到AutoDo-->点击“电池”选项-->在管理电池用量中选择“无限制”选项即可<br/>(7)其他手机设置方法请参考以下流程：请进入“电池”或“电源相关”选项，关闭AutoDo的省电优化策略即可<br/>*部分手机型号的设置方式可能有所不同，请以手机自身情况为准',
						},
						{
							title: '3.允许App自启动',
							content: '(1)vivo手机：打开手机系统设置-->点击“应用与权限”选项-->再点击“权限管理”-->点击“权限”-->点击“自启动”-->找到AutoDo应用并开启自启动开关<br/>(2)OPPO手机：打开手机系统设置-->点击“应用管理”选项-->再点击“自启动管理”开关-->找到AutoDo应用并开启自启动开关<br/>(3)小米手机：打开手机系统设置-->点击“应用设置”选项-->点击“授权管理”-->再点击“自启动管理”-->找到AutoDo应用并开启自启动开关<br/>(4)华为手机：打开手机系统设置-->点击“应用和服务”选项-->再点击“应用启动管理”-->找到AutoDo应用并关闭自动管理-->开启手动管理的全部选项<br/>(5)三星手机：打开手机的“智能管理器”-->点击下方“实用工具”模块-->点击“应用程序管理”-->找到AutoDo并将“自动运行”开关打开<br/>(6)Motorola手机：打开手机的“手机管家”-->点击“应用自启”模块-->找到AutoDo并将开关打开即可<br/>(7)其他手机设置方法请参考以下流程：请找到手机的“安全中心”或“手机管家”，或在系统设置中找到权限管理，并将AutoDo的“自启动权限”打开即可<br/>*部分手机型号的设置方式可能有所不同，请以手机自身情况为准',
						}
					]
				},
				{
					title: '语音助手功能如何使用？',
					content: [
					{
						title: '',
						content: '1. 请在手机端开启语音助手功能，各品牌开启不同，按照手机说明开启即可<br/>2. 部分手机需同时开启蓝牙耳机唤醒<br/>3. 点击车机端语音按钮或方控键语音按钮唤醒'
					}]
				}
			],
			tableArrB: [{
					title: '连接问题',
					content: [{
							title: 'Q1:华为、荣耀手机熄屏状态下容易断开连接',
							content: 'A：华为、荣耀手机，因系统限制，熄屏后会断开连接；建议在AutoDo手机端->设置->快捷设置中：开启屏幕常亮功能，并将手机设置为不熄屏状态。',
						},
						{
							title: 'Q2:蓝牙列表已连接，但手机一直无法投屏',
							content: 'A：请检查车机端蓝牙->高级设置->管理已配对设备->已连接设备中的【多媒体】是否为勾选状态，需勾选此项才可连接投屏。',
						},
						{
							title:'Q3:针对海外阿曼、阿联酋等国家三星手机无法连接的情况',
							content:'请到车机MyCar-其它-信道设置进行选择'
						}
					],
				},
				{
					title: '回控问题',
					content: [{
							title: 'Q1:Android手机投屏后回控卡顿',
							content: 'A：Android手机投屏之后，立马回控可能会出现回控卡顿的情况，请等待5-10s后再操作',
						},
						{
							title: 'Q2:Color OS手机投屏以后无法回控',
							content: 'A：目前所有搭载Color OS的手机投屏以后无法支持回控（一加、OPPO等）。',
						},
						{
							title: 'Q3:使用方向盘或中控屏幕上的按键无法唤醒手机的语音助手',
							content: 'A：请在手机上的设置->语音助手->打开蓝牙唤醒开关，即可通过上述按键唤醒语音助手（不同手机品牌的开关位置可能有所不同）',
						},
						{
							title: 'Q4:手机连接投屏后，偶现无法回控？',
							content: '1) 开关车机或者手机蓝牙可以恢复；<br/>2) 删除车机和手机的蓝牙配对，重新配对可以恢复；<br/>3) 删除配对之后重启车机或者手机。',
						}
					],
				},
				{
					title: '投屏问题',
					content: [{
							title: 'Q1:手机投屏过程中，锁屏后，部分Android手机投屏会断开',
							content: '1) 投屏过程中，手机需一直保持亮屏状态，锁屏后，投屏画面将自动收起，再次唤醒手机屏幕，将继续投屏。建议您将App设置中的【亮度自动调节】和【屏幕常亮】开关均开启；<br/>2) 请根据您的手机设置允许AutoDo后台运行;<br/>3) 请根据您的手机设置将“休眠时始终保持网络连接开关”打开;<br/>4) AutoDo快捷设置中“网络连接方式”默认为“WLAN直连”，如果您的手机（比如华为、荣耀等）容易断开，请更换为“热点连接”方式；',
						},
						{
							title: 'Q2:如何从手机端结束投屏？',
							content: 'A：投屏过程中，在手机端App点击【断开】按钮即可结束投屏。',
						},
						{
							title: 'Q3:Android手机投屏后无声音',
							content: 'A：在Android手机投屏时，需将车机端的蓝牙通道切换至电话蓝牙通道，即可播放声音',
						},
						{
							title: 'Q4:Android手机投屏后自动播放音乐',
							content: 'A：请根据不同品牌手机的系统蓝牙设置，禁止连接蓝牙后自动播放音乐，并将音乐App从后台清除即可（不同手机品牌的开关位置可能有所不同）',
						}
					],
				},
				{
					title: '其他问题',
					content: [{
							title: 'Q1:手机端中【车辆】模块的功能是什么？',
							content: 'A：连接车机后点击车机端的【设置】，开启车辆信息的开关后，可在手机端的车辆模块中查看当前车辆的胎压、剩余油量、百公里油耗、档位、续航里程等车辆信息，点击刷新按钮可实时刷新最新的车辆数据。车辆熄火后，刷新按钮改为行程分析按钮，点击可获取本次行程的里程、耗时、平均油耗和平均速度等数据。',
						},
						{
							title: 'Q2:车机端的语音功能是什么？',
							content: 'A：当手机和车机连接后，车机端点击语音按钮，唤醒手机本身自带的语音助手，比如Siri等',
						},
						{
							title: 'Q3:车机端语音按钮点击无法唤醒手机语音助手？',
							content: '1）如果您需要使用手机语音助手功能，请确认投屏前，您的手机已经提前启用该功能;<br/>2）如果您在投屏过程中才启用的手机语音助手功能，建议先断开当前投屏，重新投屏；<br/>3）由于从车机唤醒手机语音助手需要2~3s左右，为避免语音状态错乱造成无法唤醒语音助手，请勿重复点击；<br/>4）如果出现3）中的问题无法唤醒，请开关车机蓝牙后重试',
						},
						{
							title: 'Q4:车机端何时会触发安全检测？',
							content: 'A：当车辆的档位为D档或R档时，若检测到当前车机投屏画面为影响驾驶员行驶的内容，则提示用户为了行车安全，无法在行驶中观看此投屏画面。若当前车辆的档位为P档或N档时，则不会开启安全检测。投屏后，车机端左下角显示图标证明安全检测已开启。',
						}
					],
				}
			],
		},
		IOS: {
			tableArrA: [{
					title: 'AutoDo支持的手机系统',
					content: [{
						title: 'iOS 13及以上版本',
						content: '',
					}, ],
				},
				{
					title: '如何连接AutoDo',
					content: [{
							title: '连接蓝牙',
							image: 'src/ios/01.png',
							view: true,
							content: '在车机蓝牙列表连接，并确保多媒体为勾选状态',
						},
						{
							title: '连接设备',
							image: 'src/ios/02.png',
							view: true,
							content: '点击加入车机Wi-Fi网络,连上车机网络后，建议您取消对此网络的自动加入，避免下次连接后无法使用网络',
						},
						{
							title: '屏幕镜像',
							image: 'src/ios/03.png',
							view: true,
							content: '从手机屏幕右上角下拉打开控制中心，点击屏幕镜像',
						},
						{
							title: '投屏',
							image: 'src/ios/04.png',
							view: true,
							content: '点击选择镜像设备',
						},
						{
							title: '选择蜂窝数据网络',
							image: 'src/ios/05.png',
							view: true,
							content: '为了确保您的手机可以正常上网，请选择使用蜂窝数据网络<br/>请参考“使用指南-iOS蜂窝数据网络提示框弹出方法”',
						},
					],
				},
				{
					title: 'iOS蜂窝数据网络提示框弹出方法',
					content: [{
						title: '',
						content: 'iOS手机连接AutoDo后，默认加入了车机Wi-Fi，由于车机没有网络，所以需要默认使用蜂窝数据网络，正常情况1分钟左右系统会自动弹出提示框，点击【使用蜂窝数据】即可连接互联网。若一直未弹出，请尝试以下两种方式是否能够解决：<br/>方法一：将已加入的车机Wi-Fi（DIRECT-xxxx）忽略后重新连接投屏，然后尝试打开需要使用网络的APP（比如浏览器，地图等应用）可加快提示框弹出，；<br/>方法二：如果按照方法一还是无法弹出，可忽略车机Wi-Fi（DIRECT-xxxx）后重启您的手机，重启成功后再连接AutoDo；<br/>说明：由于蜂窝网络数据使用提示弹窗是由系统控制，以上方法仅供参考。',
					}, ],
				},
				{
					title: '语音助手功能启用说明',
					content: [{
						title: '',
						content: '1. iPhone X及以上的手机:先开启Siri功能，将\'按下侧边按钮使用Siri\'开启<br/>2. iPhone X以下手机:先开启Siri功能，将\'按下主屏幕按钮使用Siri\'开启<br/>3. 点击车机端语音按钮或方控键语音按钮唤醒'
					}]
				},
				{
					title: 'AutoDo投屏模式说明',
					content: [{
						title: '',
						content:'在APP快捷设置中，一键切换，选择最适宜的投屏模式:<br/> AirPlay模式：默认模式，设备连接后，需在控制中心发起屏幕镜像，手机锁屏时投屏不中断。不过，使用iOS 17及以上版本的用户应注意，通过车机拨打或接听电话、唤醒语音助手时，可能会遇到声音兼容性问题。<br/> App内录模式：该模式下，用户在APP内可一键投屏，手机锁屏后投屏会自动断开，需要重新连接，但语音助手的交互体验和整体的声音兼容性更好。'
					}]
				}
			],
			tableArrB: [{
					title: '连接问题',
					content: [{
							title: 'Q1:iOS手机一直提示“无法加入网络”',
							content: 'A：请开关手机的Wi-Fi后重试。',
						},
						{
							title: 'Q2:蓝牙列表已连接，但手机一直无法投屏',
							content: 'A：请检查车机端蓝牙->高级设置->管理已配对设备->已连接设备中的【多媒体】是否为勾选状态，需勾选此项才可连接投屏。',
						},
						{
							title:'Q3:手机启用CarPlay后，为什么连接AutoDo后会断开？',
							content: 'A：手机启用CarPlay后，手机会优先连接车载CarPlay网络，导致AutoDo无法正常联网，如果您想使用AutoDo，建议您先关闭Carplay, 设置方法：“设置-通用-CarPlay车载-我的车-关闭”'
						},
						{
							title:'Q4:手机启用热点后，为什么连接AutoDo后会断开或无法连接？',
							content: 'A：苹果手机开启热点后，Wi-Fi会默认关闭，导致AutoDo无法连接车机网络，所以会断开，请您连接AutoDo时确认热点未开启'
						}
					],
				},
				{
					title: '回控问题',
					content: [{
							title: 'Q1:iOS手机投屏后回控不准，点击后无反应或打开错误应用',
							content: '1.首次连接后，需进行屏幕校准，校准过程中请不要触摸屏幕或移动手机；<br/>2.如果您调整了相关系统设置（比如灵敏度，手机方向锁定等）导致回控不准，需重新进行屏幕校准（快捷设置—>屏幕校准）；',
						},
						{
							title: 'Q2:在iOS手机投屏后，频繁点击屏幕无反应',
							content: 'A：请等待3s后重新操作',
						},
						{
							title: 'Q3:使用方向盘或中控屏幕上的按键无法唤醒手机的语音助手',
							content: 'A：请在手机上的设置->语音助手->打开蓝牙唤醒开关，即可通过上述按键唤醒语音助手（不同手机品牌的开关位置可能有所不同）',
						},
						{
							title: 'Q4:手机连接投屏后，偶现无法回控？',
							content: '1) 开关车机或者手机蓝牙可以恢复；<br/>2) 删除车机和手机的蓝牙配对，重新配对可以恢复；<br/>3) 删除配对之后重启车机或者手机。',
						}
					],
				},
				{
					title: '投屏问题',
					content: [{
							title: 'Q1:iOS手机投屏时，按下mode键切换至收音机或U盘音乐后，投屏退出',
							content: 'A：在iOS手机投屏后，若使用mode键切换至收音机或U盘音乐，我们将自动退出投屏',
						},
						{
							title: 'Q2:iOS手机投屏以后无法上网',
							content: 'A：iOS手机投屏车机后，会弹出“无线局域网似乎未接入互联网，您要暂时使用蜂窝数据吗”弹窗，点击【使用蜂窝数据】即可连接互联网。若一直未弹出请尝试以下三种方式是否能够解决<br/>1) 重新启动一下Wi-Fi开关或将Wi-Fi（Direct-xxxx）忽略后重新连接投屏；<br/>2) 重新启动iOS手机或App；<br/>3) 卸载重新在App Store中下载AutoDo，安装完成后，如提示网络选择，请选择蜂窝网络；',
						},
						{
							title: 'Q3:iOS手机投屏后，如何在车机端调出键盘输入文字？',
							content: 'A：iOS手机投屏后，想要在车机端投屏画面的输入文字，先点击输入框获取焦点，然后点击左侧键盘按钮 ，即可调出手机键盘。',
						},
						{
							title: 'Q4:如何从手机端结束投屏？',
							content: 'A：投屏过程中，在手机端App点击【断开】按钮即可结束投屏。',
						},
						{
							title: 'Q5:手机熄屏后，投屏画面消失',
							content: 'A：目前投屏过程中，需要将手机一直保持亮屏状态，锁屏后，投屏画面将自动收起，再次唤醒手机屏幕，将继续投屏。建议您将App设置中的【亮度自动调节】和【屏幕常亮】开关均开启',
						},
						{
							title: 'Q6:点击车机屏幕底部按钮后，投屏画面又自动弹出',
							content: 'A：建议您将iOS手机设置->显示与亮度->全天候显示屏功能关闭',
						},
						{
							title: 'Q7:iOS手机使用阿拉伯键盘，输入密码后无法解锁锁屏',
							content: 'A：请您将iOS手机设置中的通用->键盘->实体键盘->阿拉伯语->切换成阿拉伯语-123即可输入密码进行解锁',
						}
					],
				},
				{
					title: '其他问题',
					content: [{
							title: 'Q1:手机端中【车辆】模块的功能是什么？',
							content: 'A：连接车机后点击车机端的【设置】，开启车辆信息的开关后，可在手机端的车辆模块中查看当前车辆的胎压、剩余油量、百公里油耗、档位、续航里程等车辆信息，点击刷新按钮可实时刷新最新的车辆数据。车辆熄火后，刷新按钮改为行程分析按钮，点击可获取本次行程的里程、耗时、平均油耗和平均速度等数据。',
						},
						{
							title: 'Q2:车机端的语音功能是什么？',
							content: 'A：当手机和车机连接后，车机端点击语音按钮，唤醒手机本身自带的语音助手，比如Siri等',
						},
						{
							title: 'Q3:车机端语音按钮点击无法唤醒手机语音助手？',
							content: '1）如果您需要使用手机语音助手功能，请确认投屏前，您的手机已经提前启用该功能;<br/>2）如果您在投屏过程中才启用的手机语音助手功能，建议先断开当前投屏，重新投屏；<br/>3）由于从车机唤醒手机语音助手需要2~3s左右，为避免语音状态错乱造成无法唤醒语音助手，请勿重复点击；<br/>4）如果出现3）中的问题无法唤醒，请开关车机蓝牙后重试',
						},
						{
							title: 'Q4:车机端何时会触发安全检测？',
							content: 'A：当车辆的档位为D档或R档时，若检测到当前车机投屏画面为影响驾驶员行驶的内容，则提示用户为了行车安全，无法在行驶中观看此投屏画面。若当前车辆的档位为P档或N档时，则不会开启安全检测。投屏后，车机端左下角显示图标证明安全检测已开启。',
						},
						{
						title:'Q5:iPhone手机投屏后，在车机端使用语音助手或接打电话后，投屏无声音？',
						content:'A:iOS 17及以上，因系统原因，接打电话或使用语音助手后，声音通道发生切换未恢复导致无法播放声音，恢复方法：重新投屏或在车机端快速启停语音助手一次。'	
						}
					],
				},
			],
		},
	},
	en: { //英文
		header: 'Help Center',
		tableOne: 'User Guide',
		tableTwo: 'Q&A',
		Android: {
			tableArrA: [{
					title: 'AutoDo supported mobile phone systems',
					content: [{
						title: 'Android phones support OS version 8.0 and later',
						content: '',
					}, ],
				},
				{
					title: 'How do I connect to AutoDo',
					content: [{
							title: 'Anti-disconnection Settings',
							image: 'src/and/01.png',
							view: true,
							content: 'In order to ensure that AutoDo is stable, it is recommended that you set the anti-disconnection Settings <br/> For details about how to set this parameter, see User Guide -AutoDo Disconnection Prevention Settings.',
						},
						{
							title: 'Connect Bluetooth',
							image: 'src/and/02.png',
							view: true,
							content: 'Connect in the car Bluetooth list and make sure Multimedia is checked',
						},
						{
							title: 'Connecting Car',
							image: 'src/and/03.png',
							view: true,
							content: 'Click Connect in AutoDo',
						},
						{
							title: 'Projection screen',
							image: 'src/and/04.png',
							view: true,
							content: 'Click to start the screen',
						},
					]
				},
				{
					title: 'AutoDo anti-disconnection Settings',
					content: [{
							title: '1. Add the application to the background whitelist',
							content: '(1)vivo mobile phone: Open the multitasking interface --> Click the lock icon in the upper right corner of AutoDo to make it locked, or drag AutoDo downward<br/>(2)OPPO phone: Open the multi-task switching interface --> Click the icon in the upper right corner of AutoDo and the \'Lock\' button will appear. Click Lock<br/>(3) Xiaomi phone: Open the multitasking interface --> Long press AutoDo view will appear the lock icon, click the lock icon can be<br/>(4) Huawei Mobile phone: Open the multitasking screen --> Drag AutoDo downward to display the lock icon<br/>(5) Samsung mobile phone: Open the multitasking interface --> Click the application icon above AutoDo, and click to lock this application<br/>(6)Motorola mobile phone: Open the multitasking interface --> Click the application icon above AutoDo, click to lock this application<br/>(7) For other phone Settings, please refer to the following process: Swipe up from the bottom of the phone or click the ' +
								'<span>&quot;Multitasking&quot;</span>' +
								' button to enter the multitasking interface, and select Lock in the AutoDo view <br/>* The setting method of some phone models may be different, please refer to the phone itself'
						},
						{
							title: '2. Allow app to run in the background',
							content: '(1)vivo mobile phone: Open the mobile phone system Settings --> Click \'Battery\' option --> Click \'Background high power consumption\' --> Open the AutoDo high power consumption switch<br/>(2)OPPO mobile phone: Open the mobile phone system Settings --> Click \'Battery\' option --> Turn off the \'intelligent power consumption protection\' switch --> Click \'Custom power consumption protection\' --> Find AutoDo--> Select Allow background running<br/>(3) Xiaomi phone: Open the phone system Settings --> Click \'Battery\' option --> Click the setting icon in the upper right corner --> Then click \'Apply Smart Power Saving\' --> Find AutoDo--> Select Unlimited<br/>(4) Huawei mobile phone: Open mobile phone system Settings --> Click \'Battery\' option --> Then click \'Power Ranking\' --> Find AutoDo--> Click Application Startup Management --> Turn off Auto Management --> Open Allow background activities<br/>(5) Samsung mobile phone: open the phone system Settings - > click on the \'application information\' > find AutoDo -- - > click \'battery\' option - > select \'unrestricted\' option<br/>(6) Motorola mobile phone: Open the mobile phone system Settings --> Click the \'Application\' module --> Find AutoDo--> Click the \'battery\' option --> Select the \'unlimited\' option in the management battery usage<br/>(7) For other phone Settings, please refer to the following process: Go to the \'Battery\' or \'Power related\' option and turn off the power saving optimization policy of AutoDo<br/> * The setting method of some phone models may be different, please refer to the phone itself'
						},
						{
							title: '3. Allow the App to start automatically',
							content: '(1)vivo mobile phone: Open the mobile phone system Settings --> Click \'application and permission\' option --> Click \'Permission Management\' --> Click \'Permission\' --> Click \'self-start\' --> Find the AutoDo application and turn on the self-start switch<br/>(2)OPPO mobile phone: Open the mobile phone system Settings --> Click the \'Application Management\' option --> click the \'self-start management\' switch --> Find the AutoDo application and turn on the self-start switch<br/>(3) Xiaomi mobile phone: open the mobile phone system Settings --> Click \'Application Settings\' option --> Click \'Authorization Management\' --> Then click \'Self-start Management\' --> Find the AutoDo application and turn on the self-start switch<br/>(4) Huawei mobile phone: Open the mobile phone system Settings --> Click \'Apps and Services\' option --> Click \'App Startup Management\' --> Find the AutoDo app and turn off automatic management --> Enable all options for manual management<br/>(5) Samsung mobile phone: Open the \'Smart Manager\' of the mobile phone --> Click the \'Utility\' module below --> click \'Application Management\' --> Find AutoDo and turn on the \'Auto run\' switch<br/>(6)Motorola mobile phone: Open the \'phone manager\' --> click the \'application self-start\' module --> Find AutoDo and turn on the switch<br/>(7) For other phone Settings, please refer to the following process: Please find the \'Security Center\' or \'phone Manager\' of the phone, or find the permission management in the system Settings, and turn on the \'self-start permission\' of AutoDo<br/>* The setting method of some phone models may be different, please refer to the phone itself'
						}
					]
				},
				{
					title: 'How to use the voice assistant function?',
					content: [{
						title: '',
						content: '1. Please enable the voice assistant function on your mobile phone. Different brands can activate it according to the instructions on your phone<br/>2. Some phones require Bluetooth earphones to be turned on simultaneously for wake-up<br/>3. Click the voice button on the car console or the voice button on the control panel to wake up'
					}]
				}
			],
			tableArrB: [{
					title: 'Connection issue',
					content: [{
							title: 'Q1: Huawei and Honor phones are prone to disconnecting when in the lock screen state.',
							content: 'A: For Huawei & Honor smartphones, due to system restrictions, the connection will be disconnected after the screen is turned off. It is suggested to turn on the \'Keep Screen On\' option in AutoDo phone settings, and set the phone to never turn off screen.'
						},
						{
							title: 'Q2: The Bluetooth list is connected, but the phone cannot project screens all the time.',
							content: 'A: Please check if the Multimedia option is selected in the \'Connected Devices\' in the Advanced Settings of the Car Terminal Bluetooth. This option needs to be selected in order to connect to the projector.'
						},
						{
							title:'Q3: In response to the situation where Samsung phones in overseas countries such as Oman and the UAE cannot connect ',
							content:' Please go to the MyCar-Channel Settings on the car\'s infotainment system.'
						}
					],
				},
				{
					title: 'Feedback Control Issues',
					content: [{
							title: 'Q1: Stuttering when controlling an Android phone screen mirroring',
							content: 'A: After the Android phone is projected, there may be a lag in the operation when trying to immediately control it. Please wait for 5-10s before operating.',
						},
						{
							title: 'Q2: Can\'t control the Color OS phone after screen projection.',
							content: 'A: At present, all phones with Color OS can no longer support remote control after projection (e.g. OnePlus, OPPO, etc.).',
						},
						{
							title: 'Q3: Cannot wake up the phone\'s voice assistant using the steering wheel or buttons on the central control screen.',
							content: 'A: On your mobile phone, go to Settings -> Voice Assistant -> Open Bluetooth Wake-up Switch, then you can use the above button to wake up the voice assistant (the switch position may be different depending on the brand of the phone).'
						},
						{
							title: 'Q4: After connecting the phone to the projection screen, there is occasionally no remote control?',
							content: '1. The Bluetooth of the car machine or mobile phone can be restored;<br/>2. Delete the Bluetooth pairing between the car and the phone, and the re-pairing can be restored;<br/>3. Restart the car or phone after deleting the pairing.',
						}
					]
				},
				{
					title: 'Projection Issues',
					content: [{
							title: 'Q1: For some Android phones, the screen projection will be disconnected when the phone is locked during the screen projection process.',
							content: '1) During the screen mirroring process, the phone needs to keep the screen lit, if not, the screen mirroring picture will automatically retract, and the screen can be awakened to continue the mirror. It is suggested that you turn on both the \'Brightness Automatic Adjustment\' and \'Always screen On\' switches in App settings; </br>2) Please set up your phone to allow AutoDo to run in background;</br>3) Please turn on the switch of \'Always keep network connection in sleep\' according to your phone settings;</br>4) The default \'Network Connection Type\' in AutoDo Quick Settings is \'Direct WLAN Connection\'. If your phone (For example: Huawei or Honor) has a tendency to disconnect, please switch to \'Hot Spot Connection\'.'
						},
						{
							title: 'Q2: How to end the screen projection from the mobile end?',
							content: 'A: During the projection process, you can end the projection by clicking the \'Disconnect button on the mobile app.'
						},
						{
							title: 'Q3: No sound when casting Android phone to a screen.',
							content: 'A: When projecting on an Android phone, you need to switch the car unit\'s Bluetooth channel to the phone Bluetooth channel to play audio.'
						},
						{
							title: 'Q4: Automatically playing music after projecting Android phone screen',
							content: 'A: To stop the automatic playback of music after disabling Bluetooth setting for different brands of mobile phones, clear the music App from the background (the switch positions may vary for different brands of phones).'
						}
					]
				},
				{
					title: 'Other questions',
					content: [{
							title: 'Q1: What are the functions of the ' +
								'<span>&quot;Vehicle&quot;</span>' + ' module in the mobile version?',
							content: 'A: After connecting the car terminal, click the \'Settings\' on the car terminal, and after turning on the switch for the vehicle information, you can view the current vehicle\'s tire pressure, remaining fuel, fuel consumption per 100 kilometers, gear, cruising range and other vehicle information in the Vehicle module of the mobile terminal. Click Refresh button for real-time refresh of the latest vehicle data. When the vehicle is turned off, the Refresh button will change to Trip Analysis button, and you can get the data of mileage, time, average fuel consumption and average speed of this trip by clicking it.'
						},
						{
							title: 'Q2: What is the voice function of the car terminal?',
							content: 'A: After connecting the phone and the car player, click the voice button on the car player to wake up the voice assistant that comes with the phone itself, such as Siri, etc.'
						},
						{
							title: 'Q3: Can\'t the mobile phone voice assistant be awakened by clicking the voice button on the car?',
							content: '1) If you need to use the mobile phone voice assistant function, please confirm that your mobile phone has enabled this function in advance before casting;</br>2) If you enable the mobile phone voice assistant function during the screencasting process, it is recommended to disconnect the current screencasting and recast the screen;</br>3) Since it takes about 2 to 3 seconds to wake up the mobile phone voice assistant from the car machine, in order to avoid the confusion of the voice status and the inability to wake up the voice assistant, please do not click repeatedly;</br>4) If the problem in 3) cannot be woken up, please turn on and off the car\'s Bluetooth and try again.'
						},
						{
							title: 'Q4: When does the vehicle terminal trigger a security check?',
							content: 'A: When the gear of the vehicle is in D or R, if the current car screen projection is content that affects the driver\'s driving, the user will be prompted that for the safety of driving, it is not possible to watch the projection screen while driving. If the current gear of the vehicle is P or N, no safety check will be activated. After projection, an icon at the lower left corner of the car terminal indicates that the safety check has been enabled.'
						}
					]
				}
			],
		},
		IOS: {
			tableArrA: [{
					title: 'AutoDo supported mobile phone systems',
					content: [{
						title: 'iOS 13 or later',
						content: '',
					}, ]
				},
				{
					title: 'How do I connect to AutoDo',
					content: [{
							title: 'Connect Bluetooth',
							image: 'src/ios/01.png',
							view: true,
							content: 'Connect in the car Bluetooth list and make sure Multimedia is checked',
						},
						{
							title: 'Connecting device',
							image: 'src/ios/02.png',
							view: true,
							content: 'Click to join the car Wi-Fi network. After connecting to the car Wi-Fi network, it is recommended that you cancel the automatic joining of this network to avoid being unable to use the network after the next connection',
						},
						{
							title: 'Screen mirroring',
							image: 'src/ios/03.png',
							view: true,
							content: 'Pull down the Control center from the top right corner of the phone screen and tap the screen image',
						},
						{
							title: 'Projection screen',
							image: 'src/ios/04.png',
							view: true,
							content: 'Click to select mirror device',
						},
						{
							title: 'Select a cellular data network',
							image: 'src/ios/05.png',
							view: true,
							content: 'To ensure that your phone can access the Internet properly, choose to use a cellular data network<br/>Please refer to the User Guide - How to pop up the iOS Cellular Data Network Prompt Box.',
						},
					]
				},
				{
					title: 'The iOS cellular data network dialog box is displayed',
					content: [{
							title: '',
							content: 'After the iOS mobile phone connects to AutoDo, the car Wi-Fi is added by default. Since the car does not have a network, it is necessary to use the cellular data network by default. Normally, the system will automatically pop up a prompt box about 1 minute and click \'Use cellular data\' to connect to the Internet. If it does not pop up, try the following two methods to solve the problem:</br>Way 1: Ignore the added car Wi-Fi (DIRECT-xxxx) and reconnect to the screen, and then try to open the APP that needs to use the network (such as browser, map and other applications) to speed up the prompt box.</br>Way 2: If it still fails to pop up according to method 1, ignore the car Wi-Fi (DIRECT-xxxx) and restart your phone, and then connect to AutoDo after the restart is successful;</br>Note: Because the cell network data use prompt pop-up window is controlled by the system, the above method is for reference only.'
						}

					]
				},
				{
					title: 'How to use the voice assistant function?',
					content: [{
						title: '',
						content: '1. iPhone X and above: First, turn on the Siri function and turn on the Siri switch by pressing the side button<br/>2. iPhone X and the following phones: First enable the Siri function, then turn on the \'Press the home screen button to use Siri\' button<br/>3. Click the voice button on the car console or the voice button on the control panel to wake up'
					}]
				},
				{
					title: 'AutoDo screen projection mode description',
					content: [{
							title: '',
							content:'In the app settings, one click switch and select the most suitable screen mirroring mode: <br/> AirPlay mode: default mode. After the device is connected, screen mirroring needs to be initiated in the control center, and the screen mirroring will not be interrupted when the phone is locked. However, users using iOS 17 and above should be aware that they may encounter sound compatibility issues when making or answering calls or waking up the voice assistant through the car phone. <br/> App recording mode: In this mode, users can cast the screen with one click within the app. After the phone locks the screen, the cast will automatically disconnect and require reconnection. However, the interactive experience and overall sound compatibility of the voice assistant are better.'
					}]
				}
			],
			tableArrB: [{
					title: 'Connection issue',
					content: [{
							title: 'Q1: iOS phone keeps prompting unable to join network',
							content: 'A: Please turn off the Wi-Fi of your phone and try again.',
						},
						{
							title: 'Q2: The Bluetooth list is connected, but the phone cannot be projected all the time.',
							content: 'A: Please check if the Multimedia option in the Managed Paired Devices -> Advanced Settings -> Bluetooth of the car machine is checked. This option needs to be checked in order to connect the projection.',
						},
						{
							title: 'Q3:Why does the connection to AutoDo disconnect after enabling CarPlay on the phone?',
							content: 'A:After enabling CarPlay on your phone, the device prioritizes connecting to the in-car CarPlay network, preventing AutoDo from accessing the internet normally. If you wish to use AutoDo, it\'s recommended to disable CarPlay first. To do so, navigate to \'Settings - General - CarPlay - My Car - Disable.\''
						},
						{
							title:'Q4: Why is AutoDo disconnected or unable to connect when hotspot is enabled on my phone?',
							content: 'A: After turning on the hotspot on the iPhone, Wi Fi will be turned off by default, causing AutoDo to be unable to connect to the car network, so it will be disconnected. Please confirm that the hotspot is not turned on when connecting to AutoDo'
						}
					],
				},
				{
					title: 'Feedback Control Problem',
					content: [{
							title: 'Q1: The screen projection via iOS mobile phone is inaccurate and unresponsive; clicking has no effect or opens the wrong application.',
							content: '1) After the first connection is made, you need to calibrate the screen. Don\'t touch the screen or move the phone during the calibration process; </br>2) if you have adjusted related system settings (such as sensitivity, phone orientation lock, etc.), causing the feedback to be inaccurate, you need to recalibrate the screen (Quick Settings -> Screen Calibration).'
						},
						{
							title: 'Q2: No response when frequently tapping the screen after screen mirroring on iOS phones',
							content: 'A: Please wait 3 seconds and try again.',
						},
						{
							title: 'Q3: Cannot use the steering wheel or the buttons on the center console to wake the phone\'s voice assistant.',
							content: 'A: Please go to Settings-> Voice Assistant-> Turn on Bluetooth Wake Up Switch on your phone, then you can wake up the Voice assistant by the above button (the switch position may vary for different phone brands).'
						},
						{
							title: 'Q4：After connecting the mobile phone to the projector, the remote control is often not available?',
							content: '1. The Bluetooth of the car machine or mobile phone can be restored;<br/>2. Delete the Bluetooth pairing between the car and the phone, and the re-pairing can be restored;<br/>3. Restart the car or phone after deleting the pairing.',
						}
					]
				},
				{
					title: 'Projection Issue',
					content: [{
							title: 'Q1: When projecting with an iOS phone, after pressing the mode key to switch to radio or U disk music, the projection exits.',
							content: 'A: Once you project from iOS mobile, if you switch to radio or USB music using the mode key, we will automatically exit the projection.',
						},
						{
							title: 'Q2: Cannot access the internet after projecting iOS phone.',
							content: 'A: When you project your iOS phone to the car, a popup \'The wireless network seems to be unreachable, do you want to temporarily use cellular data?\' will appear. Click on \'Use Celluar Data\' to connect to the Internet. If it does not show, please try the following three ways to see if it can be solved: </br>1) Restart the Wi-Fi switch or ignore the Wi-Fi Direct-xxxx and reconnect the projection </br>2) Restart the iOS phone or App </br>3) Uninstall and re-download AutoDo from the App Store. After installation, if the network selection is prompted, please select the cellular network.'
						},
						{
							title: 'Q3: How to open the keyboard to type text on car stereo after projecting from iOS phone?',
							content: 'A: After projecting iOS phones, if you want to input text in the car unit for the projection screen, first click the input box to get the focus, then click the left keyboard button to bring out the phone\'s keyboard.'
						},
						{
							title: 'Q4: How do I end screen mirroring from my phone?',
							content: 'A: To end the screen projection, click the \'Disconnect\' button on the mobile app.'
						},
						{
							title: 'Q5: The projection screen disappears after the phone is turned off.',
							content: 'A: Currently during casting, your phone must remain on and the projection will be terminated when the phone is locked. After waking up the screen again, the casting will continue. We suggest that you enable both the \'Auto Brightness\' and \'Keep Screen On\' switches in the App settings.'
						},
						{
							title: 'Q6: After clicking the button at the bottom of the car\'s screen, the projection screen will pop out again.',
							content: 'A: We suggest you to turn off the \'Always On Display\' function in your iOS phone\'s Settings -> Display & Brightness.'
						},
						{
							title: 'Q7: Unable to unlock the lock screen after entering the password using the Arabic keyboard on iOS phone.',
							content: 'A: Please go to Settings in your iOS phone, then to General, Keyboard, Physical Keyboard and Arabic and switch to Arabic-123 to input the password to unlock.'
						}
					]
				},
				{
					title: 'Other questions',
					content: [{
							title: 'Q1: What is the function of Vehicle module in mobile device?',
							content: 'A: After connecting the car machine, click the [Settings] on the car machine side, and then you can view the current vehicle\'s tire pressure, remaining oil volume, 100 km fuel consumption, gear, cruising range and other vehicle information in the vehicle module on the mobile side. Click the refresh button to instantly refresh the latest vehicle data. After the car is turned off, the refresh button is changed to the trip analysis button, click to get mileage, time, average fuel consumption and average speed data for the trip.'
						},
						{
							title: 'Q2: What is the voice functionality on the car machine?',
							content: 'A: After connecting the mobile phone and the car machine, the car machine clicks the voice button to wake up the voice assistant built in the mobile phone, such as Siri, etc.'
						},
						{
							title: 'Q3: Can\'t the mobile phone voice assistant be awakened by clicking the voice button on the car?',
							content: '1) If you need to use the mobile phone voice assistant function, please confirm that your mobile phone has enabled this function in advance before casting;</br>2) If you enable the mobile phone voice assistant function during the screencasting process, it is recommended to disconnect the current screencasting and recast the screen;</br>3) Since it takes about 2 to 3 seconds to wake up the mobile phone voice assistant from the car machine, in order to avoid the confusion of the voice status and the inability to wake up the voice assistant, please do not click repeatedly;</br>4) If the problem in 3) cannot be woken up, please turn on and off the car\'s Bluetooth and try again.'
						},
						{
							title: 'Q4: When will the vehicle terminal trigger security checks?',
							content: 'A: When the gear is in D or R, if the detection shows that the current projection content may affect the driver\'s driving, the user will be prompted that viewing this projection image while driving is not allowed for security purposes. If the current car gear is P or N, safety inspection will not be opened.After projection, an icon at the bottom left of the car unit will display to certify that safety inspection is enabled.'
						},
						{
							title:'Q5:Is there no sound during screen mirroring on an iPhone when using a voice assistant in the car or making phone calls ?',
							content:'A: For iOS 17 and above, due to system issues, when making calls or using the voice assistant, the phone\'s sound channel may switch but not automatically recover, resulting in the inability to play sound. The recovery method is to re project the screen or quickly start and stop the voice assistant once on the car console.'
						}
					]
				}
			],
		},
	},
	ar: { //阿拉伯语
		header: 'مركز المساعدة',
		tableOne: 'استخدم الدليل',
		tableTwo: 'سؤال وجواب',
		Android: {
			tableArrA: [{
					title: 'نظام الهاتف الخليوي المدعوم من قبل اوتو',
					content: [{
						title: 'يدعم Android إصدارات 8.0 أو أكثر',
						content: '',
					}, ]
				},
				{
					title: 'كيف توصيل أودو؟',
					content: [{
							title: 'وحدة الأمان',
							image: 'src/and/01.png',
							view: true,
							content: 'من أجل ضمان استخدام Autodo مستقرة، يوصى بإجراء إعدادات دفاعية<br/>طريقة الإعدادات يرجى الرجوع إلى دليل الاستخدام -إعدادات Autodo المقاومة',
						},
						{
							title: 'قم بتوصيل البلوتوث',
							image: 'src/and/02.png',
							view: true,
							content: 'التوصيل في قائمة البلوتوث، والتأكد من وجود الوسائط المتعددة لتحديد وضع',
						},
						{
							title: 'قم بتوصيل المحرك',
							image: 'src/and/03.png',
							view: true,
							content: 'انقر فوق الاتصال في Autodo',
						},
						{
							title: 'التصويت الشاشة',
							image: 'src/and/04.png',
							view: true,
							content: 'انقر للاطلاق',
						}
					]
				},
				{
					title: 'اوتودو)، قم بتثبيت السريّة',
					content: [{
							title: '1 سيضاف التطبيق إلى الكواليس لتصفية القائمة البيضاء',
							content: '(1) هاتف VVO المحمول: افتح واجهة متعددة المهام -> انقر على أيقونة الأقفال في الزاوية اليمنى العليا لأوتو دو إلى حالة قفل، أو اسحب Autodo لأسفل<br/>(2) هواتف OPPO المحمولة: فتح واجهة متعددة المهام -> عند النقر على أيقونة Autodo في الزاوية اليمنى العليا، يظهر زر قفل، والضغط على القفل<br/>(3) هاتف الدخن المحمول: فتح واجهة متعددة المهام -> على رؤية Autodo تظهر أيقونة القفل، انقر على أيقونة القفل<br/>(4) هواهوا هواتفهم الخلوية: فتح واجهة متعددة المهام -> اسحب Autodo لأسفل يمكن أن يظهر أيقونة قفل<br/>(5) الهواتف المحمولة الثلاثية النجوم: فتح واجهة متعددة المهام -> انقر على أيقونة AUTODO الأعلى، انقر على قفل هذا التطبيق<br/>(6) هاتف Motorola: فتح واجهة متعددة المهام -> انقر على أيقونة فوق Autodo وقم بقفل هذا التطبيق<br/>(7) طرائق تصميم الهواتف النقالة الأخرى بالرجوع إلى العملية التالية: الانزلاق إلى أعلى من أسفل الهاتف أو النقر على زر متعدد المهام، والدخول إلى واجهة متعددة المهام واختيار القفل في عرض أوتو دو<br/>* يمكن تصميم بعض أنواع الهواتف النقالة بطرق مختلفة، يرجى الرجوع إلى حالة الهواتف المحمولة',
						},
						{
							title: '2 -السماح للتطبيقات الخلفية بتشغيل',
							content: '(1) هاتف Vivo: قم بتشغيل نظام الهاتف المحمول -> انقر على خيار البطارية -> ثم انقر على ارتفاع استهلاك الطاقة في الكواليس -> افتح مفاتيح التبديل العالية الاستهلاك في أوتودو<br/>(2) هواتف OPPO: قم بتشغيل نظام الهاتف الخلوي -> انقر على خيار البطارية -> أطفئ مفتاح حماية الطاقة الكهربائية الذكية -ثم انقر على الحماية الذاتية لاستهلاك الطاقة -> ابحث عن AUTOD-> للسماح بتشغيل الكواليس<br/>(3) هاتف الدخن: قم بتشغيل نظام الهاتف الخلوي -> انقر على خيار البطارية -> انقر على أيقونة في الزاوية اليمنى العليا -ثم انقر على المحافظة على الطاقة من أجل الذكاء التطبيقي -> العثور على Autodo -> لا يوجد اختيار محدد<br/>(4) هواوي هواوي: قم بتشغيل نظام الهاتف الخلوي -> انقر على خيار البطارية -> انقر على التفريغ عالي الطاقة -> اعثر على Autodo--> انقر على إدارة بدء التشغيل في التطبيق -> إغلاق الإدارة التلقائية -> السماح بأنشطة المكتب الخلفي المسموح به<br/>(5) سامسونج الهاتف المحمول: إعدادات النظام -بتشغيل هاتفها -للبغايا انقر معلومات التطبيقات --العثور على خيارات AutoDo --> انقر على البطاريات --أكبر من أن غير مقيد الخيار<br/>(6) هواتف Motorola: يمكن خيار غير محدود لإدارة استهلاك البطارية هو خيار خيار غير محدود<br/>(7) ويُرجى الرجوع إلى العملية التالية في طريقة تصميم الهواتف النقالة الأخرى: يرجى إدخال خيار البطارية أو المتصلة بالطاقة، وإغلاق استراتيجية الاستخدام الأمثل للكهرباء في أوتودو<br/>* يمكن تصميم بعض أنواع الهواتف النقالة بطرق مختلفة، يرجى الرجوع إلى حالة الهواتف المحمولة',
						},
						{
							title: '3 يسمح للتشغيل الذاتي',
							content: '(1) هاتف Vivo: قم بتشغيل نظام الهاتف النقال -> انقر على خيار التطبيق والاختصاص -> انقر على إدارة الصلاحيات -> انقر على الاختصاص -> انقر على البدء الذاتي -> ابحث عن تطبيق Autodo وافتح مفتاح التشغيل الذاتي<br/>(2) هواتف OPPO: قم بتشغيل نظام الهاتف النقال -> انقر على خيار إدارة التطبيقات -ثم انقر على مفتاح الإدارة الذاتية التشغيل -> اعثر على تطبيق Autodo وأشغله<br/>(3) هاتف الدخن: قم بتشغيل نظام الهاتف النقال -> انقر على خيار خصائص التطبيق -> انقر على إدارة تفويض السلطة --ثم انقر على إدارة بدء التشغيل -> ابحث عن تطبيق Autodo وفتح مفتاح التشغيل الذاتي<br/>(4) هواوي: قم بتشغيل نظام الهاتف المحمول -> انقر على خيار التطبيقات والخدمات -> انقر على إدارة بدء التطبيق -> اعثر على تطبيق Autodo وأغلق الإدارة المؤتمتة -> جميع الخيارات لإدارة التشغيل اليدوي<br/>(5) الهواتف المحمولة الثلاثية النجوم: أجهزة الإدارة الذكية التي تفتح الهواتف النقالة -> انقر على وحدة الأدوات العملية أدناه -> انقر على إدارة التطبيقات -> للعثور على Autodo وتشغيل مفتاح التشغيل الآلي<br/>(6) هاتف Motorola: مدبرة منزل الهاتف المحمول التي تفتح هاتفها المحمول -> انقر على وحدة التطبيق الذاتية التطبيق -بمجرد العثور على أوتودو وتشغيل المفتاح<br/>(7) أما الطرائق الأخرى لتحديد الهواتف النقالة فيرجى الرجوع إلى العملية التالية: يرجى العثور على مركز أمان أو مدبر هاتف للهواتف الخلوية، أو العثور على إدارة الصلاحيات في إعدادات النظام، وفتح صلاحية التشغيل لأوتو دو<br/>* يمكن تصميم بعض أنواع الهواتف النقالة بطرق مختلفة، يرجى الرجوع إلى حالة الهواتف المحمولة',
						}
					]
				},
				{
					title: 'كيف يمكنني استخدام وظيفة مساعد صوت ؟',
					content: [{
						title: '',
						content: 'لرجاء فتح مساعد الصوت وظيفة في نهاية الهاتف المحمول ، وفتح مختلف العلامات التجارية ، وفقا لتعليمات الهاتف المحمول يمكن أن تفتح<br/>بعض الهواتف النقالة تحتاج إلى فتح سماعة بلوتوث في نفس الوقت استيقظ<br/>انقر على زر الصوت في نهاية السيارة أو مربع زر التحكم في الصوت استيقظ'
					}]
				}
			],
			tableArrB: [{
					title: 'مشكلة الاتصال',
					content: [{
							title: 'من السهل قطع الاتصال بهاتف هواوي هواوي المجيد عندما يكون معلقا:Q1',
							content: 'أ: هواواتف هواوي هواوي تشونغ، التي تنقطع بعد رفع الشاشة بسبب قيود النظام ؛ يُوصى به في إعدادات سريعة في نهاية هاتف أوتودو النقال -<: تُشغل الشاشة بشكل لامع وتُضبط الهواتف الخلوية في حالة خالية من الشاشة.',
						},
						{
							title: 'قائمة بلوتوث متصلة، ولكن الهواتف الخلوية لا تعمل:Q2',
							content: 'أ: تحقق من بلوتوث في مقدمة المركبة -> التصميم المتقدم -الإدارة في وحدة التنسيق/وحدة التوصيل [الوسائط المتعددة] إذا كان من الضروري تحديد وضع التوصيل للشاشة.',
						},
						{
							title:'ضد عدم القدرة على الاتصال بالهواتف المحمولة التي تعمل على ثلاثة نجوم في بلدان مثل عمان والإمارات العربية المتحدة في الخارج:Q3',
							content:'يرجى الذهاب إلى محرك Mycar -إعدادات القناة للاختيار'
						}
					],
				},
				{
					title: 'قضية العودة',
					content: [{
							title: ' أسقطت أندرويد هاتفها المحمول إلى كاتون:Q1',
							content: 'أ: بعد أن يلقي أندرويد بشاشة، قد يحدث رد كادون على الفور، يرجى الانتظار حتى 5-10 S قبل تشغيله',
						},
						{
							title: 'لا يمكن إعادة توجيه الهاتف كولور وس بعد إلقاطه بشاشة:Q2',
							content: 'أ: لا يمكن حالياً دعم إعادة توجيه جميع الهواتف المحمولة التي تحمل كولور وس (إضافة واحدة، أوبو، وما إلى ذلك).',
						},
						{
							title: 'المساعد الصوتي للهاتف النقال لا يمكن إيقاظه باستخدام عجلة القيادة أو الزر على شاشة التحكم الوسطى:Q3',
							content: 'أ: ضبط مفتاح إيقاظ البلوتوث على الهاتف المحمول -> مساعد الصوت -> يوقظ المساعد الصوتي من خلال مفتاح التنبيه المذكور أعلاه (قد يكون هناك تغيير في مكان المفتاح في العلامات التجارية للهواتف النقالة)',
						},
						{
							title: 'بعد ربط الهاتف بشاشة، لا يمكن إعادة التحكم في بعض الأحيان؟:Q4',
							content: '1. يمكن استعادة بلوتوث آلة السيارة أو الهاتف المحمول.<br/>2. احذف الاقتران بين السيارة والهاتف المحمول ، ويمكن استعادة إعادة الاقتران ؛<br/>3. أعد تشغيل السيارة أو الهاتف بعد حذف الاقتران.',
						}
					],
				},
				{
					title: 'مشكلة إلتقاط',
					content: [{
							title: 'عند إلقاء الشاشة، ينقطع جزء من شاشة أندرويد بعد قفل قفل:Q1',
							content: '(1) يجب أن تظل الهواتف مشعة طوال عملية إلقائها على الشاشة، وبعد إغلاقها تُرفع تلقائيا وتُوقظ الشاشة مرة أخرى وتستمر في إلقائها. يقترح أن تفتح مفاتيح التبديل في إعدادات APP<br/>(2) يرجى السماح بتشغيل الكواليس Autodo استناداً إلى إعدادات هاتفك الخلوي ؛<br/>(3) يرجى تشغيل مفتاح الربط الشبكي في حالة السبات وفقاً لإعدادات هاتفك المحمول ؛<br/>(4) افتراضي لـ وصلة الربط الشبكي في إعدادات AUTODO السريعة هو Wlan مستقيم، وإذا كان هاتفك (مثل هواوي، المجد، وما إلى ذلك) يمكن فصله بسهولة، يرجى استبداله بـ وصلة الساخنة ؛',
						},
						{
							title: 'كيف تنهى الشاشة من نهاية الهاتف؟:Q2',
							content: 'أ: عند وضع الشاشة، تنقر على زر عند نهاية الهاتف المحمول',
						},
						{
							title: 'لا صوت لهاتف أندرويد:Q3',
							content: 'أ: عند إلقاء شاشة جهاز أندرويد، يمكن تشغيل الصوت عن طريق تحويل قناة البلوتوث في نهاية المركبة إلى قناة بلوتوث الهاتف',
						},
						{
							title: 'تُشغل الموسيقى تلقائياً بعد أن تُشغل شاشة أندرويد:Q4',
							content: 'أ) استناداً إلى إعدادات البلوتوث في مختلف العلامات التجارية للهواتف، يمكن حظر الاتصال بالبلوتوث للتشغيل التلقائي للموسيقى بعد البلوتوث وإزالة APP من الكواليس (قد تكون هناك اختلافات في أماكن التبديل في مختلف العلامات التجارية للهواتف النقالة)',
						}
					],
				},
				{
					title: 'أسئلة أخرى',
					content: [{
							title: 'ما هي وظيفة الوحدة في نهاية الهاتف؟:Q1',
							content: '(أ) بعد الاتصال بالمركبة، انقر على الطرف الطرفية للمركبة، يفتح المفتاح الذي يفتح معلومات عن المركبة معلومات عن ضغط الإطار الحالي للمركبات، والفائض، واستهلاك الوقود على مسافة 100 كيلومتر، والمستوى، والمسافات الإضافية، وما إلى ذلك، في وحدة المركبة على الطرف الجوال، والضغط على زر المستكمل لتحديث أحدث البيانات المتعلقة بالمركبات في الوقت الحقيقي. وبعد إطفاء محرك السيارة، تم تغيير زر التحديث إلى أزرار تحليل الرحلة، حيث يمكن الحصول على بيانات عن الأميال التي تستغرقها الرحلة، والوقت الذي تستغرقه، ومتوسط استهلاك الوقود، ومتوسط السرعة.',
						},
						{
							title: 'ما هي وظيفة الصوت في محطة القيادة؟:Q2',
							content: 'أ: عندما يكون الهاتف متصلا بهاتف محمول، ينقر على زر الصوت لتنبيه مساعدي الهاتف النقال، مثل السيري، وما إلى ذلك',
						},
						{
							title: 'ألا يمكن إيقاظ المساعد الصوتي للهاتف المحمول بالضغط على زر الصوت الموجود في السيارة؟:Q3',
							content: 'إذا كنت بحاجة إلى استخدام وظيفة المساعد الصوتي للهاتف المحمول، فيرجى التأكد من أن هاتفك المحمول قد قام بتمكين هذه الوظيفة مسبقًا قبل الإرسال؛(1)</br>إذا قمت بتمكين وظيفة المساعد الصوتي للهاتف المحمول أثناء عملية تسجيل الشاشة، فمن المستحسن فصل تسجيل الشاشة الحالي وإعادة بث الشاشة؛(2)</br>نظرًا لأن الأمر يستغرق حوالي 2 إلى 3 ثوانٍ لإيقاظ المساعد الصوتي للهاتف المحمول من آلة السيارة، لتجنب ارتباك حالة الصوت وعدم القدرة على إيقاظ المساعد الصوتي، يرجى عدم النقر بشكل متكرر؛(3)</br>إذا كانت المشكلة في 3) لا يمكن تنبيهها، فيرجى تشغيل وإيقاف تشغيل بلوتوث السيارة والمحاولة مرة أخرى.(4)'
						},
						{
							title: 'متى يبدأ فحص السلامة عند نهاية العربة؟:Q4',
							content: 'أ) عندما تكون المركبة من الدرجة D أو الدرجة R، وعندما يكتشف أن الصورة الحالية للمركبة تؤثر على السائقين، يُنصح المستخدمون بعدم مشاهدة هذه الصورة أثناء الرحلة من أجل سلامة حركة السيارات. ولا تفتح اختبارات السلامة عندما تكون المركبة الحالية في رتبة ف أو نون. بعد الرفع، تظهر أيقونة في الزاوية اليسرى السفلى من نهاية المحرك أن اختبار السلامة قد تم تشغيله.',
						}
					],
				}
			],
		},
		IOS: {
			tableArrA: [{
					title: 'نظام الهاتف الخليوي المدعوم من قبل اوتو',
					content: [{
						title: 'IOS 13 وما فوق',
						content: '',
					}, ],
				},
				{
					title: 'كيف توصيل أودو؟',
					content: [{
							title: 'قم بتوصيل البلوتوث',
							image: 'src/ios/01.png',
							view: true,
							content: 'التوصيل في قائمة البلوتوث، والتأكد من وجود الوسائط المتعددة لتحديد وضع',
						},
						{
							title: 'معدات الاتصال',
							image: 'src/ios/02.png',
							view: true,
							content: 'بعد النقر على الانضمام إلى شبكة Wi-Fi الخاصة بالمركبات، يوصى بإلغاء الانضمام التلقائي إلى الشبكة وتجنب عدم استخدام الشبكة بعد الاتصال التالي',
						},
						{
							title: 'عدسات الشاشة',
							image: 'src/ios/03.png',
							view: true,
							content: 'اسحب مركز التحكم من الزاوية اليمنى العليا لشاشة الهاتف وانقر على المرآة الشاشة',
						},
						{
							title: 'التصويت الشاشة',
							image: 'src/ios/04.png',
							view: true,
							content: 'انقر لاختيار جهاز المرآة',
						},
						{
							title: 'اختر شبكة البيانات الخلوية',
							image: 'src/ios/05.png',
							view: true,
							content: 'من أجل التأكد من أن هاتفك يعمل بشكل جيد على الإنترنت، يرجى اختيار استخدام شبكة البيانات الخلوية<br/>يرجى الرجوع إلى استخدام دليل -أداة تنبيه لشبكة البيانات الخلوية IOS',
						},
					],
				},
				{
					title: 'IOS Network هي طريقة للخروج',
					content: [{
						title: '',
						content: 'عندما تم الاتصال بهاتف (IOS)، تم الاتصال تلقائياً بالمركبة (WI-FI)، نظراً إلى عدم وجود شبكة من هذه المركبات، إلى استخدام شبكة البيانات الخلوية بشكل افتراضي. إذا لم يتم إخراج أي شيء، حاول ما إذا كان من الممكن حل الخيارين التاليين:<br/>الطريقة الأولى: إعادة توصيل الحاملة المدرعة (DirecT-XXXX) التي أُضيفت إليها، ثم محاولة فتح الحاسب الإلكتروني (مثل التصفح والخرائط وما إلى ذلك) الذي يحتاج إلى استخدام الشبكة، يمكن أن يؤدي إلى التعجيل بإخراج إطار الإنذار ؛<br/>الطريقة الثانية: إذا كان لا يزال من المتعذر الخروج وفقاً للمنهجية الأولى، يمكن تجاهل إعادة تشغيل هاتفك المحمول بعد إعادة تشغيل المركبة Wi-Fi (DirecT-XXXX)، ثم الاتصال بأوتو دو بعد إعادة تشغيله بنجاح ؛<br/>ملاحظة: بما أن النظام يتحكم في نوافذ التنبيه في بيانات الشبكة الخلوية، فإن الطريقة المذكورة أعلاه هي للعلم فقط.',
					}, ],
				},
				{
					title: 'كيف يمكنني استخدام وظيفة مساعد صوت ؟',
					content: [{
						title: '',
						content: 'ي فون العاشر وما فوق الهاتف : أول تشغيل سيري وظيفة ، اضغط على الزر السفلي باستخدام سيري<br/>2اي فون العاشر الهاتف المحمول التالي : أولا تشغيل سيري وظيفة ، اضغط على زر الشاشة الرئيسية باستخدام سيري \' فتح<br/>3انقر على زر الصوت في نهاية السيارة أو مربع زر التحكم في الصوت استيقظ'
					}]
				},
				{
					title: 'أوتودو شاشة عرض طريقة الوصف',
					content: [{
							title: '',
							content:'في إعدادات التطبيق ، انقر فوق التبديل واختيار أنسب وضع مرآة الشاشة :<br/> وضع الهواء : الوضع الافتراضي . بعد توصيل الجهاز ، تحتاج إلى البدء في مرآة الشاشة في مركز التحكم ، عندما يكون الهاتف مغلق ، مرآة الشاشة لا يمكن وقفها . ومع ذلك ، المستخدمين الذين يستخدمون دائرة الرقابة الداخلية 17 وما فوقها يجب أن تدرك أنها قد تواجه مشاكل في التوافق مع الصوت عند إجراء أو الرد على المكالمات الهاتفية أو الاستيقاظ صوت مساعد عن طريق سيارة الهاتف .<br/> تطبيق طريقة التسجيل : في هذا الوضع ، يمكن للمستخدم انقر فوق تشغيل الشاشة في التطبيق . عندما يكون الهاتف مقفل على الشاشة ، الفاعل تلقائيا قطع الاتصال وطلب إعادة الاتصال . ومع ذلك ، مساعدي الصوت أفضل تجربة التفاعل و الصوت العام التوافق .'
					}]
				}
				
			],
			tableArrB: [{
					title: 'مشكلات الربط',
					content: [{
							title: ' لا يتمكن الأجهزة التي تعمل بنظام تشغيل iOS من الانضمام إلى الشبكات.:Q1',
							content: 'رجاء تشغيل وإيقاف Wi-Fi للهاتف ثم المحاولة مرة أخرى.:A',
						},
						{
							title: ' الجدول الأزرق متصل بشكل جيد ، لكن هاتفي لا يمكن تحميل الشاشة دوما:Q2',
							content: 'أ：يرجى التحقق من من المتصل بالجهاز المطلوب في تكوين اللوحة الذكية-> الإعدادات المتقدمة-> إدارة الأجهزة المتصلة-> تحت 【متعدد الوسائط】 إذا كان محدد، يجب تحديده للاتصال عبر التشغيل البروجيكتور.',
						},
						{
							title:'لماذا يتقطع الاتصال مع AutoDo بعد تفعيل CarPlay على الهاتف؟ :Q3',
							content:'بعد تفعيل CarPlay على الهاتف، سيقوم الهاتف بربط نفسه تلقائيًا وفقًا لترتيب الأولوية بشبكة CarPlay في السيارة، وهذا يؤدي إلى عدم قدرة التطبيق AutoDo على الاتصال بالإنترنت بشكل صحيح. إذا كنت تريد استخدام التطبيق AutoDo، فإننا ننصحك بإيقاف عمل Carplay أولاً. الطريقة للقيام بذلك هي: [الإعدادات - عام - CarPlay في السيارة - سيارتي - إلغاء التفعيل].'
						},
						{
							title:'عندما يتم تمكين النقاط الساخنة على هاتفي ، لماذا أوتودو قطع أو غير قادر على الاتصال ؟ :Q4',
							content: 'بعد فتح نقطة ساخنة على اي فون ، واي فاي سوف تغلق افتراضيا ، مما تسبب في أوتودو لا يمكن الاتصال إلى شبكة السيارات ، وبالتالي قطع الاتصال . عند الاتصال إلى السيارات ، تأكد من أن النقاط الساخنة ليست مفتوحة . :A'
						}
					],
				},
				{
					title: 'المشكلة المرجعية',
					content: [{
							title: 'عند تشغيل التكيف على هاتف iOS، يتعذر التحكم بدقة والرد على الضغط أو فتح التطبيق الخاطئ.:Q1',
							content: 'بعد الاتصال الأول، تحتاج إلى تعديل الشاشة، يرجى عدم اللمس الشاشة أو نقل الجوال أثناء عملية التعديل. إذا قمت بتغيير الإعدادات المتعلقة بالنظام (مثل حساسية ، وقف توجيه الهاتف الجوال) وأدى ذلك إلى عدم السيطرة المتعارف عليها، يجب إعادة تعديل الشاشة (الإعداد السريع -> تعديل الشاشة).',
						},
						{
							title: 'بعد الإنطباع على الهاتف iOS، لا يوجد رد عند الضغط المتكرر على الشاشة.:Q2',
							content: 'آخر: يرجى الانتظار لمدة 3 ثانية قبل العودة إلى التشغيل.',
						},
						{
							title: 'لا يمكن تنشيط مساعد الصوت الخاص بالهاتف باستخدام مؤشر القيادة أو الأزرار الموجودة على شاشة المراقبة.:Q3',
							content: 'أ：الرجاء التبديل على تبديل التحفيز الصوتي في الإعدادات-> المساعد الصوتي-> تشغيل مفتاح التشغيل عبر البلوتوث، لكي يمكنك التحفيز بالمفتاح المذكور أعلاه (المواقع الخاصة بالمفاتيح تختلف حسب ماركة الهاتف المستعملة)',
						},
						{
							title: 'بعد الاتصال بالشاشة العاكسة من خلال الهاتف، فإن ما يتسبب في عدم السيطرة؟:Q4',
							content: '1. يمكن استعادة بلوتوث آلة السيارة أو الهاتف المحمول.<br/>2. احذف الاقتران بين السيارة والهاتف المحمول ، ويمكن استعادة إعادة الاقتران ؛<br/>3. أعد تشغيل السيارة أو الهاتف بعد حذف الاقتران.',
						}
					],
				},
				{
					title: 'مشكلة العرض على الشاشة',
					content: [{
							title: 'عند تشغيل شاشة الهاتف iOS على الشاشة الأصلية، اضغط على مفتاح الوضع لتبديل إلى الراديو أو موسيقى U بان، ثم انسحب بعد ذلك من الشاشة الأصلية.:Q1',
							content: 'بعد تشغيل العرض الشاشة على الجهاز المحمول iOS، إذا قمت بتحويل إلى المذياع أو موسيقى بطاقة U، سنتوقف تلقائيًا عن العرض الشاشة.:A',
						},
						{
							title: 'لا يمكن توصيل الجهاز الذكي iOS إلى الشاشة وإتاحة الوصول إلى الإنترنت:Q2',
							content: 'عند تشغيل الهاتف iOS الى السيارة، يمكن أن يظهر النافذة الشبكة المحلية اللاسلكية يبدو أنها لم تتصل بالإنترنت، هل تريد استخدام البيانات الخليوية في الوقت الحالي؟ فضلاً إضغط على استخدام البيانات الخليوية للاتصال بالإنترنت. إذا لم يظهر الإطار، يرجى محاولة الطرق الثلاثة التالية للحل:<br/>1) اعد تشغيل مفتاح الواي فاي أو قم بتجاهل Wi-Fi (Direct-xxxx) وإعادة الاتصال مرة أخرى بالسيارة.<br/>2) اعد تشغيل هاتف iOS أو التطبي:A',
						},
						{
							title: 'بعد إرسال الشاشة على الهاتف iOS، كيف يمكننا استدعاء لوحة المفاتيح في جهاز السيارة لإدخال النصوص؟:Q3',
							content: 'أ: بعد تشغيل شاشة الهاتف iOS على السيارة، لإدخال نصوص في شاشة التشغيل، يجب أولا النقر فوق صندوق الإدخال للحصول على النصب، ثم نقر فوق زر اللوحة المفاتيح الأيمن، وسيتم إطلاق لوحة مفاتيح الهاتف.:A',
						},
						{
							title: 'كيف يمكنك الانتهاء من العرض الشاشي من الهاتف؟:Q4',
							content: 'أ: في خطوة تشغيل الشاشة، ستحصل على نهاية الشاشة من خلال الضغط على زر فصل في التطبيق في الهاتف.:A',
						},
						{
							title: 'بعد ايقاف شاشة الهاتف، انتقلت صورة الشاشة إلى خارج.:Q5',
							content: 'أ: في جميع عمليات الشاشة التي تعثر في الوقت الراهن، تحتاج لإبقاء شاشة الهاتف مشغلة باستمرار، وعند أنشطة قفل الشاشة، سيغلق العرض التقديمي تلقائيًا، وعند إحياء الشاشة مجددًا وإعادة فعلها، سيبدأ النظام مجددًا العرض. ننصحك بتشغيل تبديل مستوى السطوع التلقائي وتشغيل الشاشة الدائم في إعدادات التطبيق.:A',
						},
						{
							title: 'بعد الضغط على الزر في أسفل شاشة سيارة الحاسوب، الشاشة التي توضع عليها ستعاد تلقائياً.:Q6',
							content: 'نوصيك بإيقاف خاصية الشاشة التي يتمرجحها في إعدادات iOS الخاص بالهاتف-> عرض وضوء-> عرض كامل اليوم.:A',
						},
						{
							title: 'لا يمكن فتح قفل الشاشة بعد إدخال كلمة المرور على الأيفون باستخدام لوحة المفاتيح العربية.:Q7',
							content: 'أ: يرجى تحويل اللغة إلى العربية-123 في الإعدادات العامة للهاتف iOS-> لوحة المفاتيح-> لوحة المفاتيح الأصلية-> العربية حتى يمكنك إدخال كلمة المرور لفتح القفل.:A',
						}
					],
				},
				{
					title: '(al-Mas\'alāt al-Ākhirah)',
					content: [{
							title: 'ما هي وظائف وحدة  السيارات في التطبيق المحمول؟:Q1',
							content: 'أ: قم بالاتصال بجهاز السيارة ثم انقر فوق الإعدادات في جهاز السيارة، وبعد تشغيل مفتاح  معلومات السيارة يمكنك مشاهدة الضغط العجل في الوقت الحالي، والمزيد من مؤشرات السيارة كالوقود المتبقي، والاستهلاك للمسافة القياسية للمئة كيلومتر، والخطوة، ومسافة الطاقة، وذلك في قسم السيارات في جهاز الهاتف الذكي. اضغط على زر التحديث اللذي يتيح لك التحديث على البيانات الأحدث للسيارة عند إطفاء السيارة، تغير زر',
						},
						{
							title: 'ما هي وظيفة الصوت في السيارة؟:Q2',
							content: 'أ: عند توصيل الهاتف الخلوي بالسيارات، يتم الضغط فوق الزر الصوت على جهاز السيارة لتحيين مساعد الصوت الذي مضمن بشكل مباشر في الهاتف، مثل سيري إلخ.',
						},
						{
							title: 'ألا يمكن إيقاظ المساعد الصوتي للهاتف المحمول بالضغط على زر الصوت الموجود في السيارة؟:Q3',
							content: 'إذا كنت بحاجة إلى استخدام وظيفة المساعد الصوتي للهاتف المحمول، فيرجى التأكد من أن هاتفك المحمول قد قام بتمكين هذه الوظيفة مسبقًا قبل الإرسال؛(1)</br>إذا قمت بتمكين وظيفة المساعد الصوتي للهاتف المحمول أثناء عملية تسجيل الشاشة، فمن المستحسن فصل تسجيل الشاشة الحالي وإعادة بث الشاشة؛(2)</br>نظرًا لأن الأمر يستغرق حوالي 2 إلى 3 ثوانٍ لإيقاظ المساعد الصوتي للهاتف المحمول من آلة السيارة، لتجنب ارتباك حالة الصوت وعدم القدرة على إيقاظ المساعد الصوتي، يرجى عدم النقر بشكل متكرر؛(3)</br>إذا كانت المشكلة في 3) لا يمكن تنبيهها، فيرجى تشغيل وإيقاف تشغيل بلوتوث السيارة والمحاولة مرة أخرى.(4)'
						},
						{
							title: 'متى سيحدث انطلاق التحقق الأمني من طرف الآلة المحركة؟ :Q4',
							content: 'أ: عندما يكون محرك السيارة في الإطار الد أو الإطار الأر ، وتم الكشف عن المشاهدة الحالية للشاشة التي يمكن أن تؤثر على السائق القيادة ، فسيتم تذكير المستخدم بأنه من أجل السلامة أثناء القيادة ، لا يمكن مشاهدة هذه الشاشة. عندما يكون العجلة في الإطار الب أو الإطار الن ، فلن يتم تشغيل التحقق من الأمان. بعد التشغيل ، سوف يعرض لاقتباس الأسفل اليسار في وحدة السيارة رمزًا تدل على أن التحقق من الأمان تم تشغيل',
						},
						{
							title:'هل هناك أي صوت على اي فون الخاص بك الشاشة مرآة عندما كنت تستخدم صوت مساعد أو الهاتف في السيارة ؟:Q5',
							content:'بالنسبة لدائرة الرقابة الداخلية 17 وما فوق ، قد يكون الهاتف تبديل القنوات الصوتية عند إجراء مكالمة أو استخدام صوت مساعد بسبب مشاكل في النظام ، ولكن لا يمكن استعادة تلقائيا ، مما يؤدي إلى عدم القدرة على تشغيل الصوت . طريقة استعادة هو إعادة عرض الشاشة على وحدة التحكم في السيارة أو البدء السريع ووقف مساعد الصوت مرة واحدة .'
						}
					],
				},
			],
		},
	},
	ru: { //俄罗斯语
		header: 'Центр помощи.',
		tableOne: 'Руководство по использованию',
		tableTwo: 'Общий вопрос',
		Android: {
			tableArrA: [{
					title: 'Телефонная система, поддерживаемая AutoDo',
					content: [{
						title: 'Телефоны Android поддерживают версии 8.0 и выше',
						content: '',
					}, ]
				},
				{
					title: 'Как связаться с одо',
					content: [{
							title: 'Настройка защитной сети',
							image: 'src/and/01.png',
							view: true,
							content: 'Чтобы обеспечить стабильность использования AutoDo, рекомендуется установить противоударную установку<br/>Метод установки: использование инструкций -AutoDo для защиты от разъёма',
						},
						{
							title: 'Подключение bluetooth',
							image: 'src/and/02.png',
							view: true,
							content: 'Список bluetooth, подключенный к машине, и обеспеченный для галочки в нескольких сми',
						},
						{
							title: 'Соедини меня с машиной.',
							image: 'src/and/03.png',
							view: true,
							content: 'Нажмите на соединение в AutoDo',
						},
						{
							title: 'Проголос за экра',
							image: 'src/and/04.png',
							view: true,
							content: 'Нажмите на экран',
						}
					]
				},
				{
					title: 'Настройка противоударной сети аутодо',
					content: [{
							title: '1.Добавьте приложение за кулисы и очистите белый список',
							content: '(1)vivo телефон: открыть многозадачный интерфейс переключения --> нажать на кнопку замка в верхнем правом углу AutoDo, чтобы превратить его в блокировку, или заставить AutoDo двигаться вниз<br/>(2) оппо телефон: после включения многозадачного интерфейса переключения --> после клика AutoDo в правом верхнем углу появляется кнопка блокировка, которая включает блокировка<br/>(3) сотовый телефон: открыть многозадачный интерфейс переключения -- -> длинная иконка замка появляется в виде AutoDo и включает иконку замка<br/>(4) хуа (мобильный телефон) : открыть многозадачный интерфейс переключения -> затянуть AutoDo вниз, чтобы получить заблокированную иконку<br/>(5) samsung: открыть многозадачный интерфейс переключения --> нажать на иконку над AutoDo и заблокировать приложение<br/>(6) мобильный телефон Motorola: откройте многозадачный интерфейс переключения --> нажмите на иконку над AutoDo, нажмите на блокировку приложения<br/>(7) другие методы настройки мобильных телефонов должны ссылаться на следующий процесс: скользить вверх или нажимать кнопку многозадачность снизу телефона, войти в многозадачный интерфейс и выбрать замок в виде AutoDo<br/>* некоторые модели мобильных телефонов могут быть установлены по-другому, поэтому, пожалуйста, определите их в их собственных условиях',
						},
						{
							title: '2. Позволяет работать за кулисами app',
							content: '(1)vivo: включить настройки сотовой системы --> нажать на опцию батарея --> и снова нажать закулисная энергоемкость --> включить высокоэнергозависимый переключатель AutoDo<br/>(2) оппо: включить настройки сотовой системы --> нажать на батарейку --> выключить переключатель умная защита энергопотребления --> и снова нажать самоопределенная защита энергопотребления --> найти AutoDo-- -->, который позволит работать за кулисами<br/>(3) сотовый телефон: включить настройки сотовой системы — > нажать на «батарейку» — > нажать на иконку «аккумулятор» в правом верхнем углу — и снова нажать «прикладной экономный электрический заряд» — > найти «AutoDo- > без ограничений»<br/>(4) хуа для телефона: включить режим настройки сотовой связи — > нажать на «аккумуляторную батарею» -> снова нажать «батарея» -> найти AutoDo- > найти управление запуском приложения -> выключить автоматическое управление -> и открыть доступ за сцену<br/>(5) samsung телефон: включ телефон настройк систем - - > щелчок «приложен информац» - - > найт AutoDo - > нажм батарейк опц - - > выбор «неограничен вариант.<br/>(6)Motorola: включить настройки сотовой системы — > нажать на «прикладной» модуль — > найти AutoDo- > и нажать на опцию «батарейки» — > выбрать «неограниченную» опцию в регулируемом использовании батареи<br/>(7) другие методы настройки мобильных телефонов должны ссылаться на следующие процессы: пожалуйста, пройдите в «батарейку» или «связанную с питательной энергией» опцию и отключите провинциальную стратегию оптимизации AutoDo<br/>* некоторые модели мобильных телефонов могут быть установлены по-другому, поэтому, пожалуйста, определите их в их собственных условиях',
						},
						{
							title: '3. Позволяет самозапуску App',
							content: '(1)vivo телефон: включить настройки сотовой системы --> нажать применение и доступ --> нажать управление доступом --> нажать доступ -- доступ --> нажать авторизация -- авторизация -- авторизация -- доступ --<br/>(2) оппо: включить настройки сотовой системы --> нажать на опцию управление применением --> нажать на переключатель управление самозапуском -- найти приложение AutoDo и включить переключатель самозапуска<br/>(3) сотовый телефон: включить настройки сотовых телефонов -> нажать на приложение настройки -> нажать авторизованное управление -> нажать управление самозапуском-найти приложение AutoDo и включить переключатель самозапуска<br/>(4) хуа для мобильных телефонов: включить режим настройки сотовой связи — > нажать на «приложение и сервис» — > и снова нажать «прикладной управление запуском» — найти приложение AutoDo и выключить автоматическое управление — >, чтобы открыть все возможности для ручного управления<br/>(5) samsung: «умный менеджер», который включает телефон — > нажимает вниз по модулю «практические инструменты» — > нажимает «управление приложением» — > находит AutoDo и включает «автоматическое управление» переключателем<br/>(6)Motorola: «телефонная домработница», которая включает телефон — > нажмите «приложение к самооткрывающему» модулю — > найдите AutoDo и включите переключатель<br/>(7) другие методы настройки мобильных телефонов должны включать в себя следующие процессы: пожалуйста, найдите «центр безопасности» или «телефонную домработнику» телефона, или найдите управление доступками в системных настройках и откройте «право самозапуска» AutoDo<br/>* некоторые модели мобильных телефонов могут быть установлены по-другому, поэтому, пожалуйста, определите их в их собственных условиях',
						}
					]
				},
				{
					title: 'Как использовать голосовой помощник?',
					content: [{
						title: '',
						content: 'Пожалуйста, включите функцию голосового помощника на конце телефона, каждый бренд открывается по - разному, в соответствии с инструкциями телефона, чтобы открыть<br/>Некоторые телефоны должны включать наушники Bluetooth одновременно.<br/>Нажмите голосовую кнопку на конце машины или голосовую кнопку с квадратным управлением.'
					}]
				}
			],
			tableArrB: [{
					title: 'Проблемы со связью.',
					content: [{
							title: 'Q1: хуахуа, глори телефон в таком состоянии, что его легко отключить',
							content: 'A: хуахуань, телефон славы, отключается, когда выключается экран из-за ограничения системы; Рекомендуется включить режим постоянного освещения экрана на конце телефона AutoDo -> настройки -> : включить режим постоянного света на экране и установить телефон в режим невыключающего экрана.',
						},
						{
							title: 'Q2: список bluetooth был подключен, но телефон не мог сделать экран',
							content: 'A: пожалуйста, проверьте, является ли (multimate media) подключенным устройством в конце машины bluetooth -> и является ли (multimate media) подключенным устройством (multimate media) для определения состояния галочки, которое должно быть подключено к экрану.',
						},
						{
							title:'Q3: В связи с неспособностью мобильных телефонов samsung соединиться за рубежом в омане, оаэ и других странах',
							content:'A: Пожалуйста, пройдите в машинное отделение для выбора'
						}
					],
				},
				{
					title: 'Управление.',
					content: [{
							title: 'Q1:Управление картона возвращается после того, как телефон андроида сбросит экран',
							content: 'A: сразу после того, как телефон андроида спроецирует сигнал, может возникнуть ситуация с возвратным управлением в картон, так что, пожалуйста, дождитесь, пока 5-10 не начнут действовать',
						},
						{
							title: 'Q2:После сброса экрана на телефон Color OS управление не будет восстановлено',
							content: 'Во-первых, все мобильные телефоны, которые сейчас загружены в Color OS, не могут поддерживать возврат управления (плюс Один, оппо и т.',
						},
						{
							title: 'Q3: использование клавиш на руле или на экране управления не разбудит голосового помощника телефона',
							content: 'A: пожалуйста, настройте свои телефоны -> голосовые помощники -> включайте bluetooth something переключатели, которые могут разбудить голосовых помощников при помощи вышеуказанных кнопок.',
						},
						{
							title: 'Q4: после того, как связь с телефоном вышла на экран, она не может быть восстановлена?',
							content: '1. Bluetooth автомобильной машины или мобильного телефона может быть восстановлен;<br/>2. Удалите сопряжение Bluetooth между автомобилем и телефоном, и повторное сопряжение можно восстановить;<br/>3. Перезагрузите автомобиль или телефон после удаления сопряжения.',
						}
					],
				},
				{
					title: 'Задача на экран',
					content: [{
							title: 'Q1: во время сброса на телефон, после блокировки, часть экрана на телефоне андроида отключается',
							content: '1) мобильный телефон должен оставаться в режиме активного экрана в течение всего процесса, и после блокировки экран будет автоматически убран, и снова будет пробуждаться экран сотового телефона, чтобы продолжать делать экран. Рекомендуется включить оба выключателя в настройках App (автоматическое регулирование яркость) и (постоянный экран);<br/>2) пожалуйста, настройте ваш телефон так, чтобы AutoDo мог работать за кулисами;<br/>3) пожалуйста, включите в соответствии с настройкой вашего мобильного телефона переключатель не выключайтесь, пока вы спите;<br/>4) метод сетевой связи в AutoDo по умолчанию является «прямой линией WLAN», и если ваш телефон (например, хуа хуа, слава и т.',
						},
						{
							title: 'Q2: как закончить передачу с конца телефона?',
							content: 'A: во время сброса экрана, нажмите (разъразъем) кнопку на телефоне (разъем), чтобы закончить передачу.',
						},
						{
							title: 'Q3: после сброса сигнала с телефона андроида нет звука',
							content: 'Во-первых, необходимо переключить канал bluetooth на телефон bluetooth, когда телефон сбрасывать на экран',
						},
						{
							title: 'Q4: автоматическая музыка после сброса экрана на телефон андроида',
							content: 'A: пожалуйста, в соответствии с системами bluetooth, которые устанавливают различные бренды телефонов, запрещается автоматическое включение музыки после подключения к bluetooth и удаление музыкального приложения из-за кулис.',
						}
					],
				},
				{
					title: 'Другие вопросы.',
					content: [{
							title: 'Q1: какова функция модуля в конце сотового телефона?',
							content: 'A: после включения переключателя (настройки) на конец транспортного средства после соединения с автомобильным аппаратом и включения информации о транспортном средстве в транспортном модуле сотового телефона можно посмотреть на текущее автомобильное давление, остаточное количество топлива, расход топлива на 100 км, уровень передачи, дальность полёта и т.д. и нажать на кнопку обновления данных о транспортном средстве в реальном времени. После того, как автомобиль заглох, кнопка обновления была заменена на кнопку анализа маршрута, с помощью которой можно было бы получить данные о километре, затрате времени, среднем расходе топлива и средней скорости этого маршрута.',
						},
						{
							title: 'Q2: какая голосовая функция в конце вагона?',
							content: 'Во-первых: когда телефон соединяется с автомобильным автомобильным аппаратом, конец его машины нажимает на кнопку голосовой связи, пробуждая голосовые ассистенты, которые сами приходят на телефон, например, сири и т.д',
						},
						{
							title: 'Q3:Нельзя ли разбудить голосового помощника на мобильном телефоне нажатием голосовой кнопки на автомобиле?',
							content: '1) Если вам нужно использовать функцию голосового помощника на мобильном телефоне, перед началом трансляции убедитесь, что на вашем мобильном телефоне эта функция включена;</br>2) Если вы включаете функцию голосового помощника на мобильном телефоне во время процесса скринкаста, рекомендуется отключить текущую скринкастку и выполнить повторную трансляцию экрана;</br>3) Поскольку для пробуждения голосового помощника мобильного телефона от автомобильного устройства требуется около 2–3 секунд, во избежание путаницы в голосовом статусе и невозможности разбудить голосового помощника, пожалуйста, не нажимайте повторно;</br>4) Если проблема в пункте 3) не может быть разбужена, включите и выключите Bluetooth автомобиля и повторите попытку.'
						},
						{
							title: 'Q4:Когда запускается проверка безопасности на конце машины?',
							content: 'Во-первых, в случае обнаружения того, что на данный момент представляет собой изображение с экрана, которое влияет на то, как водитель движется, пользователи не могут смотреть на него в целях безопасности движения. Проверка безопасности не включается, если текущий класс автомобиля находится на P или N передаче. После сброса экрана, икона в левом нижнем углу машины показывает, что система безопасности включена.',
						}
					],
				}
			],
		},
		IOS: {
			tableArrA: [{
					title: 'Телефонная система, поддерживаемая AutoDo',
					content: [{
						title: 'Версия iOS 13 и выше',
						content: '',
					}, ],
				},
				{
					title: 'Как связаться с AutoDo',
					content: [{
							title: 'Подключение bluetooth',
							image: 'src/ios/01.png',
							view: true,
							content: 'Список bluetooth, подключенный к машине, и обеспеченный для галочки в нескольких сми',
						},
						{
							title: 'Устройство связи',
							image: 'src/ios/02.png',
							view: true,
							content: 'После того, как вы нажмёте на Wi-Fi-сеть, подключающуюся к автомобильному аппарату, после подключения к сети салонов, рекомендуется отменить автоматическое подключение к сети, чтобы избежать возможности использования сети после следующего соединения',
						},
						{
							title: 'Зеркальное отражение экрана',
							image: 'src/ios/03.png',
							view: true,
							content: 'Вытяните центр управления из правого верхнего угла экрана телефона и нажмите на зеркальное отображение',
						},
						{
							title: 'Проголос за экра',
							image: 'src/ios/04.png',
							view: true,
							content: 'Нажмите на отображение зеркала',
						},
						{
							title: 'Выберите сотовую сеть данных',
							image: 'src/ios/05.png',
							view: true,
							content: 'Чтобы убедиться, что ваш телефон в рабочем режиме, выберите сотовую сеть данных<br/>Пожалуйста, обратите внимание на использование справочника-сотовой сети iOS, метод отскока от рамки данных.',
						},
					],
				},
				{
					title: 'Система оповещения iOS-сотовой сети показывает, как отскочить от рамки',
					content: [{
						title: '',
						content: 'После подключения телефона iOS к Wi-Fi машины по умолчанию подключаются к сети, и так как у машин нет сети, система должна автоматически использовать сотовую сеть, которая автоматически отскакивает от рамки и нажимает (используя данные сотового телефона), чтобы подключиться к интернету. Если он не всплывает, попробуйте решить его двумя способами:<br/>Метод первый: после того, как вы игнорируйте подключение к сети Wi-Fi, к которой вы подключены, и затем попробуйте открыть приложение, которое требует использования сети (например, браузер, карта и т.д.<br/>Второй метод: если в соответствии с методом Один все еще не выводится, вы можете игнорировать перезагрузку вашего телефона после того, как вы восстановили его после успешного перезагрузки AutoDo;<br/>Примечание: поскольку данные сотовой сети используются с помощью сигнальных окон, управляемых системой, вышеуказанный метод является только для сравнения.',
					}, ]
				},
				{
					title: 'Как использовать голосовой помощник?',
					content: [{
						title: '',
						content: 'Мобильные телефоны iPhone X и выше: сначала включите функцию Siri, нажмите боковую кнопку и включите переключатель Siri<br/>Следующие телефоны iPhone X: сначала включите функцию Siri, нажмите кнопку главного экрана и включите Siri<br/>Нажмите голосовую кнопку на конце машины или голосовую кнопку с квадратным управлением'
					}]
				},
				{
					title: 'Описание режима AutoDo',
					content: [{
							title: '',
							content:'В настройках приложения щелкните для переключения и выберите наиболее подходящий режим отображения экрана: <br/> AirPlay: режим по умолчанию. После подключения устройства необходимо запустить зеркало экрана в центре управления, которое не прерывается при блокировке телефона. Тем не менее, пользователи iOS 17 и более поздних версий должны понимать, что они могут столкнуться с проблемами совместимости звука, когда они звонят или отвечают на телефонные звонки или пробуждают голосового помощника по телефону в автомобиле. <br/> Режим записи приложений: в этом режиме пользователь может воспроизводить экран, щёлкнув в приложении. После того, как телефон заблокировал экран, актер автоматически отключился и попросил его снова подключиться. Тем не менее, голосовые помощники имеют лучший интерактивный опыт и общую совместимость звука.'
					}]
				}
			],
			tableArrB: [{
					title: 'Проблема соединения',
					content: [{
							title: 'Q1: мобильный iOS продолжает намекать на «неспособность подключиться к сети»',
							content: 'А: пожалуйста, отключите Wi-Fi от телефона и попробуйте еще раз.',
						},
						{
							title: 'Q2: список bluetooth был подключен, но телефон не мог сделать экран',
							content: 'A: пожалуйста, проверьте, является ли (multimate media) подключенным устройством в конце машины bluetooth -> и является ли (multimate media) подключенным устройством (multimate media) для определения состояния галочки, которое должно быть подключено к экрану.',
						},
						{
							title:'Q3:Почему соединение с AutoDo разрывается после включения CarPlay на телефоне?',
							content:'A:После включения CarPlay на телефоне, устройство будет предпочитать подключение к автомобильной сети CarPlay, что мешает нормальному доступу AutoDo к интернету. Если вы хотите использовать AutoDo, рекомендуется сначала отключить CarPlay. Инструкция: \'Настройки - Общие - CarPlay - Моя машина - Выключить\'.'
						},
						{
							title:'Q4: Почему AutoDo отключается или не подключается, когда на моем телефоне включена горячая точка?',
							content: 'A：После включения горячей точки на iPhone Wi - Fi отключится по умолчанию, в результате чего AutoDo не сможет подключиться к автомобильной сети и, следовательно, отключится. При подключении к AutoDo убедитесь, что горячая точка не открыта.'
						}
					],
				},
				{
					title: 'Управление.',
					content: [{
							title: 'Q1: некорректное управление после сброса экрана на телефон iOS, отсутствие реакции или включение ложного приложения после клика',
							content: '1.После первого соединения необходимо откалибровать экран, и пожалуйста, не трогайте экран или мобильный телефон в процессе калибровки;<br/>2.Если вы откалибровали соответствующие системные настройки (например, чувствительность, блокировка направлений сотового телефона и т.п.), что привело к невозможности рефлекторизации, то необходимо перекалибрование экрана (быстрое настройка - > калибровка экрана);',
						},
						{
							title: 'Q2: после сброса экрана на телефон iOS, часто кликая на экран, экран не реагирует',
							content: 'А: пожалуйста, дождитесь повторной операции после 3s',
						},
						{
							title: 'Q3: использование клавиш на руле или на экране управления не разбудит голосового помощника телефона',
							content: 'A: пожалуйста, настройте свои телефоны -> голосовые помощники -> включайте bluetooth something переключатели, которые могут разбудить голосовых помощников при помощи вышеуказанных кнопок.',
						},
						{
							title: 'Q4: после того, как связь с телефоном вышла на экран, она не может быть восстановлена?',
							content: '1. Bluetooth автомобильной машины или мобильного телефона может быть восстановлен;<br/>2. Удалите сопряжение Bluetooth между автомобилем и телефоном, и повторное сопряжение можно восстановить;<br/>3. Перезагрузите автомобиль или телефон после удаления сопряжения.',
						}
					],
				},
				{
					title: 'Задача на экран',
					content: [{
							title: 'Q1: после того, как телефон iOS запускает экран, нажмите кнопку mode и переключитесь на радио или флешку',
							content: 'Во-первых, если после сброса экрана на телефон iOS, при использовании клавиши mode для переключения на радио или на флешку, мы автоматически выходим из экрана',
						},
						{
							title: 'Q2: мобильные телефоны iOS не могут выходить в сеть после сброса экрана',
							content: 'A: «беспроводная локальная сеть, кажется, не подключена к интернету, и вы хотите временно использовать данные сотового телефона?» Если он не всплывает, попробуйте решить его тремя способами<br/>1) перезагрузка переключателя Wi-Fi или переподключение Wi-Fi после игнорирования (Direct- XXXX);<br/>2) перезагрузка телефона iOS или App;<br/>3) разгрузить и загрузить AutoDo в App Store, а после завершения установки, если вы хотите, чтобы сеть была выбрана, пожалуйста, выберите сотовую сеть;',
						},
						{
							title: 'Q3: как после того, как телефон iOS отбросил экран, как можно получить клавиатуру с конца машины и ввести текст?',
							content: 'A: после того, как iOS сдает изображение с экрана, вы хотите, чтобы текст, который вы видите на конце машины, сначала нажимаете на ввод в раму, чтобы получить фокус, затем нажимаете на левую кнопку клавиатуры, которая позволяет получить клавиатуру.',
						},
						{
							title: 'Q4: как снять экран с конца телефона?',
							content: 'A: во время сброса экрана, нажмите (разъразъем) кнопку на телефоне (разъем), чтобы закончить передачу.',
						},
						{
							title: 'Q5:После того, как телефон выключается, изображение исчезает',
							content: 'Во-первых, в настоящее время необходимо держать телефон в режиме активного экрана, и после блокировки экран будет автоматически убран, снова пробуждая экран сотового телефона, и будет продолжать делать экран. Рекомендуется включить оба выключателя в настройках App (автоматическое регулирование яркость) и (постоянная яркость экрана)',
						},
						{
							title: 'Q6: после нажатия нижней кнопки на экране машины, изображение на экране появляется автоматически',
							content: 'A: рекомендуется выключить настройки сотовых телефонов iOS -> для отображения и яркости -> с 24 - часовой дисплей',
						},
						{
							title: 'Q7: мобильный iOS использует арабскую клавиатуру, которая не может открыть экран после ввода пароля',
							content: 'A: пожалуйста, переключите универсальный -> клавиатуру -> реального клавиатуры -> на арабский язык -123 и введите пароль для разблокировки',
						}
					],
				},
				{
					title: 'Другие вопросы.',
					content: [{
							title: 'Q1: какова функция модуля в конце сотового телефона?',
							content: 'A: после включения переключателя (настройки) на конец транспортного средства после соединения с автомобильным аппаратом и включения информации о транспортном средстве в транспортном модуле сотового телефона можно посмотреть на текущее автомобильное давление, остаточное количество топлива, расход топлива на 100 км, уровень передачи, дальность полёта и т.д. и нажать на кнопку обновления данных о транспортном средстве в реальном времени. После того, как автомобиль заглох, кнопка обновления была заменена на кнопку анализа маршрута, с помощью которой можно было бы получить данные о километре, затрате времени, среднем расходе топлива и средней скорости этого маршрута.',
						},
						{
							title: 'Q2: какая голосовая функция в конце вагона?',
							content: 'Во-первых: когда телефон соединяется с автомобильным автомобильным аппаратом, конец его машины нажимает на кнопку голосовой связи, пробуждая голосовые ассистенты, которые сами приходят на телефон, например, сири и т.д',
						},
						{
							title: 'Q3:Нельзя ли разбудить голосового помощника на мобильном телефоне нажатием голосовой кнопки на автомобиле?',
							content: '1) Если вам нужно использовать функцию голосового помощника на мобильном телефоне, перед началом трансляции убедитесь, что на вашем мобильном телефоне эта функция включена;</br>2) Если вы включаете функцию голосового помощника на мобильном телефоне во время процесса скринкаста, рекомендуется отключить текущую скринкастку и выполнить повторную трансляцию экрана;</br>3) Поскольку для пробуждения голосового помощника мобильного телефона от автомобильного устройства требуется около 2–3 секунд, во избежание путаницы в голосовом статусе и невозможности разбудить голосового помощника, пожалуйста, не нажимайте повторно;</br>4) Если проблема в пункте 3) не может быть разбужена, включите и выключите Bluetooth автомобиля и повторите попытку.'
						},
						{
							title: 'Q4:Когда запускается проверка безопасности на конце машины?',
							content: 'Во-первых, в случае обнаружения того, что на данный момент представляет собой изображение с экрана, которое влияет на то, как водитель движется, пользователи не могут смотреть на него в целях безопасности движения. Проверка безопасности не включается, если текущий класс автомобиля находится на P или N передаче. После сброса экрана, икона в левом нижнем углу машины показывает, что система безопасности включена.',
						},
						{
							title:'Q5: При использовании голосового ассистента или звонка в машине нет звука при зеркальном отображении экрана iPhone?',
							content:'A: Для iOS 17 и более поздних версий из - за системных проблем голосовой канал телефона может переключаться при вызове или использовании голосового помощника, но не восстанавливается автоматически, что приводит к невозможности воспроизведения звука. Метод восстановления - это перезагрузка экрана на консоли автомобиля или быстрый запуск и остановка голосового помощника один раз.'
						}
					],
				},
			],
		},
	},
	es: { //西班牙语
		header: 'Centro de ayuda',
		tableOne: 'Guía de uso',
		tableTwo: 'PREGUNTAS FRECUENTES',
		Android: {
			tableArrA: [{
					title: 'Sistemas móviles soportados por AutoDo',
					content: [{
						title: 'Soporte para teléfonos Android 8.0 o superior',
						content: '',
					}, ]
				},
				{
					title: 'Cómo conectar con AutoDo',
					content: [{
							title: 'Configuración anti-desconexión',
							image: 'src/and/01.png',
							view: true,
							content: 'Para garantizar un uso estable de AutoDo, se recomienda una configuración antidesconexión<br/>Para configurar el método, consulte la guía del usuario -AutoDo anti-desconexión settings',
						},
						{
							title: 'Conectar con bluetooth',
							image: 'src/and/02.png',
							view: true,
							content: 'En la máquina del coche bluetooth lista conectada, y asegúrese de que los multimedia para comprobar el estado',
						},
						{
							title: 'Conecte la máquina del coche',
							image: 'src/and/03.png',
							view: true,
							content: 'Conectar en un clic en AutoDo',
						},
						{
							title: 'Votaron en la pantalla',
							image: 'src/and/04.png',
							view: true,
							content: 'Haga clic para comenzar a lanzar pantallas',
						}
					]
				},
				{
					title: 'AutoDo configuración anti-desconexión',
					content: [{
							title: '1. Agregue la aplicación a la lista blanca de limpieza en segundo plano',
							content: '(1) teléfono vivo: abra la pantalla de cambio multitarea --> haga clic en el icono de bloqueo en la esquina superior derecha de AutoDo para que esté bloqueado, o arrastre AutoDo hacia abajo<br/>(2) teléfono OPPO: abra la interfaz de cambio multitarea --> después de hacer clic en el icono en la esquina superior derecha de AutoDo aparecerá el botón bloquear, haga clic en bloquear<br/>(3) teléfono xiaomi: abra la interfaz de cambio multitarea -> mantenga presionada la vista AutoDo aparecerá el icono de bloqueo, haga clic en el icono de bloqueo<br/>(4) teléfonos huawei: abra la interfaz de conmutación multitarea -> arrastre AutoDo hacia abajo para que aparezca el icono de bloqueo<br/>(5) teléfonos samsung: abra la interfaz de cambio multitarea --> haga clic en el icono de la aplicación sobre AutoDo, haga clic en bloquear esta aplicación<br/>(6) teléfono Motorola: abra la interfaz de conmutador multitarea -> haga clic en el icono de la aplicación sobre AutoDo, haga clic en bloquear esta aplicación<br/>(7) para otros métodos de configuración del teléfono, consulte el siguiente proceso: deslice hacia arriba desde la parte inferior del teléfono o haga clic en el botón multitarea para entrar en la interfaz de multitarea y seleccione bloqueo en la vista AutoDo<br/>* la configuración puede variar para algunos modelos de teléfono. Por favor, consulte el propio teléfono',
						},
						{
							title: '2. Permitir que la aplicación se ejecute en segundo plano',
							content: '(1) teléfonos vivo: abra la configuración del sistema del teléfono -> haga clic en la opción batería -> haga clic de nuevo en alto consumo en segundo plano -> active el interruptor de alto consumo en AutoDo<br/>(2) teléfonos OPPO: abra la configuración del sistema del teléfono -> haga clic en la opción batería -> desactive el interruptor protección de consumo inteligente -> haga clic de nuevo en protección de consumo personalizado -> encuentre AutoDo--> seleccione permitir que se ejecute en segundo plano<br/>(3) teléfonos xiaomi: abra la configuración del sistema del teléfono --> haga clic en la opción batería --> haga clic en el icono de configuración en la esquina superior derecha --> haga clic en app smart energy saver --> encuentre AutoDo--> seleccione no limit<br/>(4) teléfonos huawei: abra la configuración del sistema del teléfono --> haga clic en la opción batería --> haga clic de nuevo en consumo de energía --> encuentre AutoDo--> haga clic en la aplicación para iniciar la gestión --> desactivar la gestión automática --> abrir permitir actividades en segundo plano<br/>(5) teléfonos samsung: abrir la configuración de su sistema celular - > aplicaciones - > encontrar AutoDo - > opciones - > baterías con la opción sin restricciones<br/>(6) teléfono Motorola: abra la configuración del sistema del teléfono -> haga clic en el módulo aplicación -> encuentre AutoDo- > haga clic en la opción batería -> seleccione la opción sin restricciones en la administración de la cantidad de batería<br/>(7) para otros métodos de configuración del teléfono, consulte el siguiente proceso: vaya a la opción batería o relacionada con el poder y apague la política de optimización de ahorro de energía de AutoDo.<br/>* la configuración puede variar para algunos modelos de teléfono. Por favor, consulte el propio teléfono',
						},
						{
							title: '3. Permitir que la aplicación se inicie',
							content: '(1) teléfono vivo: abra la configuración del sistema del teléfono -> haga clic en la opción aplicaciones y permisos -> haga clic en gestión de permisos -> haga clic en permisos -> haga clic en inicio automático -> encuentre la aplicación AutoDo y active el interruptor de inicio automático<br/>(2) teléfono OPPO: abra la configuración del sistema del teléfono -> haga clic en la opción gestión de aplicaciones -> haga clic en el interruptor gestión de arranque automático -> encuentre la aplicación AutoDo y active el interruptor de arranque automático<br/>(3) teléfonos xiaomi: abra la configuración del sistema del teléfono --> haga clic en la opción configuración de la aplicación --> haga clic en gestión de autorizaciones --> haga clic en gestión de arranque automático --> encuentre la aplicación AutoDo y active el interruptor de arranque automático<br/>(4) teléfonos huawei: abra la configuración del sistema del teléfono --> haga clic en la opción aplicaciones y servicios --> haga clic en gestión de inicio de aplicaciones --> encuentre la aplicación AutoDo y cierre la gestión automática --> abra todas las opciones de gestión manual<br/>(5) teléfonos samsung: abra el smart manager del teléfono -> haga clic en el módulo utility debajo -> haga clic en app management -> encuentre AutoDo y encienda el interruptor auto run<br/>(6) teléfono Motorola: abra el teléfono mayordomo de su teléfono -- -> haga clic en el módulo aplicar auto-arranque -- -> encuentre AutoDo y encienda el interruptor<br/>(7) para otros métodos de configuración del teléfono, consulte el siguiente proceso: encuentre el centro de seguridad o el mayordomo del teléfono, o encuentre la gestión de permisos en la configuración del sistema y abra el permiso de inicio automático de AutoDo<br/>* la configuración puede variar para algunos modelos de teléfono. Por favor, consulte el propio teléfono',
						}
					]
				},
				{
					title: '¿¿ cómo se utiliza la función de asistente de voz?',
					content: [{
						title: '',
						content: '1. por favor, abra la función de asistente de voz en el teléfono móvil, cada marca se abre de manera diferente, de acuerdo con las instrucciones del teléfono móvil se puede abrir.<br/>2. algunos teléfonos móviles deben activar el despertador de auriculares Bluetooth al mismo tiempo.<br/>3. haga clic en el botón de voz del lado del automóvil o el botón de voz del botón de control cuadrado para despertarse.'
					}]
				}
			],
			tableArrB: [{
					title: 'Problemas de conexión',
					content: [{
							title: 'Q1: fácil de desconectar cuando el teléfono huawei y glory está extinguiendo el estado de pantalla',
							content: 'A: los teléfonos huawei y glory, debido A las limitaciones del sistema, se desconectarán después de apagar la pantalla; Se recomienda en AutoDo phone end -> settings -> shortsettings: activar la función de permanencia de la pantalla y configurar el teléfono para que no se extinga la pantalla.',
						},
						{
							title: 'Q2: la lista bluetooth está conectada, pero el teléfono no ha podido lanzar la pantalla',
							content: 'R: compruebe si el estado de [multimedia] en el dispositivo emparejado -> configuración avanzada -> gestión de dispositivos emparejados -> dispositivos conectados está marcado. Debe marcar esta casilla para conectarse A la pantalla de lanzamiento.',
						},
						{
							title:'Q3:Para la situación en el extranjero omán, Emiratos Árabes Unidos y otros países samsung teléfono no puede conectarse',
							content:'Por favor, vaya a la máquina de coches MyCar- configuración de canal para seleccionar'
						}
					],
				},
				{
					title: 'Problemas de control',
					content: [{
							title: 'Q1: el teléfono Android vuelve a controlar catton después de lanzar la pantalla',
							content: 'A: después de lanzar la pantalla del teléfono Android, puede haber una situación en la que el control de vuelta al instante caton de control. Espere 5-10s antes de operar',
						},
						{
							title: 'Q2:Color OS teléfono no puede volver a controlar después de lanzar la pantalla',
							content: 'R: actualmente, todos los teléfonos con sistema operativo Color no pueden soportar el control de retroceso (oneplus, OPPO, etc.) en el futuro.',
						},
						{
							title: 'Q3: el asistente de voz del teléfono no puede ser despertado usando los botones en el volante o la pantalla del control central',
							content: 'A: por favor, active el interruptor de despertar bluetooth en ajustes -> asistente de voz -> en su teléfono. El asistente de voz puede ser despertado con el botón anterior. (la posición del interruptor puede variar según la marca del teléfono)',
						},
						{
							title: 'Q4: después de que el teléfono esté conectado a la pantalla de lanzamiento, ¿Ocasionalmente no puede volver al control?',
							content: '1. El Bluetooth de la máquina del automóvil o del teléfono móvil se puede restaurar;<br/>2. Elimine el emparejamiento Bluetooth entre el automóvil y el teléfono, y se puede restaurar el reemparejamiento;<br/>3. Reinicie el automóvil o el teléfono después de eliminar el emparejamiento.',
						}
					],
				},
				{
					title: 'Problemas de pantalla de lanzamiento',
					content: [{
							title: 'Q1: durante la pantalla de lanzamiento del teléfono, después de bloquear la pantalla, algunos teléfonos Android se desconectarán',
							content: '1) durante el proceso de lanzamiento de pantalla, el teléfono debe mantener la pantalla encendida todo el tiempo. Después de bloquear la pantalla, la pantalla de lanzamiento se levantará automáticamente. Vuelva a despertar la pantalla del teléfono y continuará lanzando la pantalla. Le sugerimos que active los interruptores [ajuste automático de brillo] y [pantalla siempre encendida] en la configuración de la aplicación;<br/>2) por favor permita que AutoDo se ejecute en segundo plano de acuerdo con la configuración de su teléfono;<br/>3) por favor, encienda siempre mantenga el interruptor de conexión a internet mientras hibernan de acuerdo con la configuración de su teléfono;<br/>4) el modo de conexión a internet predeterminado en la configuración de atajo AutoDo es conexión directa WLAN. Si su teléfono (como huawei, glory, etc.) se desconecta fácilmente, cambie por el modo de conexión de punto caliente;',
						},
						{
							title: 'Q2:¿Cómo finalizo la transmisión de pantalla desde mi teléfono móvil?',
							content: 'R: durante la pantalla de lanzamiento, haga clic en el botón [desconectar en el lado del teléfono para terminar la pantalla de lanzamiento.',
						},
						{
							title: 'Q3: ningún sonido después de la pantalla de lanzamiento del teléfono Android',
							content: 'A: en la pantalla de lanzamiento del teléfono Android, usted necesita cambiar el canal de bluetooth en el extremo de la máquina del coche al canal de bluetooth del teléfono, puede jugar el sonido',
						},
						{
							title: 'Q4: reproducir música automáticamente después de lanzar la pantalla en el teléfono Android',
							content: 'R: por favor, de acuerdo con la configuración bluetooth del sistema de diferentes marcas de teléfonos móviles, deshabilite la reproducción automática de música después de conectar bluetooth y despeje la aplicación de música desde el fondo. (la posición del interruptor puede ser diferente para diferentes marcas de teléfonos móviles)',
						}
					],
				},
				{
					title: 'Para otras preguntas',
					content: [{
							title: 'Q1: ¿Cuál es la función del módulo del [vehículo en el extremo del teléfono móvil?',
							content: 'R: haga clic en [configuración en el extremo de la máquina del coche después de conectar la máquina del coche. Después de activar el interruptor de información del vehículo, puede ver la información del vehículo como presión de neumáticos actual del vehículo, aceite residual, consumo de combustible de 100 kilómetros, marcha y rango en el módulo del vehículo en el extremo del teléfono. Haga clic en el botón de actualización para actualizar los últimos datos del vehículo en tiempo real. Después de que el vehículo se apague, el botón de actualización cambia a un botón de análisis de viaje. Haga clic para obtener datos sobre el kilometraje, el tiempo consumido, el consumo promedio de combustible y la velocidad promedio para este viaje.',
						},
						{
							title: 'Q2: ¿Cuál es la función de la voz en el extremo de la máquina del coche?',
							content: 'A: cuando el teléfono y la máquina del coche están conectados, el botón de voz del extremo del coche hace clic para despertar al asistente de voz que viene con el propio teléfono, como Siri, etc.',
						},
						{
							title: 'Q3: ¿No se puede activar el asistente de voz del teléfono móvil haciendo clic en el botón de voz del coche?',
							content: '1) Si necesita utilizar la función de asistente de voz del teléfono móvil, confirme que su teléfono móvil haya habilitado esta función con antelación antes de transmitir;</br>2) Si habilita la función de asistente de voz del teléfono móvil durante el proceso de screencasting, se recomienda desconectar el screencasting actual y volver a transmitir la pantalla;</br>3) Dado que se necesitan entre 2 y 3 segundos para activar el asistente de voz del teléfono móvil desde la máquina del automóvil, para evitar la confusión del estado de la voz y la imposibilidad de activar el asistente de voz, no haga clic repetidamente;</br>4) Si no se puede solucionar el problema en 3), encienda y apague el Bluetooth del automóvil e inténtelo nuevamente.'
						},
						{
							title: 'Q4: ¿Cuándo se activará la detección de seguridad en el extremo de la máquina del coche?',
							content: 'A: cuando el engranaje del vehículo es el engranaje D o R, si detecta que la pantalla de pantalla de lanzamiento actual de la máquina del coche es el contenido que afecta A la conducción del conductor, entonces el usuario será advertido que no puede ver esta pantalla de pantalla de lanzamiento mientras conduce con el fin de conducir con seguridad. La detección de seguridad no se activa si la marcha actual del vehículo está en la marcha P o N. Después de lanzar la pantalla, el icono se muestra en la esquina inferior izquierda del extremo del vehículo para probar que la detección de seguridad está activada.',
						}
					],
				}
			],
		},
		IOS: {
			tableArrA: [{
					title: 'Sistemas móviles soportados por AutoDo',
					content: [{
						title: 'IOS 13 o superior',
						content: '',
					}, ],
				},
				{
					title: 'Cómo conectar con AutoDo',
					content: [{
							title: 'Conectar con bluetooth',
							image: 'src/ios/01.png',
							view: true,
							content: 'En la máquina del coche bluetooth lista conectada, y asegúrese de que los multimedia para comprobar el estado',
						},
						{
							title: 'Conecte su dispositivo',
							image: 'src/ios/02.png',
							view: true,
							content: 'Haga clic en unirse a la red wi-fi de la máquina del coche. Una vez conectado a la red de la máquina del coche, le recomendamos que desactive la conexión automática de esta red para evitar que no pueda usar la red después de la próxima conexión.',
						},
						{
							title: 'Espejo de pantalla',
							image: 'src/ios/03.png',
							view: true,
							content: 'Abra el centro de control desde la esquina superior derecha de la pantalla del teléfono, haga clic en espejo de pantalla',
						},
						{
							title: 'Votaron en la pantalla',
							image: 'src/ios/04.png',
							view: true,
							content: 'Haga clic para seleccionar un dispositivo espejo',
						},
						{
							title: 'Seleccione una red de datos celular',
							image: 'src/ios/05.png',
							view: true,
							content: 'Para asegurarse de que su teléfono tiene una conexión a internet normal, seleccione usar una red de datos celular<br/>Por favor, consulte la guía del usuario -iOS cellular data network prompt box popup método',
						},
					],
				},
				{
					title: 'IOS celular red de datos tip box popup método',
					content: [{
						title: '',
						content: 'Después de conectar AutoDo, el teléfono iOS se une a wi-fi de la máquina del coche por defecto. Debido a que la máquina del coche no tiene red, es necesario usar la red de datos celulares por defecto. Normalmente, el sistema mostrará automáticamente un cuadro de alerta en aproximadamente 1 minuto. Haga clic en [usar datos celulares para conectarse a internet. Si sigue sin aparecer, intente una de estas dos maneras para resolverlo:<br/>Método 1: ignore el wi-fi (direct-xxxx) de la máquina del coche que se ha unido y vuelva a conectarse a la pantalla de lanzamiento, luego intente abrir la aplicación que requiere el uso de la red (como navegador, mapa y otras aplicaciones) puede acelerar la ventana emergente,<br/>Método 2: si sigue el método 1 y todavía no puede salir, puede ignorar wi-fi de la máquina del coche (direct-xxxx) y reiniciar su teléfono después de reiniciar con éxito y luego conectar AutoDo;<br/>Descripción: debido a que el uso de datos de la red celular de pin-up es controlado por el sistema, los métodos anteriores son solo para referencia.',
					}, ]
				},
				{
					title: '¿¿ cómo se utiliza la función de asistente de voz?',
					content: [{
						title: '',
						content: '1. teléfonos iPhone X y superiores: Primero encienda la función Siri y encienda el botón lateral con el interruptor Siri<br/>2. iPhone x los siguientes teléfonos: primero abra la función Siri y abrirá \'presione el botón de la pantalla principal para usar siri\'.<br/>3. haga clic en el botón de voz del lado del automóvil o el botón de voz del botón de control cuadrado para despertarse.'
					}]
				},
				{
					title: 'Descripción del modo de proyección de la pantalla de autodo',
					content: [{
							title: '',
							content:'En la configuración de la aplicación, haga clic para cambiar y seleccione el modo de espejo de pantalla más adecuado:<br/> Modo airplay: modo predeterminado. Una vez conectado el dispositivo, es necesario activar el espejo de pantalla en el Centro de control, que no se interrumpe cuando el teléfono está bloqueado. Sin embargo, los usuarios que usan la versión iOS 17 o más deben ser conscientes de que pueden tener problemas de compatibilidad de sonido al hacer o responder llamadas o despertar asistentes de voz a través de teléfonos de coche.<br/> Modo de grabación de la aplicación: en este modo, el usuario puede hacer clic dentro de la aplicación para reproducir la pantalla. Después de que el teléfono bloquea la pantalla, el actor desconecta automáticamente y pide reconexión. Sin embargo, la experiencia interactiva del asistente de voz y la compatibilidad de sonido general son mejores.'
					}]
				}
			],
			tableArrB: [{
					title: 'Problema de conexión.',
					content: [{
							title: 'Q1: El teléfono iOS siempre muestra No se puede unir a la red',
							content: 'A: Encienda el Wi-Fi del teléfono y vuelva a intentarlo.',
						},
						{
							title: 'Q2: La lista de Bluetooth está conectada, pero el teléfono no puede transmitirse a la pantalla.',
							content: 'A: Compruebe si la selección en la configuración avanzada de Bluetooth del dispositivo de coche-> Dispositivos emparejados-> Dispositivos conectados-> Multimedia está seleccionada; debe seleccionar esta opción para conectarse a la pantalla.',
						},
						{
							title:'Q3:Почему соединение с AutoDo разрывается после включения CarPlay на телефоне?',
							content:'A:После включения CarPlay на телефоне, устройство будет предпочитать подключение к автомобильной сети CarPlay, что мешает нормальному доступу AutoDo к интернету. Если вы хотите использовать AutoDo, рекомендуется сначала отключить CarPlay. Инструкция: \'Настройки - Общие - CarPlay - Моя машина - Выключить\'.'
						},
						{
							title:'Q4: ¿Cuando los puntos calientes están habilitados en mi teléfono, ¿ por qué autodo está desconectado o no puede conectarse?',
							content: 'A: Después de abrir los puntos calientes en el iphone, Wi - Fi se apagará por defecto, lo que hará que autodo no pueda conectarse a la red del automóvil, por lo que se desconectará. Al conectarse a autodo, asegúrese de que el punto caliente no está abierto.'
						}
					],
				},
				{
					title: 'Problema de control de retroalimentación',
					content: [{
							title: 'Q1: Después de la proyección de un teléfono iOS, el control de retroalimentación es inexacto, presionar no causa una respuesta o abre la aplicación incorrecta.',
							content: '1.Después de la primera conexión, debe realizar una calibración de pantalla, no toque ni se mueva el teléfono durante el proceso de calibración; <br/>2.si ajustó la configuración del sistema (por ejemplo, sensibilidad, bloqueo del teléfono, etc.) lo que provocó una respuesta de control incorrecta, debe realizar una nueva calibración de pantalla (configuración rápida-> calibración de pantalla).',
						},
						{
							title: 'Q2: Después de proyectar desde el teléfono iOS, al hacer clic con frecuencia en la pantalla, no hay respuesta.',
							content: 'A: Por favor espere 3s y luego vuelva a intentarlo.',
						},
						{
							title: 'Q3: No se puede activar el asistente de voz del teléfono usando los botones del volante o en la pantalla central.',
							content: 'A: Para activar el asistente de voz con los botones anteriores, vaya a Configuración en su teléfono> Asistente de voz> Activar el interruptor de activación Bluetooth. (La ubicación del interruptor puede variar según la marca del teléfono).',
						},
						{
							title: 'Q4: ¿No puedes controlarlo después de conectar el teléfono a la pantalla?',
							content: '1. El Bluetooth de la máquina del automóvil o del teléfono móvil se puede restaurar;<br/>2. Elimine el emparejamiento Bluetooth entre el automóvil y el teléfono, y se puede restaurar el reemparejamiento;<br/>3. Reinicie el automóvil o el teléfono después de eliminar el emparejamiento.',
						}
					],
				},
				{
					title: 'Problema de proyección.',
					content: [{
							title: 'Q1: Cuando se proyecta un teléfono iOS, presione la tecla Mode para cambiar a la radio o a la música de la unidad USB, luego salga de la proyección.',
							content: 'A: Después de proyectar el teléfono iOS, si utiliza la tecla de Modo para cambiar a Radio o Música en unidad de Disco, nosotros saliremos automáticamente de la proyección.',
						},
						{
							title: 'Q2: Después de proyectar un teléfono iOS, no podemos acceder a Internet.',
							content: 'A: Al proyectar un teléfono iOS en una computadora, aparecerá una ventana de diálogo que dice La red de área local inalámbrica parece no estar conectada a Internet. ¿Desea usar datos de celda temporalmente? Al hacer clic en Usar datos de celda, se puede conectar a Internet. Si no aparece, intente lo siguiente:<br/>1) Reinicie el interruptor de Wi-Fi o elimine y vuelva a conectar la proyección Wi-Fi (Direct-xxxx);<br/>2) Reinicie el teléfono iOS o la aplicación;<br/>3) Desinstale y descargue nuevamente AutoDo desde App Store, después de la instalación, si hay una opción de red, elija la red celular.',
						},
						{
							title: 'Q3: ¿Cómo llamar el teclado de la unidad de vehículo para ingresar texto después de proyectar un teléfono iOS?',
							content: 'A: Para ingresar texto en la pantalla del estéreo del vehículo después de proyectar el teléfono iOS, primero haz clic en el cuadro de entrada para obtener el foco y luego presiona el botón de teclado a la izquierda para abrir el teclado del teléfono.',
						},
						{
							title: 'Q4: ¿Cómo se termina la proyección desde un teléfono móvil?',
							content: 'A: Para finalizar el proceso de proyección, haga clic en el botón Desconectar en la aplicación en el dispositivo móvil.',
						},
						{
							title: 'Q5: Después de apagar la pantalla del teléfono, la imagen proyectada desaparece.',
							content: 'A: Actualmente, para el proceso de proyección, es necesario mantener la pantalla del teléfono encendida. Después de bloquearla, la pantalla de proyección se recogerá automáticamente. Al despertar de nuevo la pantalla del teléfono, la proyección continuará. Le sugerimos que habilite los interruptores Ajuste automático del brillo y Pantalla siempre encendida en la configuración de la aplicación.',
						},
						{
							title: 'Q6: Después de hacer clic en el botón inferior de la pantalla de la radio del coche, la pantalla se vuelve a desplegar automáticamente.',
							content: 'A: Se recomienda desactivar la función de pantalla de luz día completo en la configuración de iOS->Pantalla y brillo.',
						},
						{
							title: 'Q7: El teléfono iOS no se puede desbloquear con la pantalla de bloqueo después de ingresar la contraseña usando el teclado árabe.',
							content: 'A : Por favor, cambie la configuración de la tecla del teclado en General -> Teclado -> Teclado físico -> Árabe en la configuración del teléfono iOS a Árabe-123 y podrá ingresar la contraseña para desbloquearlo',
						}
					],
				},
				{
					title: 'Otras preguntas.',
					content: [{
							title: 'Q1: ¿Cuáles son las funciones del módulo de Vehículos en la aplicación móvil?',
							content: 'A: Después de conectar el coche, haga clic en el Ajustes del coche para habilitar el interruptor de información del vehículo. Luego, en el módulo del vehículo en el teléfono, puede ver la información del vehículo actual, como la presión de los neumáticos, el combustible restante, el consumo de combustible por cien kilómetros, la posición de la marcha y la autonomía. Haga clic en el botón de Actualizar para actualizar los datos de vehículo más recientes. Después de que el coche se apagara, el botón Actualizar cambiaría a Analizar viaje, haga clic para obtener datos como el kilometraje, el tiempo, el consumo promedio de combustible y la velocidad promedio de esta etapa.',
						},
						{
							title: 'Q2:¿Cuáles son las funciones de voz del terminal automotriz?',
							content: 'A：Una vez conectada la combinación del teléfono y la computadora de a bordo, se haga clic en el botón de voz de la computadora a bordo para activar el asistente de voz propio del teléfono, como Siri, etc.',
						},
						{
							title: 'Q3: ¿No se puede activar el asistente de voz del teléfono móvil haciendo clic en el botón de voz del coche?',
							content: '1) Si necesita utilizar la función de asistente de voz del teléfono móvil, confirme que su teléfono móvil haya habilitado esta función con antelación antes de transmitir;</br>2) Si habilita la función de asistente de voz del teléfono móvil durante el proceso de screencasting, se recomienda desconectar el screencasting actual y volver a transmitir la pantalla;</br>3) Dado que se necesitan entre 2 y 3 segundos para activar el asistente de voz del teléfono móvil desde la máquina del automóvil, para evitar la confusión del estado de la voz y la imposibilidad de activar el asistente de voz, no haga clic repetidamente;</br>4) Si no se puede solucionar el problema en 3), encienda y apague el Bluetooth del automóvil e inténtelo nuevamente.'
						},
						{
							title: 'Q4: ¿Cuándo se activará la detección de seguridad en el equipo de los vehículos?',
							content: 'A: Cuando el engranaje del vehículo es D o R, si se detecta un contenido en la pantalla de proyección que afecte al conductor durante la conducción, se le recordará al usuario que, para una conducción segura, no puede ver la pantalla de proyección mientras conduce. Si el engranaje del vehículo es P o N, no se realizará la detección de seguridad. Después de proyectar la pantalla, el icono en la esquina inferior izquierda de la unidad de automóvil indicará que el examen de seguridad se ha activado.',
						},
						{
							title:'Q5: cuando se utiliza un asistente de voz en el coche o se hace una llamada, ¿ no hay sonido cuando la pantalla del iPhone se refleja?',
							content:'Para las versiones Ios 17 y superiores, debido a problemas del sistema, el canal vocal del teléfono puede cambiar al hacer una llamada o usar un asistente de voz, pero no se recupera automáticamente, lo que hace que el sonido no se pueda reproducir. El método de recuperación es volver a proyectar la pantalla en la consola del automóvil o arrancar y detener rápidamente el asistente de voz una vez.'
						}
					],
				},
			],
		},
	},
}
let dataObjLanguageIs = false;
for (let i in dataObjLanguage) {
	if (i === language) {
		dataObjLanguageIs = true;
	}
}
if (!dataObjLanguageIs) {
	language = 'en';
}
let dataObj = dataObjLanguage[language];