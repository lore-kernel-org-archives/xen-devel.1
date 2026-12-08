Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DA49606A33A
	for <xen-devel@archiver.kernel.org>; Tue,  8 Dec 2026 13:18:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=epam.com header.i=@epam.com header.a=rsa-sha256 header.s=selector1 header.b=PiPWIjKj
Received: from list by lists.xenproject.org with outflank-mailman.1518414.1707185 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xav4n-0006zk-Qh; Tue, 08 Dec 2026 13:17:49 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1518414.1707185; Tue, 08 Dec 2026 13:17:49 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xav4n-0006zd-O4; Tue, 08 Dec 2026 13:17:49 +0000
Received: by outflank-mailman (input) for mailman id 1518414;
 Tue, 08 Dec 2026 13:17:48 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Mykyta_Poturai@epam.com>) id 1xav4m-0006zV-DF
 for xen-devel@lists.xenproject.org; Tue, 08 Dec 2026 13:17:48 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xav4l-00Cb6s-Mb
 for xen-devel@lists.xenproject.org; Tue, 08 Dec 2026 14:17:47 +0100
Received: from [10.42.69.2] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Mykyta_Poturai@epam.com>)
 id 6b18037b-8faa-0a2a0a5109dd-0a2a45028fc2-0
 for <xen-devel@lists.xenproject.org>; Tue, 08 Dec 2026 14:17:47 +0100
Received: from [52.101.70.128]
 (helo=AS8PR04CU009.outbound.protection.outlook.com)
 by tlsNG-720697.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Mykyta_Poturai@epam.com>)
 id 6b18037b-4900-0a2a45020019-346546808cb3-3
 for <xen-devel@lists.xenproject.org>; Tue, 08 Dec 2026 14:17:47 +0100
Received: from AS2PR03MB9076.eurprd03.prod.outlook.com (2603:10a6:20b:5fb::5)
 by VI0PR03MB10475.eurprd03.prod.outlook.com with HTTP via P2P;
 Tue, 8 Dec 2026 13:17:33 +0000
Received: from AS2PR03MB9076.eurprd03.prod.outlook.com
 ([fe80::bfe6:8f84:2f09:349c]) by AS2PR03MB9076.eurprd03.prod.outlook.com
 ([fe80::bfe6:8f84:2f09:349c%3]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 13:17:33 +0000
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=selector1 header.d=epam.com header.i="@epam.com" header.h="From:Date:Subject:Message-ID:Content-Type:MIME-Version:x-ms-exchange-senderadcheck"
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=DPQMIer2UknjK7pHcIURwTohz7duR8m9ilMBbIh8Qt0m+wzINQniCAIDEs2ACDr+73p6FvZXGAJK3VJKHTn4qPsrNTlswgBKFU0LUP1qeNspvKw4IH+yZwulX0GPZnPIKVLJO4/+vYLkBJPqsqayfk1RdyVm8Dz/w2EPYibPDUVvU5240TNcnSO+08n/AlrAiKNbP8+olrxNrzyTnWorJ5WNmJfwFGOoS9lknErK5KUDpliiU7gucO3cMdej5+0RKNG2wS9ONDeMZEpJXsfZipyJKKJIX1oVf2v2UmG4G6nG4wdZu0waqSqgjdIAG6cMOjhkqQXY8gX782pTRpLChA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=GNXW/Z1oGDz3J7EYSSdnixVz2HAcZlbx84FkcJXv/ik=;
 b=ix0qP5kg/fvrzqvyVWeJX8ZUynHktzImoBial4aljxvfdYDG1GdbIiI3ZUw2TwWprbXI8afSp+vYxnFoVWAmIXSrjxN6ZmyhExqnNhigj0EbmhrVbHca7IkChF4hRzMBmfuNQqKavTWn9ybx5cAdGd83q9K1SH+Bru/oHzcVFABCxj0Hmk5DD4dWebL/jn5cNXwKhqMW2HSabh7R8oO4aN+dALOZlmU7Y7GxW76tFBSi7YVq2dfbyhkWiXHytvB6aKtV7dhJ2bljZlhRlt3PwtJzCkC4fHt/SmZgFiB3LHqdml9N/l9x+ZYy6KAKSs0juOa9dOG31fA4kmUOIypikA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=epam.com; dmarc=pass action=none header.from=epam.com;
 dkim=pass header.d=epam.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=epam.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=GNXW/Z1oGDz3J7EYSSdnixVz2HAcZlbx84FkcJXv/ik=;
 b=PiPWIjKjHvTUGGAGW7yuDuoQwdZZj8QkJ8dste3SHgVWhrOV0P8XKdkcpYtWz55NKuwtsiP894m7lzsDxdO3pe6wk7zw3DRtd+3l6goVDIk+3+m4ozgCa0EeLTiYVb8fXwXYHmEWAaYS5eF6YbkvTkbphO9TbFNBEGFd8ydKhHRWF/zxNR+4YLMTC7LTUnSQLhAtH3CAMT9MDK4zgmc8sCXIWzc/mRZZAshK1a7y4jXI8mQFpRH3KiqsgiR+ejGXWIcqD45c+35FBSzJ/lADfok5JEWGJ6GTkicx+bkPe6niwwYdeoOhoLBhe+ggwiZDUXk3PKuE99T6JenCmc2cHg==
From: Mykyta Poturai <Mykyta_Poturai@epam.com>
To: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
CC: Mykyta Poturai <Mykyta_Poturai@epam.com>, Andrew Cooper
	<andrew.cooper3@citrix.com>, Anthony PERARD <anthony.perard@vates.tech>,
	"michal.orzel | Guest" <michal.orzel@amd.com>, Jan Beulich
	<jbeulich@suse.com>, Julien Grall <julien@xen.org>,
	=?utf-8?B?Um9nZXIgUGF1IE1vbm7DqQ==?= <roger@xenproject.org>, Stefano
 Stabellini <sstabellini@kernel.org>, Bertrand Marquis
	<bertrand.marquis@arm.com>, Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>,
	"stewart.hildebrand | Guest" <stewart.hildebrand@amd.com>
Subject: [PATCH v2] arm/pci-designware: Make config space iATU index
 configurable
Thread-Topic: [PATCH v2] arm/pci-designware: Make config space iATU index
 configurable
Thread-Index: AQHdhxZ8LHxDd4F9SESiwurKY73TJA==
Date: Tue, 8 Dec 2026 13:17:33 +0000
Message-ID: <20261208-pci-dw-cfg-atu-v2-1-03bbfa729b25@epam.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=epam.com;
x-ms-traffictypediagnostic: AS2PR03MB9076:EE_|VI0PR03MB10475:EE_
x-ms-publictraffictype: Email
client-request-id: 1d071612-70c3-4f2e-a230-1921c5bb5818
request-id: 7e848928-b486-45bd-bdfd-08df552d9e9c
x-ms-office365-filtering-correlation-id: 7e848928-b486-45bd-bdfd-08df552d9e9c
x-ld-processed: b41b72d0-4e9f-4c26-8a69-f949f367c91d,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|7416014|18002099003|10067099003|38070700021|56012099006|261028144727099003|261021121427099003|261022105027099003|261026121527099003|261026140227099003|261021123027099003|261009223027099003|261102123227099003|11063799006;
x-microsoft-antispam-message-info:
 jHELnmNn2NfRUtzvNFVoR1vAUzUrnSHe+I2b0HkyyA8yTO2BGwSb2c7wEDquWuPbc97P5603FJwu709ocF6rglH1N11XWfIJqSr5X3pxr1R2mLfFHRRC5Uu4GTq/gh0RQeZvHniQe/ZQpiOU1YqSRI0X/5ZO8T68aCFphGHcwkttLubT6aMkSKl0SL7zS5fl4E0tMqJitJ+nVs2wiuiB3wLXnQvu6WFkNYsrRmTl+e7+GESzgcuYpKSu/wJqUOmPNwIZnkqlog5Z/YegtZWBi7YblEbd2IluixpQCHGwhYf5cu7iMkg9scqC38cs4rGCcP1OH23aiq/OPC2Q9mSUbX6vNjWle1qRmuTfHA8FSdeczfhUOPj/Hg4f1xwpvFjl+0lYCR22KMysZM6J2zoEeobrsbWhCA+AExinRGC6gTY3MWnHfNBltvwhwDa1Gn2sFlaBaZA6cDRSjJyTe6qR7VjBLruIZz1h9e5+TYjlNMNXOFVKb5SI6QPW6tlrxm9xlbqWVqBpwXEbKOJO3w0ihAGumxnv9fxpXgyN9hjjjr6f8gS8Gh5V4yyGJDrvX8t2N6ZjQRGyR8nXMSl2nlQlpJ5LQ8SuhII2QK58KbTAWSdzoggGCVSDycW6CVvFwmYlLkKa+pQgBZQUyKhWg3nwhMthsXBIXTI5P6sEHc5OTM31thYEqPWlO+U+zrJ+wxzx8pAQAbEcpvi+oX11/2kzcv5IsIHdrrJzZlEVzHIojY8=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(7416014)(18002099003)(10067099003)(38070700021)(56012099006)(261028144727099003)(261021121427099003)(261022105027099003)(261026121527099003)(261026140227099003)(261021123027099003)(261009223027099003)(261102123227099003)(11063799006);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?S0ErMHMzUHdZczFOaFZGNjByUVVlMmFDQUxQMHZtcEt3blhPS0VJU1JxOTFI?=
 =?utf-8?B?U0Y1Vzl5Z3E5eGFmTUtvTkNwUTlUM3JzaEJBRWwyNmNBbnRLYWhXdXQyR1BJ?=
 =?utf-8?B?a1dDUVozTjA4UGE3Q2x3YXJyQnhTaWxQOW51OWlFbnlGbmhsRzgrZkNpQVQ1?=
 =?utf-8?B?WWRmaUVVcVpUYzc4VlphRkMrdzM1TG9lcTFnQThXaFdQRDgwUWUyd3BlNFFr?=
 =?utf-8?B?OC93azRMMjcvL3ZmeXFyYkVEOUMvUDc4eW9tbUo5Qk1RYUUxek4xZmw0Mzl1?=
 =?utf-8?B?THVhVmRLSW5qdDFHZXZMOThMVmxIeVYyMlBaSE5uSjJzVkZpQzlVV3NUeVI5?=
 =?utf-8?B?OVB1d01OVzNVOWFXZ2Y5VUlQYmk3RXI5YTJxVFBVZnNZcjUwRW4xK1NHRXdO?=
 =?utf-8?B?UGJWQjEwdXJ5SkFyWSt5c3EwL0FtbmVKUS9CcU5xMmNFQ2RZYVhEckcrZWZs?=
 =?utf-8?B?ZzA2SmttWVhacnpCWWVUOXRhakJ4OWFsbytETWZYTGRibTJPYzVvWjJqVjVa?=
 =?utf-8?B?TUZVQzJXbTdQd2VpalhEZEx4T2NWT0tVanUyTmt4QTc4RFIwYWMrTDR2U01x?=
 =?utf-8?B?eW8rbWF5UFFwWWdCVEZicFhsYlM0Q1J3TGluL0tESW95RFNHUFlkN0lxU2Zk?=
 =?utf-8?B?R2VpeExjMlQzQU5zS2dDZ3o2VGZZTlFtM2hEVnM4cGhDOWhLSFZxTzQ1eWJU?=
 =?utf-8?B?NVZZa1RRWGdBVzREcXZsVnJWSjdjSXJmU2NIMTI2MUhDTjJlTDZ6U0NpL0hw?=
 =?utf-8?B?U2U5RUxqd29SVEFBRXdOdnM0cllMQkhVbWFVSzFqL2MwYkV0RituMWI4ZXpa?=
 =?utf-8?B?TkdEWnZsQnNZM3E5QkRrWm4vcy9hbUVYQllrOUE2VE50M014VzhjQWNOVmlx?=
 =?utf-8?B?Qm5FSWE4SEYxTFJvSGh4TGNzNXpGdWpmRzd6c3dROFp6UEh0TGNoVjdtUHJ3?=
 =?utf-8?B?dy9qd2pEWTFXcDMvdFRCUms3TElEdVFFMFVOK3V1c2NySGc1b29RNEVxRVQ1?=
 =?utf-8?B?eWxHcC9CQTF3b29KYTBPWnl1aGlKRGtqZFhuaW9RckloSzhhZy9pV0hqMzQ2?=
 =?utf-8?B?N1VuMnZsOEhoNk1YZURHMTZBQi84YkdEem1kSUdBK21PMFRFazdGOFZpN1ox?=
 =?utf-8?B?TEUwOW1aTXZnbTBUcnl0alE3TXBWc1pzV053ZlMyZTBkVG90QTJnbnpvb1JJ?=
 =?utf-8?B?NXo2U0I4em1QK3F2akNNOEdOR1hVUC9ERFRTNlBrWFExV2l1QUhkcXVhdVJ2?=
 =?utf-8?B?bTIwU3J6Sitsd3NBRXIwN044OS9lcFI1TGhKRng2bmtUdVZpV3Zzek8rcERR?=
 =?utf-8?B?Rkg1V042RmxBRUY4aWdXbEpBeDFLK3I5Z2lpcUw0bmh0QWova0N2T2Z1YXV0?=
 =?utf-8?B?cnlhRktjNkxkMElqUFdWWm5PejRoSE5COEtKN3ROMnV4cEdYUW1JdTlUWjRZ?=
 =?utf-8?B?TStjUXV2NGx3eW9ZS1dxT3krRHR3dmE3TDJhL0JhcXJkQmNCTUtaRGtFbU13?=
 =?utf-8?B?ODd5azFYUDVLRkhzYTZONzBzN0dCK3lKSzlQQ0kwa2Zia1JObzI5Y0dOOW03?=
 =?utf-8?B?S1kyVzFKZis2YU9tNUV1UjcrRHJIM0xnL2pOUk5MLzhPVXVDTzRPaEM3UXY0?=
 =?utf-8?B?S2h0dzJvamlvbmZGUlpVVms0dW1aL0NXeGVXTHd6QkhLbjY4R09JQlVpdXQx?=
 =?utf-8?B?RGVka01BdnpqNnFOdkpQWXo1NTE2bHJ0bVFITG1MWFdSZHNzZXl1MDRLOE5L?=
 =?utf-8?B?K0pMREhQdVpSS3VlVGMrekNuUVk2LzZtN0Q5ZVVDbE9HSE84YXNWazAyRDFi?=
 =?utf-8?B?TEsxRGs5NkFFdjVxTmNLRzZNL3VsbHhybTRvckE2M3VaSUU1c05oQUhqMFNB?=
 =?utf-8?B?ZVhGZXR2Q3dHb2VHUHl4NU90SUN4cmJ4OFJRUEhCVTB0cExrcjdjMko4RHZo?=
 =?utf-8?B?aWlIS0ZCZjh2ZE92dDIrV2Q1dkpIYWFmcFpnZHNreXNxWWtHWlJZdCsrTDV3?=
 =?utf-8?B?Y0lSWnZTbitSTTZ6eTBJRVdVNml6dUdTVXU1czZQa2xCYkxVY0tDWGRISVVV?=
 =?utf-8?B?WFc1bklXTisyOG0xN2JjaE5JbkFodDVJa2QxR29EaFNzS0dzN09OUzdONmN2?=
 =?utf-8?B?aWhRWUlnTkVZZHlCaFI3Qm1mQ2pDRGtkT1hIVm5FQWlqUzV5dFJyS0tTYTYw?=
 =?utf-8?B?UVU3eHAzdUp3ZHlIYjVMcThGaVBYSVZxbjZNZmVlMnVqeVI5LzF5cmxzZ29S?=
 =?utf-8?B?bzUyV2VIdlBnZ0FzNFNNaVg1blhMdmlGUkhENWJXTndFeTRlOXNSUjJPS2RQ?=
 =?utf-8?B?N2xVVEg2WTAxOEdnU3IwREx3M2M1bTB5dEpBUWZoVzkrUk5vYVRnZz09?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <84C50A4E022DF34CB8498CF1EBAD600D@eurprd03.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: epam.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: AS2PR03MB9076.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7e848928-b486-45bd-bdfd-08df552d9e9c
X-MS-Exchange-CrossTenant-originalarrivaltime: 08 Dec 2026 13:17:33.2344
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: b41b72d0-4e9f-4c26-8a69-f949f367c91d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 7px246uQFjr1Lh0iJOtzM2q2cl/aGMPUIMiQBoLqoEVRmiKuaXl84nXfy3OzQlpd3p1CA9P38iXPH4AkAT+l+w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI0PR03MB10475
X-purgate-ID: tlsNG-720697/1796735867-F85256C6-4DD21C14/0/0
X-purgate-type: clean
X-purgate-size: 6590
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

WGVuIHByb2dyYW1zIG91dGJvdW5kIGlBVFUgd2luZG93IDEgZm9yIGNoaWxkIGJ1cyBjb25maWcg
c3BhY2UNCmFjY2Vzc2VzLCBmb2xsb3dpbmcgdGhlIHByZS01LjExIExpbnV4IGxheW91dC4gU2lu
Y2UgTGludXggY29tbWl0DQo5ZjllNTlhNDgwOTUgKCJQQ0k6IGR3YzogU3VwcG9ydCBtdWx0aXBs
ZSBBVFUgbWVtb3J5IHJlZ2lvbnMiKSB0aGUNCmhhcmR3YXJlIGRvbWFpbiB1c2VzIHdpbmRvdyAw
IGZvciBjb25maWcgc3BhY2UgYW5kIHdpbmRvd3MgMSBhbmQgdXANCmZvciBNRU0gcmFuZ2VzLCBz
byBldmVyeSBjb25maWcgYWNjZXNzIGZyb20gWGVuIG92ZXJ3cml0ZXMgdGhlIGZpcnN0DQpNRU0g
d2luZG93Lg0KDQpVc2Ugd2luZG93IDAgYnkgZGVmYXVsdCB0byBtYXRjaCBjdXJyZW50IExpbnV4
LCBhbmQgYWRkIHRoZQ0KInBjaS1kdy1sZWdhY3ktY2ZnLWF0dSIgYm9vbGVhbiBvcHRpb24gdG8g
Z28gYmFjayB0byB3aW5kb3cgMSBmb3INCmhhcmR3YXJlIGRvbWFpbiBrZXJuZWxzIG9sZGVyIHRo
YW4gNS4xMS4NCg0KU2lnbmVkLW9mZi1ieTogTXlreXRhIFBvdHVyYWkgPG15a3l0YV9wb3R1cmFp
QGVwYW0uY29tPg0KLS0tDQp2MS0+djINCiogcmVwbGFjZSB0aGUgaW50ZWdlciAicGNpLWR3LWNm
Zy1hdHUiIG9wdGlvbiB3aXRoIHRoZSBib29sZWFuDQogICJwY2ktZHctbGVnYWN5LWNmZy1hdHUi
DQotLS0NCiBkb2NzL21pc2MveGVuLWNvbW1hbmQtbGluZS5wYW5kb2MgfCAxMCArKysrKysrKysr
DQogeGVuL2FyY2gvYXJtL3BjaS9wY2ktZGVzaWdud2FyZS5jIHwgMTYgKysrKysrKysrKysrKy0t
LQ0KIHhlbi9hcmNoL2FybS9wY2kvcGNpLWRlc2lnbndhcmUuaCB8ICAxICsNCiAzIGZpbGVzIGNo
YW5nZWQsIDI0IGluc2VydGlvbnMoKyksIDMgZGVsZXRpb25zKC0pDQoNCmRpZmYgLS1naXQgYS9k
b2NzL21pc2MveGVuLWNvbW1hbmQtbGluZS5wYW5kb2MgYi9kb2NzL21pc2MveGVuLWNvbW1hbmQt
bGluZS5wYW5kb2MNCmluZGV4IGE2ZjA4NDYzZDEuLmYxNGE5ODlmZTggMTAwNjQ0DQotLS0gYS9k
b2NzL21pc2MveGVuLWNvbW1hbmQtbGluZS5wYW5kb2MNCisrKyBiL2RvY3MvbWlzYy94ZW4tY29t
bWFuZC1saW5lLnBhbmRvYw0KQEAgLTIwNzcsNiArMjA3NywxNiBAQCBiZWhhdmlvci4qKg0KICAg
SW4gaXRzIG5lZ2F0aXZlIGZvcm0sIGFsbG93cyB0byBzdXBwcmVzcyBjZXJ0YWluIHF1aXJrIHdv
cmthcm91bmRzLCBpbiBjYXNlDQogICB0aGV5IGNhdXNlIGlzc3Vlcy4NCiANCisjIyMgcGNpLWR3
LWxlZ2FjeS1jZmctYXR1IChhcm0pDQorPiBgPSA8Ym9vbGVhbj5gDQorDQorPiBEZWZhdWx0OiBg
ZmFsc2VgDQorDQorVXNlIG91dGJvdW5kIGlBVFUgd2luZG93IDEgaW5zdGVhZCBvZiB3aW5kb3cg
MCBmb3IgY29uZmlnIHNwYWNlIGFjY2Vzc2VzIGJ5DQorWGVuIG9uIERlc2lnbldhcmUgUENJZSBo
b3N0IGJyaWRnZXMuICBUaGUgd2luZG93IG11c3Qgbm90IGNsYXNoIHdpdGggdGhlDQord2luZG93
cyBwcm9ncmFtbWVkIGJ5IHRoZSBoYXJkd2FyZSBkb21haW4uICBMaW51eCA1LjExIGFuZCBsYXRl
ciB1c2Ugd2luZG93IDANCitmb3IgY29uZmlnIHNwYWNlLCBvbGRlciB2ZXJzaW9ucyB1c2Ugd2lu
ZG93IDEgYW5kIG5lZWQgdGhpcyBvcHRpb24uDQorDQogIyMjIHBjaS1waGFudG9tDQogPiBgPVs8
c2VnPjpdPGJ1cz46PGRldmljZT4sPHN0cmlkZT5gDQogDQpkaWZmIC0tZ2l0IGEveGVuL2FyY2gv
YXJtL3BjaS9wY2ktZGVzaWdud2FyZS5jIGIveGVuL2FyY2gvYXJtL3BjaS9wY2ktZGVzaWdud2Fy
ZS5jDQppbmRleCA5MDJkYTE5ZThjLi4yNmNlYjVlYmViIDEwMDY0NA0KLS0tIGEveGVuL2FyY2gv
YXJtL3BjaS9wY2ktZGVzaWdud2FyZS5jDQorKysgYi94ZW4vYXJjaC9hcm0vcGNpL3BjaS1kZXNp
Z253YXJlLmMNCkBAIC04LDYgKzgsNyBAQA0KICAqLw0KIA0KICNpbmNsdWRlIDx4ZW4vZGVsYXku
aD4NCisjaW5jbHVkZSA8eGVuL3BhcmFtLmg+DQogI2luY2x1ZGUgPGFzbS9pby5oPg0KIA0KICNp
bmNsdWRlICJwY2ktZGVzaWdud2FyZS5oIg0KQEAgLTI3LDYgKzI4LDE1IEBADQogICovDQogI2Rl
ZmluZSBsb3dlcl8zMl9iaXRzKG4pICgodWludDMyX3QpKChuKSAmIDB4ZmZmZmZmZmZVKSkNCiAN
CisvKiBMaW51eCA+PSA1LjExIHVzZXMgb3V0Ym91bmQgd2luZG93IDAgZm9yIGNvbmZpZyBzcGFj
ZSwgb2xkZXIgb25lcyB1c2UgMS4gKi8NCitzdGF0aWMgYm9vbCBfX3JvX2FmdGVyX2luaXQgbGVn
YWN5X2NmZ19hdHU7DQorYm9vbGVhbl9wYXJhbSgicGNpLWR3LWxlZ2FjeS1jZmctYXR1IiwgbGVn
YWN5X2NmZ19hdHUpOw0KKw0KK3N0YXRpYyB1bnNpZ25lZCBpbnQgY2ZnX2F0dV9pbmRleCh2b2lk
KQ0KK3sNCisgICAgcmV0dXJuIGxlZ2FjeV9jZmdfYXR1ID8gUENJRV9BVFVfUkVHSU9OX0lOREVY
MSA6IFBDSUVfQVRVX1JFR0lPTl9JTkRFWDA7DQorfQ0KKw0KIHN0YXRpYyBpbnQgZHdfcGNpZV9y
ZWFkKHZvaWQgX19pb21lbSAqYWRkciwgdW5zaWduZWQgaW50IGxlbiwgdWludDMyX3QgKnZhbCkN
CiB7DQogICAgIGlmICggIUlTX0FMSUdORUQoKHVpbnRwdHJfdClhZGRyLCBsZW4pICkNCkBAIC0y
ODIsNyArMjkyLDcgQEAgdm9pZCBfX2lvbWVtICpkd19wY2llX2NoaWxkX21hcF9idXMoc3RydWN0
IHBjaV9ob3N0X2JyaWRnZSAqYnJpZGdlLA0KICAgICAgICAgICAgICBQQ0lFX0FUVV9GVU5DKFBD
SV9GVU5DKHNiZGYuZGV2Zm4pKTsNCiANCiAgICAgLyogRklYTUU6IFBhcmVudCBpcyB0aGUgcm9v
dCBidXMsIHNvIHVzZSBQQ0lFX0FUVV9UWVBFX0NGRzAuICovDQotICAgIHJldCA9IGR3X3BjaWVf
cHJvZ19vdXRib3VuZF9hdHUoYnJpZGdlLCBQQ0lFX0FUVV9SRUdJT05fSU5ERVgxLA0KKyAgICBy
ZXQgPSBkd19wY2llX3Byb2dfb3V0Ym91bmRfYXR1KGJyaWRnZSwgY2ZnX2F0dV9pbmRleCgpLA0K
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIFBDSUVfQVRVX1RZUEVfQ0ZHMCwN
CiAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICBicmlkZ2UtPmNoaWxkX2NmZy0+
cGh5c19hZGRyLCBidXNkZXYsDQogICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
YnJpZGdlLT5jaGlsZF9jZmctPnNpemUpOw0KQEAgLTMxMyw3ICszMjMsNyBAQCBpbnQgZHdfcGNp
ZV9jaGlsZF9jb25maWdfcmVhZChzdHJ1Y3QgcGNpX2hvc3RfYnJpZGdlICpicmlkZ2UsIHBjaV9z
YmRmX3Qgc2JkZiwNCiANCiAgICAgcmV0ID0gcGNpX2dlbmVyaWNfY29uZmlnX3JlYWQoYnJpZGdl
LCBzYmRmLCByZWcsIGxlbiwgdmFsdWUpOw0KICAgICBpZiAoICFyZXQgJiYgKHByaXYtPm51bV92
aWV3cG9ydCA8PSAyKSApDQotICAgICAgICByZXQgPSBkd19wY2llX3Byb2dfb3V0Ym91bmRfYXR1
KGJyaWRnZSwgUENJRV9BVFVfUkVHSU9OX0lOREVYMSwNCisgICAgICAgIHJldCA9IGR3X3BjaWVf
cHJvZ19vdXRib3VuZF9hdHUoYnJpZGdlLCBjZmdfYXR1X2luZGV4KCksDQogICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgIFBDSUVfQVRVX1RZUEVfSU8sDQogICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIGJyaWRnZS0+Y2hpbGRfY2ZnLT5waHlzX2Fk
ZHIsIDAsDQogICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIGJyaWRnZS0+
Y2hpbGRfY2ZnLT5zaXplKTsNCkBAIC0zMjksNyArMzM5LDcgQEAgaW50IGR3X3BjaWVfY2hpbGRf
Y29uZmlnX3dyaXRlKHN0cnVjdCBwY2lfaG9zdF9icmlkZ2UgKmJyaWRnZSwgcGNpX3NiZGZfdCBz
YmRmLA0KIA0KICAgICByZXQgPSBwY2lfZ2VuZXJpY19jb25maWdfd3JpdGUoYnJpZGdlLCBzYmRm
LCByZWcsIGxlbiwgdmFsdWUpOw0KICAgICBpZiAoICFyZXQgJiYgKHByaXYtPm51bV92aWV3cG9y
dCA8PSAyKSApDQotICAgICAgICByZXQgPSBkd19wY2llX3Byb2dfb3V0Ym91bmRfYXR1KGJyaWRn
ZSwgUENJRV9BVFVfUkVHSU9OX0lOREVYMSwNCisgICAgICAgIHJldCA9IGR3X3BjaWVfcHJvZ19v
dXRib3VuZF9hdHUoYnJpZGdlLCBjZmdfYXR1X2luZGV4KCksDQogICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgIFBDSUVfQVRVX1RZUEVfSU8sDQogICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgIGJyaWRnZS0+Y2hpbGRfY2ZnLT5waHlzX2FkZHIsIDAs
DQogICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIGJyaWRnZS0+Y2hpbGRf
Y2ZnLT5zaXplKTsNCmRpZmYgLS1naXQgYS94ZW4vYXJjaC9hcm0vcGNpL3BjaS1kZXNpZ253YXJl
LmggYi94ZW4vYXJjaC9hcm0vcGNpL3BjaS1kZXNpZ253YXJlLmgNCmluZGV4IGJkOTNkYWI2ZjIu
LmY5ODQ5ZDEzZGMgMTAwNjQ0DQotLS0gYS94ZW4vYXJjaC9hcm0vcGNpL3BjaS1kZXNpZ253YXJl
LmgNCisrKyBiL3hlbi9hcmNoL2FybS9wY2kvcGNpLWRlc2lnbndhcmUuaA0KQEAgLTI1LDYgKzI1
LDcgQEANCiAjZGVmaW5lIFBDSUVfQVRVX1VQUEVSX1RBUkdFVCAgICAgICAgICAgMHg5MUMNCiAj
ZGVmaW5lIFBDSUVfQVRVX1VQUEVSX0xJTUlUICAgICAgICAgICAgMHg5MjQNCiANCisjZGVmaW5l
IFBDSUVfQVRVX1JFR0lPTl9JTkRFWDAgIDB4MA0KICNkZWZpbmUgUENJRV9BVFVfUkVHSU9OX0lO
REVYMSAgMHgxDQogI2RlZmluZSBQQ0lFX0FUVV9UWVBFX0lPICAgICAgICAweDINCiAjZGVmaW5l
IFBDSUVfQVRVX1RZUEVfQ0ZHMCAgICAgIDB4NA0KDQotLS0NCmJhc2UtY29tbWl0OiBhYmM0N2Fj
YTk4ZmE4N2U5ZmRlYmQwZTlmN2ZiYmJhYTQ4MjA1NmZiDQpjaGFuZ2UtaWQ6IDIwMjYxMjAyLXBj
aS1kdy1jZmctYXR1LTAxMTdkMThiNDYzMA0K

