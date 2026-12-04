Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 213E7606A322
	for <xen-devel@archiver.kernel.org>; Fri,  4 Dec 2026 07:49:31 +0000 (UTC)
Received: from list by lists.xenproject.org with outflank-mailman.1513803.1705262 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZO2j-0000Jj-Ec; Fri, 04 Dec 2026 07:49:21 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1513803.1705262; Fri, 04 Dec 2026 07:49:21 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZO2j-0000Jc-AQ; Fri, 04 Dec 2026 07:49:21 +0000
Received: by outflank-mailman (input) for mailman id 1513803;
 Fri, 04 Dec 2026 07:49:19 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Anandu.Padinhare@electrifex.com>) id 1xZO2h-0000JR-N3
 for xen-devel@lists.xenproject.org; Fri, 04 Dec 2026 07:49:19 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xZO2h-006uth-3i
 for xen-devel@lists.xenproject.org; Fri, 04 Dec 2026 08:49:19 +0100
Received: from [10.42.69.9] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Anandu.Padinhare@electrifex.com>)
 id 6b12707b-2eae-0a2a0a5409dd-0a2a4509ec68-8
 for <xen-devel@lists.xenproject.org>; Fri, 04 Dec 2026 08:49:19 +0100
Received: from [3.110.59.178] (helo=repost.tmes-in.trendmicro.com)
 by tlsNG-bad1c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Anandu.Padinhare@electrifex.com>)
 id 6b12707d-be1a-0a2a45090019-036e3bb2a76f-3
 for <xen-devel@lists.xenproject.org>; Fri, 04 Dec 2026 08:49:18 +0100
Received: from 52.101.227.143_.trendmicro.com (unknown [172.26.33.163])
 by repost.tmes-in.trendmicro.com (Postfix) with SMTP id B1C42C0010D2;
 Fri, 04 Dec 2026 07:49:16 +0000 (UTC)
Received: from MA0PR01CU009.outbound.protection.outlook.com (unknown
 [52.101.227.143])
 by repre.tmes-in.trendmicro.com (Trend Micro Email Security) with ESMTPS id
 68038C000429; Fri, 04 Dec 2026 07:49:12 +0000 (UTC)
Received: from MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM (2603:1096:a01:cc::6)
 by PN4PR01MB12075.INDPRD01.PROD.OUTLOOK.COM (2603:1096:c01:2f5::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 07:49:10 +0000
Received: from MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM
 ([fe80::c284:c893:95b6:d2a3]) by MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM
 ([fe80::c284:c893:95b6:d2a3%5]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 07:49:10 +0000
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; none
X-TM-MAIL-RECEIVED-TIME: 1796370552.425000
X-TM-MAIL-UUID: 5bc5a87b-247d-42eb-a061-7b0cae9f9b18
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=g7Zhi+ka8wTK686qRKQzg7//5a5qQSglhI8OqAGA/nciz3YUvGGEHNjCzPUZmcJ4FP0XLREhfP4X0wXmT+DtTSmf9augkKwk1zGEhHnUnXghkwLyJygCGwqB8mccIT9lpjiwn+EkJMpdeqOQ8oUACgYjZMuBsqsBg3RgSN34I1yOy29QH0w3RNcWI1jwT/BIC6fAGIGfOYSObQickM+MxZTD8Wy/0WQnbuXekYLr/IxOzEdEwXzeCtbzXL9J7C5/9ol7OsA1S/8e8VSMrXl25Lz3AfVgKk0WikmbnZwRWNXZvIUpOlupuTpfR3Xb04mD46Zn4XKTmezXbH3CZBoD+Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=C9kSNicjwN2JnLGVCKvDPnGUJU4QDurUH4dw3Axs1X4=;
 b=KG055pe1I9SJzym/Gz7CvGLlGxpL+UOtISu7sAduzAZRpCwrShSoleSbk5SlR4UPYQ5ap0J49UCzg45Ryzv1H5Rn5ToENPnD4jv0zArDiOuWOcFCOsHXa/t+3ql1DN+JB0cyQ99Er2EOZm0UsTJWb+G56aW9BO++9eIDMR97NlF6DtNiu5tW3k3O70qFCeyvZVcG7CJsAmIxY2KawrVR0XQ9VW+wvwXBqvpu6MmAT1wdLWj2e8TkZK9db5xGz0bp82QUChTHyntoltQus4TEJ1Yz7QKh/QiNsy1ESTZx7hXSyVk5HhtmCcxrQ1yxz45tmNcjyoWy6qi/wm7zGDYLZw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=electrifex.com; dmarc=pass action=none
 header.from=electrifex.com; dkim=pass header.d=electrifex.com; arc=none
From: Anandu Padinhare <Anandu.Padinhare@electrifex.com>
To: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
CC: Jan Beulich <jbeulich@suse.com>, "andrew.cooper3@citrix.com"
	<andrew.cooper3@citrix.com>, "roger@xenproject.org" <roger@xenproject.org>,
	"marmarek@invisiblethingslab.com" <marmarek@invisiblethingslab.com>,
	"dpsmith@apertussolutions.com" <dpsmith@apertussolutions.com>,
	"teddy.astie@vates.tech" <teddy.astie@vates.tech>
Subject: [PATCH v2] x86/EFI: don't let the EDD disk counter wrap
Thread-Topic: [PATCH v2] x86/EFI: don't let the EDD disk counter wrap
Thread-Index: AQHdg8MZ6OMMNicX8kOapE6u5JZ6Pg==
Date: Fri, 4 Dec 2026 07:49:10 +0000
Message-ID:
 <MA0PR01MB92174E07C8BDF0A035AB3AF1FD4A2@MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM>
Accept-Language: en-IN, en-US
Content-Language: en-IN
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=electrifex.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: MA0PR01MB9217:EE_|PN4PR01MB12075:EE_
x-ms-office365-filtering-correlation-id: fbd9a9ea-b3d9-4878-fae6-08df51db1503
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|1800799024|366016|376014|23010399003|38070700021|10067099003|56012099006|261102123227099003|261026130827099003|261021121427099003|261022115727099003|261021130227099003|261021123027099003|261022075727099003|261022113327099003|261022105027099003|261026121527099003|261026135527099003|261028144727099003|261026140227099003|261021133027099003|261021135927099003|261009223027099003|18002099003|3023799007;
x-microsoft-antispam-message-info:
 E69GkMz7AhyuNgaY1rZ3+TiFt+tZDwxySLvLsKHNXBTX5r+nzIeMxckazOxQvzk6wJ0qfqLiGK00gA0RWkbfYVSGnWtuARxuY9KAfrVIEuuSXi4b/IzslTFTuSa9rqJevo67WNEiqisHoyiKr4bw6ApTu5WjDL8N27PKiN2VS6CAxHW2DgtgXLiX5yRsvrqYJ1GwwBaTvL0iW6XdDNNBM4NDE0QscJEHFNtCCenf32gSqgQssrR40VqT+ovKDgQkBjKm7yRsS3SQtxhmZFpSHb+ratVozZcW44r/wArlRnnK/4vo3Dpyxb4xfm8F4Bjp4m80Q7ROCOn6ddlJk9Rcm1S2qR1N6ZB2Z0j6C7Dt5Q/P7jPNRRR3hYYqgivuezXeD5xB9f0/MJe3bUmU0A3E0c8ibIv3BCWeZfQJ/Y3I8lD4vDulKF9ThD1+BLhfQINzgNggvEpPi4zt7UxPRAciCA2Qv4ggy12QRNDYOSuAXiiVy9LyjdeACaLCS+eZUzv5YZ6JQ3DNE/mojqGwB1opEG+doFNClsFxulI5tyHvFW8pg8q5MHWh7iLeuwnTx4+9xT0vvEMbokp2GZ/XozPYS4KesYKnrB/WuBewKWYDStpsEet/fkH1+qoumD0v2cRfXIAZmY5sDb8vJ4QQ4M6Nk3O4wOVIRqcuFB7ryQPh/RvuOud4oPg/i9FWAeO74JXoRmQtOcvljvvINErRWIIIgzi1veT7ruiIVRdoMdNX7RQ=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(376014)(23010399003)(38070700021)(10067099003)(56012099006)(261102123227099003)(261026130827099003)(261021121427099003)(261022115727099003)(261021130227099003)(261021123027099003)(261022075727099003)(261022113327099003)(261022105027099003)(261026121527099003)(261026135527099003)(261028144727099003)(261026140227099003)(261021133027099003)(261021135927099003)(261009223027099003)(18002099003)(3023799007);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?UQ2JOfnHP/wlGI0ksQ8+xiGfNz7cpk2ZAfXukbOdk61SJUkT52vL6EcC92?=
 =?iso-8859-1?Q?aFRcZyVIvEQXp0ia2RU7HNLWP21HtEIVbsdt+4obTD+9IPivlFu/tYjobU?=
 =?iso-8859-1?Q?9bwgyrVAqHUjz6q7jdJemNBHVpZ+cTey3A24jpkDTNVVc4VK8lUoy7+G6S?=
 =?iso-8859-1?Q?xDJsRA+xlWd7pkUV9bs9WkjBswhzafhHkWBKHMBDmSJjQSG4lbAM91ewZR?=
 =?iso-8859-1?Q?C8b3n0mIh+BpBhFUPJScsJy3KY73u4k4Fu5LRF2uhEX/W04dRkfN0e9c1c?=
 =?iso-8859-1?Q?z6uAtUAU4h7gbUWcijdbliWIA/IsQ6Y1PZ5A7ga71XbH/S6PiUiecjPa/a?=
 =?iso-8859-1?Q?Kr95VHsMYd0DiAhG9vCCPAx7aaltIPSPFZeU7hJcTADmXmGSVxYIMMEVcX?=
 =?iso-8859-1?Q?8WCni89dZYlwMv7CxiPOOL7F3yUtxPW3jmp9/vxQeOUCP/TjJbO/EDV0cw?=
 =?iso-8859-1?Q?RbJ0Jsgx/vhpM/f7RKuAXx9O3oN08uY9FYRXN/JCGIckL1cZhL9DoTT+Lq?=
 =?iso-8859-1?Q?smX3WuqWGaE44SaUUZwFBONXq1xCvZYdliDIXVZkekHlZVzM/PsXI4VFz7?=
 =?iso-8859-1?Q?RxxWYRX1apEmsG3ImGNo2qdTdMpbHWJbLVKdeUuk42wxFKcP3/OdOQtoLd?=
 =?iso-8859-1?Q?sfuB6SOoGG9CUzqpM0UvRiiejmCf160ikPCrzzLWOjATYxZszSVO0J6ZXF?=
 =?iso-8859-1?Q?seUMD+xlCN3/aE5o7cSp5pJGysRHZ+m0nnBW+B7AZCEixMSsn26YO9O9yL?=
 =?iso-8859-1?Q?MHEZj42HsEkSBlnPZyszQ0XrwERSPDDZlZVr8EeCEGIjmfEbsz/yopkTKP?=
 =?iso-8859-1?Q?F0Jel0qyARZRmnTNYSai8bSbUE/IKrDRTNWgl2aXrygX1gupdurvhcAVrq?=
 =?iso-8859-1?Q?4rv8eJ+CvKCU+NzWq2q+28IjcBTGkOPMQxe3nMbucf6bPEU/bP+umEkpZV?=
 =?iso-8859-1?Q?Q3L32mhE7eMzHR8sVu38bs+kYkCzaH9cTjcZf/ovMI+sdi9bGhCM6yr1oz?=
 =?iso-8859-1?Q?6boY7p3iWtkDVs68bHZZsKsae+IsfUW9O+UcxHzcQCeniMSKnTfyZ3m1/8?=
 =?iso-8859-1?Q?0RXCSI+Rb9x/HN7J2B63Y1HoIlRRDWxWjxATggjHqWm8SpkxgIl1ieC0tu?=
 =?iso-8859-1?Q?ldFao7gSQc2knrOLnBOonsJ1dgcONFhRQ5Ra6zi9g99erPTSenJYttPvQi?=
 =?iso-8859-1?Q?//QZDR81iP2r7A4qdmUF0mJMrkbrKtIJYQNUh2H03zXVheBGzKe+2v99ou?=
 =?iso-8859-1?Q?JwlVhYTG0q3I/VnxMkCNS3I5+dG5BXvuxgZtkxjJLa6gtbJ+JsBQgWGf00?=
 =?iso-8859-1?Q?Fz9lUkZJBpsXSqp8qBg4NZJywF/ojq4XXuCdfoZgoxKBotrl/50HM2Rmil?=
 =?iso-8859-1?Q?4XUpp7v+JGDSg+2AdpzqyS533fLDIsZikCAm2nvyKRek2VyoFVmlzDdSES?=
 =?iso-8859-1?Q?l6XirNr6/aD01q19iQ8Z4KEo3RhNJWyONDj3OxErEUqvSnRz/jQ8qawUnV?=
 =?iso-8859-1?Q?TAyW+iMZpBx689Gq2ndXGn1BcdTJx6GcK6eaMXrmU/+zNwdMBoD+oMSFhb?=
 =?iso-8859-1?Q?1YiGehQazNSw18BMnH7fqM2fdCdyd3eMR2EKZQ6x1pLGGiDCIcrCIE0j/9?=
 =?iso-8859-1?Q?zvC6hrgYNEND2fLxi04HcU5XNW7cxfscTPYw+wpTyo5G75musiGtjjiQUU?=
 =?iso-8859-1?Q?aRjSk3jOwjHSd7i32FWkg3FHDYJPpe9oK2y37v11wvIyo5nYpmbszwBhCX?=
 =?iso-8859-1?Q?uhhridN1BbyMvQxlbVABGXI4GaND3WoTlXGELWRDlZGF4LRiHZIuzc5rQc?=
 =?iso-8859-1?Q?XcwEHPh8ZDIVzy7lnPHeWlXUivDQqxaxG7cedjN5+sEAvC7Zsbmq?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked:
	IrT26tVmwcFOv3pWnFo6CeTY7fYp3s/6hZG6IlxagkE9YW4AnZM/tEnnT3eAIffvCjXg8ofTL0CUCUcBAnI98L/SpmZrleIWjZihnpY70LChjuSsBHE6oP4Ea+izatGs3Hc7wv46wd1mFCgYsN2/mqWf+qC9W8/SRGKM2NuTPoHTzYPVrlo16neVCYTt/kRSXWhItm8Pk3TiTYICwev+Cg34UR8synRVGt/1DnJ8oxmTWLP7gcxP7TYgCMtJCk9unVs5kurJkxCy8xqBTdGRYl40C/s+Mn8F9QJcPzeZmXwyNhIHXbU2fcuHu6BkD4P4FeHvRzO6bI5CZOFYGPqqNw==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	DDgFFAP+kYkUkpMUXOcys5+bbkWw0uZR+7EkGBARwXg3rw+OhiSjNDrNeSK3HSsFlJghJl9/C8HBkEbspfkAJtpcYyXI2Lt5Sc4LNsqnlIjlfpw9Okw0eDaxKTjd6X/bZoRWMOYin+4qu60IotEKV9ZWrVqNUgHXPNKBcq9m0WByDpGq+ni3mSOxCQo2LNT1phTLZ01S2N0yBthJ1ONrBzceAdCS/8FjuC9SB9aCzLKnZuql1HOErMaZr+3zFYfCdfYc2FdizRlTEtJiYfrJ9kMGEHBp2YVViMfStawBv+IU0/iHsAasy0pkcEGmV27pr5vEjBuppL65IkEnJAK6IvZANN1oXYzjw+pO+C6S3owHE3yJhty1nxcGd3g310BVwKSk7euARvS1a/kCDlTczqlXXJNM6VrY8drhOQgxj15aUz8uElhQbeT39InR5PCgvChHL9Kq4bC/WcAObbI72OxkqpF48uw42vE53+LScP63l8lMYaHsvl5Fa7Mxt8pgQzeiDb9M88G3AqwXonXI1Vz5KVX4izDaaj8bq4EFRJ3fMxyMONuxnr+i8jSG1ln0nwKnuOQc/GeugHx5n/7jfHbTGMtF5SqdXG0L8okjH2U=
X-OriginatorOrg: electrifex.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: fbd9a9ea-b3d9-4878-fae6-08df51db1503
X-MS-Exchange-CrossTenant-originalarrivaltime: 04 Dec 2026 07:49:10.1604
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: f2626450-e675-4872-bae6-db17376f7643
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: SYZFXKu1lz7evWbA4kq1CppIcxoMlVEhHV3ZaKHOmdwm9aOWpNJsVqU66x9/lJDoSe+t8a00l5ZHt/e0r8xridI93Kt3+gsTQb9UgHzFVOQ=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PN4PR01MB12075
X-TM-AS-ERS: 52.101.227.143-0.0.0.0
X-TMASE-Version: StarCloud-1.3-9.2.1014-30360.005
X-TMASE-Result: 10--14.458900-7.000000
X-TMASE-MatchedRID: zV5T9weHvpcB2nrZUjKMTvGNYAx7C5BCF2DfkCNM2TFVXS06Yzoy5XsT
	1L/lHBmE2azzZyFeC4hXZkvct74o3zpUmShWL8982QucmhoAP67nU9cwv2JnOZdigZi17dHqjQ/
	rCT4Uafa0oaISZK59XM6ffPDYBrKWua7VH2kSXkI2pBJAba9d+mStUhdkd3nYayFQNyBnwgugxA
	0GvroilDc0fIaWtVvnfC295THudNY4mxnK0KUJ/BZu3Ax5Ngq8VhKZogdsCNuIZUCmJEsCuasmN
	JtMTs3jJf02htT7Di7WExIXYsu5yQJdikbdsraSsZIjJc0QK/a5R4kK4H1ovVIzPHeqXZhDsBHG
	pO1PA4HYeXOEzfM22RJvRZeTk0AP2GJEezbbj4eiWLhmiI4dPxF13aifoiBPJsE92ISODXvR9Ed
	lAbWpELkQAyQF/bXBB5LSSREa8cSWrRb69xkoQw==
X-TMASE-XGENCLOUD: fd33a568-2f3d-42a7-99d5-3f6baf496d47-0-0-200-0
X-TM-Addin-Auth: pLr0wxpPWq4TIJlj5CkO9Gp3Rbxw8SgKnjTkP7Uw9TZk8i9/3I+JA37r+8Q
	rTVYfdrxCliosc2QPQRbt+0sYmylPO/7hN6YcJINOZqV+WkIasN8joViZzpF6vH93vScSDYTrHd
	E/veM70nG08GsIMMJ/Cku81YZWU74XZtjNOhxfX20mvozP4NEoUMwMheZ9fh6BomdxM5m386x4v
	xvXvGOLHQdzApfYB1yQTbZzndZIOFLmcyYXR2FSZGUs2v0JUt5O2IP6VS74BnQNvRw+ym6m0Mlp
	RV5A9syO6E71JRfsKvq+BcWLso347uaBQe/mcODpbasKXmyPUbmW/ZkRbQ==.1z1A9SD4uWptaE
	WHqgGnZ4mO6zhMwxBvNdBSQwfL/dHuiYhBHGPB+5MghN7SaDUE5OzBXsWOvuuFvs903EWIBxJDy
	bEyiI165taEhQBacxq2TACsxLBtNMAsZtNU/qc2qcANDcmWr6bEKlMSXgr1pW5zmBEq4Q61lU5d
	ra5VwbGZIuOvEuo9g72BnXYzmDhU95q879C8SAhIdxPDpDTy4IWr9Xw8Cg0kxpvSnsJhoTm435s
	v5wkF/FWF+n/Rh3iI9KdoGnVMCnR4UWwdeBXZav62Nl/S8TmHBlhi5kVZUErM+aTkIw8NpdbL6I
	kCp6rlIv+yiHpedQvR/NAPUz7t3Q==
X-TM-Addin-ProductCode: EMS
X-TM-Deliver-Signature: 911C049B975A861A24FE14E169E8BDCE
X-purgate-ID: tlsNG-bad1c0/1796370559-39EC6034-A51A551E/0/0
X-purgate-type: clean
X-purgate-size: 6024
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

efi_arch_edd() increments the u8 boot_edd_info_nr once per candidate=0A=
disk, without bound.  Disks past EDD_INFO_MAX are meant to be skipped by=0A=
the "boot_edd_info_nr > EDD_INFO_MAX" checks in the device path=0A=
handling, but with 256 or more disks the counter wraps to zero.  For the=0A=
256th disk "info" and "params" then point at boot_edd_info[255], about=0A=
20KiB past the end of the array, while the checks pass, so its details=0A=
are written there.  With xen.efi that is currently the alternatives=0A=
table, and Xen panics with "Unable to apply alternatives".  Later disks=0A=
overwrite the first entries.  "edd=3D" can't avoid this, as it is ignored=
=0A=
when booting via EFI.=0A=
=0A=
Count in a local variable instead, and store the result, capped at=0A=
EDD_INFO_MAX, into boot_edd_info_nr at the end.=0A=
=0A=
Fixes: 51f03ec421fb ("x86-64/EFI: construct EDD data from device path proto=
col information")=0A=
Signed-off-by: Anandu Padinhare <Anandu.Padinhare@electrifex.com>=0A=
---=0A=
Changes in v2:=0A=
- Use a local counter, as suggested by Jan.  Output is now unchanged=0A=
  for up to 255 disks, including the MBR signature device numbers.=0A=
=0A=
Reproduced in QEMU/OVMF with 256 and 260 whole disks (NVMe namespaces):=0A=
xen.efi panics; via GRUB/multiboot2 Xen boots, but Dom0 gets wrong EDD=0A=
entries.  With this patch both boot with the first 6 disks, and with 5,=0A=
15 and 255 disks Dom0's EDD data is unchanged.=0A=
=0A=
 xen/arch/x86/efi/efi-boot.h | 21 ++++++++++-----------=0A=
 1 file changed, 10 insertions(+), 11 deletions(-)=0A=
=0A=
diff --git a/xen/arch/x86/efi/efi-boot.h b/xen/arch/x86/efi/efi-boot.h=0A=
index 8bca03a66b..a38dccc910 100644=0A=
--- a/xen/arch/x86/efi/efi-boot.h=0A=
+++ b/xen/arch/x86/efi/efi-boot.h=0A=
@@ -360,7 +360,7 @@ static void __init efi_arch_edd(void)=0A=
     static EFI_GUID __initdata bio_guid =3D BLOCK_IO_PROTOCOL;=0A=
     static EFI_GUID __initdata devp_guid =3D DEVICE_PATH_PROTOCOL;=0A=
     EFI_HANDLE *handles =3D NULL;=0A=
-    unsigned int i;=0A=
+    unsigned int i, nr =3D 0;=0A=
     UINTN size;=0A=
     EFI_STATUS status;=0A=
 =0A=
@@ -380,7 +380,7 @@ static void __init efi_arch_edd(void)=0A=
     {=0A=
         EFI_BLOCK_IO *bio;=0A=
         EFI_DEV_PATH_PTR devp;=0A=
-        struct edd_info *info =3D boot_edd_info + boot_edd_info_nr;=0A=
+        struct edd_info *info =3D boot_edd_info + nr;=0A=
         struct edd_device_params *params =3D &info->edd_device_params;=0A=
         enum { root, acpi, pci, ctrlr } state =3D root;=0A=
 =0A=
@@ -389,16 +389,16 @@ static void __init efi_arch_edd(void)=0A=
              bio->Media->RemovableMedia ||=0A=
              bio->Media->LogicalPartition )=0A=
             continue;=0A=
-        if ( boot_edd_info_nr < EDD_INFO_MAX )=0A=
+        if ( nr < EDD_INFO_MAX )=0A=
         {=0A=
-            info->device =3D 0x80 + boot_edd_info_nr; /* fake */=0A=
+            info->device =3D 0x80 + nr; /* fake */=0A=
             info->version =3D 0x11;=0A=
             params->length =3D offsetof(struct edd_device_params, dpte_ptr=
);=0A=
             params->number_of_sectors =3D bio->Media->LastBlock + 1;=0A=
             params->bytes_per_sector =3D bio->Media->BlockSize;=0A=
             params->dpte_ptr =3D ~0;=0A=
         }=0A=
-        ++boot_edd_info_nr;=0A=
+        ++nr;=0A=
         status =3D efi_bs->HandleProtocol(handles[i], &devp_guid,=0A=
                                         (void **)&devp);=0A=
         if ( EFI_ERROR(status) )=0A=
@@ -411,7 +411,7 @@ static void __init efi_arch_edd(void)=0A=
                 const u8 *p;=0A=
 =0A=
             case ACPI_DEVICE_PATH:=0A=
-                if ( state !=3D root || boot_edd_info_nr > EDD_INFO_MAX )=
=0A=
+                if ( state !=3D root || nr > EDD_INFO_MAX )=0A=
                     break;=0A=
                 switch ( DevicePathSubType(devp.DevPath) )=0A=
                 {=0A=
@@ -430,7 +430,7 @@ static void __init efi_arch_edd(void)=0A=
             case HARDWARE_DEVICE_PATH:=0A=
                 if ( state !=3D acpi ||=0A=
                      DevicePathSubType(devp.DevPath) !=3D HW_PCI_DP ||=0A=
-                     boot_edd_info_nr > EDD_INFO_MAX )=0A=
+                     nr > EDD_INFO_MAX )=0A=
                     break;=0A=
                 state =3D pci;=0A=
                 edd_put_string(params->host_bus_type, "PCI");=0A=
@@ -438,7 +438,7 @@ static void __init efi_arch_edd(void)=0A=
                 params->interface_path.pci.function =3D devp.Pci->Function=
;=0A=
                 break;=0A=
             case MESSAGING_DEVICE_PATH:=0A=
-                if ( state !=3D pci || boot_edd_info_nr > EDD_INFO_MAX )=
=0A=
+                if ( state !=3D pci || nr > EDD_INFO_MAX )=0A=
                     break;=0A=
                 state =3D ctrlr;=0A=
                 switch ( DevicePathSubType(devp.DevPath) )=0A=
@@ -492,7 +492,7 @@ static void __init efi_arch_edd(void)=0A=
                     struct mbr_signature *sig =3D boot_mbr_signature +=0A=
                                                 boot_mbr_signature_nr;=0A=
 =0A=
-                    sig->device =3D 0x80 + boot_edd_info_nr; /* fake */=0A=
+                    sig->device =3D 0x80 + nr; /* fake */=0A=
                     memcpy(&sig->signature, devp.HardDrive->Signature,=0A=
                            sizeof(sig->signature));=0A=
                     ++boot_mbr_signature_nr;=0A=
@@ -503,8 +503,7 @@ static void __init efi_arch_edd(void)=0A=
     }=0A=
     if ( handles )=0A=
         efi_bs->FreePool(handles);=0A=
-    if ( boot_edd_info_nr > EDD_INFO_MAX )=0A=
-        boot_edd_info_nr =3D EDD_INFO_MAX;=0A=
+    boot_edd_info_nr =3D min_t(unsigned int, nr, EDD_INFO_MAX);=0A=
 }=0A=
 =0A=
 static void __init efi_arch_console_init(UINTN cols, UINTN rows)=0A=
=0A=
base-commit: 77ff75d3244faa2bc083c0ba8686830f8de30d9e=0A=
-- =0A=
2.53.0=0A=
=0A=

