Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E281606A320
	for <xen-devel@archiver.kernel.org>; Tue,  1 Dec 2026 18:36:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=citrix.com header.i=@citrix.com header.a=rsa-sha256 header.s=selector1 header.b=rDwTuflq
Received: from list by lists.xenproject.org with outflank-mailman.1509036.1701838 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYShh-0000NQ-IW; Tue, 01 Dec 2026 18:35:49 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1509036.1701838; Tue, 01 Dec 2026 18:35:49 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYShh-0000NJ-Fg; Tue, 01 Dec 2026 18:35:49 +0000
Received: by outflank-mailman (input) for mailman id 1509036;
 Tue, 01 Dec 2026 18:35:47 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <bernhard.kaindl@citrix.com>) id 1xYShf-0000M8-Ky
 for xen-devel@lists.xenproject.org; Tue, 01 Dec 2026 18:35:47 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xYShe-008qnB-GS
 for xen-devel@lists.xenproject.org; Tue, 01 Dec 2026 19:35:46 +0100
Received: from [10.42.69.7] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <bernhard.kaindl@citrix.com>)
 id 6b0f137f-8faa-0a2a0a5109dd-0a2a45079a12-6
 for <xen-devel@lists.xenproject.org>; Tue, 01 Dec 2026 19:35:46 +0100
Received: from [40.107.200.7]
 (helo=CH5PR02CU005.outbound.protection.outlook.com)
 by tlsNG-ef75cf.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <bernhard.kaindl@citrix.com>)
 id 6b0f1381-b4ea-0a2a45070019-286bc807856b-3
 for <xen-devel@lists.xenproject.org>; Tue, 01 Dec 2026 19:35:46 +0100
Received: from LV3PR03MB7707.namprd03.prod.outlook.com (2603:10b6:408:28b::21)
 by BLAPR03MB5604.namprd03.prod.outlook.com (2603:10b6:208:29a::12)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 18:35:43 +0000
Received: from LV3PR03MB7707.namprd03.prod.outlook.com
 ([fe80::97e8:ef9c:9031:e2bf]) by LV3PR03MB7707.namprd03.prod.outlook.com
 ([fe80::97e8:ef9c:9031:e2bf%4]) with mapi id 15.21.0662.012; Tue, 1 Dec 2026
 18:35:43 +0000
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=selector1 header.d=citrix.com header.i="@citrix.com" header.h="From:Date:Subject:Message-ID:Content-Type:MIME-Version:x-ms-exchange-senderadcheck"
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=j9sThkEZCwmJqS1MYU2g/7ntZ/NqR1SoBcxxUa03j+7S4lzQYIEE2Z02WNuFZlD3pbjC3vOgds6DcRQfYWRv0hGu5K6/4FIRBysijrUdjnEVaIwV9ohuoziR/0HGblIOFJCSaikY70ZgL17guomukC9GZllVMvtZa8YysSct5PV++ztZScY/x+DYFxAM8QZT76dgFnvTWAldSg4t9oINNjZeHa9JcDdYX8UhgVgVM6BAsWPbC8GZLZ8gKgigg01C0vznNF71+crqB/Bnt4POIkR3hJvBi5aFG4FLSENAkFUvXJVEzQfSlKO/+a4yEtFvLFlBUZ/8504ntl2Wy8vdhg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=emjcSmckdWC7DQXwLs6WjpsE+CLVV/A7UJgJaE20ajU=;
 b=lmh78oyglEvY5JTu89mVZBHXuKJ7gbvYvB6o/grFbbYwhPERctXGFUnJYK3fLnWUq2tDrICzmGCtjbXuhfzajrenPUNViCS8vywNwdtv5HTCqrUgZkwuwShJyYNVnb6mtK7ZKt5M6AXf6eoDCbHCh9KK3Um48M7WRxZb75GuZp3TleZrrMy1k9Y1iSUlrLAlkf2z8/yWAHlEX/+DZKm/ao0rsTU4hnWM3BC+yrQm8DtTNYvAk4SP2WMHJzBvOIp0DLpXFrMYWxHmKSb2GGMiuJn3bXTn6YqrQ9qREvLJ/PRQItFzioDGkPRb8dYj2WDCXQ370hPgF5DvPhg4jRwTbA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=citrix.com; dmarc=pass action=none header.from=citrix.com;
 dkim=pass header.d=citrix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=citrix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=emjcSmckdWC7DQXwLs6WjpsE+CLVV/A7UJgJaE20ajU=;
 b=rDwTuflqUh1vIpzr+fjQCFkGXNpOO2T9Z/4OsPFvjjKZJdnj4QwJkvlZs+5MgI2iuaRsBgfw3E0uGpg/PLHGDXpYCFkf9pDldpRQvG58ngZTHkfj2tXq95wf2QDDsgDoXIFma1FqbY41aVWjPvqjbP59f5jHyD5jP89YYAM3lno=
From: Bernhard Kaindl <bernhard.kaindl@citrix.com>
To: Baptiste Le Duc <baptiste.le-duc@vates.tech>
CC: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>, Andrew
 Cooper <andrew.cooper@citrix.com>, Anthony PERARD
	<anthony.perard@vates.tech>, Michal Orzel <michal.orzel@amd.com>, Jan Beulich
	<jbeulich@suse.com>, Julien Grall <julien@xen.org>, Roger Pau Monne
	<roger.pau@citrix.com>, Stefano Stabellini <sstabellini@kernel.org>, Juergen
 Gross <jgross@suse.com>, "Daniel P. Smith" <dpsmith@apertussolutions.com>,
	Christian Lindig <christian.lindig@citrix.com>, David Scott <dave@recoil.org>
Subject: RE: [PATCH v7 0/3] xen/mm: Introduce NUMA-aware memory claim sets
Thread-Topic: [PATCH v7 0/3] xen/mm: Introduce NUMA-aware memory claim sets
Thread-Index: AQHc3ylNnchkgNaTQE6RLLphp3Flfbc+1G0AgArmzcA=
Date: Tue, 1 Dec 2026 18:35:43 +0000
Message-ID:
 <LV3PR03MB77078CDF9C9EC6B9EB74D219874D2@LV3PR03MB7707.namprd03.prod.outlook.com>
References: <cover.1778272036.git.bernhard.kaindl@citrix.com>
 <1795548250.8631fc262581453bbf619ec5b2062170.1a20f0401210001cf5@vates.tech>
In-Reply-To:
 <1795548250.8631fc262581453bbf619ec5b2062170.1a20f0401210001cf5@vates.tech>
Accept-Language: en-GB, en-US
Content-Language: en-GB
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=citrix.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: LV3PR03MB7707:EE_|BLAPR03MB5604:EE_
x-ms-office365-filtering-correlation-id: 34149bee-d16e-4fe0-fb50-08df4fd9e83b
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|376014|7416014|1800799024|10070799003|23010399003|366016|22082099003|38070700021|10067099003|56012099006|261028144727099003|261026121527099003|261021123027099003|261022075727099003|261022105027099003|261026140227099003|261009223027099003|4143699003|11063799006|18002099003;
x-microsoft-antispam-message-info:
 Xy53l9UKR+7p6k0E0lHXfSwHEyeFunEI6tNnMnAjW/P6eeNSpXMUzgpLwIyKTi40sKL4Inp7KCRH4j03hnJNX6G57lp0HxduH7uRDA425zjaV+RvMAwX5s1/v5ZaZ64gIkVX3wQuMli1MzrJUPGMP2tyB10VgTzLNfXYFupWqw2TSFXDrR3T/b2eQkZAOgIIWc5an1gFYkdhwj2lINUHunLo5lqZCQS7X6szqYc9s06np1YPhx6dD3eeauy0ke4WVotDIQR/EwwYnL/WcP8VJSZpspqQvBI30xfMAqMkv1YM+rfJV22Ov0RI2l3VrP0i8UKLVnWUtAKBCW3SCup+5Krd1vtzzzlT4p4yqPixrXYEMbr3RAfyfZrT/UhqBKvuFuwmUsyJ1ZxqxiZJ6iJHizpW75nAbKYR+ScpBnwg+ScHO74kYYT1TX1meW3WS+BEiPj5qasbnNk0FiKl5GhToXp7Oji47OOUUBTwWL+B1gzCSiMpuZFM8+9GHdWdwBFqUpw08AiQ8TjSMpSdwzNJffk9PsW/iUvcJrcwQH55XBvD1dF+9roefoJkuiMv1RHXYWDu8lcc5WLvWJl5AYqP0u3GlE4nsyP2Mv4ZjeeEKiifVICqQE5W3+BQKuZoi9RQntjeZ8Eso1XzfDYxt89R5TA+kArBqUkKFt0OhGk4Hn4=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV3PR03MB7707.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(1800799024)(10070799003)(23010399003)(366016)(22082099003)(38070700021)(10067099003)(56012099006)(261028144727099003)(261026121527099003)(261021123027099003)(261022075727099003)(261022105027099003)(261026140227099003)(261009223027099003)(4143699003)(11063799006)(18002099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 2
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?nZ/dcnTPzvIUzflcdHQGxyQHGeKYiMqJ/8DerNZ1CK8XmkzeQcCSmuiHNIE4?=
 =?us-ascii?Q?PCgMkmJdloHIwzxIJ5hCEu3bwwk+LpTZ5IDrwSoYimeWGXTwAI6ZKwryBSdh?=
 =?us-ascii?Q?6KoAtAm+hr/YBTfME/++9Gd4aObY+/Lr77/jT3cewZJLeushKZnk0NiMfj4K?=
 =?us-ascii?Q?VaJpsOcJcMCopvKadE29/JRqzLjCAslm9FQ6lX2w7aJypvpZaUqI3lDTVDt3?=
 =?us-ascii?Q?w/sKrRTXqkroRwJnXaeQYhZO+SelehAWxDrsILGZxphBcFr3eCYlIep82wEp?=
 =?us-ascii?Q?oGaOaCRjXSPC20bQ0YFAsfMyIeLFuBDrNuKzohPgCJOG0guRKUfuZg0b59nc?=
 =?us-ascii?Q?qxeKlm6ttBVCpzjLAIyYjVTFF5khO1ICTPFWnW+RhL96eFBEtUivvZq6tERf?=
 =?us-ascii?Q?+44K/Z1luFIYlAI9QWk03+YOSBXeqXFXgZhPIlOR1hrlJfDsHaMFuQibHuBg?=
 =?us-ascii?Q?ivZoWhCnzE0vlRXxgq1ga7czflL3h/n8Ftaxb6yBNTh/ZwARi5pTrOqvYB+1?=
 =?us-ascii?Q?Sml6+L9YoubXqr3NW04rqN5yaxY6DAQD+J1C6zWTnslFv5dueg0jQPAu1xUO?=
 =?us-ascii?Q?BTEOjCifPwdAxLEmQp5uYULgSBMb78WTxnxKodXscSUeHLwJE+8AD4o+aJum?=
 =?us-ascii?Q?v7skdtCXE1lopquCX/2IiR72dzVPtz+L61hYFxg3fCLTShRYKPoQS+foqCRF?=
 =?us-ascii?Q?TLdmnTk8GQ476rlajjZ5eIMJ0IksRG1DdA24Us2czHtokzxH6xVGcySMaSqy?=
 =?us-ascii?Q?vH3LmGZ3E31HwsgTGp/rs2DLM5PKEXAoTeXKgv3xkrq8RI68qlbx3U50ymVG?=
 =?us-ascii?Q?FyK0wTy8cxXfj66734ZbxFvWclz2tL8RVaikLTzohPDOkLk5eriQqN4M6Flz?=
 =?us-ascii?Q?ce8ZAWt5eqEHkXO7P7zL3/81mriDtjtdSrvE46OknlckdJqI3tpdXJvmrDAi?=
 =?us-ascii?Q?NosIqoJCN/Ul9nE53cH5tO1A3Ueg6mcWZAFzyz5ln2Vd950aionqUzjowUl/?=
 =?us-ascii?Q?Qqxm4X2lmNZEUN/9fyb/vUyA71Mk7F1mfGeciWkAfxewnNRYqm31pPEWop2H?=
 =?us-ascii?Q?WcN5pOITY3Xd59IIlzcLuddGfm+pzvbf1zHCZkkFoomOl3fC4duMJhhBA8zV?=
 =?us-ascii?Q?DNhjAFZw0XREaKGTNGVlzt13qJnqe+zc2ZRPaxv0BH2wP63TBzUQ6xrZFF/A?=
 =?us-ascii?Q?WL8RkX8VRQZ2MRZ9kAk8q4nP2AzcpYQYph2kfiZuMrxLpy6yswwx4v47EMND?=
 =?us-ascii?Q?qIwWFMW+BD6ugz3SJbIaZF5xyU/fnIhjDH6RqZIhUgu04uL5qrnYcvciPNy7?=
 =?us-ascii?Q?8qo5nfAplFyGMRONxwCYqZyTROYndnTRsMfcz6bsxxZr7R/iNiPMLgSPsiAr?=
 =?us-ascii?Q?zjKWq551NjjwfQbbo2k8jm6JV8Oc9PUuiWDKZUSM+JLI0mciK78Tkgl971gG?=
 =?us-ascii?Q?Cpq7tssN29PJ1pU0PTcpLbHsKMreBrwpf3cIg4bty99zIzh4ois8Dfx1lvDw?=
 =?us-ascii?Q?h08UaY9BjXHQzLNqXj7MfU4l0jlH+F1hQibavas4SlzkvcUlS5WUh0sHaET7?=
 =?us-ascii?Q?f4y0G4YYbI+D3WWWuAEAL6CIeG/s2MYL86WMtTeQ9Y+8Lz4TihMQKxa5ClWI?=
 =?us-ascii?Q?JQ5QVLYM82vPCAXzjYzmXlfIEZS4EuGL9NDPRgE2rqFVgSk1eZjiILXhSXA9?=
 =?us-ascii?Q?2fi5AurvK4GzZv/2MGGHR95CEH+g4SDhkc76bNFqDnl1ksIb0vy940fJoYMR?=
 =?us-ascii?Q?VY++AaYfffsM3kpaPYckDpK68n3+Gmb9RauR5XtmcZy7QECl8O94QCveuBb3?=
x-ms-exchange-antispam-messagedata-1: 0UmMr2D7lHdWMw==
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: citrix.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: LV3PR03MB7707.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 34149bee-d16e-4fe0-fb50-08df4fd9e83b
X-MS-Exchange-CrossTenant-originalarrivaltime: 01 Dec 2026 18:35:43.2381
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 335836de-42ef-43a2-b145-348c2ee9ca5b
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: fA5y4+i2iJXsV5gldYayUJVrH+67hjuCoahJLhhNAQcV/YJ3T+1cuGzw2+ifmB0tTebEczncyZSIrInThOYGAOr71tVe8Lol2pQpEK4bd+g=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BLAPR03MB5604
X-purgate-ID: tlsNG-ef75cf/1796150146-36CDFAE4-636D88C4/0/0
X-purgate-type: clean
X-purgate-size: 1729
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Hi Bernhard,
>=20
> Gentle ping on this series. I saw your claims-main-v8 branch already
> splits it as suggested in my v7 review, thanks!

Thanks for the gentle ping! Yes, v8 was already prepared as you found!

I was still working on the design docs and per-patch code review notes
to explain the design decisions and address likely reviewer concerns:
https://xen.kaindl.dev/claims-docs-v8/designs/claims/code-review

I finished it now, conducted additional reviews with latest LLM models
and submitted the v8 series:
https://lists.xen.org/archives/html/xen-devel/2026-12/msg00059.html
https://patchwork.kernel.org/series/1228447/
https://patchew.org/Xen/20261201-claims-main-v8-v8-0-d0e0d1630cc1@citrix.co=
m/
https://lore.kernel.org/xen-devel/20261201-claims-main-v8-v8-0-d0e0d1630cc1=
@citrix.com/T/#t

> Some data on why we care: on a 2-socket Xeon host running your v2 node
> claim (carried in XCP-ng 9), a 44 GB VM started while another domain
> filled the same node stayed fully local in 40/40 runs. With a host-wide
> claim instead, its start failed in 36/40. The claim itself has no
> measurable cost on allocation or VM start time.

Yes, it took some time to find the correct way to implement this.
There was a "heureka moment". Since node claims v5, this part is all-clear.
=20
> When do you plan to post v8? I am happy to review it and rerun these
> tests on it. If I don't hear back by the end of November, I will pick
> up the series from your v8 branch and post it, keeping your authorship.

Thanks, it is great to have your support!

In case it is needed, you're welcome to take over the series.
For now, I submitted v8, and I'm looking forward to your review!

Bernhard

