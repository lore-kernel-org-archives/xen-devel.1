Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BFF1606A31D
	for <xen-devel@archiver.kernel.org>; Mon, 14 Dec 2026 06:05:33 +0000 (UTC)
Received: from list by lists.xenproject.org with outflank-mailman.1529452.1712285 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xczBN-0001Ov-BA; Mon, 14 Dec 2026 06:05:09 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1529452.1712285; Mon, 14 Dec 2026 06:05:09 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xczBN-0001Ol-88; Mon, 14 Dec 2026 06:05:09 +0000
Received: by outflank-mailman (input) for mailman id 1529452;
 Mon, 14 Dec 2026 06:05:07 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Anandu.Padinhare@electrifex.com>) id 1xczBL-0001Ob-Md
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 06:05:07 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xczBK-00A2EQ-W6
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 07:05:07 +0100
Received: from [10.42.69.3] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Anandu.Padinhare@electrifex.com>)
 id 6b1f8712-2eae-0a2a0a5409dd-0a2a45039e04-0
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 07:05:06 +0100
Received: from [3.110.59.170] (helo=repost.tmes-in.trendmicro.com)
 by tlsNG-33051d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Anandu.Padinhare@electrifex.com>)
 id 6b1f8711-fae8-0a2a45030019-036e3baa9415-3
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 07:05:06 +0100
Received: from 52.101.227.91_.trendmicro.com (unknown [172.26.51.191])
 by repost.tmes-in.trendmicro.com (Postfix) with SMTP id 909B2C000DD7;
 Mon, 14 Dec 2026 06:05:04 +0000 (UTC)
Received: from MA0PR01CU009.outbound.protection.outlook.com (unknown
 [52.101.227.91])
 by repre.tmes-in.trendmicro.com (Trend Micro Email Security) with ESMTPS id
 3CF71C000429; Mon, 14 Dec 2026 06:05:00 +0000 (UTC)
Received: from MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM (2603:1096:a01:cc::6)
 by MA5PR01MB13707.INDPRD01.PROD.OUTLOOK.COM (2603:1096:a01:231::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Mon, 14 Dec
 2026 06:04:56 +0000
Received: from MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM
 ([fe80::c284:c893:95b6:d2a3]) by MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM
 ([fe80::c284:c893:95b6:d2a3%5]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 06:04:56 +0000
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; none
X-TM-MAIL-RECEIVED-TIME: 1797228300.249000
X-TM-MAIL-UUID: 94714328-3914-4c39-a703-66d2b357bde6
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=a6unEsqbJtPRij2VPC2/u0AzWzwADuzU0mm3G0//1lL0M+p69gUE+BQn64WSv0N/igL/xkT1Fe/WfvFmDHaSTltCfMIhVdGdROA1ePTpm13eM4h8ozwiLrr0Dwyb2yMCS8Non/C6UI2iDXlX0brzEx1X6F6X2yR1i98evWb1S/6K++0ixQBTQbqyOvdZXIcZNReKhVR4/cS6PmbiZpUJR1JmxeI09i676xlGzTTzCzFd8x2DfJnMzXCpyoHSgXuBiafbWOLvtUnhmQOuQmZr1y/rjDxskFGf0N+gCFnt1TyraAVua2MnWXO7qFUfTBaZiygY3sbITQSbA1OU9BLtgw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=hoSGrfHA0H5BdxyrWyoN13VKvS3VczSRDIrk6oeru00=;
 b=DjTYMC9IzEe9vPawg0+2HIajhI8Q3Ui33cRuyWi9SFSoV2oloIMBpD0yukjH6CJY9SmGLkr0yn8Jb7g74xFPdSEs3MEu5+2+q/nI41CPEF7F0OkDFsEXkZ0IYz7al1PYw53l8JjwklmSddbs98VN9ZWiHkclV35Y4kkUmTD29pao8h+585soh3MTn4vQWLwJFvcPpmOTX3fJw3lZrEX3syG1B4lYQFRvSb+wdiW/zoSfuLwtgWXdlYpX8su0eCYz6YCDK0cHdxackARDd55C9idCrfNmeRqY3x5Jyrfk9IfHoGQHmEeZ1hLhIRM1cMksuSgTJgy8UQs2g+OYPeGqjg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=electrifex.com; dmarc=pass action=none
 header.from=electrifex.com; dkim=pass header.d=electrifex.com; arc=none
From: Anandu Padinhare <Anandu.Padinhare@electrifex.com>
To: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
CC: Alistair Francis <alistair.francis@wdc.com>, Baptiste Le Duc
	<baptiste.le-duc@vates.tech>, Connor Davis <connojdavis@gmail.com>, Oleksii
 Kurochko <oleksii.kurochko@gmail.com>, "andrew.cooper3@citrix.com"
	<andrew.cooper3@citrix.com>, Anthony PERARD <anthony.perard@vates.tech>,
	Michal Orzel <michal.orzel@amd.com>, Jan Beulich <jbeulich@suse.com>, Julien
 Grall <julien@xen.org>, =?iso-8859-1?Q?Roger_Pau_Monn=E9?=
	<roger.pau@amd.com>, Stefano Stabellini <sstabellini@kernel.org>
Subject: [PATCH v4 0/2] xen/riscv: make machine_restart() reboot
Thread-Topic: [PATCH v4 0/2] xen/riscv: make machine_restart() reboot
Thread-Index: AQHdi5CYM/AsJZmp2U+rCzMVKZWLiw==
Date: Mon, 14 Dec 2026 06:04:56 +0000
Message-ID:
 <MA0PR01MB92178019BB1BF6D05BB8C812FD502@MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM>
Accept-Language: en-IN, en-US
Content-Language: en-IN
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=electrifex.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: MA0PR01MB9217:EE_|MA5PR01MB13707:EE_
x-ms-office365-filtering-correlation-id: 3bcb3a64-cafe-4bca-2418-08df59a82da7
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|7416014|376014|1800799024|23010399003|366016|56012099006|261009223027099003|3023799007|38070700021|18002099003|260925021911599003|260925021311599003|260925022911599003|261022105027099003|261028144727099003|261102123227099003|261026121527099003|261026140227099003|261021135927099003|261021123027099003|261022075727099003|261021121427099003|10067099003;
x-microsoft-antispam-message-info:
 umz0SSDB+lka88lGavaM0lnn5D0YHsrnLCMesziNqKqiH7BVPeJuTYNcBnBpemdD71DM4r+E4DLtUInY1GTLlHhQxKelL2EqbFU5nXEwZsO5Rdw5+iYoc4IgFACKiFYojB6eFa2KNfwTQqdQQb84HYEXpoZw81G5ymWJa3944CQRCGcS33XYrF9I2maqtI6vImypzwLNjhRpvlvtAnKPvTSFiV6ZAVQZkl0godvQWWtyrbR5Hk/NOFEtLYUS/7i9El2QoHHdbubI9h020Oote5mreWmVfO0xkqbk1hUYk4t50LsAIpX17XrkixnNQMzlC3LyYhsMhyNMjulE4gQP0K/mLxhBzv6Js8C4zXnasqf1pPO5RzR+bQJ62C0vdWuK7mg18DM+e3RdJkkNgiZpFBysqtPN1aScUxtF4x5OiBdvLpYHxr9qSzh0eqFHzmZcOJSXAJrXWsE48MMVBf/ObajRnSeSOo8icG2sNOcDveAFDxwoX52RMqLiK/t2fjDSJ7hubD8EUZxrvbSLqBHvXYbZka8KCNO3Sb0MskS4ukwBfkZnSN1f/E4KrWwDHj/CRcURvTYbpFvD7U/+Lik3Ex7powKK8kk+WViwyxnOsXXP8sDYs6STaoEqSIH8mXkVeA8x1GS3z+43VAk6yVjlJCNvHU1TKHhNluLv9TaB7Yc=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(1800799024)(23010399003)(366016)(56012099006)(261009223027099003)(3023799007)(38070700021)(18002099003)(260925021911599003)(260925021311599003)(260925022911599003)(261022105027099003)(261028144727099003)(261102123227099003)(261026121527099003)(261026140227099003)(261021135927099003)(261021123027099003)(261022075727099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?tWQLWb29dIuZwA8T2Za4XHowKi2ElLni75ouam+slzAVcPvSpRrsN3DmRy?=
 =?iso-8859-1?Q?L052C8lqiieMLnnhGGiqc4A6ycsyLaIw0ch6TtcsNP/5tv0ebLz7HaSozL?=
 =?iso-8859-1?Q?bVZ3jr1PrgvkarvMqyvsdIxzzAbacrD1tLThvOIQVnmksFXTC0hhdVkPQ/?=
 =?iso-8859-1?Q?NspTvBhm+q+q5CdmFEVWlMz6Gq+29z1HzBrWrYJvwqnLg4JJ5VZSjz8ecE?=
 =?iso-8859-1?Q?rYOztRHY/ODRlR1HTcGL00+dzcv4d3pDhEwTO51kuwaPlmSBy3FVLdJ4wB?=
 =?iso-8859-1?Q?Bqid18xbLmyFkXdBfraKv6eFgeH4gu7T5a9FiuKf6DvZzfOq3L2E91eRoU?=
 =?iso-8859-1?Q?KbY+nDQ01BUHNOQ5QDcb2NFTlXM2DcLsIhLU2HCL0h0aom1oeOPKkR7p36?=
 =?iso-8859-1?Q?jFgvNSxYJn5aPKlsLyNupK1oMBDyHtbXfNgU2n0bndgBopl6iCqAn0uQlR?=
 =?iso-8859-1?Q?cQ5/SfUZjbhm6mwHJz+Buy7da2AFTFZv3PjPjtS6esp1QgPQCNmorv8LyO?=
 =?iso-8859-1?Q?NqoG2p30mHazI4gBY9WZdrNpMME4hgIW+vvhVOjXm8myhGUIV1w8mjArss?=
 =?iso-8859-1?Q?FGC1wXXvQe432j8px6pjceTbJpn+/Cn+Jcouj/vX3uxZTFBn7lon0aZsB4?=
 =?iso-8859-1?Q?QHyT5jAajaVnTUsNb8Hsb2nklzYHsMl9xWHpr0QPUD4/+eQu5WxBA6ypmW?=
 =?iso-8859-1?Q?7aLe6tqpO3OQkMq/4ZZ52Kk/PXEQlLIb1jB+pHCrMQQlIYUpQ4UvO7FrKk?=
 =?iso-8859-1?Q?Tt8rpZ3loP9ypB2qA3m8r0MY09+DqGcqp3eIo2coafNCBQQZBfrKL9sjMS?=
 =?iso-8859-1?Q?cPvALXuBjCxcNSsjCDyES0irwggVuP/9T6AHMIhVPzAjndYyZ4gfBidXgV?=
 =?iso-8859-1?Q?TxgTK+Fsyrtbosv4suvDQ8T3OVl7OZ9epozDWhJiT05j1o/Y9P4Y+wQ+As?=
 =?iso-8859-1?Q?hgG0AFS8M+BBbvTMPIN2d/e+GHeFJalv4bO+94SfE9mv2zcsRJqR77r2o6?=
 =?iso-8859-1?Q?/JUj7VzC4hh0mbd0/A/r1gV0hrI5B0FkuD1VZPAGC90GtJeo2/Tsxv9GPl?=
 =?iso-8859-1?Q?SIl/76qlMBNUUV8btYCm5TQD6T5OSdCjp8/Z/+FKAgEO924OG5zraEBy3n?=
 =?iso-8859-1?Q?qOTuphz0sSqt+arzcC7MtvXZJC/4MAjq8Aff00m3T8HhnH5C1PBTj2cZZF?=
 =?iso-8859-1?Q?8O+RuLAX2jxJQ6xT6Wr9uNLzw4gV6kYWvZTFD6NNpSeCTw+qgJHYnnUqCN?=
 =?iso-8859-1?Q?2W9LXbzXBWLVdyQ6UwlI/UBaS5Q5RcBEMNsYMAaHOqIbZ0kh4nlhtCNLGx?=
 =?iso-8859-1?Q?wpSam2d6DV8k40aWdJhaBHCHBo2EiMiT2ogbYKvVrO8/6b0ZBq9WcVTR+1?=
 =?iso-8859-1?Q?JRXsFGMvEoDuX7zfRJT3HcvaH5LQzdG56U4vcDCVKho52Qf+O3xtcFOYi1?=
 =?iso-8859-1?Q?HyX0B2hOKZNlrJsQ+m/2AGRpB12llP3Ry360vfZRD6r5qUV6K3cax/6Cnb?=
 =?iso-8859-1?Q?3C4ZwmKswn3rvJZgX6JpACRv9cRdfl4k7Z21/TYR6pbnXMKRVFZhulENkp?=
 =?iso-8859-1?Q?bUZy2mEJEyriGAXm54GnPuKPuQIW/k4KrnURkGCZ3OmPwI0fQJ0S6jJ1Er?=
 =?iso-8859-1?Q?oUfcjNoQd4fsGvHO/pA+8E/Z0W5ZF2EWl/chbGNof/RKI8+fs5e8raqmtE?=
 =?iso-8859-1?Q?axPHguJb3JpByFbXCVOTGB+QBHvaUWWGfQsDPhX7ldkAHDnG3jYKWCDBCo?=
 =?iso-8859-1?Q?e3G9Oj2cBze+wXZgkEgIhLF0lXnTFX+0xLEHuPq5URyC/szzSAbs80g9NG?=
 =?iso-8859-1?Q?ojGHjF9yIvNnJ3nH2WgaUkIKYfmUoKnmF9CeIB4G6nX1oXMIsjYC?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked:
	RpRvAfQZV988QfDOi6LmURY8d/BwL6uxH/j4CjXBy8UxtnRcTJjp+e4m5aI2Crne3kqrkm5td92I7MMxRez3MZXfsTlKvgX6K1P+ZzhDizcE30FHuQhlWW49G1QTFXLguHjP0aONjWjKT0D3xnSjLwBLs5sRlsqnbNphcSYuXd6XTjhykOEiFrzz2eEev3qqFi8I9lY2YFs+8E09jtAhcDtHsUFRDlWi+e2/poaJI+QA8nJnPHPzmWTlEPbuyxjvrDdWFV5L+t4Tcn5pd8rwOWV0KzsREpCFFjcC2JUF/AIdZgpeSvVIL6wuG3xLwvp8/vEIc7LAbTOJkVR61rH/RQ==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	IFMnsTWrQ5Lzok/4jHAaYb1PwOFW21TCKao5t6BXBj45PGTRX4qabojdGfn3eLZPVt1Mc93i31YI4NgGDO9SjKqSCMve2G5U1I6VNqn9pyKySG45/X5s4oKMbso6mov1BPXEYY4h/hR/TFCoxF4R9m7pq5/9uQKkGOwArmtaTg7fvKpwco1KwFvFRakSLlNwtZx6Jv/KiZIYrijqSunTmCX1iofOqPOiT+zDeb5w5hMLR0BlRh7K59nrWPLIhmCgbwPDZ6If5pjnyFaJ85JwZ5cUr8DLOK5EvU3ZlxsBSJABAJOrB0pF+A8f1XCfEBTj0z07+uWxyVjiqMSWSf3pToxVIvqHmMpKdxUjBCLlfnM/wzv9FrwPotBeM+spoiAcxpbL3mymH7DBfStXpHtgQKdIfLJX9xGmpM6b5fIAwYsHjSNR/Ifycs8ufWVAPue6yAwOuLZOxuhTvS+1xEf9ZWj3dUX7AO1hjA7zJGhiirCEJ5ZcpgJpPs7Y/OPuJWArTO1caoVzn4NRsLrMjc2kDBNG/J3l6IHhzvpdb18qjzl3wIR/2CvzE7i/Epv+i/8edZx8G/xGtE1HNJCJ9+yFK+FPRWo9wt4eAPO/aTOOvKI=
X-OriginatorOrg: electrifex.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: 3bcb3a64-cafe-4bca-2418-08df59a82da7
X-MS-Exchange-CrossTenant-originalarrivaltime: 14 Dec 2026 06:04:56.5084
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: f2626450-e675-4872-bae6-db17376f7643
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: KiKlafzIriKyt5rPxfbgbxc3TKQpB4hkVIc7ypjUDeFyyEvGZN+2dqfnJh9aMdoRulbY6v7SwF3tN0G+n7UhW5jAbXg+9Q+TKQbM7ZXeOZw=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MA5PR01MB13707
X-TM-AS-ERS: 52.101.227.91-0.0.0.0
X-TMASE-Version: StarCloud-1.3-9.2.1014-30380.003
X-TMASE-Result: 10--13.997500-7.000000
X-TMASE-MatchedRID: P+sSlItCVC2K11wqj6Pyo1OLy7rRXaBmE5QpfytbqHGO06yKU0pqA7IZ
	G8c0DCJeDDbp/UbYJ1MfDOXXRVuDk+yqSEMnDCYinRTJpY7VAKfi8ghUJg9lgYYeyCeJ4Miwn6o
	zg10ezeB3Uv+UACA0G4msoh9+5e/ookHdecnAljixkiMlzRAr9ugomgsjGa2XojKyNVmXOruckK
	nkl/JcYbTtuaun3lHyabNZboNyqdqCvqw1AAxgTjI5QvHyAoRz2Fe4mmLC9oHtHozPTR8khkm6z
	KX/LJcmQ0QBC4k9SzEvWQFboeZ14b7Eowy2SnFHVj1dhrWbzEBrcVVB7l3jO+U0ANNKseCVrA7L
	dYR0eacmJWy0rPISDad3N2oqc0nDm4UIY1O/iTY5qDAZK5rn/5gmDODGqBVP6eHzLh/npgivngk
	jHjojpLQbmv7rRw554jUhn20a2G6gwfKXRHGUCGYVi5JyQH7l28gAxP/Ts6IHvfG6dvIqulf0cz
	s/wYTp
X-TMASE-XGENCLOUD: 46923ae6-024a-4550-8a83-c574cd707a0e-0-0-200-0
X-TM-Addin-Auth: 7j16oeVhjtRxArm3I1fIZrYFJKqJFS8Y0lNMuDFihjrDnAyUdZ1tMiTZZ9v
	AZ1DeQW++4bDT9NPzyCIkzjTrktn0sLsaU3DxV83MSWEWcTyx8hMK+5btJilTnRqJ3XneCq+GWm
	IfnaTHXy1DJ2Ua9jAeAaDj1Lpt/LaflVJ/gstMdCGk211I4B20MDvixT3U/3m/+dflo8fuPUAgt
	0Q1jOxOU33yKQKmj6yWuBsxGjwJA4UwGZHMAUJZ3C1bNKg7VgPHfegV34gqD3XAlAyr0+6ax9/D
	0NF89ed6E2Ar/MX6QrPfnCPwNOufTzA8/ecOg+HtoO8f7uBBr0iOGzd6zQ==.dhSLqTRRilzgUJ
	gDvYo98+NH873pPMMhml8Y04IKf/1zUkNF9gbYZsa14TIXIrvWzH2Foba1f87YoqOq4KBT5ed7q
	k8Ziqqh3/M2sqSgXV+qoJ7gRB1rnR5F8VXbwazUi2gryeW0uDRkVjR0EF+vM7ocC7rjJF77beC1
	cfbXkJb0yWTBkE7J2eB8InMV9bX00Yvu7ZCmC6i0vqHkA06OUHmw3Po8Gpg6XQeZMezPDzU/lJD
	k+4BGL7Tw/ghS61aHp7J4axawt+gvcfJg4n5dRgNrmyLDHPYWJpvaLPUUwtenfEs1n4cE7BbjZQ
	ZclGjWKltUd4mpmiPZFys8K5SugA==
X-TM-Addin-ProductCode: EMS
X-TM-Deliver-Signature: 7492571362897FFDD6047D64728261A7
X-purgate-ID: tlsNG-33051d/1797228306-6D0D94E9-FEE58137/0/0
X-purgate-type: clean
X-purgate-size: 3245
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On RISC-V, machine_restart() ignores its delay and powers off instead=0A=
of rebooting, so a panic's "Reboot in five seconds..." ends in an=0A=
immediate power-off.=0A=
=0A=
Patch 1 implements udelay() using the time CSR, as Linux does. Until=0A=
the timebase frequency is known, it returns without waiting.=0A=
=0A=
Patch 2 uses the SBI SRST extension, when present, to reboot after the=0A=
delay. Without SRST, it falls back to the legacy SHUTDOWN call as=0A=
before, now after the delay. Like Arm and x86, it calls=0A=
console_start_sync() first, so pending console output isn't lost.=0A=
=0A=
A panic that recurs early in every boot (e.g. "-cpu rv64,svpbmt=3Doff"=0A=
on QEMU virt) is now a reboot loop. "noreboot" still powers off.=0A=
machine_halt() still uses the legacy SHUTDOWN call. I intend to switch=0A=
it to SRST in a follow-up.=0A=
=0A=
The CI patch from v3 is dropped, because commit 082ce2fb3455 ("CI: drop=0A=
the riscv64 expect-based smoke test") removed the script it modified.=0A=
The QTB riscv64 machine doesn't pass -no-reboot to QEMU, so with patch 2=0A=
a Xen panic there reboots until the test times out instead of failing=0A=
straight away. I'm happy to send a follow-up adding -no-reboot there,=0A=
unless Baptiste prefers to do it himself, as he mentioned on v1.=0A=
=0A=
Tested on QEMU 10.2.1 virt with OpenSBI v1.8: early and late panics,=0A=
"noreboot", SRST missing or failing, and timebase-frequency overridden=0A=
in the DT. Not tested on real hardware.=0A=
=0A=
Changes in v4:=0A=
- Patch 1: avoid a possible overflow when converting to ticks and use=0A=
  do/while, as x86 does (Jan).=0A=
- Patch 2: no code changes, add tags.=0A=
- Drop the CI patch, see above.=0A=
=0A=
Changes in v3:=0A=
- Patch 1: move udelay() into time.c (Baptiste).=0A=
- Patch 2: separate the reset type and reason definitions and drop=0A=
  __func__ from the error message (Baptiste).=0A=
- Patch 3: no changes.=0A=
=0A=
Changes in v2:=0A=
- Patch 1: reword the commit message and return early when cpu_khz is=0A=
  0 (Baptiste).=0A=
- Patch 2: call console_start_sync() first and add comments (Baptiste).=0A=
- New patch 3: pass -no-reboot to QEMU in the RISC-V smoke test=0A=
  (Baptiste).=0A=
=0A=
v1: https://lore.kernel.org/xen-devel/MA0PR01MB92178FEAFBB95A225781351CFD41=
2@MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM/=0A=
v2: https://lore.kernel.org/xen-devel/MA0PR01MB9217D3268CB5A83F0AB3D6CCFD4C=
2@MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM/=0A=
v3: https://lore.kernel.org/xen-devel/MA0PR01MB9217AE7681AC2277736451B9FD4A=
2@MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM/=0A=
=0A=
Anandu Padinhare (2):=0A=
  xen/riscv: implement udelay()=0A=
  xen/riscv: use the SBI SRST extension to reboot in machine_restart()=0A=
=0A=
 xen/arch/riscv/include/asm/sbi.h | 13 +++++++++++++=0A=
 xen/arch/riscv/sbi.c             | 21 +++++++++++++++++++++=0A=
 xen/arch/riscv/shutdown.c        | 16 +++++++++++-----=0A=
 xen/arch/riscv/stubs.c           |  7 -------=0A=
 xen/arch/riscv/time.c            | 17 +++++++++++++++++=0A=
 5 files changed, 62 insertions(+), 12 deletions(-)=0A=
=0A=
=0A=
base-commit: fd1959f8f6f5c9a7cb056eaae65884d9fa4824e4=0A=
-- =0A=
2.53.0=0A=
=0A=

