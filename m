Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 716EE606A333
	for <xen-devel@archiver.kernel.org>; Wed, 23 Dec 2026 02:51:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=valinux.co.jp header.i=@valinux.co.jp header.a=rsa-sha256 header.s=selector1 header.b=o7tQovbk
Received: from list by lists.xenproject.org with outflank-mailman.1546015.1721108 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgCRV-0007zB-Un; Wed, 23 Dec 2026 02:51:05 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1546015.1721108; Wed, 23 Dec 2026 02:51:05 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgCRV-0007z4-SC; Wed, 23 Dec 2026 02:51:05 +0000
Received: by outflank-mailman (input) for mailman id 1546015;
 Wed, 23 Dec 2026 02:51:04 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <taka@valinux.co.jp>) id 1xgCRT-0007ys-Mp
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 02:51:04 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xgCRT-00Az5q-3Z
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 03:51:03 +0100
Received: from [10.42.69.7] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <taka@valinux.co.jp>)
 id 6b2b36f1-e002-0a2a0a5209dd-0a2a4507c9ca-12
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 03:51:01 +0100
Received: from [52.101.228.119]
 (helo=OS0P286CU011.outbound.protection.outlook.com)
 by tlsNG-ef75cf.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <taka@valinux.co.jp>)
 id 6b2b3713-b4ea-0a2a45070019-3465e477b8e3-3
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 03:51:01 +0100
Received: from OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM (2603:1096:604:458::18)
 by TYYP286MB4251.JPNP286.PROD.OUTLOOK.COM (2603:1096:405:109::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Wed, 23 Dec
 2026 02:50:56 +0000
Received: from OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 ([fe80::c8c9:25cd:8d13:96d6]) by OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 ([fe80::c8c9:25cd:8d13:96d6%4]) with mapi id 15.21.0731.009; Wed, 23 Dec 2026
 02:50:56 +0000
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
 b=RGLM6yzB0rBpoosoLOTWbWXu0GZoEjwMJN3tF7nrCm215P1CMyyQt5+dNj2BP1uhzuPCeLNlRn80OgOXx78XUJJRfQNIK/9wF2dNu+jNwPR8JyN2Mm1kqaoh9cEdtphfEPMfXWhugicPZN47eMtJSyb9GTh0TRl1vjvS7yg8HlYQ5g0LWEv9Ju7kASTFEdnfyJJNTjO5D4B/ub166F1+yS2nxPP9Gr7rqqLL68B9TEYB+FuEhjJoKuoDGxg4x7wRFCuvVI6KekLK8B93q7HRhXRqVR9U4cQtiyny+TJAIy8/xK8FQxtHvYoaRMaO6EX0uVNQxFPUOwWDy6mRrkUFdQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=UmDTzWl0uzQIMMnYeWSdADJSvw1SjALeWGNJcnYYL0M=;
 b=hvHfdQjOPIHS/9nPoGevJDFUs00rrYz+TofmkWOHORn3579mAIuRzKyXY7rAzDMozWI3EXqSACeiRL+i3Z9kJlwLac1oLn4WgQsm+1KdzMgdKRarOIlYhNZsXW6pN6Xr/0/FzQhhNFGlk6lyV9/GNq9k2sHMxcOLizhO/k+Yb0oFMnUwfURT8QPVQ+VegJZWK1PLnym3TfV3e5F0mW98eH6HW7doQRnm/X0Pra+JFY/szGWpR4+lKMZQhB/wYilKn0uAHxvqYUHVk4zb4Qr1+N/5Hbw+u0sMvXTHj9QIWTd6MHq/fMDY8l7ygXuDs5MfYgJ8oIXsJR6Q2mvPsiKfrw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=valinux.co.jp; dmarc=pass action=none
 header.from=valinux.co.jp; dkim=pass header.d=valinux.co.jp; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=valinux.co.jp;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=UmDTzWl0uzQIMMnYeWSdADJSvw1SjALeWGNJcnYYL0M=;
 b=o7tQovbkLsTOXKnC15l1PV1crjw2UoPcpXv620cvhXDCSAe7Whp2srT2bW1/bKFe5kpVGRck1G/pxv7w9N45Q+f0EJ9qWyEeTdn7SdI9PesZKVEIAsbiFQ99ZJQtfkVo6Bs4A2pKMPefYtfrxPSstppRczIJwmMUmQXTcgy3V8c=
From: Hirokazu Takahashi <taka@valinux.co.jp>
To: Stefano Stabellini <sstabellini@kernel.org>
CC: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>,
	"michal.orzel@amd.com" <michal.orzel@amd.com>, "jbeulich@suse.com"
	<jbeulich@suse.com>, Julien Grall <julien@xen.org>, Bertrand Marquis
	<bertrand.marquis@arm.com>, Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>,
	Andrew Cooper <andrew.cooper3@citrix.com>, Anthony PERARD
	<anthony.perard@vates.tech>, Jan Beulich <jan@xenproject.org>,
	=?iso-8859-1?Q?Roger_Pau_Monn=E9?= <roger.pau@amd.com>, Teddy Astie
	<teddy.astie@vates.tech>
Subject: RE: [PATCH v4 01/30] xen/arm: Introduce minimal NUMA helper functions
Thread-Topic: [PATCH v4 01/30] xen/arm: Introduce minimal NUMA helper
 functions
Thread-Index: AQHdkT1tur/dAwyMkUyLoUewd4C3ZrdptagAgAA3WOA=
Date: Wed, 23 Dec 2026 02:50:56 +0000
Message-ID:
 <OS9P286MB72220DD887690AA8E414D7D68227A@OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM>
References: <20261221112107.338468-1-taka@valinux.co.jp>
 <20261221112107.338468-2-taka@valinux.co.jp>
 <d5ff4136-b949-1b97-3e92-ee2c780d9235@kernel.org>
In-Reply-To: <d5ff4136-b949-1b97-3e92-ee2c780d9235@kernel.org>
Accept-Language: ja-JP, en-US
Content-Language: ja-JP
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=valinux.co.jp;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: OS9P286MB7222:EE_|TYYP286MB4251:EE_
x-ms-office365-filtering-correlation-id: 805808af-b066-4e52-14ce-08df609f9121
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|7416014|376014|1800799024|366016|23010399003|22082099003|18002099003|10067099003|38070700021|261026121527099003|261022105027099003|261026140227099003|261028144727099003|56012099006|4143699003;
x-microsoft-antispam-message-info:
 8CMZ4jQBrq/oO/LyJG+pXtqWi0AfYUdEZ9nqoXysa7U3kpGoArMd4oFnWoSPnoI3WIcCSpMeKfLCU+utsnRRTjtIYPHF/NMOfmnDKJFPBXLyKnXU39IqDx/84B+avBukXzY9nQbr68SOlh3QujbhiXSLfUUt03MhvXNRnMde3MRG8ZvaMY7u7+LCcUVgsKy4wT1k24+0kZ13KSnZOD0TRDiQ5jE0crvIr4doGF2h2ZB/59LjVIZRU17o5ZMLvEc/IOThcKeNJE2B+eqerUb6hhuyJLdlkuZB68qrniFC3WWoD18Q+lkFuzC1C5lHju/CEdX09zKvfdR8JjwbE3d4+JMJLhAOTX/NEbbW+mLAT47/4XJ9e9jmP33wSPs5G7MEGAgw+gL1DxCTXm9XBR/UYtF6DPnkVXv4giDYG4gTQBgdHoOZ0AXZyyIG8EgQH79KAk0UeSdYNqitTSSGQmKAG6LfAAW0IDnoY/H3qjxI4DJS8VoAyjOrgYYK/m+RoEJhz+POIHWavEmKrzfBICoQzCDWCgvSSYgxLmWjZpOXRz6eBZYdycn8KN96cdDV365Soh+uMcT1lsgwk4V5GIfyHZKDqNrMnZ6QKSEgLKBmmus4nCBJNQ+SoTMV+RLzdk+kj0GVe2Aud5BCKY9jDzvQvm7hT6wrmiaF1BAjms0BP5tL6ng1lO2z0WMzfHRQMjUwuOE0ibTO+N3DhMxj4WJvM10QrvA/iG/hOO4maH7IRL8=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:ja;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(1800799024)(366016)(23010399003)(22082099003)(18002099003)(10067099003)(38070700021)(261026121527099003)(261022105027099003)(261026140227099003)(261028144727099003)(56012099006)(4143699003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?YV7hQ/cGQ5KX48rPSkik9dAwk14N8e9gzNP6gE0iWVciUtP1003kDgRm4+?=
 =?iso-8859-1?Q?2KCL3KrS63iccBDS1lCAoY2/l0BUNMkg4iSF16bcLUJFnjUwFFez7TEFH0?=
 =?iso-8859-1?Q?Msof1/fc6cZkZWHE1U8j01NkH4h6Lx7gQkunyxOy1z6QVqLJ0i7MUqNxly?=
 =?iso-8859-1?Q?tJVQiuMk45XVAK0vm5wu1w9qHlsZfEyRmJdcrXc3ekdi6eFfhfNh0suYfH?=
 =?iso-8859-1?Q?b15wl88qa/l5lyESbGH2zxLV/tqc4xe9dg/bgbQO7mTmhyoQ4i4RrgVWn9?=
 =?iso-8859-1?Q?M4jVdE9vf5MmsUaoo71BGGH30BOjhekYHPwhn8IPRz3naNb8K2vw8ui3FU?=
 =?iso-8859-1?Q?gV1Q0Jx4ogHK3h+y4/HdThXhuX9j8XPcr/VHsIDhCOcMH2NkUYJPjoE4vQ?=
 =?iso-8859-1?Q?G0uqQMfaS3PgALDRx6CAcVCimNwVs05ntugkVc+aV6CklUOrJkg+EgqvKc?=
 =?iso-8859-1?Q?+gqzJh6sNG4ipR+aLTpJSm+kTJ89ly84l7ASuhKROx0TuEpjeHQoKVdi8X?=
 =?iso-8859-1?Q?eiknyFWwOOXeetcOBEvkiHkwY3Mv6SbFFhsEU/98ozZD3r0W+pjeo1iCSS?=
 =?iso-8859-1?Q?Gc5gzGg/p2CaF4KYQbK9OgqDCOD0FAZbL/Ut/YJ0bktUjDFNPcL642pr3N?=
 =?iso-8859-1?Q?imABLjd2A5MAKe0OQSi3cG+8yR97+xU7PhzDoJ0RX8yzh17x7FKz0gDaX9?=
 =?iso-8859-1?Q?LheDEOUtCilDooP2rf1kc2oR5Iurtd25sS36z3RVR7HRPqwGlvbCGa3DHW?=
 =?iso-8859-1?Q?TGNp92vW/jdD/wHM1IaHnN3UrHl7q/5ATTP4ILGp2TYJXmihGKyquYjg6d?=
 =?iso-8859-1?Q?vNlAgC7YQE8X2luiLOZA/VEKBzaVraJ8LFaC3Bx4q1ou433zBXrBcmm5QU?=
 =?iso-8859-1?Q?KldZWihnujEn+eZuT7fYzdzRrF6gyuFDczsynB/rTpqO4c38pya4Lbkqjn?=
 =?iso-8859-1?Q?ISLo+N/73nfVfOvZfgp2f8iJ0k84oGkuvwE62lxYLkXqqKGybLHAP/A6UB?=
 =?iso-8859-1?Q?X+ekW4Ps1IBb/Vwsl3XSB6VMlngH02OEQadGQxbQwUyi1HL83+t8xtbqmJ?=
 =?iso-8859-1?Q?aihl4DFTfzTlAihhv9l7m4zISuwTa8PvTuAk5Rd8wjRBwMx97F+xxEQqaM?=
 =?iso-8859-1?Q?IRPQV8B65I+FL1VAdKyykaEt1Q8R5a3jb55/5GbgC+boYJWk0JbMgX+Xxt?=
 =?iso-8859-1?Q?s6g4GyNMVewhDPzGYLTcHoVQ1LDT6wnn+8Fi1EyjU1g9o/2TyIWUN1kOB6?=
 =?iso-8859-1?Q?qVhPZIxlymXtJyfF+utDk5YAP8imDiHCRlwGO7zZsd+JvrY8qGA15Fcp8F?=
 =?iso-8859-1?Q?XoWUByIIgSv1CU4wYccrM8D4DwBCsMtKSRMyDRnSz8A+R8ZftQfPNCXzbo?=
 =?iso-8859-1?Q?49N2BEFPZbFy9TV4gHfGBuIiL/M+LPY+Pi5duR0J41URKaMMNw0oD4zqhO?=
 =?iso-8859-1?Q?zIzry4aaUMVWxHbPSKBUYTv1xp8tFqWDWh9OpiEPqRmyWlEzqlB6bVIoW3?=
 =?iso-8859-1?Q?FWoJ5O75AVhSyXRG+3i/3+h9vknBFBOWilht/aLtH7gUQYSEy2pIH+S32l?=
 =?iso-8859-1?Q?ncJ/vsYTdmXDY6hXCeiGuwyM4lOpFEaosQ9f0rwD5pCb9JQbom8QG6ltTG?=
 =?iso-8859-1?Q?/9/NdtGm2/xKTaQftfiWNZDw9KtH/z0+bZCSyd8dozZqgrbKUfF9HNe2pV?=
 =?iso-8859-1?Q?8I/197tTkf1B/K2VV4ObsMv5fqgn5UmsRJJRaKLUIUlwSJYcHABgByJh77?=
 =?iso-8859-1?Q?IqNirBNMGPdaJsutY3i/7UhvpUPX2pNMasFtUMG8DTyeh6?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: valinux.co.jp
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: 805808af-b066-4e52-14ce-08df609f9121
X-MS-Exchange-CrossTenant-originalarrivaltime: 23 Dec 2026 02:50:56.0810
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 7a57bee8-f73d-4c5f-a4f7-d72c91c8c111
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: c/ImHiF41Uz5pz0BuFGURPGvnC0nTvhpz0bBgaPp1JBovEUYNe1r1uUxPGv/X4m0lVkhO2s9LNQdTHQtvoSCow==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYYP286MB4251
X-purgate-ID: tlsNG-ef75cf/1797994261-356C2AE4-0A4DD461/0/0
X-purgate-type: clean
X-purgate-size: 1323
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Stefano,

Thank you for the review.

> > +bool arch_numa_disabled(void)
> > +{
> > +    return false;
> > +}
> > +
> > +unsigned int numa_node_to_arch_nid(nodeid_t n)
> > +{
> > +    return numa_node_to_dt_nid(n);
> > +}
> > +
> > +uint8_t __node_distance(nodeid_t a, nodeid_t b)
> > +{
> > +    return 10;  /* temporary */
> > +}
> > +
> > +int __init arch_numa_setup(const char *opt)
> > +{
> > +    /* parse "numa=3D" option */
> > +    return 0;
> > +}
> > +
> > +bool __init arch_numa_unavailable(void)
> > +{
> > +    return false;
> > +}
> > +
> > +void __init numa_fw_bad(void)
> > +{
> > +    printk(KERN_ERR "%s NUMA info is broken\n", numa_fw_nid_name);
> > +}
>=20
> numa_fw_bad() only prints a message: NUMA stays enabled, and the rest
> of the series keeps using the firmware data it has just reported as
> as bad. On x86 it disables NUMA, please do the same here, e.g.:

Okay, I will fix it.
=20
> static bool __ro_after_init numa_fw_broken;
>=20
> bool arch_numa_disabled(void)
> {
>     return numa_fw_broken;
> }
>=20
> bool __init arch_numa_unavailable(void)
> {
>     return numa_fw_broken;
> }
>=20
> void __init numa_fw_bad(void)
> {
>     printk(KERN_ERR "%s NUMA info is broken\n", numa_fw_nid_name);
>     numa_fw_broken =3D true;
> }


