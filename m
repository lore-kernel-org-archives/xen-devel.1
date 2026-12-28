Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1A9E606A31F
	for <xen-devel@archiver.kernel.org>; Mon, 28 Dec 2026 06:10:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=citrix.com header.i=@citrix.com header.a=rsa-sha256 header.s=selector1 header.b=LeSKi9nl
Received: from list by lists.xenproject.org with outflank-mailman.1551546.1723268 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xi3vL-0001Cp-M4; Mon, 28 Dec 2026 06:09:35 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1551546.1723268; Mon, 28 Dec 2026 06:09:35 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xi3vL-0001Ci-JW; Mon, 28 Dec 2026 06:09:35 +0000
Received: by outflank-mailman (input) for mailman id 1551546;
 Mon, 28 Dec 2026 06:09:35 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <chunjie.zhu@citrix.com>) id 1xi3vL-0001Cc-36
 for xen-devel@lists.xenproject.org; Mon, 28 Dec 2026 06:09:35 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xi3vK-00BAyD-GD
 for xen-devel@lists.xenproject.org; Mon, 28 Dec 2026 07:09:34 +0100
Received: from [10.42.69.7] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <chunjie.zhu@citrix.com>)
 id 6b31fcf9-8faa-0a2a0a5109dd-0a2a4507ca56-28
 for <xen-devel@lists.xenproject.org>; Mon, 28 Dec 2026 07:09:34 +0100
Received: from [40.93.198.68]
 (helo=CY7PR03CU001.outbound.protection.outlook.com)
 by tlsNG-ef75cf.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <chunjie.zhu@citrix.com>)
 id 6b31fd1c-b4ea-0a2a45070019-285dc6445a6e-3
 for <xen-devel@lists.xenproject.org>; Mon, 28 Dec 2026 07:09:34 +0100
Received: from LVXPR03MB989161.namprd03.prod.outlook.com
 (2603:10b6:408:37e::6) by DS1PR03MB7846.namprd03.prod.outlook.com
 (2603:10b6:8:21a::8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 06:09:30 +0000
Received: from LVXPR03MB989161.namprd03.prod.outlook.com
 ([fe80::f728:f8a9:4e0c:d902]) by LVXPR03MB989161.namprd03.prod.outlook.com
 ([fe80::f728:f8a9:4e0c:d902%5]) with mapi id 15.21.0755.013; Mon, 28 Dec 2026
 06:09:30 +0000
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=selector1 header.d=citrix.com header.i="@citrix.com" header.h="From:Date:Subject:Message-Id:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck"
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=fKi2Sun/541h3W2YlCM3o+xNRdw7gKRDTnUFUAJ3UK8h9W6V+jujWSVy7jVjTt/gvG9w9TBCu+kMB7SrIw8gVao7Jb5hkQqZk1Nbmknu0oEvxoQGyOTI6RaUJWsCDT2WEygT0hgjqz4BQ5td1oVUmmv/dfWJ+5GuAn3x03P/aUSiXY5WnnW9Ctf4wWaN8yk7I+a/XutCV4jdcvFyfOGBnYRYQPzIuEg149bxw9w/CyLozHHkHlawyRLkEgizGxFtSQQyB3epLc8UCsfVbuUFFxzGwzDbUnhUwMHB29ilpA8ixxwmvOHwGwhqg4Kv5GMkVkO6kRp9tL/T6yf3Zrb/Kw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+ws5m3S4XFjRoCOkj8V4wpaA05GDSZygTgZUAAkVG+o=;
 b=SHCkXnwmZ/IWVCVvYvztZ5AvCUtLuoiQMYUMAxPEodmO3BhfUItOWri6Yx4Hxcj1n3qRYu/651G3RYs9urKEAkkmAdKKRdVLkeOXESj0H82OWEJ1GnSFO/rMkvDT7iEoMoD/GAD23ePTcwKKokIeN4nxegMvwH6jXeuXPWaxR9tx0B9pwEIf1hyShWR6Hp4BJ/M3s01cc6glyX42Ip6riiPqGhkciJD2PUYcG6RY44hVjdqRYeMmVW+/Mg3thb+JzzptXDzWmnRTNGKxBfTmvwbLyc9gavcTk4A4aYqQAzAlnd6OMl+TgsYxnVafGn0YDuwSqpRqlygPYiZWj5t14w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=citrix.com; dmarc=pass action=none header.from=citrix.com;
 dkim=pass header.d=citrix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=citrix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=+ws5m3S4XFjRoCOkj8V4wpaA05GDSZygTgZUAAkVG+o=;
 b=LeSKi9nl8GwHsBdgHsHCND4k/OOf7MMp2bxpZkbttlTdVvqPbJHmCAPnXbDGgVLMLXAAL3BMZGaJoLhusBXkGjGTp0LXfZpkulC6Jg79LRYa8S4t84eJvSV3mke5FyiVzAPhkLjG6lpIZKDymZD6hnLUE9XSihozvn1QpPTyUf0=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=citrix.com;
From: chunjie.zhu@citrix.com
To: andrew.cooper3@citrix.com
Cc: jan@xenproject.org,
	jbeulich@suse.com,
	roger@xenproject.org,
	teddy.astie@vates.tech,
	xen-devel@lists.xenproject.org,
	Chunjie Zhu <chunjie.zhu@citrix.com>
Subject: Re: [PATCH v2 3/3] x86/i387: Rework fpu_fxrstor() given a newer toolchain baseline
Date: Mon, 28 Dec 2026 14:09:14 +0800
Message-Id: <20261228060914.12576-1-chunjie.zhu@citrix.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261222222913.99730-4-andrew.cooper3@citrix.com>
References: <20261222222913.99730-1-andrew.cooper3@citrix.com> <20261222222913.99730-4-andrew.cooper3@citrix.com>
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain
X-ClientProxiedBy: TPYP295CA0018.TWNP295.PROD.OUTLOOK.COM
 (2603:1096:7d0:a::19) To LVXPR03MB989161.namprd03.prod.outlook.com
 (2603:10b6:408:37e::6)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LVXPR03MB989161:EE_|DS1PR03MB7846:EE_
X-MS-Office365-Filtering-Correlation-Id: 00c4ddc9-7e00-438b-b8d6-08df64a92286
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|261223233116899003|23010399003|366016|1800799024|11063799006|4143699003|56012099006|18002099003|22082099003|261022105027099003|261028144727099003|261026121527099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	SQUC+nEWvJzMCH3UNcOnIVjljTtyExLUyiVvUv1zHBfJSPI/20YKOvSbI+2jt99bzY0i86u72fqSfdQGIYwBKs3oH0d6vNt82SK6IHJ40OVqy3EhpWjr8AtfhFPgbRWe0AEv1RvzxFtb2P22s5wyPWJdcI4XULVF8gFn9rpdPZBIL498rcd/jV+JpD5H15sNKAaNMSrfuGBNP7oh2OP7rk2w8W9YdWzRuhKP+OkKrIKVXhoTWv/NDK7koJanAhkrwvZWIVzRXKYzwKI/MvGASqIE5b134LOBSjH2OOTRTPZEkWBjn+1qcY705cwtr3LVtQkETOf5J0/G7aZtzLOQDepebs0HDnYJYNmVerJSv7kdXaCapNrt6PYb/7H3bCESH3B6yaIzyaiAHb8R58UEL7uR89YWvxGboXCDaQ2ST20OjAUf7VwlBCWs5Q9zpyLb+Nz1fKDb+ZF53dW9f3lSkrWDKFLzWosh1fgq+5704mbeiEnI8M/RH03t0nXQZAHjhhCLudE+iG46gcOU/0mfdVm3wDXeDKp9PGfGPqa4r1fmMIM/BiSkrIqvj8bReiiNc0pbBXwWeSxj7PCwwBQcERI7mDgca/M2pwBSR2CtAwSIkhPyf7/iW3y/1Fo6NwuJUd7hYSTBtn+PVNFY13ZJl0zx/5bklRGwf/D4wt8Wpkk=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LVXPR03MB989161.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(261223233116899003)(23010399003)(366016)(1800799024)(11063799006)(4143699003)(56012099006)(18002099003)(22082099003)(261022105027099003)(261028144727099003)(261026121527099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?0sFrWbE6LvHahwk8YzncGcwR/+4lresIUnQUIbyG5qT24wEwL1/8TDJE98Zt?=
 =?us-ascii?Q?mWovxK8AU41fjVfeKBLdARdb9Y+eKBezt8PEEEXxKbwn7+5+QMTOEvC3v/Pe?=
 =?us-ascii?Q?R/VI9K08+Bg541b7biDNXG4xVXtgP7ofmybQmNWVzZcCppm2M0UxG1JJIEr6?=
 =?us-ascii?Q?u1HdcIE2AVd+ZKsneqA8JvUAODyjWDVdwNeLDpUyxiyhs1n5MPxQXLdL8dKp?=
 =?us-ascii?Q?j5m4OcG+8+CVLXvObdxofkMQmiMQjf9cV8IhL7UQtFelgVsQK0Zvz2jirAdT?=
 =?us-ascii?Q?Y3mfim6+XlLtdC9HesWI+yfRez1urbhB6kK5HJ9DjWDmqkOP6LH65RL5PdwP?=
 =?us-ascii?Q?JV6PcyO7NVJahR0IgDlup6J/P5ZzygdMn7//2yJhTd/cwbW84x7KBLK0Dg9v?=
 =?us-ascii?Q?vQBM6exQyMouF4WlKC+tLCVzWGFCiYTRQ/mz5bR2WV04n9Rp/ZH1PIU4GtyM?=
 =?us-ascii?Q?3KTatXy/psgu/OokaceUs0jkSX3ZXtxAzgb5TsxuLEoVlO0QbZLTSodgY8rw?=
 =?us-ascii?Q?oQLmnT5/DkjzA3+muhzn/lHLG1AdG8hfeMDJu26jfGLUaPT5xWOSZIFiiYHr?=
 =?us-ascii?Q?m342o3IaOuF1L8H8aCtaVVaFn2JAvobDz6ER9KheLw5Je5FALszMgK/P46k8?=
 =?us-ascii?Q?6cKXWg0MwMjoxO3CowpF3RYhWUpSq6zu/6cKHEUbMFhr7ZAaeE0Gn4XL4eUu?=
 =?us-ascii?Q?Lg4eNacAsC2tz3Q2PZwRvykDJUc2fqKHlE5wIOuNI8Ii+1RcrWTQzpGkvegq?=
 =?us-ascii?Q?Z6OhwdxfuB2xe/sfhiKO3q+D9mjKumUTnhqph8+FB3Z+XtAbVG1ybHLG1Co8?=
 =?us-ascii?Q?GgRmRGX1c/hhoZgV50SIlasRmOksbykyQPBdeSC4+MuDk+ZuEtAWf8BKpt4g?=
 =?us-ascii?Q?grHyQ1U9ooH8y/Z10VujTGcsklROZZtafBa/HksNt1IU/C/Msyi5HVFAhERh?=
 =?us-ascii?Q?SoMPyLx/dU2BIfL7fB3cwOTzzunEgfjDs2raBTqvTyVgyWqsyRsmmAwb6j6x?=
 =?us-ascii?Q?s7HVFGn0QWi9u4qdfl3JqnBSZVEqVs6eGuGQrrU/OJshqDUCNHpYwB4DpUFU?=
 =?us-ascii?Q?jppJoJYMu0cIxwzEZwdtFNP/GwVmbked1soJOIYrnxiMn5Sp67sfpJP56Q5X?=
 =?us-ascii?Q?9AxlpJKelYgSLWvMlvLFQ0KY2Gib09XqpDXXS4f041LkByJAEiQDd/sfHCf/?=
 =?us-ascii?Q?sUKm1iyrqy36rvsdoJ8UHvlv8cu7bvgFlCSYADGiXURBnM4OjI7J/brCizH0?=
 =?us-ascii?Q?qORTGek9kQ1D7zA5A4e7Tz7/toJe6ypodQ/9l4krj7h9pqcCssOvFpavYwjw?=
 =?us-ascii?Q?e9X1eD7QO1UDI6bBjEA3iO89sohsozmuP4ZlVYSdArRukV446EmSm4Bb2hcE?=
 =?us-ascii?Q?6xXi/R9/iROYBysVYuJYWLkOHOo5puwIeQYI7M6L9lUboppmz7coIfJgQEEJ?=
 =?us-ascii?Q?4MfJJBC4a1BI4P1VV3z6MJaGBiH3MTVsblbav8Fe0fSo2GlhQ5gT9M17UIHQ?=
 =?us-ascii?Q?flelBRpq/q8uNfdN2zbgEBapTrHrJw+riXvMemtW4YlpHXuiSn0CNVL2bRb/?=
 =?us-ascii?Q?5ozYA+cPpby+sRyANm/MF8aKoouAXfiITTI0VoJYO6kQD31Lcc0ZqGHZu18J?=
 =?us-ascii?Q?fm9/+uttFptarf/kBg3EZJNV/K5/BbC1a2p5R6XQoJIYD7mqXt0F/0/btyCV?=
 =?us-ascii?Q?pCbp0WSB/N1qI7LoAdrYx0gA7TKPsnrn8nC+lP36qFhdBXdHJdoDMzvgP+lw?=
 =?us-ascii?Q?WDoP7WFuWw=3D=3D?=
X-OriginatorOrg: citrix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 00c4ddc9-7e00-438b-b8d6-08df64a92286
X-MS-Exchange-CrossTenant-AuthSource: LVXPR03MB989161.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 06:09:30.2437
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 335836de-42ef-43a2-b145-348c2ee9ca5b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: W14+o+C3mEaHXau/8hzn3pocB45vlskhTV1RwtCDtwCmiAdkYqIsZkRscVgcblBp0OVm2tQlIV7IwnGBFNve7g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS1PR03MB7846
X-purgate-ID: tlsNG-ef75cf/1798438174-A44CBAE4-8F1964B5/0/0
X-purgate-type: clean
X-purgate-size: 372
X-Spam-Status: No, score=-14.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Chunjie Zhu <chunjie.zhu@citrix.com>=0D

On 22.12.2026 22:29, Andrew Cooper wrote:=0D
> While FXRSTOR oughtn't to fault on an all-zeros input, avoid a risk of an=
=0D
> infinite loop entirely by using a fixup scheme similar to xrstor(), and=0D
> crashing the domain if we run out of options.=0D
=0D
Reviewed-by: Chunjie Zhu <chunjie.zhu@citrix.com>=0D
=0D

