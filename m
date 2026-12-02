Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DFAB606A322
	for <xen-devel@archiver.kernel.org>; Wed,  2 Dec 2026 08:14:54 +0000 (UTC)
Received: from list by lists.xenproject.org with outflank-mailman.1509556.1702172 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYfUD-0003aG-8s; Wed, 02 Dec 2026 08:14:45 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1509556.1702172; Wed, 02 Dec 2026 08:14:45 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYfUD-0003a9-6C; Wed, 02 Dec 2026 08:14:45 +0000
Received: by outflank-mailman (input) for mailman id 1509556;
 Wed, 02 Dec 2026 08:14:44 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Anandu.Padinhare@electrifex.com>) id 1xYfUB-0003Zt-UM
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 08:14:44 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xYfUB-00H0RM-Ae
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 09:14:43 +0100
Received: from [10.42.69.5] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Anandu.Padinhare@electrifex.com>)
 id 6b0fd36f-e002-0a2a0a5209dd-0a2a4505b322-8
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 09:14:43 +0100
Received: from [3.110.59.166] (helo=repost.tmes-in.trendmicro.com)
 by tlsNG-c201ff.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Anandu.Padinhare@electrifex.com>)
 id 6b0fd371-4cb1-0a2a45050019-036e3ba697f1-3
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 09:14:42 +0100
Received: from 40.107.57.110_.trendmicro.com (unknown [172.26.33.163])
 by repost.tmes-in.trendmicro.com (Postfix) with SMTP id 2BC7DC0002FB;
 Wed, 02 Dec 2026 08:14:41 +0000 (UTC)
Received: from MA0PR01CU012.outbound.protection.outlook.com (unknown
 [40.107.57.110])
 by repre.tmes-in.trendmicro.com (Trend Micro Email Security) with ESMTPS id
 67507C02BD83; Wed, 02 Dec 2026 08:14:37 +0000 (UTC)
Received: from MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM (2603:1096:a01:cc::6)
 by MA0PR01MB9816.INDPRD01.PROD.OUTLOOK.COM (2603:1096:a01:f0::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 08:14:34 +0000
Received: from MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM
 ([fe80::c284:c893:95b6:d2a3]) by MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM
 ([fe80::c284:c893:95b6:d2a3%5]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 08:14:34 +0000
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; none
X-TM-MAIL-RECEIVED-TIME: 1796199277.422000
X-TM-MAIL-UUID: 1f47053b-af53-4ad2-b547-b2b3ca5cfbad
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=RkqyR5hJKdU3oAhTO30e3zXfM78yZN4oepKqibL6ZY2DNZnbAB5ogA50MU1nUyEs/ybSvn7NfqAOb9eNruw6vTbbqwq1z4Pm0C33sA9M96BSgUW8fjn1O2hOJFPTvTDeOvPQ92a0+w2cIUn41WqH7jzZOB2IKSX3MZ4lQ00tvGNywDLn1+CH/hahII9u2mQoHdA7ZKh1KIjMFrKywuJv86PG9G6S+STOyQ6nC4EFzPe/8p35dYSht766OVEwvqwmnMmPirfC0iHmvAGMfan7t+GADpMxsgNceeCcUpxRBY+1A1exS+8/cL2mYyUD/DEvh9X2wc57EoEsYZX6mKUPIg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=XOa0ZivG3+hBbe+rsrYdgf+vX5glOcZvKTGFYqMrlrk=;
 b=Qx4/+nQD/BluJdPpTkjP0nYFNt5isdydWtVbyk9QXmtr1xFgRnMH5zkGVmmLYvkOlYRxbak86oJWPMxu15W2bIhBtwRIs2i2NsCpyJ5j6oG2/cIdZ8t8XLzLt5v2KemKeTISNbrV4HPf6iTDV5rFi6NYoCRjLMdSdlkU6fhdiNXcD9mi/ni6PLcnDIPfEwxBM9jfb8JbD1Xu148+N1KivLO19/rR+2/HgJPNHDdwboZjBONJC+vUUTtTPbw4/AJiQ9ttYD9u0k+5/H1NWv5ciTDi7lEVJbGEHfv5pBTVhwrpmEhDEZ8HOkNwfvIE5+gWfElPVjyg31+5t02UgMQL1A==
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
 Grall <julien@xen.org>, "roger@xenproject.org" <roger@xenproject.org>,
	Stefano Stabellini <sstabellini@kernel.org>, Doug Goldstein
	<cardoe@cardoe.com>
Subject: [PATCH v2 2/3] xen/riscv: use the SBI SRST extension to reboot in
 machine_restart()
Thread-Topic: [PATCH v2 2/3] xen/riscv: use the SBI SRST extension to reboot
 in machine_restart()
Thread-Index: AQHdgjUqmr444yFKCUWqT5SQCKR15g==
Date: Wed, 2 Dec 2026 08:14:34 +0000
Message-ID:
 <MA0PR01MB9217B56A36DEF5C22193B7FBFD4C2@MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM>
References:
 <MA0PR01MB9217D3268CB5A83F0AB3D6CCFD4C2@MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM>
In-Reply-To:
 <MA0PR01MB9217D3268CB5A83F0AB3D6CCFD4C2@MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM>
Accept-Language: en-IN, en-US
Content-Language: en-IN
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=electrifex.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: MA0PR01MB9217:EE_|MA0PR01MB9816:EE_
x-ms-office365-filtering-correlation-id: 4d41f1d9-795a-4315-ea98-08df504c4cc1
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|366016|1800799024|7416014|376014|18002099003|261009223027099003|3023799007|22082099003|56012099006|10067099003|261026121527099003|261102123227099003|261021121427099003|261021135927099003|261028144727099003|261021123027099003|261026140227099003|261022105027099003|261022075727099003|38070700021;
x-microsoft-antispam-message-info:
 F1p1LnRZT9yeL1nvEKY4LnQDa5JmrbRLvroSbyugNzO59ZMqSawSWyV+o3CG/mpmo7+L3DNkMuNaskDOUz9FOAOpknP72mE/RA6inT3PEVCW6vdPceXo+NNR2wZcgX/mGOYAXZlGUh/0vyK84hZGCJmeHJz7U7cqhtlj3pOa2pawsOo4p1sAB6TgZ8o8CJx1AvLnx51qsOo27Xw3GDjQPQjguKJZ/+nf1uCG6Xy1ZIohM8wK72y9By2Le+IixIYXOQ+tP7NRoHLM2hsb45zfsw4JvqThfZtwz4L4BKMylBLZ8QPbTCIvDVvaztY+qsYLoHWOZumD5Kz8EBPqY5+mM2AxI95yvdrSKOjE75Db10qYeHoNdgqFy/KUFcgXQmCt/N7T8vKsWoCx6ZInbtYWBHSRdXphRVFssLNueLZ9DONEQfqICRPCmsOHd/i03ilONVjztav7IBpSZPTHH7MucamiROG5jc2sVEUXgavUCaqCpt5ZMz/mRAoV49MbpEuG2aGJgcJOpsSzbAtSiWYzRi2XnY8BnxZkcWatZSOF5S2PCt4JxanOG8lQukLKHS7jIdyDotVAsJeVW3+PRMN1N5Y5T4ONX/1tEAR8s6NAEUKk7Da5fOmXr2NSqtw9kQKUcuI32XMB2kEyWXVpteyWJoOht/QexF/GMt/SOMAOSdwByIM5cQ+hoRrkYct9s9AXkXqKapq3PC5FcirwNx6cqYCSIzSUjegEc74TxNvvJwk=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(7416014)(376014)(18002099003)(261009223027099003)(3023799007)(22082099003)(56012099006)(10067099003)(261026121527099003)(261102123227099003)(261021121427099003)(261021135927099003)(261028144727099003)(261021123027099003)(261026140227099003)(261022105027099003)(261022075727099003)(38070700021);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?7MI4u8QZGAmztHFmZZ1uyCb6qeYm53DXtMuf41V6DQsfmEScDB0PTAnAlL?=
 =?iso-8859-1?Q?fTMwRMbyW2kgSo+KsBUYhAdJ+Gsi552DhnGAcMbOJpXbTceOJEHHitwlTr?=
 =?iso-8859-1?Q?8cfR7eOnfGxhHvb9llKiEPL6Pvyp/tcJKvaZc/v1kevomoxPBPAdMfG4pU?=
 =?iso-8859-1?Q?0uR0p1b1NrtggFnlAvZBiFSegcEnJwN3OTu85jTSRDjMGINAVIPpLYMhzM?=
 =?iso-8859-1?Q?1BTJXbhXkOeH+1cJra6qbYvC5P1jL9obr9mbv6jiKHJeZsS+xyW5ceqvHB?=
 =?iso-8859-1?Q?gIUT/RH6HgZ9jNKA6ag2obhF1CGpqTWDKq1YmRF2NT+ZivERBguV3gWqRS?=
 =?iso-8859-1?Q?Evc+J1FNVGiOISczmDyRCk2dKYppxshOGBFRlwuEl7WC5iAWYlIuoyP/IX?=
 =?iso-8859-1?Q?8mSZ1gJHfKevKv2L37m3hCWoaVFJPcur0g6AaJGJQaJxkdKFDlsb4XNMOZ?=
 =?iso-8859-1?Q?ujzpPnATHXxmmEj2DabMmMJYgZD5GKB1sV+OdN3m4oKgdqp6SjS16h3uxQ?=
 =?iso-8859-1?Q?2Fdjkqnn1kBT7w6F5VGPdvq4dOcVdjhBPwS2oApEUhSwUye6tXIXKvPR36?=
 =?iso-8859-1?Q?6pbir5Rl1dFFjTmGk8UEqwHW5fQN1MlgDs2jrvt4Ra6WIW4+9yd9hy2+eP?=
 =?iso-8859-1?Q?0YU7JyPFKrnPyqzkvYfvWQjXSPN0jBrXZUlmdt+2pOQK97W8AJG2bLGynm?=
 =?iso-8859-1?Q?9zC9J0n8WvFTTyAwgeqx3Q1JKpIuN0Oe6MbwQxJ89fYsN6W/rgpr4e3YQt?=
 =?iso-8859-1?Q?gbp/PLhjTvHajyaFOrFCJDRy2bQ8Cd0YYrdD2DDeClRnJQe0WmwNBNCXzz?=
 =?iso-8859-1?Q?YwWvMtdevA2AWYPk8C5XcEg0sIadx5l6jYILou0Wln7eXNGR/0SrRAmmxt?=
 =?iso-8859-1?Q?dUTKrJ3iNNSP8bUFawBXwo05aTm92t0E5w+KKSfwWtbRuyYnuVUaeD9EGS?=
 =?iso-8859-1?Q?OYIohhw4Rl6W13LA8we6O/TkntGwsPOTiygJ+CgiNsUAcTjg+P55qI7aVc?=
 =?iso-8859-1?Q?rHb1WNyn+HvB4P+RXy+QvVN335gZKVzFpwJuSipVFd5J1zXxkbF987o5kh?=
 =?iso-8859-1?Q?NpjqMuoOfPAuoQGi2WfISaF1taXU8O3MouXqGgAxMFPRGXP3Rk1CboofxP?=
 =?iso-8859-1?Q?Yn/X5JrRwxTgZhdKr4lPNLzD/feL+1vBynOJAFzBx9FKUx0iwn8CteDv9C?=
 =?iso-8859-1?Q?Zptw39XBOVnyeNpXTq2A3OuJVXKcXBxzrHVORn6ObXfgLhf4bxswy2k8EY?=
 =?iso-8859-1?Q?Qu8UvAcx37RsTr6WuwiXPxaOzuxaVFyc2/2/OZEJhVbBy9cV8JwMdWAWx7?=
 =?iso-8859-1?Q?SXEeQnHaiVpyy7ERR6u8DpFetJC5OtdlIs6leMh33EraKJpF38NUP55vT/?=
 =?iso-8859-1?Q?g377NlG3QjaaELf5My/ldZmJrH93jQUgteWhLiEjOcW4iIjwBhLcUYzcJX?=
 =?iso-8859-1?Q?+VUk+dhu4P8dbr+2ZCck15AkDHE2DaimwINMCFiu4TiHM23+8FpDI7QnQD?=
 =?iso-8859-1?Q?F6nWweL20dslpzKtiHz9ofFlASYUUvSITVkQQi7mPgtugGUapc0vKoi6tf?=
 =?iso-8859-1?Q?nqBMPhw3aWXMlJ0uBHP65jkHngkiZVJdmAds6VCGTUcWi7XuUIhUHAjw95?=
 =?iso-8859-1?Q?iZqZcJw5zsZ0ePv0X35BY3FDyKVg5uRfIysIouFbKKcBdrHKgXfUPgXsPt?=
 =?iso-8859-1?Q?LzYbHPmVUbClN+xg4qWw2oKi0GytC/ns9vfvctQK7BQEdtLTeEd3NNVXxv?=
 =?iso-8859-1?Q?B2Bb/r7hOgep6SJWkPiG7YXkmelehHYun934lBHghpRsqM/mTUhiJdUlC7?=
 =?iso-8859-1?Q?fAqNjaAhGJNkHn+BD59JP0h9GyEOxs8=3D?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked:
	Pth8s4ZRDbEabIqDZZMj8JJATPRPU6W1m+uAICxZhiG+R3+PjRxz231xQ8GP/rNDYnrHefM6y8k4xYtUJ0musdPOkmUdksOkMWR59yKJbMiUxLBc0+TqKfEKWvHWMOd1rhDGACuRDiK8x158yn+aAc4RIBYJbIoVL1bnA06C/wAq4QJS3evz0Paq/b69E8fExEPZZr1muGDs42ksQCGVQmnQ0KG9FV4b8Gq9NlGNiLkyvqxBglP8MOG0k3CmRQoqVCmvuZ3yE05O9D+wIwEHcHod1Ha93tYFIsSbQwRcbICFxZEgbYfVu3cqnS/X+JCdux7yerphu0+/OdzuQqdKbQ==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	iF3DJhZKk0ix6dUoPq2Ha+YuMs/cuRmHPMfj+Ajd5KQ+By7QVwA0YfARK87piMBT/lhh513WxekvrnjD4ioookrmCHrgQrT+2uC4YnT0FRR9lbeOgouU+inKwA0fuBjWujEmUqZDetS2FhQ7RI7gEZ5Iu9FDBoeZXwG4n/0sEs0kfpmYa0D+9BQvduV2JIezHZEKL4RUeoQy8L8xCN5UKNPUczgtklKVeNiRtMhlNkQY/oHOoYAa13kMyzYgnHJi2krXbkF+ldNYYk5pM/iG56XZbui0ZhIzL55ii6ipHaCdifaDGaaFkGiZOCsxTN2kDjNK/oEiygG0b8gRUO6mzEZwUs+Vwi4jy4IPp1BctekvK6n8BQHJiquLcJm33iQ1Ka1pY+EYEY5oiDAu024WN1oCs6Y5eRdz6fnqme5ERrBrQmTitpj1tVJMu3LBjYjpvRK9QIQZrxmkrIlMMyIcuaBPUvArDTzEm7FBz66uOKS8FaSZ1J6RcRfC8D4GI20aAJKRxGqRSAXnzkxeSdGnKaTVhc0XcIiUj8avn8rz2OLw9W76z2rRZch0tOyP4u9GyxdgvX+mZi++gX/VvQQRWQq3hWYOqLVGosSaDgaXjbI=
X-OriginatorOrg: electrifex.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: 4d41f1d9-795a-4315-ea98-08df504c4cc1
X-MS-Exchange-CrossTenant-originalarrivaltime: 02 Dec 2026 08:14:34.4919
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: f2626450-e675-4872-bae6-db17376f7643
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: kqxW7GaEWcXCbl3kMQqZx4VhbEjYpRrFo/kn2rsRTEzPNne/8FCG2P4BlmJ7N1v241XJUr8UA2Fi9HTlqkLNa27d7efy+HsEmGI7hvtpVyM=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MA0PR01MB9816
X-TM-AS-ERS: 40.107.57.110-0.0.0.0
X-TMASE-Version: StarCloud-1.3-9.2.1014-30356.005
X-TMASE-Result: 10--16.331100-7.000000
X-TMASE-MatchedRID: mUtDPwAuMQSYVvcOxH1cSVxhft2cHJCz4vIIVCYPZYGGHsgnieDIsAwK
	seLx0LRTpRmvrzqUXIW56hfZUXj5lpg0DcUpMHJuO3Y9BE9+f5HsiuBXRLBWQj7BYhP3HAAZ+I+
	8fkrly5GFBZJVMRPkNYV/t8Ko5Ta0qTjJi0NXG+V+RtIOyYSgjHu3OrRJF3s7ULsk1nEZU3aoDC
	vjQmfYSAti9y0+KM65/ZJJJlB4Alat12LbDh9v0OT5AnjO7TXtdXI+BffqLuTxBxHGQFMWr+h6C
	80xtD7YJjeSJzUwkwfSfgH2of8zdzhUi3D4KZ+X3OA9wrs0AD2DAowJrc4xXd/Z40M/U7MX/di9
	0P2hiUO24YYWDJF7+7D8iLHGndEstrPwYBquOno5qDAZK5rn/5gmDODGqBVPEgg3cwDHl/2bQrE
	UPLWlDmdtARg0IcL9v9rSd36EgULA931+mNd9sJs7gkGWoKY36QLge8Tcpn0=
X-TMASE-XGENCLOUD: 8b01db5a-261c-4c05-8f8e-916d9d8d8435-0-0-200-0
X-TM-Addin-Auth: tg+TnqfBKtV99EsfHRPu6CF3hPcPGUWNhEv37c9wwLCEV5/gbZ7hnOzaiqw
	RuDkwuQCtzHoDawthAiE3PhoQXTjpt0KUVfxLRBY5vKoW6BW/pgfTM47lKDN8YwPuTlNoueCM8M
	6kf9m8M1iWTlZ8pz0h4OFupjZgaymxkFHiAQggjpXbmVjCdIove+CHmGwReXa0yzwBK23ilIWTp
	X3dPqT8lFHPLzHIfDF7Dx4us3W6+fzOPYVXoumI8o8XMT+L687AbIn2qwOgL0yZEj+7P12HWWlG
	KfXkOjvJ9D0mW/v/uM4FAh7gadBVY8qDq2dBfXdbUfzEm0yVlEO+/w0VtA==.V6TglSsYEsCq4m
	HsTHeQziTGNntsGkst2PSB5x2kVYSSGd3twj6bL2rpKF4DjdWfU5/FeoN61INGzc0BNUcIYz/Mg
	ANEUD1L6CuFGRq7Sxz8XxLFcJTij7JN65br/ErebZRe3Lr/NkSjRPaxy+pAdlCCWxiIfz2aEB5Y
	lUNvoX6wD2BqTtVXDI6ZcCuxedR7Jz2+dlv5yeAzop4p+1Z9KIqthmaXa4Ukaa7HPzL6D0TtNZ7
	IipVVk27yvHdg+f15iYE0zhjBwOUUY7dT6jK7tfi0YIgr1iVkqeuwEuZErVXV/fBBy/pBWp6HSj
	zTxRzZn+NbRp/Xy2gM0Jtp2iVT4w==
X-TM-Addin-ProductCode: EMS
X-TM-Deliver-Signature: E56E9236A393659DDCA26121ECDFA491
X-purgate-ID: tlsNG-c201ff/1796199283-72EB12A1-9E9EC7BB/0/0
X-purgate-type: clean
X-purgate-size: 5938
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

machine_restart() just calls machine_halt(), which uses the legacy SBI=0A=
v0.1 SHUTDOWN call, so every reboot request, including the one after a=0A=
panic ("Reboot in five seconds..."), powers the system off instead of=0A=
rebooting it. Commit 6471badeeec9 ("RISCV/shutdown: Implement=0A=
machine_{halt,restart}()") left SRST support for later.=0A=
=0A=
Probe for the SBI System Reset (SRST) extension in sbi_init() and add=0A=
sbi_system_reset(). Use it in machine_restart() to request a cold=0A=
reboot. If SRST isn't available or the call returns, fall back to=0A=
machine_halt() as before. A failed reset request is logged.=0A=
=0A=
Now that udelay() exists, also honour delay_millisecs before resetting=0A=
or falling back.=0A=
=0A=
As Arm and x86 do, call console_start_sync() first, so that pending=0A=
console output is flushed before the reset. panic() already does this,=0A=
but other callers, such as the 'R' debug key, don't.=0A=
=0A=
A panic after sbi_init() but before preinit_xen_time() gets no delay,=0A=
so it now reboots straight away, and one that happens on every boot=0A=
becomes a reboot loop. With "noreboot", Xen powers off at the panic,=0A=
as before.=0A=
=0A=
Assisted-by: Claude=0A=
Signed-off-by: Anandu Padinhare <Anandu.Padinhare@electrifex.com>=0A=
---=0A=
Changes in v2:=0A=
- Call console_start_sync() first and add comments (Baptiste).=0A=
=0A=
 xen/arch/riscv/include/asm/sbi.h | 11 +++++++++++=0A=
 xen/arch/riscv/sbi.c             | 21 +++++++++++++++++++++=0A=
 xen/arch/riscv/shutdown.c        | 16 +++++++++++-----=0A=
 3 files changed, 43 insertions(+), 5 deletions(-)=0A=
=0A=
diff --git a/xen/arch/riscv/include/asm/sbi.h b/xen/arch/riscv/include/asm/=
sbi.h=0A=
index 2a245d0b42..eda426b623 100644=0A=
--- a/xen/arch/riscv/include/asm/sbi.h=0A=
+++ b/xen/arch/riscv/include/asm/sbi.h=0A=
@@ -29,6 +29,7 @@=0A=
 =0A=
 #define SBI_EXT_BASE                    0x10=0A=
 #define SBI_EXT_RFENCE                  0x52464E43=0A=
+#define SBI_EXT_SRST                    0x53525354=0A=
 #define SBI_EXT_TIME                    0x54494D45=0A=
 =0A=
 /* SBI function IDs for BASE extension */=0A=
@@ -49,6 +50,13 @@=0A=
 #define SBI_EXT_RFENCE_REMOTE_HFENCE_VVMA       0x5=0A=
 #define SBI_EXT_RFENCE_REMOTE_HFENCE_VVMA_ASID  0x6=0A=
 =0A=
+/* SBI function IDs for SRST extension */=0A=
+#define SBI_EXT_SRST_RESET              0x0=0A=
+=0A=
+/* SBI SRST reset types and reasons */=0A=
+#define SBI_SRST_RESET_TYPE_COLD_REBOOT 0x1=0A=
+#define SBI_SRST_RESET_REASON_NONE      0x0=0A=
+=0A=
 /* SBI function IDs for TIME extension */=0A=
 #define SBI_EXT_TIME_SET_TIMER          0x0=0A=
 =0A=
@@ -84,6 +92,9 @@ void sbi_console_putchar(int ch);=0A=
 =0A=
 void sbi_shutdown(void);=0A=
 =0A=
+/* Returns only if SRST isn't available or the reset failed. */=0A=
+void sbi_system_reset(unsigned int type, unsigned int reason);=0A=
+=0A=
 /*=0A=
  * Check underlying SBI implementation has RFENCE=0A=
  *=0A=
diff --git a/xen/arch/riscv/sbi.c b/xen/arch/riscv/sbi.c=0A=
index 3576e26033..6898dc0dea 100644=0A=
--- a/xen/arch/riscv/sbi.c=0A=
+++ b/xen/arch/riscv/sbi.c=0A=
@@ -25,6 +25,7 @@=0A=
 #include <asm/time.h>=0A=
 =0A=
 static unsigned long __ro_after_init sbi_spec_version =3D SBI_SPEC_VERSION=
_DEFAULT;=0A=
+static bool __ro_after_init sbi_has_srst;=0A=
 =0A=
 struct sbiret sbi_ecall(unsigned long ext, unsigned long fid,=0A=
                         unsigned long arg0, unsigned long arg1,=0A=
@@ -82,6 +83,20 @@ void sbi_shutdown(void)=0A=
     sbi_ecall(SBI_EXT_0_1_SHUTDOWN, 0, 0, 0, 0, 0, 0, 0);=0A=
 }=0A=
 =0A=
+void sbi_system_reset(unsigned int type, unsigned int reason)=0A=
+{=0A=
+    struct sbiret ret;=0A=
+=0A=
+    if ( !sbi_has_srst )=0A=
+        return;=0A=
+=0A=
+    ret =3D sbi_ecall(SBI_EXT_SRST, SBI_EXT_SRST_RESET, type, reason,=0A=
+                    0, 0, 0, 0);=0A=
+=0A=
+    printk(XENLOG_ERR "%s: type=3D%u reason=3D%u failed (error %ld)\n",=0A=
+           __func__, type, reason, ret.error);=0A=
+}=0A=
+=0A=
 static unsigned int sbi_major_version(void)=0A=
 {=0A=
     return MASK_EXTR(sbi_spec_version, SBI_SPEC_VERSION_MAJOR_MASK);=0A=
@@ -381,6 +396,12 @@ int __init sbi_init(void)=0A=
             set_xen_timer =3D sbi_set_timer_v02;=0A=
         else=0A=
             set_xen_timer =3D sbi_set_timer_v01;=0A=
+=0A=
+        if ( sbi_probe_extension(SBI_EXT_SRST) > 0 )=0A=
+        {=0A=
+            sbi_has_srst =3D true;=0A=
+            dprintk(XENLOG_INFO, "SBI v0.3 SRST extension detected\n");=0A=
+        }=0A=
     }=0A=
     else=0A=
         panic("Ooops. SBI spec version 0.1 detected. Need to add support")=
;=0A=
diff --git a/xen/arch/riscv/shutdown.c b/xen/arch/riscv/shutdown.c=0A=
index 3513d9af47..7047a0df3e 100644=0A=
--- a/xen/arch/riscv/shutdown.c=0A=
+++ b/xen/arch/riscv/shutdown.c=0A=
@@ -1,4 +1,6 @@=0A=
 /* SPDX-License-Identifier: GPL-2.0-or-later */=0A=
+#include <xen/console.h>=0A=
+#include <xen/delay.h>=0A=
 #include <xen/shutdown.h>=0A=
 =0A=
 #include <asm/sbi.h>=0A=
@@ -17,11 +19,15 @@ void machine_halt(void)=0A=
 =0A=
 void machine_restart(unsigned int delay_millisecs)=0A=
 {=0A=
-    /*=0A=
-     * TODO: mdelay(delay_millisecs)=0A=
-     * TODO: Probe for #SRST support, where sbi_system_reset() has a=0A=
-     *       shutdown/reboot parameter.=0A=
-     */=0A=
+    /* Flush pending console output and make later printk() synchronous. *=
/=0A=
+    console_start_sync();=0A=
 =0A=
+    mdelay(delay_millisecs);=0A=
+=0A=
+    /* OpenSBI halts the other harts itself before resetting the system. *=
/=0A=
+    sbi_system_reset(SBI_SRST_RESET_TYPE_COLD_REBOOT,=0A=
+                     SBI_SRST_RESET_REASON_NONE);=0A=
+=0A=
+    /* Fall back to halting if SRST isn't supported or failed. */=0A=
     machine_halt();=0A=
 }=0A=
-- =0A=
2.53.0=0A=
=0A=

