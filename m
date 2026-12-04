Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2055E606A322
	for <xen-devel@archiver.kernel.org>; Fri,  4 Dec 2026 03:10:02 +0000 (UTC)
Received: from list by lists.xenproject.org with outflank-mailman.1513588.1705157 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZJgA-0003wl-Ag; Fri, 04 Dec 2026 03:09:46 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1513588.1705157; Fri, 04 Dec 2026 03:09:46 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZJgA-0003we-7o; Fri, 04 Dec 2026 03:09:46 +0000
Received: by outflank-mailman (input) for mailman id 1513588;
 Fri, 04 Dec 2026 03:09:45 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Anandu.Padinhare@electrifex.com>) id 1xZJg9-0003wY-7i
 for xen-devel@lists.xenproject.org; Fri, 04 Dec 2026 03:09:45 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xZJg8-00FvDb-DN
 for xen-devel@lists.xenproject.org; Fri, 04 Dec 2026 04:09:44 +0100
Received: from [10.42.69.8] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Anandu.Padinhare@electrifex.com>)
 id 6b122e8f-2eae-0a2a0a5409dd-0a2a45089872-38
 for <xen-devel@lists.xenproject.org>; Fri, 04 Dec 2026 04:09:44 +0100
Received: from [3.110.59.165] (helo=repost.tmes-in.trendmicro.com)
 by tlsNG-c1860d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Anandu.Padinhare@electrifex.com>)
 id 6b122ef6-f659-0a2a45080019-036e3ba5880f-3
 for <xen-devel@lists.xenproject.org>; Fri, 04 Dec 2026 04:09:44 +0100
Received: from 52.101.227.110_.trendmicro.com (unknown [172.26.33.163])
 by repost.tmes-in.trendmicro.com (Postfix) with SMTP id F3C60C000418;
 Fri, 04 Dec 2026 03:09:41 +0000 (UTC)
Received: from MA0PR01CU009.outbound.protection.outlook.com (unknown
 [52.101.227.110])
 by repre.tmes-in.trendmicro.com (Trend Micro Email Security) with ESMTPS id
 46332C000429; Fri, 04 Dec 2026 03:09:40 +0000 (UTC)
Received: from MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM (2603:1096:a01:cc::6)
 by PN5PR01MB207177.INDPRD01.PROD.OUTLOOK.COM (2603:1096:c01:36b::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 03:09:38 +0000
Received: from MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM
 ([fe80::c284:c893:95b6:d2a3]) by MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM
 ([fe80::c284:c893:95b6:d2a3%5]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 03:09:38 +0000
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; none
X-TM-MAIL-RECEIVED-TIME: 1796353780.287000
X-TM-MAIL-UUID: acde8215-be05-4032-8b04-39f15ee15586
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ou5LApoS+9KnHXZ6r5Ir+kAYcOSNmvGNA2MrPRZE0rKhEMvF9ECdFhfjz43blfd7fVs4SH5WLRIbsZvVdLJubfnrJRMrNaC0uMwU3i93pGYFJYpVz5xG73kU05ShpusGPcabFpZjXyXVwigO/PITL3+LAmgJKsybc3PBE9jktJLH9YR5b0H8c0rhHgTcnIIT9YlCjkukGctLj5JGFyw0TI3uPJjOJEqPNGSNi/4yBD3yiCOHfcC+IHHFsJMRrOb8aDr0c880mUyWPw0QIKVUjTuBucbpqs+rlLCeCKlZjrYJuJI5ioOloDMBdxsHPjeaJ7sSLqtPJP9Duv0Y7KdXcA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=MmsByDe4pwJXCMZnWTdgZ80PXx7UxXfJc5fmOTQoWiw=;
 b=PYPsveT0C5fjuw+m66D68/2rp6oCeT7IfsEplLHQ8NEe1K2Ck/5XZPdGBKak5A2KxnIvOUtcPSKtwy5WMW41hDbR0NTI8YUft0AGOh5ddDs/QthUq0XbC8zf7awSs4aX7VPJbCzKm16Gk02LgU7fD4kftajkUg6UfJMJJTNbuBdJqB59CosKd1ZOtsGz8PK87mAmDL2Tv9giYG8alWhQmx2UA7n/Vn6WwdBSsc+ELNCkUqZEYT5+HbHgKhf7bBUk0VwRNUJYQuXkgLC4EZwNzfJiYvcXuk5yzM8gGKFVrP/kBCS4WBfk+BB78nJM4cfP90Yc+r2//ZY7XtU3GUWa3Q==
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
Subject: [PATCH v3 2/3] xen/riscv: use the SBI SRST extension to reboot in
 machine_restart()
Thread-Topic: [PATCH v3 2/3] xen/riscv: use the SBI SRST extension to reboot
 in machine_restart()
Thread-Index: AQHdg5zlU/2jFIf60ECSb01biABSvw==
Date: Fri, 4 Dec 2026 03:09:38 +0000
Message-ID:
 <MA0PR01MB9217181D1C694FCEFEBF3793FD4A2@MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM>
References:
 <MA0PR01MB9217AE7681AC2277736451B9FD4A2@MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM>
In-Reply-To:
 <MA0PR01MB9217AE7681AC2277736451B9FD4A2@MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM>
Accept-Language: en-IN, en-US
Content-Language: en-IN
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=electrifex.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: MA0PR01MB9217:EE_|PN5PR01MB207177:EE_
x-ms-office365-filtering-correlation-id: aebccccd-58e6-44d8-8d3f-08df51b4087a
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|376014|7416014|23010399003|1800799024|22082099003|261009223027099003|18002099003|3023799007|261028144727099003|10067099003|56012099006|261021123027099003|261022075727099003|261022105027099003|261102123227099003|261026121527099003|261021121427099003|261021135927099003|261026140227099003|38070700021;
x-microsoft-antispam-message-info:
 D1oUVTht2n02P4eh1wiK/gUEvEhwwtm0tILJM492A9rpN2dFwuzpVg4zKdp+RxETN3EW/zIcNOdh0yq1DgjJYaM/KSUXla2qafKgRdRsLP6vQ11EFZA9ZJxph+b2HL4BzbxAMvOmNIuA6SnOtACVVa+KOXxWY3zwvEjepPrDgocn7WrC84WCxdmtMW5/Lc+TPRtmTqkwOd7dNRwmwiJEthTCWJspJwGTJMseC0noZSWDKU89go5hsdCjqgky9jTEXPtmr+pxQ8qtEOd9IPRIR8xCqjLAnADk8JwpOsvHHnCMLjmKpjLBEbWHrsQ89ePItE+7TZ7GbNE9WthVxB7ZUXm2YNmoOxmnvpsgkPZkBKjSeM2SDuII5/9IMlv4wj5pG/JtLJVr00RIy69Ts2OBjnwKZDY6mYuiJEVAMhv0EBdeqJUbkhMD2OOzHOKblCqswwlwW5gnksiV2j/4Cc3w9iCulBQO4XQYj7GO0pMA8OSCAaAwNRpRiPhqJJtuAKSZITPE/zXBFu/qsW1TL4H9mT34MIMHKwv6Uv3ur6H+5pXIWIpOvmoDza8NZG27g1Ju/6dIgAhqbkoH7tnweJwENguLeq6834j78pZNr7jW8ChwYxoNh7nPJaXG3JJKGSawu8YSYMMmh8gy4RHAyTfHBtaXvMIdGf/7ipmX5/Btq/NZDwYEZkcUODh0fIs341HbHcIZ0UpVuWuNnL/PgGULq+DjqVqXs5patGOKFjPxQQQ=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(366016)(376014)(7416014)(23010399003)(1800799024)(22082099003)(261009223027099003)(18002099003)(3023799007)(261028144727099003)(10067099003)(56012099006)(261021123027099003)(261022075727099003)(261022105027099003)(261102123227099003)(261026121527099003)(261021121427099003)(261021135927099003)(261026140227099003)(38070700021);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?LrcBJAXCBvYVUuxfNyH7lLrhz0QB7NaHYCa4BxcOQ5Y3W9RYIxYQ6CcLo8?=
 =?iso-8859-1?Q?vo4alyv5Awzlkuvl4KlCv30r4wOBtD1Fe/niQa5Hk0jOtAa0VodYTnsXp6?=
 =?iso-8859-1?Q?Hm8X9bP3E1WbOz1pgS3m1jswq6EoPIyrrlNZl5TBVpTBCiGtGUNVgY6ETe?=
 =?iso-8859-1?Q?TNZFeOBrcI/KnLbSo3pNFy1rb6KQ6vrcQKemQn038MPtm7HPzIIfCSWcW0?=
 =?iso-8859-1?Q?03OIZkXwz+vMY90kZ14yvhE+3oqeKUEsPhs01FrpUyd/ZOuigOfy9XoQ5Q?=
 =?iso-8859-1?Q?5ZpwhIqMPto9PwSX0Qv46Om3MP/DxVy8teuk5VNWzOoNr7h2fm2vWqu/WD?=
 =?iso-8859-1?Q?xoCCyvFVEBrNRjsJWusEKMUzhDyV2Xbofg2gKrXLJDB5iuzhqY1HKm99wB?=
 =?iso-8859-1?Q?yAfn1WEZXgxs0GtZDgzPOHkerhinx59Ny+soVUUeGrxhoIvX/7BmH/3CNb?=
 =?iso-8859-1?Q?zdm7zYr1LoesN3aYzPvj2Kneyf/wQis2e9oS0HXTpcW/R69AED7JYFvlaR?=
 =?iso-8859-1?Q?zNXsO8KJTN/8IwT4LRfh54LjUz5fWXiEhNT5/LCHOipygPv01D33NUoZOw?=
 =?iso-8859-1?Q?+QW+QhUPPUsZHx1RgDtdEXsblHt+ViAm3zD5ErwrYg/7YC1aN6T1yHDg0G?=
 =?iso-8859-1?Q?HuElJ/GERpTVAJJem9tZHxWWl2GcmmYSpjSCcaQWQngsZo7cEHfQFv6Wns?=
 =?iso-8859-1?Q?erdfMfn4GaKjGS2VMvmRJhTi8hyMRfDmnvxzfFE5Fa8A8VtlqxKjcWK7Wf?=
 =?iso-8859-1?Q?0aY0/1Pj7yg6g7mkMcT6l+1bLNrR8b9GdHNtAYvJPpyBuOuLg+59V67bdh?=
 =?iso-8859-1?Q?Gdps2pSVcmcROocwnKyLN90Xi0X3BckP1yqH+6Q3HPrCj+CGSooPBnSlOn?=
 =?iso-8859-1?Q?KimhcF62rqptjjoZg7qY4J4jNGXreJLKXSYO9w8tkQ83+YdU42TZONdJfe?=
 =?iso-8859-1?Q?NGipPJFCD9RT5QSymuCrNqGjjqpbf6QOtOtzxFhrykRvuseMceVckt+O4B?=
 =?iso-8859-1?Q?GrEBZiS1HtuJuQdnrxQ3rAePtGfmSdayztzkFKyt0MJUM0vv4A7nw+88CJ?=
 =?iso-8859-1?Q?Bz0SWb7jhOMTlyiw5zSRvwtw+vTfyVSekfeoZHhz4VMIH2D1KdXBbrmhr+?=
 =?iso-8859-1?Q?AclL+VNiycDkWtMAVB0OgrJDiOCQHuyJo5g2tW5JxslDUyHDL1n6zrWYhD?=
 =?iso-8859-1?Q?q+aaZE0AO/b8AVoLdek4EqKteO8a6QQqorO6jXSldyMcvtVDsEMNPRpEYd?=
 =?iso-8859-1?Q?P6nxzeIxo3MtdAkn1reyajxk15ZDI60kBX3FbuPh8yW3hxBBjSn/vLhfC8?=
 =?iso-8859-1?Q?2I8EOPQaL6NP70CwbpTasLk5nM7+j11yF9PmAVAMhBNEodNYI7uAmefiUQ?=
 =?iso-8859-1?Q?ib17xBbuRGlbx+WdvS1TejcNwzbLdC1UiXICNFwmSJbBzkKxMAKvryxcLy?=
 =?iso-8859-1?Q?aUI5kDUrP2F1sPI3RvM6emi4lhQT0AD8qO1gzsRWvzjxECoE2HT9y2wdSG?=
 =?iso-8859-1?Q?hsQOoZqEZV5ck2+ev9BErpKb4IA5ELyz9YEQHGXQxQCXfdcYWTIF0S0ivH?=
 =?iso-8859-1?Q?o6hGFNER0+69AiTIsmm9n1e005hM/9it0QxvnqBvxiQ6k/D/HLweSjuWV+?=
 =?iso-8859-1?Q?eycpz+/SjVG0UQ/4eT60EACzCePEdqf/7jWa7BvBauGWlD+okHlffLnqgz?=
 =?iso-8859-1?Q?2QXpCytQmKElpmkvjRGXSJ6t6yaDt5hcgD370IHCCdP3z5joxAHgY83uQL?=
 =?iso-8859-1?Q?DSY8U6NRSjLXUIgVqM9BGvbz3KkiJ1cUMglcifVQSvbw79iWTDRv4xoL7C?=
 =?iso-8859-1?Q?IBSzZWNpX4BdpbrXdDzuwciTjFW8nGIHba8IXo2zHfNYDJnDf5SM?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked:
	cuBKi8zNXS6csqEaz6+Wgl5pEo0ZHApko31ITpuC66EXZlC3GtQfl4mBV1eXh7V2EPMI3xqGpd2SlJEGXJ4eDD9HIa3mrr9jH7Gdz2NUXivrd4oTxER1n7s6ERWrJPe7qXhHCYmxs0N1v2efEqa4qLAXhD+7nUBISSzSwRvuntAGQk5ZT46Vz01EgFpnjHSXccKmt0TSCc5gQSC7ydX7Ydo9viQ6PUPOy3taqwFCyRbRbhOVIYG/hqDopSg3p8sx0VLk6WgkduTjKCb9ZItGg1YP50dsRx3eqd8sa3ENY2d1KO+pA2nXVv4tgAafgWxsBnJMKloF6gVpgV+LO60htg==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	4MVR2CwYyh4aONxdHLQdbAiOzlu3AHZ7UxEpInEdW6O7Rs5jcMzvCppNvGWN6tJLipjC8A5qOYA5gAOn4qe/q/sXWbR6iRCx78Rn1FamjBK5ZRCQmJ3ZUEryMEwGSCOs2u1ZWR0Y7JoXw7KIHt9o94sO4mTcmdhCz3kJsmzhpIcQwWckmzVaZCM/ITcV4GnQ1XD7cP40x1eSZNnYtZ841ojPiVttWppJmAQhwfVXeDpJcnAoXBEqz4wlXP9IWaPAfym6HW6dPFFM0+qSeU0Z1/z4SMHo67H2eJTUxXBWUk3CeAf8aD3osjKKPCXFYIKReLZEUsRea7VZNo5rVOgUPWiGwNbAXMYxeRHwvrYYDE3dbK8bvwM/X8Z0TkKLg4v72gODvN0x13XRZ2ZkQyp0s/S4H/rObnlq/TlGLV8Okxr/L6xtV5WNyUmRbZMvSrjDADndJruyMfpJRAek0e0RZh8/66SJ6s8Hp31XDim6M3FGtXcn8o+BHfnZ10DdG/hQWth3QLuS6iXM9WjxVwLl5LLjNlBv8ec+U46cTvsY2j8kMmua55JpUvX3hZDPBjcw7eIzIC8mov4aHk6gaMHNIVyGE7M2WQjKpNnc8NVloVI=
X-OriginatorOrg: electrifex.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: aebccccd-58e6-44d8-8d3f-08df51b4087a
X-MS-Exchange-CrossTenant-originalarrivaltime: 04 Dec 2026 03:09:38.7509
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: f2626450-e675-4872-bae6-db17376f7643
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: FdxyeqjCp5ZCn2N5odMryu6AgHNc8JYWyvKWnfAy1FGTPxb6gyGCX8S8YogHqx0OvYxYdoUxh21wBRmLVAdAM401OPNaeqqcNRyIPfvNOnc=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PN5PR01MB207177
X-TM-AS-ERS: 52.101.227.110-0.0.0.0
X-TMASE-Version: StarCloud-1.3-9.2.1014-30360.004
X-TMASE-Result: 10--17.331100-7.000000
X-TMASE-MatchedRID: BvTdQBkZ2RmYVvcOxH1cSVxhft2cHJCz4vIIVCYPZYGGHsgnieDIsAwK
	seLx0LRTpRmvrzqUXIW56hfZUXj5lpg0DcUpMHJuO3Y9BE9+f5HsiuBXRLBWQj7BYhP3HAAZ+I+
	8fkrly5GFBZJVMRPkNYV/t8Ko5Ta0qTjJi0NXG+V+RtIOyYSgjHu3OrRJF3s7HsI+ff63NoSdU3
	MSiBSpRQti9y0+KM65UoXNDl2HtB7HmKc8+sjQVFJTtM6CHKVODYubAdPuL6cc9rEVpV2JbAPUy
	WXwDqCxV/PvpAMTDp8JibfKuPyiqP1ZF6t5P2XreGanw3RvPS6bAd2/yitxKqWuxujKcsQpspvr
	N8UagiFNWVtPBgSS6J7SDbBlf4ZUV6oWtqhOi3ukmBRc9yKcZMn4xfDEuqcVCn0Runehxayvngk
	jHjojpEBeuUHajieYjeD+F5LMZVc58Sarp97J8xfqd/DJ3Zya7rEbQf2fdE4G/cHAXeyuhw==
X-TMASE-XGENCLOUD: 8135fff6-0cb0-44d3-870a-e7e1684c193a-0-0-200-0
X-TM-Addin-Auth: FxL38UhnHxkdIKc3rWBi8afMOYA1Ayc5Sz58k3KmIfGg/NdJCilh+UBbPcw
	swotP3QAFf6JehakexrbcWavftlX0hBfnm82WT4iYaQgtxq7daS0d/GOQy80oNQDgr+UFwVaMfC
	rJ403W1BnnFbXyVMLeQNkF3YkDgnJPCRvfYm+1VQ1kCyuEwB0SddnsKBqfSpH8K8gihHZg+hjSX
	s2b5JVmjDcYAtUgLh2n+UVVjYxbCUONVPWjmC5sDbcvzcrUE63vmDzGc/kuLSj0I+iikg9tMl9N
	Acy8W1TIkwDFvFW+gsPv4Ce2/5jM8iwR8vx2T0ivJXc0uGS9qXzvDGatbA==.jUtww/AXzFyR7S
	+D/k522+Ls1uaF9XATBkZriRyAGCYZE2YR1y/6dIeGRHywa5QYk3D5jmsfZuxscuiYN0cb2ubkm
	hQAVC5tOQhBnxINxhVP3zxhnACwdqzQu63fGZLQO0Va/nVqBTx8u8mmRpoPq9SJykpLwZeRjYmE
	ajP1vyw6NVXiOmBNeJaaQp5zhL0k4gndsBrJV4475L9fL9xLRyDVLhCI/9pCNs35bjS4E9yKY+8
	CCyC/GAbupxKpotodkrijEkNPWy+Ja0HtCyjvMX6PECgH8CC7s9xJyqqgCqAJx7JbWdwzYO1PtN
	VRhovS9KjDRBd5AZoNDo0smt0pNQ==
X-TM-Addin-ProductCode: EMS
X-TM-Deliver-Signature: 9A822BEA260E7987D835CAECA5934FA1
X-purgate-ID: tlsNG-c1860d/1796353784-CC37587B-5AAD1566/0/0
X-purgate-type: clean
X-purgate-size: 6108
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,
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
Changes in v3:=0A=
- Separate the reset type and reason definitions and drop __func__=0A=
  from the error message (Baptiste).=0A=
=0A=
Changes in v2:=0A=
- Call console_start_sync() first and add comments (Baptiste).=0A=
=0A=
 xen/arch/riscv/include/asm/sbi.h | 13 +++++++++++++=0A=
 xen/arch/riscv/sbi.c             | 21 +++++++++++++++++++++=0A=
 xen/arch/riscv/shutdown.c        | 16 +++++++++++-----=0A=
 3 files changed, 45 insertions(+), 5 deletions(-)=0A=
=0A=
diff --git a/xen/arch/riscv/include/asm/sbi.h b/xen/arch/riscv/include/asm/=
sbi.h=0A=
index 2a245d0b42..5b56c6b072 100644=0A=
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
@@ -49,6 +50,15 @@=0A=
 #define SBI_EXT_RFENCE_REMOTE_HFENCE_VVMA       0x5=0A=
 #define SBI_EXT_RFENCE_REMOTE_HFENCE_VVMA_ASID  0x6=0A=
 =0A=
+/* SBI function IDs for SRST extension */=0A=
+#define SBI_EXT_SRST_RESET              0x0=0A=
+=0A=
+/* SBI SRST reset types */=0A=
+#define SBI_SRST_RESET_TYPE_COLD_REBOOT 0x1=0A=
+=0A=
+/* SBI SRST reset reasons */=0A=
+#define SBI_SRST_RESET_REASON_NONE      0x0=0A=
+=0A=
 /* SBI function IDs for TIME extension */=0A=
 #define SBI_EXT_TIME_SET_TIMER          0x0=0A=
 =0A=
@@ -84,6 +94,9 @@ void sbi_console_putchar(int ch);=0A=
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
index 3576e26033..384fe59764 100644=0A=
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
+    printk(XENLOG_ERR "SBI system reset failed (type %u, reason %u): %ld\n=
",=0A=
+           type, reason, ret.error);=0A=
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

