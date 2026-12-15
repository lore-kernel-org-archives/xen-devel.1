Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FE15606A31F
	for <xen-devel@archiver.kernel.org>; Tue, 15 Dec 2026 09:21:17 +0000 (UTC)
Received: from list by lists.xenproject.org with outflank-mailman.1531582.1714062 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdOiU-0003hi-HJ; Tue, 15 Dec 2026 09:21:02 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1531582.1714062; Tue, 15 Dec 2026 09:21:02 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdOiU-0003hb-EA; Tue, 15 Dec 2026 09:21:02 +0000
Received: by outflank-mailman (input) for mailman id 1531582;
 Tue, 15 Dec 2026 09:21:00 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Edwin.Thankachan@electrifex.com>) id 1xdOiS-0003hV-PL
 for xen-devel@lists.xenproject.org; Tue, 15 Dec 2026 09:21:00 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xdOiR-002giV-VB
 for xen-devel@lists.xenproject.org; Tue, 15 Dec 2026 10:20:59 +0100
Received: from [10.42.69.2] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Edwin.Thankachan@electrifex.com>)
 id 6b21067b-e002-0a2a0a5209dd-0a2a45029a02-2
 for <xen-devel@lists.xenproject.org>; Tue, 15 Dec 2026 10:20:59 +0100
Received: from [3.110.59.159] (helo=repost.tmes-in.trendmicro.com)
 by tlsNG-720697.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Edwin.Thankachan@electrifex.com>)
 id 6b210679-4900-0a2a45020019-036e3b9f8b53-3
 for <xen-devel@lists.xenproject.org>; Tue, 15 Dec 2026 10:20:59 +0100
Received: from 52.101.225.76_.trendmicro.com (unknown [172.26.51.191])
 by repost.tmes-in.trendmicro.com (Postfix) with SMTP id 14B7BC000200;
 Tue, 15 Dec 2026 09:20:57 +0000 (UTC)
Received: from PNYPR01CU001.outbound.protection.outlook.com (unknown
 [52.101.225.76])
 by repre.tmes-in.trendmicro.com (Trend Micro Email Security) with ESMTPS id
 1A8F9C000439; Tue, 15 Dec 2026 09:20:53 +0000 (UTC)
Received: from PN7PR01MB791051.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:c01:502::15) by MA0PR01MB5644.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:6d::11) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.17; Tue, 15 Dec
 2026 09:20:51 +0000
Received: from PN7PR01MB791051.INDPRD01.PROD.OUTLOOK.COM
 ([fe80::62a3:daba:4028:455b]) by PN7PR01MB791051.INDPRD01.PROD.OUTLOOK.COM
 ([fe80::62a3:daba:4028:455b%4]) with mapi id 15.21.0709.014; Tue, 15 Dec 2026
 09:20:51 +0000
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; none
X-TM-MAIL-RECEIVED-TIME: 1797326453.108000
X-TM-MAIL-UUID: a086abd9-93e9-48c9-9b74-b25e6fdb8ed3
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vV+gSJDjyRRu1TrmxHvXg+O2ZHXhPm5MVmK5xptHrf9eiM8PrZhx/OFDTqA+79w8FWIfbnc8xrCTxLffudYllFwmqR6322OgJNLeOEvDhrv5gP4Nltwm8WiimiVXquHaQhejxFfUEnx7yDzdVMOD1WheSFl4q+nL58jyzaWjOU233K1iE5CKyXNGJCjggwhsTwfVqgaGN2l5/mTvfrvw1RA6DZjMP2I3U5au5u+PUhBp2d4fVcJhuCvTgdPX8rPYWZr+irDHYm2Sjv8cgPUA+bUX9WKOGMvXYrTyceQWtmdE/aGuFdiETm7xNHyT60ub4K0Qi4/GTSLSsQMNBJHDEg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=q+FokLl1iiBAf0yIrExDqxrjndrxV+7KTmjs7xekXMU=;
 b=uhb8ZsBO8ZLticgivyO7QjZ9Mg9iX7OjfaG8icJXAZ6SVwmiQlnQ7nvZf52+tIyZXGoJ+KB7VBI/2rOlY4rAXsYfhjQf6W/O8+rckFv9caeB0qjsh6ZXoDXAqn0id4ulWly3mNGnPcN+S6V0PvhaW1DZ08u3+1QHjEhwjkIpr5Rz/wTdV2CUgOiqRyzdVoCWSlHQugKg0QwxEy4+MTVZf/AsZsZdnXdBGwYAN02HJWBqAH8wCKNS+5TmzPaRtCnSnr5sMs87D87ujD9o+th6C8Vr2BLYBCUnwQ53Bbb+vG2Xpiw9E1vYAhY38IohqJFxhOsifhcgHhymyRbirREggw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=electrifex.com; dmarc=pass action=none
 header.from=electrifex.com; dkim=pass header.d=electrifex.com; arc=none
From: Edwin Thankachan <Edwin.Thankachan@electrifex.com>
To: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
CC: Stefano Stabellini <sstabellini@kernel.org>, Julien Grall
	<julien@xen.org>, Bertrand Marquis <bertrand.marquis@arm.com>, Michal Orzel
	<michal.orzel@amd.com>, Volodymyr Babchuk <volodymyr_babchuk@epam.com>, John
 Ernberg <john.ernberg@actia.se>, Peng Fan <peng.fan@nxp.com>
Subject: [PATCH v2] drivers/char: imx-lpuart: add i.MX8ULP compatible
Thread-Topic: [PATCH v2] drivers/char: imx-lpuart: add i.MX8ULP compatible
Thread-Index: AQHdjHV5BJakb1qJM0CdVS2kleDTjA==
Date: Tue, 15 Dec 2026 09:20:51 +0000
Message-ID:
 <PN7PR01MB7910513B520F521E8315331EE5EC5F2@PN7PR01MB791051.INDPRD01.PROD.OUTLOOK.COM>
Accept-Language: en-GB, en-US
Content-Language: en-GB
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=electrifex.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: PN7PR01MB791051:EE_|MA0PR01MB5644:EE_
x-ms-office365-filtering-correlation-id: d8673742-fd5d-4f07-f524-08df5a8cb656
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|1800799024|23010399003|376014|366016|18002099003|38070700021|10067099003|261021121427099003|261026121527099003|261102123227099003|261009223027099003|56012099006;
x-microsoft-antispam-message-info:
 +XM7sRqnsNbjZsd8S8jXYEsWxnSi537OCNRLHmHeNsl07E9EalQrixVfx48NuGuO/SVM+Kj8m8uVAsHltS+fdXq7tJflxEua3bELiJz4I1D3YEbKxl0hgyQmqDqMIrZ63V+aqz9rFZ3eCQEvgR46QPpefUfTUOjBrYyWA3OyHId3dhaqcdszfHV6ZX8QSTI4ZyIYKbIeeJnpHxizs0++59teOBNtGHEZkINjmZuysWPtuwG+ZLzDnInDMQ+fhy7nQw/E7fCYJXcTnOGQnV4AoBai0Q3/mjQYcKONAT+FwwIC1IDaOtFonrlbiI3WPxH/1QwX/aUFmUSLGOibFbJ+vlXJF5Ke/OS+cPIeRVny6pwnS3rkW6augCQliZqS1Iife0sd1pHS4JMpoTaPfNjONv/Sk3Of12ip9GyZ7UpX+CzrNJkPcKw6CBQE3tyWc78UPAzizgaBEHZG/7z+QHEpsRlEXjow7LBi7OMAI+ZL4qUyDk7+sls0tsGzX4PywfkVxOlvvwmN/Fd67pMueZKJmLy7usvwbGXrqQUm1l2XZeYEF+AixgskARObmyjytvLK0e+chK+BbY/e+mG6dVA+CZZo6TLaf/xL93QL7gjIh4f4G33JCgmehbMTN1uZRR9TZYQyLyVtmwL/46ycF/g8fbh1Hqz1uVm9UDF92RWYD4qgNZqgR3IXUmUJ19FXz93tA5G9KopJ4AfuHvnQ5nC86AJ8+/60KuPBU/mtjnOUQAg=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PN7PR01MB791051.INDPRD01.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(376014)(366016)(18002099003)(38070700021)(10067099003)(261021121427099003)(261026121527099003)(261102123227099003)(261009223027099003)(56012099006);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?s/0NhJBiiUKjq1XVl6DIwyLsEl9t70VQM1PQqGykIBCstnmlPKe5S6WAQC?=
 =?iso-8859-1?Q?UOld6FB0NWCIEF4ZHGrML/XFgUTTUv2z4ek5vokeVmlQeMvb9wzfshpGfw?=
 =?iso-8859-1?Q?60/m7NXngms50u7fiRLaZOXpqLKa8kyP4fB1vYhscZ2Zeinr16WoAXswxJ?=
 =?iso-8859-1?Q?4wqnTxwutLp92GSn77URAHxPX9FI6xKvaRPNYOYChO/kQsMjjq4feG62/I?=
 =?iso-8859-1?Q?5MDpmOrNBVpQz4ktS48L/y0UrLn4hyvCI+kyrkKEgmYhqJ0hSk26Jyh4DZ?=
 =?iso-8859-1?Q?FROYNLNvcflcxHPs+XHE6wfLvcEOQ+Z6vxETJ6p3u0LxBqnzTVn015UeK4?=
 =?iso-8859-1?Q?jaFbdB62HfZ7zYerUIVqsDPKxI98E1aKpH3VdhdVhZAMaJPS4dTAUhXCU9?=
 =?iso-8859-1?Q?ghTFN5miacqGClmfmPJ/+qFfRtzBG7t7LudbOb8cfxXpq0xnY0qDRy1Hx7?=
 =?iso-8859-1?Q?hgT9VG0OZSquR0FjQJvdvo2PQBt/QIBp5M7ru8qUIPT08iDooF81a2QK/4?=
 =?iso-8859-1?Q?0LK5ipIiV4wdmSK9WOsRv/w7+BkuIkrz4F5zwCUJazRbzxsEYdVa+Guf9V?=
 =?iso-8859-1?Q?GWfSGUstvKkXILbo7Zn0afvL5Z6BZP5BcpVPhvL94q/62eCdmPgv2Cs2ds?=
 =?iso-8859-1?Q?6rg/SYvndfuU1wBIangC4Efrj2n9fmCbuDm1mz1/8khs1mNoe/WKNhQ9/+?=
 =?iso-8859-1?Q?U84MqocQWDmmMKkVlqHNk0YylXXvoJin8k0VxsLLVa4M/3LpLwIX4QBerT?=
 =?iso-8859-1?Q?eFr0gSqMIAj8uIuufGo9bMlKrgd9QQ3KUZWWZ3Dwvexmz5VH+3/14Va6Rl?=
 =?iso-8859-1?Q?RSnmbB9Fr5MbS0DlXHsqxLcJwJcP7xWCopg5SFmwrpGwsoB93WqdTEMKzV?=
 =?iso-8859-1?Q?OE+8kjbDGoS56fLYbn7OjbxL+4uzc0iBMaQmzYYbfT7A6kXqiHhLFUFKnR?=
 =?iso-8859-1?Q?FXzAdf+FDP11o7Hxuf7KKFWUta2MbXs9j/xsb/Cgs2ctyBOpdKxBwvadbJ?=
 =?iso-8859-1?Q?rdFBXkA8wVzK8xMDErByGiHpzAYi8BFipbABb8rgde7ycFOiVCgTdjXsT4?=
 =?iso-8859-1?Q?11iySJ3dIby7jWbakxh+PAk5rO+50oQ+ltVHMgO6Q7PBGEo5FE+n+dxqzr?=
 =?iso-8859-1?Q?sTTAq1QqHsjFnafOctxgMGEzT/Mx1w1+gqJNT2yISwC5qD1ktFH0nRAwlA?=
 =?iso-8859-1?Q?dmhBPmn00BRl6MaloNCt+pxPlMQ84TTJb9xjFxVjCOc2NoJKcTUGytW3IS?=
 =?iso-8859-1?Q?v12O2rBm6FUEkMF3OjIoxkbgkPjnOymC9tTMkCbTHKBT6EuPQbXzd4aMm7?=
 =?iso-8859-1?Q?hoW1lwGONjuZgmlZ5sqb5ejE1GG43iSXpytXLL7sbZkoj2P31svMinqxhX?=
 =?iso-8859-1?Q?f6n2Jh7roveKierLqdKJ74MWQvMkkqgoxx3ojThc6dotZ/UiV9AILFwoL1?=
 =?iso-8859-1?Q?wjFZVGx3NqQmWHh4zgCh+0E5G40v8p+YTQxnYglrbAZKOmhYnevoAH/rkJ?=
 =?iso-8859-1?Q?yzL+tw7RHo1HU+f6haZ7WjAIMsSqSyuLVOD4OlnQPZjdW/1MKLK1hHKkb7?=
 =?iso-8859-1?Q?3K3Oc4n+1+truTj+xbYil4xMEpiFRgaVTnkWrbsZEbKfcyE5uuwBV4rETN?=
 =?iso-8859-1?Q?OY1llnEFN3Dax7fnbIHePEfgWthInFvJ0+gcmGSTHcBZQoapl9VM4ee6At?=
 =?iso-8859-1?Q?duWft7WYr/R0GASoMjrs2y40uGg5+F4Ryc43mlgpZP4uDPlQ5ZhNpOqHUc?=
 =?iso-8859-1?Q?sLRJyTzOyiwyU/0JV7jYBC1qO+ehQC4EP2KKLbgJyeyq81TNN0MKtUDwfY?=
 =?iso-8859-1?Q?Gcg+S8XFmjQ3kI/d0+HYPNMj4vmTmv24+RNa1pQEyXKSRmWEpH78?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked:
	nywaRg4gDLtt2oRQUj3PIGJsdznl8vV+sCWYD6TXVDWiEKzjCSG40y5KTMojdcCcol69rIfn9hXzvvO7+yP4/XQsavPW8+WR3o97I1scLJY6pW7/M0XE0ayP2YmhaeGGYtZGa1/HIUJRWsgr2oTTbPx/70Vg/2PamSh8+mlNdJqEwWSbH0tYJ+qnuCc/2Vi2F4cnXitqwAuiIi/BKSyHjV5+0tN3czQnB4BTyv3nzeY9/gPZE1/Vfu8aGzgVgEEDpKsW0ubeRhR6IXtVPItL3pWM8JGQ9UVLbj3vgAYtBS4CDoOKb04FSvOLPyb73aGmK1830Igi3EU8Ik7t4w/Tig==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	KYusJ9e621UdqwwjS+ev2yErI+Ayuje30jLIaLDXUEANf2yN5gEaSWt0GBtsNpl3AWqWFWmhAjqusJjJvWl6+c5mBkp+FmyEYvGCUB7J9s+o7pvQPiUHbhSH4NqGDKXeT1dhA340HdxtBP7f89b+4V+wZSjHyXrzvTmDqxTxsgKx2O5X5x0E8GjQPlG7ZJH8+PW+GtDlBl4msyXV9oICZN/QMRhLp+vRVY3VUvvDHB0Dw6cM1G2dDhcWPL+3bHOCOEXbz4b9tVf2FdUVXxw3uDJMaCHlWaBkvCFcQ/SCI2nZZzrf1jy2KO/h2DknRuSnwde3ydkTc4ylSn19odztre30p6NvFNLKF+hU38UPJYKaS88QBRnQGdonFtc1+8Fdb4bC+u+808+hR1Vp/h4pCHLOPErRz3MSvEErrTW+Xyjt/dVelkYjwsEAoG4Zs0RppykUJOwRWKrkX3NfLCpu6kdDEyf81a0wdRbXXGpoPHTwcWW/EqD1Xb3BL1lw99c9GlYHqKYsuCdciAUOuFfc+csavz7BHsLtfGP8yns+VFRhWMdvK4whcFx51wXnPNiQ4qKjXM3KwJ6874CZ725LRx2wp6Y7ezHzJ+eHZxRhPps=
X-OriginatorOrg: electrifex.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: PN7PR01MB791051.INDPRD01.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: d8673742-fd5d-4f07-f524-08df5a8cb656
X-MS-Exchange-CrossTenant-originalarrivaltime: 15 Dec 2026 09:20:51.0699
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: f2626450-e675-4872-bae6-db17376f7643
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: FFe/ssh3IyJ9u0cu46dyzgI5/9iCgNc5gGRJhOidmMztYMNeqP1zR4wzmm/5TdDp2+Qc6ocuXMNnVyMq2MoQ9UGKb6g56FgF2fr5PFGC1Go=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MA0PR01MB5644
X-TM-AS-ERS: 52.101.225.76-0.0.0.0
X-TMASE-Version: StarCloud-1.3-9.2.1014-30382.006
X-TMASE-Result: 10--6.683600-7.000000
X-TMASE-MatchedRID: /+von0vPuFHJ+P2VFrJmrDI5QvHyAoRz59KGlOljPvvykUQ3+1QpKUgQ
	yD+ZV6wvww/JyCiAIn9xNMLDrDS9v63XYtsOH2/QRYNhzuZZjRB4+oi8zeM/fZRt93Nm2rG50VW
	gir8zmNvkms33+H4Rda8gZ7E8wbcE/ZFV6pAF27LdrXS8BRoxCmKaajCLWxID9/KoqEGR9U4lTS
	cbe2l74HkymWss+DP3baang6qpyT/VjxY4Y9Z2ayFkSrnhpYHHPzgiiZ9ORTlLZFfKQ7j45A==
X-TMASE-XGENCLOUD: d1af94b7-c1ef-4465-8a3e-b7ee3d8d4593-0-0-200-0
X-TM-Addin-Auth: HpVsG7UYKo5syALnXBgNSQM3TFVUP1N6yBPcPCct8zoIxAoxwKzVkkKxaKl
	fWQkJiEdnxEO/a1UdyDyyxVIBP21wx20mwejZk7jmSQcP1kHhoLNSWmXuAOQvIwNQvJKh0IVzPO
	WXpGZcHxyoxfawR9yBLhqesuuyB/P/bF0P7Teyf9HtE0pQQSPGgyLEKJ02UKGZsTf/xHjBqVjVE
	ibkdyLKvgym+UxCf1Zf0LKV6jCiBYF6k6bX1SRE0jUg7BGMqG+TBnvjsy7CRTXVrNi8INCvOcaM
	lXbGcC7X58qp/n0IksGViKDqb/Zh0grDOVN+jIAAygQg7L0zaSJcvAOtqAhAqZn0lI8oy/1EfXB
	CUpo=.tZg3TB7AwYk7X+L3EQQFaUKFta8aXAaFIruxgjVJ4n/IREGQvi2HfFxOEKm9LR8qbsn5I
	Ne3TrlJdErVZCds7DdqseyYiD7HlP87RWspIrTVw+MOgmFjkQk1++2UJLacnjlPR+5yXJCK3IJD
	XJmWgIHQFiQK6FgsicCrpKvRkY/Nj1TyDbzWckZYSxfMbFTF/evIxQqN4Ip/7ynDlTOtQz+TGur
	fkC1Va4IQ1NtScXcHt1Z5/zDTccZqwXnDRcw80K9zfFjo98pLHCLHRNO6OL0Q21afOiPTtBICcz
	YAEEE47b1pTBfsw0QMO8sVUtXgbOh0KqSiC+t8ppeGRqR9Mw==
X-TM-Addin-ProductCode: EMS
X-TM-Deliver-Signature: FA952C644A615D787631458BE0CE6CB2
X-purgate-ID: tlsNG-720697/1797326459-F03BB6C6-5768597C/0/0
X-purgate-type: clean
X-purgate-size: 1477
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The LPUART on i.MX8ULP, i.MX93, i.MX94 and i.MX95 uses the same=0A=
registers as the one on i.MX8QXP for everything this driver does. Add=0A=
"fsl,imx8ulp-lpuart", the compatible that their device trees list and=0A=
that Linux binds through, so that the driver can be used on these SoCs.=0A=
=0A=
Signed-off-by: Edwin Thankachan <edwin.thankachan@electrifex.com>=0A=
Reviewed-by: Michal Orzel <michal.orzel@amd.com>=0A=
---=0A=
Changes in v2:=0A=
- Match "fsl,imx8ulp-lpuart" instead of "fsl,imx95-lpuart" and update=0A=
  the commit message accordingly (Michal Orzel).=0A=
- Add Reviewed-by from Michal Orzel.=0A=
=0A=
Tested on i.MX95, with a Xen 4.21-based tree that matches=0A=
"fsl,imx95-lpuart": Xen, dom0 and the guests boot with the console on=0A=
the LPUART. This version is build-tested on staging for arm64.=0A=
---=0A=
 xen/drivers/char/imx-lpuart.c | 1 +=0A=
 1 file changed, 1 insertion(+)=0A=
=0A=
diff --git a/xen/drivers/char/imx-lpuart.c b/xen/drivers/char/imx-lpuart.c=
=0A=
index 469d791894bd..f31528407423 100644=0A=
--- a/xen/drivers/char/imx-lpuart.c=0A=
+++ b/xen/drivers/char/imx-lpuart.c=0A=
@@ -239,6 +239,7 @@=0A=
 static const struct dt_device_match imx_lpuart_dt_compat[] __initconst =3D=
=0A=
 {=0A=
     DT_MATCH_COMPATIBLE("fsl,imx8qxp-lpuart"),=0A=
+    DT_MATCH_COMPATIBLE("fsl,imx8ulp-lpuart"),=0A=
     { /* sentinel */ },=0A=
 };=0A=
 =0A=
=0A=
base-commit: e1b61f9f54f747f54d9e22de7eb3b0dad59ed1c0=0A=

