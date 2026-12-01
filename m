Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53685606A320
	for <xen-devel@archiver.kernel.org>; Tue,  1 Dec 2026 17:30:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=citrix.com header.i=@citrix.com header.a=rsa-sha256 header.s=selector1 header.b=zb9mPxNQ
Received: from list by lists.xenproject.org with outflank-mailman.1508934.1701785 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYRgP-0004Bx-18; Tue, 01 Dec 2026 17:30:25 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1508934.1701785; Tue, 01 Dec 2026 17:30:24 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYRgO-0004Bj-Tj; Tue, 01 Dec 2026 17:30:24 +0000
Received: by outflank-mailman (input) for mailman id 1508934;
 Tue, 01 Dec 2026 17:30:23 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <bernhard.kaindl@citrix.com>) id 1xYRgN-000467-K9
 for xen-devel@lists.xenproject.org; Tue, 01 Dec 2026 17:30:23 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xYRgN-007LMU-0J
 for xen-devel@lists.xenproject.org; Tue, 01 Dec 2026 18:30:23 +0100
Received: from [10.42.69.8] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <bernhard.kaindl@citrix.com>)
 id 6b0f0424-e002-0a2a0a5209dd-0a2a4508a8ae-12
 for <xen-devel@lists.xenproject.org>; Tue, 01 Dec 2026 18:30:22 +0100
Received: from [40.107.200.12]
 (helo=CH5PR02CU005.outbound.protection.outlook.com)
 by tlsNG-c1860d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <bernhard.kaindl@citrix.com>)
 id 6b0f042d-f659-0a2a45080019-286bc80c8cc4-3
 for <xen-devel@lists.xenproject.org>; Tue, 01 Dec 2026 18:30:22 +0100
Received: from LV3PR03MB7707.namprd03.prod.outlook.com (2603:10b6:408:28b::21)
 by DS0PPF05D0BD7C3.namprd03.prod.outlook.com (2603:10b6:f:fc02::385)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 17:30:20 +0000
Received: from LV3PR03MB7707.namprd03.prod.outlook.com
 ([fe80::97e8:ef9c:9031:e2bf]) by LV3PR03MB7707.namprd03.prod.outlook.com
 ([fe80::97e8:ef9c:9031:e2bf%4]) with mapi id 15.21.0662.012; Tue, 1 Dec 2026
 17:30:20 +0000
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
 b=pcEq9uPFny+WpJaKZcaAkvooBgvzHErHoKyRDireRIr4P+cTOhj+evhBcnsMSuMB9NmjlzyVP/GHhDEMmGDiiGEvb+RwIQOWyR5s05bgOw+a7RhmCuJSu2/b75XeispjZly/F7B59ecFW2G+MEDvQnMlCC8hQZJgUovPBOPS+0p+hp+Enh7xpLWnGqBiWWLv2mBxCiOPMeaaRrLoPTmr+A8eWu2apeTOhh+A+4Yf0yTJOmIJrvT3WLHKNrqMSQoETvDcG94OWp2hOF6k5VSt0H4IxjpRQbhWoGa47elBOd1FUtmZ3Agh6Gpn3FdU/ge5yQyB9onpqSjYne/Dz8d2aw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=MNA/clTQV8yx4qvHJw+qv5wdeJFNJi8XLQE+5XdMFHI=;
 b=P7KX3WATS+Ft3rVE5Yakqpp3YxIARjEqM1WXFYfvio9Xi66yUya4FPUkPzK5nVzwDu3bqJfn01oh55V6jIQXc1BkRfNPM2xMpartQOOS96T7u1zvFoECSfgwXQO9zUIqUVGCRMZDKkPOLN1ODybyLi8UPggk2rKxxvDcrsH3N3b22EljAvmdVgxSo1r2CRN7sP1oCcXtfxT+I24nrFzhTpgNnbuZ9WSoQGOBe8wQWZeKzShAkFDqCdjgWPwod6A8zbWhmbO5hJRwUQWk6MI8KwVpG7WkwSFKA6v1c3JkhkNm1E3y2qBF82pKmsPiXHdqmywGjTMEO7SW7pS4CZaSnA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=citrix.com; dmarc=pass action=none header.from=citrix.com;
 dkim=pass header.d=citrix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=citrix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=MNA/clTQV8yx4qvHJw+qv5wdeJFNJi8XLQE+5XdMFHI=;
 b=zb9mPxNQ9FZ5KaNi+0+YbSjt4cMZjGhG8t66JbdpVNuJjWzJauvvB795YpNKusTSi8Qu97OummElbRyuL69oSneGmp7u9TXlzJJRIMwdGu5PjKxp8Ptl/vUgVGCyOqFDydjyOzqQMmcMmQief1L4zXEMAlLd5nV1XNBZoU0l+BM=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=citrix.com;
From: Bernhard Kaindl <bernhard.kaindl@citrix.com>
Date: Tue, 01 Dec 2026 18:29:44 +0100
Subject: [PATCH v8 4/8] xen/mm: add domain_set_claims() for new claim
 requests
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-claims-main-v8-v8-4-d0e0d1630cc1@citrix.com>
References: <20261201-claims-main-v8-v8-0-d0e0d1630cc1@citrix.com>
In-Reply-To: <20261201-claims-main-v8-v8-0-d0e0d1630cc1@citrix.com>
To: xen-devel@lists.xenproject.org, 
 Baptiste Le Duc <baptiste.le-duc@vates.tech>
Cc: Andrew Cooper <andrew.cooper3@citrix.com>, 
 Anthony PERARD <anthony.perard@vates.tech>, 
 Michal Orzel <michal.orzel@amd.com>, Jan Beulich <jbeulich@suse.com>, 
 Julien Grall <julien@xen.org>, 
 =?utf-8?q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>, 
 Stefano Stabellini <sstabellini@kernel.org>, 
 "Daniel P. Smith" <dpsmith@apertussolutions.com>, 
 Oleksii Kurochko <oleksii.kurochko@gmail.com>, 
 Community Manager <community.manager@xenproject.org>, 
 Juergen Gross <jgross@suse.com>, 
 Bernhard Kaindl <contact@bernhard.kaindl.dev>, 
 Bernhard Kaindl <bernhard.kaindl@citrix.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796146196; l=9470;
 i=bernhard.kaindl@citrix.com; s=20261024; h=from:subject:message-id;
 bh=rTRrW8rLMTrQYPIzaXIhui8rghtLwe10QXAQC0Daq5g=;
 b=uMJo8O1s5iKixzFWHY7JRx7olUblB4maCNN34CMNFHPbw/2MHRo0Kdi/K034f2Xc7LmXXVf7e
 7QYSAjJdBFpDF0Vor7wqxyZ4lcrw2AwNrKdMwyIRqSNGBmpBe2kzfbo
X-Developer-Key: i=bernhard.kaindl@citrix.com; a=ed25519;
 pk=oIjnI/us0Uh5d/WP18V5IQq/FrLPUp+W0JAhJ9QCQIs=
X-ClientProxiedBy: VI1PR07CA0150.eurprd07.prod.outlook.com
 (2603:10a6:802:16::37) To LV3PR03MB7707.namprd03.prod.outlook.com
 (2603:10b6:408:28b::21)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV3PR03MB7707:EE_|DS0PPF05D0BD7C3:EE_
X-MS-Office365-Filtering-Correlation-Id: 810e2500-8c4f-4677-7acc-08df4fd0c61a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|7416014|11063799006|6133799003|261009223027099003|22082099003|18002099003|56012099006|10067099003|261021121427099003|261028144727099003|261102123227099003|261022105027099003|261022075727099003|261026121527099003|261026140227099003;
X-Microsoft-Antispam-Message-Info:
	bnTdROFQ6c1NZcNtxxETdSuv+7UcX2tMc8XYkpSYZMjqFHre1sEGJCgh5q1lh8SnXRE+uEWARzyN2Yreeld1/Eyf4BbXkz4zJmNZaIzHzShJixCtGFHK5R9myLuCYgj1lW00nARP4OXA3gratzYOJQZrSf+Ll051yBxCCwRxeHQu0Y3EB/7XZ8QcDLQfT6VgD+qhRV8AGuiIm8rRmFwiN5OMvOSuckPJY0E3tfPCYkcEqQ+5Plk/iBvE4QHiB+k13uTcsVxo082o0w1G8lANFhtlGMSBg3olOpPv64aApu5qh8OIzG9iK725HPG7upMjt0qz3qYmaDl6AcSwfmxnoEAdZnWFD1eJ9wTaGz6FJHU5Dkih8rXfA98KhTfhSVTtuSSaERVQL9NM1v360xNhCJLqBGvEVwde/+ZqGsQXPCj9SIPAfILVaGCiw0OocR5aQKaJjrBVJOQyne4Ow+dbTPUXL+ZmSLkBtODPJ8kw3m+5LzpUZErJlmBs3N1yej/Qi6nof1ndcSNQJgDdprHsAWc9SWvMLvlOoFN9YYneDEkgLCfOxdxNbU1ebmQCzrB4/bL3KVbdLX3VfjeVxyAQ6p+nGs44FOlcM9/mfYS+Qqt31oimoIZw82o/nN//YJf8xJOhT8Q8f7Ss8rnWOlrCeiRl6PnBQTHetsLoPTj6NcM=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV3PR03MB7707.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(7416014)(11063799006)(6133799003)(261009223027099003)(22082099003)(18002099003)(56012099006)(10067099003)(261021121427099003)(261028144727099003)(261102123227099003)(261022105027099003)(261022075727099003)(261026121527099003)(261026140227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?c21jY1p2MGZVR1RWaStrTi9KVTNPdjNTN2p2R2FWRnNoS1VZaFdsb0dJd0Jw?=
 =?utf-8?B?b205QzdhdWR6MmZwQ01URWl6WlVFY3JjTncrSmJhdzZweW1sWVNITTJVUDNC?=
 =?utf-8?B?NTZYUW1CT0loN29VenpFS3RjQ2JhRkRpZmRER053Q3ZOQjZDRkZVbDZzdzll?=
 =?utf-8?B?Z2JNZGxwQzBqekx1clZ4WlU5azRpVXZrTmw5TytudHRXWTA5MTB3NmQxRDBM?=
 =?utf-8?B?em10d0FYaUVsZW04TE9mYmlyMHY0RjJSR29rVkdQemxoUUdNT0F0cTV2YTlr?=
 =?utf-8?B?R2N0SlN0RWVqQ3dyT21TOGtEcFdPZUZsZ0RkZEpwVjY5ZkJRaktRbUlVblpn?=
 =?utf-8?B?S2h6bmF6b1dmU1Z3M2M2L01CdUNEdldXM05WWVFVSk03L3RHOVBpSGxIR3Bm?=
 =?utf-8?B?dnBFenpEa1J5RUFXMVRGaUNIMU9VOHd6U21GeFozY2xMbjlLaE1kREFhMlpz?=
 =?utf-8?B?NTlVNVR4a09RTlNuUU5oY3ZjVGtXZlMxT2RhN1VINW40UjNEQ0Nzd3VibjNv?=
 =?utf-8?B?K2VrTXNDQXBuL2QyU0JEb0VFNElyZW14S3VLZSt3SEErQm1OSERMMHNYNFdC?=
 =?utf-8?B?UFBNTDZrNTQwenJSY2ZLRVg1YXNOMDczM2Jib2p4dUdsdDRkSUk1QnZORnJt?=
 =?utf-8?B?VU9hemRSNzRaR1dVaEdYbFBVMmJZdDlNOVFFc21JdFhnY0s5dWtXcXdIcUI0?=
 =?utf-8?B?ZlFJQ3V1dDVqV3JRUkRuRTFhQlVEV3VxaUpZbnFNOTkyRVRPWnVQdC9jSHli?=
 =?utf-8?B?RGZnVGdiL1lvYi94cEVvM3V0OS9WMEdnS29HOHZIRmh6OVM3aDIrMS92enR3?=
 =?utf-8?B?aFNhTTVadHhYL054VmZGajAwcjd2VFcwcHdxME5kL2x5RW14ODY2T2pIbzdj?=
 =?utf-8?B?d2hzd3BJWEl6R3pBQWcrTFBrMXd6d3Y3UmZ1QlA3cEROODJkckViWHJXTkF1?=
 =?utf-8?B?V1FZNGYwejBNUlZoQkpKcFlSeDdLV3ZFRVhFUmxUZDFqZlJLS0NURHhaR2xp?=
 =?utf-8?B?WUk3VDhlQ25GdVdRMDVlNGYwdCtMVkdaaDE1Wmh6Q2hCWmg5akZZOGk5ZUJL?=
 =?utf-8?B?WXNJOGc1UXJVd3pKb2JJbkh1V2NrNG1pcXg2eUJuM1pCblljVEFmdExaS0VY?=
 =?utf-8?B?dHE3M1dhMUVabEVlbUVNS3lIZ3FPem9oNnBxRFFCTGhiakNvWlRaYlN3SThP?=
 =?utf-8?B?QS9iV1NhSGMrS1FqLzJDVnErSWwzVHdVQUlWTjJoMTh3RTY1UzhoenIxVERN?=
 =?utf-8?B?c1pkd09kd2d5VUF5MGhBUlQwUEJlZUd0eUF6OCtQOFZBanJROEZWb3cwTUpj?=
 =?utf-8?B?Qm9kVm83UmsyTDdnZ1V4ZjVBUTBidEtNOGl5N00zaGVWQVJlcUJ4b0UydS9a?=
 =?utf-8?B?WjA4Z0RPMlJ0Wk9ndXNkamlTY0ZpcjZVK0RUN3VrdFVKa1ArZHd5L0hDT2sz?=
 =?utf-8?B?UUVzQm1qSGVtZnlBeG9tTVBqYnh1VTJENHphRTk4b0NocDVXMFAwVFpoM2tC?=
 =?utf-8?B?OGxKQTBMaVJxY3AxWk5wME5iRGNlbFN5RkYrajZySVNvQ0ZZd0pZelNaRHJx?=
 =?utf-8?B?OHNRdkQzWFFxSmZ5NXVYR2QxSFBDSGc5eE5mV3hZVG8xQ0hyOFdHUS9pc0xq?=
 =?utf-8?B?cktXUGxCRWl0WmVhUW56UDdGZEwrRVczNHRoM0xuN0M3czZORnYxMjdtc0cx?=
 =?utf-8?B?M3ZTNGxpWmlJUWZxdFNoWHhNRGpMUmVJWEcyd3czKzdPWk5ZUFdPalg3MHdZ?=
 =?utf-8?B?US93a0lnVEo4L2VtNXRNeVF0OUxVbnRxOFBNRnFKbE55dXNGQ0IrcHBaR2wz?=
 =?utf-8?B?SkswL2VtMStpemFzKzNNMG1hK2FVZGVNUGFQMDFNU1V5SG9vWjh0UGs5TitU?=
 =?utf-8?B?SlkvcWNaSGVuN1RpQjZSQm5Ia2krNnEwRzQyR2VTeTJaSzc3TlVCWEMyNTBD?=
 =?utf-8?B?Y1hhN3R3WHRibDBzQUNPUFU3QnB5LzhlKytXWFAxdStteEJwaWJoeVhBRDFP?=
 =?utf-8?B?V3VENnZjRFNFamZKQjMzL0J5dkQ3cEhjeTRCekpENWluT1NSeVQvRGcrcVRI?=
 =?utf-8?B?OEgrVDN5WDlQcnhvMys4a3NVNlNDSndNcXV2cTdIa2wraGV0dlI0TU5IZzZH?=
 =?utf-8?B?L3BsbmJFWEY2R1pmM3ZGc0FxUVo4S25jSjYzLzl0MHIvMU5ENFdZdHRQaXln?=
 =?utf-8?B?RkdXWkU2U2U5N2lpSTZBT3B1anRFL0loeHNGLzQ0L1NnZ1Rhcm9MU3pLMllV?=
 =?utf-8?B?RVkwd3pxS1M3Qkx1bDZLR0RpVWNvV3dZL1d1Y3ZZcS9UMTkwZ2xBR0tqZnBW?=
 =?utf-8?B?UHpzNk1IbVVONmJXdEFDdGdHR05oVXpRZUFpeFhlbmtXV3ZHOHNta0tqQlpm?=
 =?utf-8?Q?q7ISyxqg3WaKFbaM=3D?=
X-OriginatorOrg: citrix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 810e2500-8c4f-4677-7acc-08df4fd0c61a
X-MS-Exchange-CrossTenant-AuthSource: LV3PR03MB7707.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 17:30:20.6470
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 335836de-42ef-43a2-b145-348c2ee9ca5b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: KQa0CR/ayj9aSZ6QDHmQ6BT7QUjQpAMdis/KjwoJ1IV14kqeReLB5oRWNKdW10PHNLNcc2XlzfL23y0WMHFHkN0B2wOUlSz+6XxgiBHYd+0=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PPF05D0BD7C3
X-purgate-ID: tlsNG-c1860d/1796146222-CD54C87B-643901FA/0/0
X-purgate-type: clean
X-purgate-size: 9472
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A claim request needs validation and capacity checks before any claims
are installed. Take d->page_alloc_lock and:

1. Validate page counts, padding and targets, rejecting duplicates and
   keeping domain_tot_pages(d) plus requested claims within d->max_pages.

2. Take heap_lock, reject requests when the domain has claims,
   and check unclaimed capacity on the host and each requested node.

3. Update all claim counters before releasing heap_lock.

domain_set_claims() has no callers in this commit.
Existing claim handling code is not changed.

Assisted-by: Vibe:Mistral-Medium-3.5, Copilot:claude-opus-5-5 # review
Assisted-by: Copilot:gpt-6.2-astra, Copilot:gpt-6.2-sol # review
Signed-off-by: Bernhard Kaindl <bernhard.kaindl@citrix.com>
---
v8:
- Refactor the submission into smaller topic-focused patches.
- Rename domain_set_claim_entries() to domain_set_claims()
  and separate validation, admission and installation.
- Remove support for replacing claims; no use case requires
  atomic replacement of existing outstanding claims.
- Add struct claim_request to pass the request between the functions.
- Allocate the claims array only for requests with per-node
  claims.
- The new claim path reserves the MSB of the claim target for
  special targets.
- Rename XEN_DOMCTL_CLAIM_MEMORY_HOST (host-wide claim target) to
  XEN_DOMCTL_MEMORY_CLAIM_TARGET_HOST to also match the structure
  xen_domctl_memory_claim, so the domctl names share the same prefix.
---
 xen/include/public/domctl.h |  13 ++++
 xen/include/xen/mm.h        |  12 ++++
 xen/common/page_alloc.c     | 170 ++++++++++++++++++++++++++++++++++++++++++++
 3 files changed, 195 insertions(+)

diff --git a/xen/include/public/domctl.h b/xen/include/public/domctl.h
index 4ca8a2d7ca..163e246ff4 100644
--- a/xen/include/public/domctl.h
+++ b/xen/include/public/domctl.h
@@ -1279,6 +1279,19 @@ struct xen_domctl_get_domain_state {
     uint64_t unique_id;      /* Unique domain identifier. */
 };
 
+/*
+ * Special target for a host-wide claim, not associated with a NUMA node.
+ * Other values with bit 31 set are reserved for future special targets.
+ */
+#define XEN_DOMCTL_MEMORY_CLAIM_TARGET_HOST 0x80000000U
+
+/* Memory claim structure */
+typedef struct xen_domctl_memory_claim {
+    uint64_aligned_t pages; /* Number of claimed pages. */
+    uint32_t target;        /* NUMA node or special target constant. */
+    uint32_t pad;           /* Must be zero. */
+} xen_domctl_memory_claim_t;
+
 struct xen_domctl {
 /* Stable domctl ops: interface_version is required to be 0.  */
     uint32_t cmd;
diff --git a/xen/include/xen/mm.h b/xen/include/xen/mm.h
index 8f4bba9491..4402b6e14e 100644
--- a/xen/include/xen/mm.h
+++ b/xen/include/xen/mm.h
@@ -128,7 +128,19 @@ mfn_t xen_map_to_mfn(unsigned long va);
  * page range in Xen virtual address space.
  */
 int populate_pt_range(unsigned long virt, unsigned long nr_mfns);
+
 /* Claim handling */
+struct xen_domctl_memory_claim;
+struct claim_request {
+    unsigned int nr_entries;
+    struct xen_domctl_memory_claim *entries;
+    /* Sums of pages, computed by domain_set_claims(). */
+    unsigned long total_pages; /* Of all entries. */
+    unsigned long node_pages;  /* Of the per-node entries. */
+};
+
+int domain_set_claims(struct domain *d, struct claim_request *request);
+
 unsigned long __must_check domain_adjust_tot_pages(struct domain *d,
     long pages);
 int domain_set_outstanding_pages(struct domain *d, unsigned long pages);
diff --git a/xen/common/page_alloc.c b/xen/common/page_alloc.c
index df23c31d85..19a7d2f089 100644
--- a/xen/common/page_alloc.c
+++ b/xen/common/page_alloc.c
@@ -592,6 +592,176 @@ static void domain_redeem_other_node_claims(struct domain *d,
     ASSERT(!pages);
 }
 
+/* Validate a claim request and compute its ->total_pages and ->node_pages. */
+static int domain_validate_claim_request(const struct domain *d,
+                                         struct claim_request *request)
+{
+    nodemask_t seen = NODE_MASK_NONE;
+    bool host_seen = false;
+
+    request->total_pages = request->node_pages = 0;
+    /* d->page_alloc_lock guards d->max_pages and domain_tot_pages(d) */
+    ASSERT(rspin_is_locked(&d->page_alloc_lock));
+
+    for ( unsigned int i = 0; i < request->nr_entries; ++i )
+    {
+        const unsigned int target = request->entries[i].target;
+        const uint64_t target_pages = request->entries[i].pages;
+
+        /* The sum request->total_pages is bounded by max_pages. */
+        if ( !target_pages || request->entries[i].pad ||
+             target_pages > d->max_pages - request->total_pages )
+            return -EINVAL;
+
+        request->total_pages += target_pages;
+
+        if ( target == XEN_DOMCTL_MEMORY_CLAIM_TARGET_HOST )
+        {
+            if ( host_seen )
+                return -EINVAL;
+
+            host_seen = true;
+            continue;
+        }
+
+        /* Bit 31 marks special targets. */
+        if ( target & 0x80000000U )
+            return -EINVAL;
+
+        if ( target >= MAX_NUMNODES || !node_online(target) )
+            return -ENOENT;
+
+        /* Reject duplicated targets. */
+        if ( node_test_and_set(target, seen) )
+            return -EINVAL;
+
+        request->node_pages += target_pages;
+    }
+
+    /*
+     * Pages awaiting assignment are not included in domain_tot_pages(d).
+     * By design, d->page_alloc_lock does not guard the allocation itself.
+     * Builders should allocate pages only after requests to claim memory.
+     */
+    if ( domain_tot_pages(d) > d->max_pages ||
+         request->total_pages > d->max_pages - domain_tot_pages(d) )
+        return -EINVAL;
+
+    return 0;
+}
+
+/* Check if the request's claims can be satisfied using unclaimed memory. */
+static int check_memory_for_claim_request(const struct claim_request *request)
+{
+    /*
+     * heap_lock guards total_avail_pages, outstanding_claims,
+     * node_avail_pages and node_claimed_pages.
+     */
+    ASSERT(spin_is_locked(&heap_lock));
+
+    /* Check if host has enough unclaimed pages for the request. */
+    if ( request->total_pages > total_avail_pages ||
+         outstanding_claims > total_avail_pages - request->total_pages )
+        return -ENOMEM;
+
+    /* Check if each node has enough unclaimed pages for the request. */
+    for ( unsigned int i = 0; i < request->nr_entries; ++i )
+    {
+        const unsigned int target = request->entries[i].target;
+
+        if ( target == XEN_DOMCTL_MEMORY_CLAIM_TARGET_HOST )
+            continue;
+
+        /* The host-wide check bounds this sum by total_avail_pages. */
+        if ( request->entries[i].pages + node_claimed_pages[target] >
+             node_avail_pages[target] )
+            return -ENOMEM;
+    }
+
+    return 0;
+}
+
+/*
+ * Install the claims of the request, using *claims as the per-node array.
+ * On return, *claims is the array for the caller to free: the unused new
+ * one on failure, else the one that was replaced, if any.
+ */
+static int domain_install_claims(struct domain *d,
+                                 const struct claim_request *request,
+                                 unsigned int **claims)
+{
+    unsigned int *new_claims = *claims;
+    int ret;
+
+    ASSERT(rspin_is_locked(&d->page_alloc_lock));
+    spin_lock(&heap_lock);
+    if ( d->outstanding_pages )
+    {
+        ret = -EINVAL;
+        goto out;
+    }
+
+    ret = check_memory_for_claim_request(request);
+    if ( ret )
+        goto out;
+
+    /* Validation bounded the sums by max_pages, so they fit the fields. */
+    d->node_claims = request->node_pages;
+    d->outstanding_pages = request->total_pages;
+    outstanding_claims += d->outstanding_pages;
+    /* Without outstanding claims, a previous array only holds zeros. */
+    *claims = d->claims;
+    d->claims = new_claims;
+
+    for ( unsigned int i = 0; i < request->nr_entries; ++i )
+    {
+        const unsigned int target = request->entries[i].target;
+
+        if ( target == XEN_DOMCTL_MEMORY_CLAIM_TARGET_HOST )
+            continue;
+
+        new_claims[target] = request->entries[i].pages;
+        node_claimed_pages[target] += new_claims[target];
+    }
+
+ out:
+    spin_unlock(&heap_lock);
+    return ret;
+}
+
+/* Atomically set the claims of a domain that has no outstanding claims. */
+int domain_set_claims(struct domain *d, struct claim_request *request)
+{
+    unsigned int *new_claims = NULL;
+    int ret;
+
+    ASSERT(request->nr_entries);
+
+    /* Acquire d->page_alloc_lock for domain_validate_claim_request() */
+    nrspin_lock(&d->page_alloc_lock);
+    ret = domain_validate_claim_request(d, request);
+    if ( ret )
+        goto out;
+
+    if ( request->node_pages )
+    {
+        new_claims = xvzalloc_array(unsigned int, MAX_NUMNODES);
+        if ( !new_claims )
+        {
+            ret = -ENOMEM;
+            goto out;
+        }
+    }
+
+    ret = domain_install_claims(d, request, &new_claims);
+
+ out:
+    nrspin_unlock(&d->page_alloc_lock);
+    xvfree(new_claims);
+
+    return ret;
+}
+
 int domain_set_outstanding_pages(struct domain *d, unsigned long pages)
 {
     int ret = -ENOMEM;

-- 
2.43.0


