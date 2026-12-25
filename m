Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A24FF606A31A
	for <xen-devel@archiver.kernel.org>; Fri, 25 Dec 2026 12:53:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=valinux.co.jp header.i=@valinux.co.jp header.a=rsa-sha256 header.s=selector1 header.b=aP3D+Tbr
Received: from list by lists.xenproject.org with outflank-mailman.1549753.1722933 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xh4my-0003J9-OL; Fri, 25 Dec 2026 12:52:52 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1549753.1722933; Fri, 25 Dec 2026 12:52:52 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xh4my-0003J2-Lh; Fri, 25 Dec 2026 12:52:52 +0000
Received: by outflank-mailman (input) for mailman id 1549753;
 Fri, 25 Dec 2026 12:52:50 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <taka@valinux.co.jp>) id 1xh4mv-0003Iw-Fi
 for xen-devel@lists.xenproject.org; Fri, 25 Dec 2026 12:52:50 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xh4mu-00BsRA-Cp
 for xen-devel@lists.xenproject.org; Fri, 25 Dec 2026 13:52:48 +0100
Received: from [10.42.69.1] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <taka@valinux.co.jp>)
 id 6b2e6702-bab6-0a2a0a5309dd-0a2a45019f98-38
 for <xen-devel@lists.xenproject.org>; Fri, 25 Dec 2026 13:52:47 +0100
Received: from [52.101.125.81]
 (helo=TYVP286CU001.outbound.protection.outlook.com)
 by tlsNG-d62444.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <taka@valinux.co.jp>)
 id 6b2e671c-5bcc-0a2a45010019-34657d5181a0-3
 for <xen-devel@lists.xenproject.org>; Fri, 25 Dec 2026 13:52:46 +0100
Received: from OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM (2603:1096:604:458::18)
 by TY6P286MB989876.JPNP286.PROD.OUTLOOK.COM (2603:1096:403:60f::21)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.13; Fri, 25 Dec
 2026 12:52:41 +0000
Received: from OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 ([fe80::c8c9:25cd:8d13:96d6]) by OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 ([fe80::c8c9:25cd:8d13:96d6%4]) with mapi id 15.21.0731.009; Fri, 25 Dec 2026
 12:52:41 +0000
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
 b=AHoIVd8DjS0uFYi6I/3QkUnePRq+Smcxd6GTq7hhd8/WtU4pTg9FD7x+6pa/5MFRbNF2u83mQmyM0T/OobcUa04RW5TjrTkbzubR/UBa9c+g2qH7U/HpRgnpnQyqYcPxrN3ycWzx3S6WbkKGhSZSubTEtGK+bSx1XuQXqRTk/bloS4LT3jbGIFI//DCvLklwHZJ2ZfTMnL1RRnu+XOY1SwtrjyQWqjkHei9a3QmImYJOdKZzt3Vl4Yvb3dyQzxTXe/tMBF/zoZ5nyvIST7aJj8HJuDYJ7vKhllNCHDg6FNiEtCFEOr+Vs+RpVASvt+z0s3Q951A/dUV7nDCHfWAeuw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=K8qx/SorC+MfNhbeaDafnuzIfWhyjHQOQpErvAUcBUs=;
 b=fXuk0m1dd1WjGjIstWWY0nh5BwO29RZGaS48f/1H5yf/NwK8Eu0v1q9awr8z8Uo4LcCaz7Upg/2sQY+zSD4MpY9cKWHOXsajyKkZ1ywBSFGnQNvPCFXlAm6bSurJ+t+6li0r3awR4Zs0Tqy8KOT2b5P77RhUNwKpLyIQP+fszAg1hfP+p1wba0U2oJQ0dwbNN2XgcXHuJAmfIxFgGO7gB/+KxHCLSBjHGjk73MnbqrCnxZdVlgaNHjiYw5vIX3MQAsF9i6kwnMw1yRPcL5zDAecda93uS/G73mIl8QcEWuucMUrfzy6BkK+1X+fDYQDJwaQ5ljNCzqn3+izrSmoxJg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=valinux.co.jp; dmarc=pass action=none
 header.from=valinux.co.jp; dkim=pass header.d=valinux.co.jp; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=valinux.co.jp;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=K8qx/SorC+MfNhbeaDafnuzIfWhyjHQOQpErvAUcBUs=;
 b=aP3D+TbrLMJ4nPvoUmNVQvvUw87u8vUVzTVU56uYLqZ+J6DZa/EqnuBkvyuYdsp+n8yIoDeu9lMGRTKVfviqOIoi8rQU9cwlTojp+rGjZri8zs1FJIkGyhJM3OZ3IcV/zxqFA8O4msCwfLha8SbWMOB3pdhW7Z1NEfX8v79+vzw=
From: Hirokazu Takahashi <taka@valinux.co.jp>
To: Stefano Stabellini <sstabellini@kernel.org>
CC: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>,
	"michal.orzel@amd.com" <michal.orzel@amd.com>, "jbeulich@suse.com"
	<jbeulich@suse.com>, Julien Grall <julien@xen.org>, Bertrand Marquis
	<bertrand.marquis@arm.com>, Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>
Subject: RE: [PATCH v4 14/30] xen/arm: Introduce dom0_nodes boot command
 option
Thread-Topic: [PATCH v4 14/30] xen/arm: Introduce dom0_nodes boot command
 option
Thread-Index: AQHdkT1+cgRAA2Xft0esAsR1Iz+Da7dpwqeAgAP2mYA=
Date: Fri, 25 Dec 2026 12:52:41 +0000
Message-ID:
 <OS9P286MB7222C7309E85AF669B46AF378225A@OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM>
References: <20261221112107.338468-1-taka@valinux.co.jp>
 <20261221112107.338468-15-taka@valinux.co.jp>
 <0310e252-1a07-3750-d92c-c21a7553dafe@kernel.org>
In-Reply-To: <0310e252-1a07-3750-d92c-c21a7553dafe@kernel.org>
Accept-Language: ja-JP, en-US
Content-Language: ja-JP
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=valinux.co.jp;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: OS9P286MB7222:EE_|TY6P286MB989876:EE_
x-ms-office365-filtering-correlation-id: 36ea49c0-01ab-4f03-974e-08df6285f67c
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|261223233116899003|376014|1800799024|366016|23010399003|4143699003|56012099006|3023799007|38070700021|18002099003|22082099003|261026121527099003|261026140227099003|261022105027099003|261028144727099003|10067099003;
x-microsoft-antispam-message-info:
 F8xSvkOT/JxUMLFgZ0AvPTfOzWWunyEfeX3ED8KPfslTMDn9LWVIJooKJ4YvPus4ba/D/F2wgh3ochKIN17xO6SVmBwIWmGL8iS2/Ea1csfVspQdcdwtce1nB9VPVpf1F2vHFNkY17tkUuwniPNImKcNRHYWxvRp7GxYQh2+HKIRqeDwQGDmB5MGp9TpLJCn1H+swWPmAuem/TLepPmf3fWlHazkRVED2Gc6LAnUXMXIIdCVCDi6BKvwak4s6wWTvcZWDpCZvGiHvhU+Fs2RLcxxrHkeFAkHDSiRmjWzqfM2p35D0UYWdtijBKuciJpR2zXAU0IPYw5HkqpdATjbVCktrK6w2P/ZteAZcdOZTHkbvbJIT9cDIbaE3lwaQlp7wAuom+U4Ac2xWpAGM+/ma4Nudp/wLU0R6gNuvmVyUkY6z/eSHDALrNmm+tvtw3U+HtQ5m5qgx70h4gmp4BEm5he08RaTXNucudiSI9xRbXFbh4FXxa2/E9XHgTSOPX9umoDWxSxUSgCX2yQLZwn+zOBmOVDnv0VN01qzxfztBLUEL7c4RUcUudS/EhyJ45g7knzbU570F+ebh/jyOHUnouHwTFmhuPowrFZx1oNsys0j5rGvud3JJ6CcZVMX22b9Ztrx0xibFlLUjt1sjH0FIe0BWjxZ0SeXhnUefNyAso7FdJfHKCdg6ViangDqIFhXdOr2MzYc4qUgbN3KpPabJYw2/QiCZweTr8czOk4kgt4=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(261223233116899003)(376014)(1800799024)(366016)(23010399003)(4143699003)(56012099006)(3023799007)(38070700021)(18002099003)(22082099003)(261026121527099003)(261026140227099003)(261022105027099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?AezlzowiXcILb8tfQHvNjmVaxeEYWdpUPvcQmqg9sCHBXIK2sVzpaYJ8YXLE?=
 =?us-ascii?Q?cXHtPlwA/kC4wl++fNmQVdhHF/KUkhZNvGLtcSEbEUDsbNVYymSMJrNJln1W?=
 =?us-ascii?Q?rQrGnT3Q0qxlVa32dfPb6X/Hn3y8ihehT4nSNBvLebbWMZrpvqwazNBcuCSm?=
 =?us-ascii?Q?U03SphMlW8VZoVGfcvxdlUQ9pB0GywWx66IvjckldwV0OjmBnOZzrqTS/MjI?=
 =?us-ascii?Q?JcwcRK12EeCz0lUI2ZOtuD8vK9V2x4K5tBuU+QTuYI2gVIeRpCojyIQJGbJC?=
 =?us-ascii?Q?b3/l+Qd2+hj8yYjtOn8WYaR5jj7t9TIU2n83DEgyzn1nMX8x6rMPEiB06uCi?=
 =?us-ascii?Q?ZHs0jssTj4cCWKQvy8C6LO3fQ5jcc6Mm0Fdx80TOV7xYGKRLqk1Jl/JmRkXY?=
 =?us-ascii?Q?Qc03Yxpxu8i0XBtRrcBgEdGiYG+Gc0MkzVSZ9h9lab2NhxRRt54sJIT/0oTC?=
 =?us-ascii?Q?tDq7UV+QE5K7+AVB/BJTgdOGe0oPrEpemNLq0g7SdhWb0RWeyTFoJW5yej8X?=
 =?us-ascii?Q?O0BaNtpzj1Zcp4HZ4KbMeMYuE7Afelalz6woJ/jcjiwZK/i8nhZD/J6FAfLX?=
 =?us-ascii?Q?szpYq7nYgXrJ1WyvVgx7i8DolTLlogEt9bGrE2nMn+ZwDFwKzJb/mEL14yWL?=
 =?us-ascii?Q?zk2FR7JipRRj5yrW0mgw85lEOYiqiXnP9LCL8XGvOPnOfif46DDVY1ci99w7?=
 =?us-ascii?Q?/5DtMB0sNxnCfwhJtaGyqR3u93bjTwvLkpzQ+d0kASteBXPiIY3bC8ljTkD7?=
 =?us-ascii?Q?spjh8di7YUf3Fg6ZhZAYoScl80O3heQkid0KlVMw9Jsbbg++aXRQpH+TtwV7?=
 =?us-ascii?Q?FicUUH1t6sbvWDFUFgsFE2yXsdaQPpkIFgW+/MXxH7eBNsdiTaEzPMXeRh9U?=
 =?us-ascii?Q?OedmFCVPooY996ZNFA4N/0YgbfFxb4EZ1a9TSWPg4Zy2hyVvcVCNcRmMxpEm?=
 =?us-ascii?Q?4gTOLp4mR0e8ph5rXXcfTrNdOI121VqBpSbxN2vjzMPCt1cYCjlLz8s7/+CC?=
 =?us-ascii?Q?Gyfuky86FZA6Rv53YPDP7fx0qqT1tWNmPBkiV/h849xbiC/YUYmTAhU1W3UO?=
 =?us-ascii?Q?Q7N0rB2G3jeXPqOoaU3AVjw4vJxIvJGec7LOzMK7WZPaCqyDHXamy8mXf1Ge?=
 =?us-ascii?Q?JiQhVkwgY8LdiJ6dHUmqSqr40+N9Wuqwy3jEjWT5xJBUpQE3xhKY0kZnAAtj?=
 =?us-ascii?Q?wZRypGvpmeFZgpdmCTSr5PngrMpS2NUlGNJX/m0pzbLU2me2KGjahb7TFAw7?=
 =?us-ascii?Q?Rx5NtIkyxhnEwUrhiJN2Q8GE0VxBbQor6vLkaLITf34xdxfnOfRA3ushbqrp?=
 =?us-ascii?Q?qx3gJRQY7DVdxVF754z6zAXNK/WSK4Qxd1AeF98u35mqbIZ7X8T3YNpXJ8nP?=
 =?us-ascii?Q?CFYPJDCFuKHitZfZe7pp/EoJDhCjk/9nvL1a2XU8STYqQMDqCOoPaMjmx8Fm?=
 =?us-ascii?Q?75Lr6xBPfd+QaPCdP5Kw3Cfubpxa6EnBjtgPI5tr6jsbh8Aq7j7QzVyL6iH8?=
 =?us-ascii?Q?rHwBEaeunvadwZzVs1+BikbUMyDX7rx+b0GCBHrduQ1gr541u5bNbs6WySZc?=
 =?us-ascii?Q?auQpHuTfjuDNqHIiiElCHUFkwJC02tg5q5wqAhPPP1a6gRTibV/TkKKG0QZQ?=
 =?us-ascii?Q?5roFWzqRkzyxXGFD8+RSLGujiQ/n/w8GlYwbcFO171URbi+GAlGlHX+OWcJT?=
 =?us-ascii?Q?iq+fp2ZFDAjnbfw7SS49SeE/IdyF5owf6w5ubUY6MQ7uDi1B?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: valinux.co.jp
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: 36ea49c0-01ab-4f03-974e-08df6285f67c
X-MS-Exchange-CrossTenant-originalarrivaltime: 25 Dec 2026 12:52:41.4829
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 7a57bee8-f73d-4c5f-a4f7-d72c91c8c111
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: tqUytgB8cHM5EWA6LvX67lzfef3b2idwFPKjF4KNBSqw/zbQ8P332oedKsvzvJZ9Ratj/MjU/SvZaOdPVJAVpw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TY6P286MB989876
X-purgate-ID: tlsNG-d62444/1798203167-BCCE35FD-8960C0F5/0/0
X-purgate-type: clean
X-purgate-size: 977
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Stefano,

> > @@ -67,6 +69,49 @@ static int __init parse_dom0_mem(const char *s)
> >  }
> >  custom_param("dom0_mem", parse_dom0_mem);
> >
> > +static nodemask_t __initdata dom0_nodes;
> > +bool __initdata dom0_affinity_relaxed;
> > +
> > +#ifdef CONFIG_NUMA
>=20
> With CONFIG_NUMA off (arm64 defconfig), dom0_nodes is defined but its
> only user is compiled out, so -Werror fails with "defined but not used".

I will move the definition of static nodemask_t __initdata dom0_nodes; insi=
de
the #ifdef CONFIG_NUMA block.

> > +    do
> > +    {
> > +        ss =3D strchr(s, ',');
> > +        if ( !ss )
> > +            ss =3D strchr(s, '\0');
> > +
> > +        if ( isdigit(*s) )
> > +        {
> > +            const char *endp;
> > +            unsigned int nid =3D simple_strtoul(s, &endp, 0);
>=20
>  simple_strtoul() returns unsigned long

I will change 'unsigned int nid' to 'unsigned long nid.'

Thank you,
Hirokazu Takahashi.

