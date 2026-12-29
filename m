Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 707E3606A31F
	for <xen-devel@archiver.kernel.org>; Tue, 29 Dec 2026 03:31:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=valinux.co.jp header.i=@valinux.co.jp header.a=rsa-sha256 header.s=selector1 header.b=KXIKAfTa
Received: from list by lists.xenproject.org with outflank-mailman.1551971.1723685 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xiNvN-00062r-50; Tue, 29 Dec 2026 03:30:57 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1551971.1723685; Tue, 29 Dec 2026 03:30:57 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xiNvN-00062j-1N; Tue, 29 Dec 2026 03:30:57 +0000
Received: by outflank-mailman (input) for mailman id 1551971;
 Tue, 29 Dec 2026 03:30:55 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <taka@valinux.co.jp>) id 1xiNvL-00062d-3G
 for xen-devel@lists.xenproject.org; Tue, 29 Dec 2026 03:30:55 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xiNvK-004Fzg-0F
 for xen-devel@lists.xenproject.org; Tue, 29 Dec 2026 04:30:54 +0100
Received: from [10.42.69.9] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <taka@valinux.co.jp>)
 id 6b33290c-02d0-0a2a0a5309dd-0a2a4509c2dc-42
 for <xen-devel@lists.xenproject.org>; Tue, 29 Dec 2026 04:30:53 +0100
Received: from [52.101.229.134]
 (helo=TY3P286CU002.outbound.protection.outlook.com)
 by tlsNG-bad1c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <taka@valinux.co.jp>)
 id 6b33296b-be1a-0a2a45090019-3465e586d6d7-3
 for <xen-devel@lists.xenproject.org>; Tue, 29 Dec 2026 04:30:53 +0100
Received: from OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM (2603:1096:604:458::18)
 by TY3P286MB2981.JPNP286.PROD.OUTLOOK.COM (2603:1096:400:315::14)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.7; Tue, 29 Dec
 2026 03:30:47 +0000
Received: from OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 ([fe80::c8c9:25cd:8d13:96d6]) by OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 ([fe80::c8c9:25cd:8d13:96d6%4]) with mapi id 15.21.0755.013; Tue, 29 Dec 2026
 03:30:47 +0000
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=selector1 header.d=valinux.co.jp header.i="@valinux.co.jp" header.h="From:Date:Subject:Message-ID:Content-Type:MIME-Version:x-ms-exchange-senderadcheck"
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=CsXZO73tWxrqWoH9LhADVMYx1WMYVDcoKirYOMaYnR0rpx8woDPlxTtm5rtRX7pfzjkaufCzhZ4GaXFvuuPVUzJM5kY7GK9a9+wznt3Ufx1OWhZ3kcTFW45ITZGLN0nI+AX5qLZk5luxS8QsnBt7mzgJTvM8PM/c3r30fGrC2TRCdik9Q16qS21gYM32Db5XpO5i1MVHUDPjWmwGOBD14+xNhHmSWkVJBS5C62+X6piRElOU8wLFPwCiwvF15zvtmNEFfKR25dZOY2C6rNZzU4GOw1Y/ITWPA+KZYtzhncDwbKJ431qWFErU0VI+Tt+JkzlhLuTmhvmUE9E1sRoYOA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=8a8Ajm+XDd1lbh6135a1pU53afRQd71bqu/cCaGr5X4=;
 b=ebtDwyaWsGMr9sx7ZnAOWvn7O65g2hrhOZAMTaTianNSW/Fu21n3z/r4OlfZyIPylbalcBZ058WDbjK250SNNPv96BGKHWcE0b0smvXnv3K/tTljdO1vxXQjiIzPRwgmuJzQo1SJCMPYTamWAgNFSOYD8YI5Tvt6Jq98yv962mR0GWkTNeh5y+Wxhd/1bT7m4Ug3xNT/JD8vDFZMy3geXmly/JeuQCS5mGbqel7yUeB2uD75ZTrk6pzkFRblKYTh8YN/FuK6SL7SrxjBaOBs3nxL9TqQBukJxHn9OLgDRui5fTfkfapQmJvWM2fCHOHyBKnQNVQCw7Nlaa0Ij10Y9g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=valinux.co.jp; dmarc=pass action=none
 header.from=valinux.co.jp; dkim=pass header.d=valinux.co.jp; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=valinux.co.jp;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=8a8Ajm+XDd1lbh6135a1pU53afRQd71bqu/cCaGr5X4=;
 b=KXIKAfTajLwmC66uJjzEswmaty9dSqrpUehnie6G7fIzxhof6UeFAQP8/6H0tMJucVfJtqs5fsDhEKNo1sJa5tibCM0cP/QLO//fjnbfQUo8J+Y7wp47n3v+EzqEzExVsMQTyEvlYu2VyNcTN59doL9r2k/gyPetZBH2pH7u7/k=
From: Hirokazu Takahashi <taka@valinux.co.jp>
To: Stefano Stabellini <sstabellini@kernel.org>
CC: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>,
	"michal.orzel@amd.com" <michal.orzel@amd.com>, "jbeulich@suse.com"
	<jbeulich@suse.com>, Julien Grall <julien@xen.org>, Bertrand Marquis
	<bertrand.marquis@arm.com>, Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>,
	Andrew Cooper <andrew.cooper3@citrix.com>, Anthony PERARD
	<anthony.perard@vates.tech>, Jan Beulich <jan@xenproject.org>,
	=?iso-8859-1?Q?Roger_Pau_Monn=E9?= <roger.pau@amd.com>, Teddy Astie
	<teddy.astie@vates.tech>, Dario Faggioli <dfaggioli@suse.com>, Juergen Gross
	<jgross@suse.com>, George Dunlap <gwd@xenproject.org>
Subject: RE: [PATCH v4 19/30] xen/sched: enable dom0_nodes=relaxed option for
 ARM
Thread-Topic: [PATCH v4 19/30] xen/sched: enable dom0_nodes=relaxed option for
 ARM
Thread-Index: AQHdkT2Hl2hUY+4oZ0OQIBKFDgnRWLdpyPyAgAmeEYA=
Date: Tue, 29 Dec 2026 03:30:47 +0000
Message-ID:
 <OS9P286MB72228D77BA2FDB6923F025238221A@OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM>
References: <20261221112107.338468-1-taka@valinux.co.jp>
 <20261221112107.338468-20-taka@valinux.co.jp>
 <a1d78873-78df-c75c-7d44-1fb742af06cf@kernel.org>
In-Reply-To: <a1d78873-78df-c75c-7d44-1fb742af06cf@kernel.org>
Accept-Language: ja-JP, en-US
Content-Language: ja-JP
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=valinux.co.jp;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: OS9P286MB7222:EE_|TY3P286MB2981:EE_
x-ms-office365-filtering-correlation-id: def6f53b-a547-4683-4855-08df655c20f3
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|261223233116899003|23010399003|1800799024|366016|376014|7416014|18002099003|22082099003|38070700021|10067099003|261026121527099003|4143699003|56012099006;
x-microsoft-antispam-message-info:
 JJl29L6u7vgICWuEfJe7yqJXarvDkkmvkDVC+92gz+4Korw2vEtxXY1Jq2ebUB8fwU/L0/G8tCMrEb+NxlH0loprlbcEvupG0oVhkVppt+K3YtqqN7h2jXEORKf9FIXr4KhAIF+oYM1SIejZ/YfNtBlqTEzbC0+mOqXq0R1Ifc9r7JlnX1NiPh5J3r/QxOBmnUpgZgg2Jimfwzo2q5tfuH9rcrfGVIdbjP1SApURm5Nt+iUvQkcHyxlqZxXgwVPTDmW9xiQxHT3jlO/HoAvSWLtqiY87JuwxL0sZ3szUMItewRTH8UWaaCcongJw+t/MEAXVHTCxpFfu/7Cp/pXZs7tkQjfpLlCTgslGsIbb1mU4KUhG0vG6Px1eyGps82clJxXKoC6xDUfvpXKYhf2klhPj4ban4BFoCIDHEHBfqo0Ciy3+gqh/jisGufXuUPGCkf8jwF8o9BGrIIcMCzDmuAvsIsLXPaF/nto+UPx6GaG/TjZoHfeHKE3eDSPTnmJ4CixDy2NE9PrJ03GmLw993w0X8jKHzsPcLrNJsW55cwiO5d0XvkUXeEqS/OBaUfjAzf7AfT5a7ijI1P1AuU5Wb+hN3j54kQ5hrtQXcyJtCLm6ZW+bYdA1XEgD5Xuc/vfUIiWp7r3R6IG/JgYpg7ayXCaNOiRX7d1lYyHkkqnaV5c8jzq3+i5AgujO/L1Y0klBs4OW5FScKZyYl518pkr5kyW6akiAla0tKZHaHiiKSo8=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:ja;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(261223233116899003)(23010399003)(1800799024)(366016)(376014)(7416014)(18002099003)(22082099003)(38070700021)(10067099003)(261026121527099003)(4143699003)(56012099006);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?Z0DN+CGQ8Azx+z7wcNZchnSWzZm2a1vsPCzkuDRA/yBWN3NoWY8U+fnOz9?=
 =?iso-8859-1?Q?gfmvUH7l7ZDX/4PU6rmkfMeAXmNlaWBxRWmeWDQclllfeksy3iXxjycIF9?=
 =?iso-8859-1?Q?b0IFpg+dH4r8KHxfmgVw0vHlEI6YCclbAfvzNZ/z/VAjqJ/cl/GixA9aQc?=
 =?iso-8859-1?Q?M4Rs2NS3/vH3VrYQ05cGOgA2tWPP+0jaWoc9d86q6H4vP7h75G7FsByj7n?=
 =?iso-8859-1?Q?JG451Ys2QWMb8BNdFz4wVkeA31/p3QTCou04KqScXIPgsQFgD83N/zaYZO?=
 =?iso-8859-1?Q?uCj/0yySpL40tXSY0gFJrYHRzWR3qvkE/WhPJbVznM8eqy9Ry843edmt6/?=
 =?iso-8859-1?Q?dQnWKwLgff3e1SNgLDf4/JutonWuD9cU59BDB0uENZo+Cs0SzobjfL2OGl?=
 =?iso-8859-1?Q?EZgX8DlLlyIm0wbzOwyzeuLN3XW51t9A9HMouZtYdDoPZfmbZ4j0PU7r86?=
 =?iso-8859-1?Q?0cPOrzRvvSqjiNeyuEpuMaIWwGkHIpIz3tM7xBoZlHR6gNFb8N/hGSI61+?=
 =?iso-8859-1?Q?8hUc6eCC7aHzAQ/mUSyV+6Erv56f6IEoF2zqow1EhYpkc3N/TvGqQWaRlU?=
 =?iso-8859-1?Q?oJ7ansv1RsGtPbDKkvmlF0CAFvegAXIWaioWarin35RFZEPYDFgl+HeJSM?=
 =?iso-8859-1?Q?cJ0Hl0vw7tsfLjDs3xonsndMCom8Wzl89Uok44luDUH5djxWXf21oWiZ7O?=
 =?iso-8859-1?Q?mlX3UR5ifzdtoeLkyuJyDway6wP+UJEizF/UsJmK9OGwRJC2RbcjvMk19Z?=
 =?iso-8859-1?Q?4t1DnBf2u8iuDpSJx80XDEfIYkJ8DwNZPewqsCyIVDGZ36j5hAWjFRsbZZ?=
 =?iso-8859-1?Q?8KuYcv1URq0a0grwJ+ad62XV93kRQrNqBe/y16/zggwAXlsebmfjU+HNnM?=
 =?iso-8859-1?Q?A5xoHa+EC/y+xmosL1FXW5qq03mlBmAvYNTREjnBB4HLLV4kfMIRr00Imy?=
 =?iso-8859-1?Q?1e9WXr76Hw3UQc41denrPdvtg1QNpFZfE9kgHUH0Jfbbc3OApOzMSVu1Bz?=
 =?iso-8859-1?Q?jtPEGc/LjXIxQOuu8CLyeifnFVJf2hoWIx5KqoFbUt0cpZPkEDnWKDOlli?=
 =?iso-8859-1?Q?D5Yl1Xb5DKRbGqFwf6BQg7u/YnYu+NQ3cnG1k0FRTfP1Y8X07opRzTzUxd?=
 =?iso-8859-1?Q?GC/hOk3r3u9eRx+NrbOAqwQD0vaIp9MsHgdal5qQZKAcvCtnRwmzZYfjUi?=
 =?iso-8859-1?Q?7MI4AFYn2DLoeTnSV0VSdz/fVBVtP7JxaXKg2AbWaXCzm/rMkvqESEpcIR?=
 =?iso-8859-1?Q?4qTTI3hSiqAgoKa6GbL6C2YEtQf626SK+xTVNqExLZ3reKa9re18fYG+AR?=
 =?iso-8859-1?Q?U+KVwNJd3W8Djmxv1eZOb+dFirY5Dz1H4wq9VTh1C5Iww92iJC08Y6+H78?=
 =?iso-8859-1?Q?D9z7I3+k9gDcf3KLdDubw2tnxi5GaLOf//2QezOOS83IQrv2vSOzsxwRjg?=
 =?iso-8859-1?Q?lofQm5IMy5BtGJISsAXgPyGLZ8SuHNUO5bLv5/0sZM682c3YRKrgaNZ87w?=
 =?iso-8859-1?Q?ze9vDGfl1UW9xbeHfyq1adD/oHsOwS7HGSUujT0z355fdBSR/v+4qL48TB?=
 =?iso-8859-1?Q?Eg2dHSG/alu4yJGchgu4YTFBwhjH8kbZXGXAXxq1vWUDpIg/2EfHViMTYH?=
 =?iso-8859-1?Q?chumrC88KhlT9DHrh6jRLyTY5ZdxWUDz7gkaVf3Jr1XSQi9AEc1SbTYCS0?=
 =?iso-8859-1?Q?yfB87RFUv2SFtyaPKoZDvvu8hDoemJfOZqxBB4RYlu00hxbZmdJZ4tMkuL?=
 =?iso-8859-1?Q?banudWgWSDxl9AGOchIZ9qNvw8hDOwQtT/Zs7XhsgUySuq?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: valinux.co.jp
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: def6f53b-a547-4683-4855-08df655c20f3
X-MS-Exchange-CrossTenant-originalarrivaltime: 29 Dec 2026 03:30:47.4041
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 7a57bee8-f73d-4c5f-a4f7-d72c91c8c111
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 49IRCrCBD+seX+LnHbbh6NhZhAybOgA5D2I8WtZsn1wlgF0u4RUfUakiGrY5zZKxFDF7AHDrdWT585bX6b8Yog==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TY3P286MB2981
X-purgate-ID: tlsNG-bad1c0/1798515053-BE4DB034-BFB6C3FC/0/0
X-purgate-type: clean
X-purgate-size: 574
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Stefano,

> > @@ -2205,6 +2205,13 @@ void __init create_dom0(void)
> >      dom0->node_affinity =3D dom0_nodes;
> >      dom0->auto_node_affinity =3D false;
> >
> > +    for_each_node_mask(node, dom0_nodes)
> > +        cpumask_or(&dom0_cpus, &dom0_cpus, &node_to_cpumask(node));
> > +
> > +    cpumask_and(&dom0_cpus, &dom0_cpus, &cpu_online_map);
> > +    if ( cpumask_empty(&dom0_cpus) )
> > +        cpumask_copy(&dom0_cpus, &cpu_online_map);
>=20
> Please use cpupool_valid_cpus(cpupool0) here, as x86 does.

Okay.

Thank you,
Hirokazu Takahashi.

