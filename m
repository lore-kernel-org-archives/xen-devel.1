Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FC46606A31A
	for <xen-devel@archiver.kernel.org>; Tue,  1 Dec 2026 17:30:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=citrix.com header.i=@citrix.com header.a=rsa-sha256 header.s=selector1 header.b=KmRjBO3e
Received: from list by lists.xenproject.org with outflank-mailman.1508939.1701804 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYRgX-0004sS-MU; Tue, 01 Dec 2026 17:30:33 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1508939.1701804; Tue, 01 Dec 2026 17:30:33 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYRgX-0004sF-H5; Tue, 01 Dec 2026 17:30:33 +0000
Received: by outflank-mailman (input) for mailman id 1508939;
 Tue, 01 Dec 2026 17:30:32 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <bernhard.kaindl@citrix.com>) id 1xYRgV-0004nx-TR
 for xen-devel@lists.xenproject.org; Tue, 01 Dec 2026 17:30:32 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xYRgV-008if1-9x
 for xen-devel@lists.xenproject.org; Tue, 01 Dec 2026 18:30:31 +0100
Received: from [10.42.69.7] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <bernhard.kaindl@citrix.com>)
 id 6b0f0437-bab6-0a2a0a5309dd-0a2a45078f8e-0
 for <xen-devel@lists.xenproject.org>; Tue, 01 Dec 2026 18:30:31 +0100
Received: from [52.101.193.30]
 (helo=CH1PR05CU001.outbound.protection.outlook.com)
 by tlsNG-ef75cf.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <bernhard.kaindl@citrix.com>)
 id 6b0f0435-b4ea-0a2a45070019-3465c11ecd61-3
 for <xen-devel@lists.xenproject.org>; Tue, 01 Dec 2026 18:30:31 +0100
Received: from LV3PR03MB7707.namprd03.prod.outlook.com (2603:10b6:408:28b::21)
 by DS0PPF05D0BD7C3.namprd03.prod.outlook.com (2603:10b6:f:fc02::385)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 17:30:28 +0000
Received: from LV3PR03MB7707.namprd03.prod.outlook.com
 ([fe80::97e8:ef9c:9031:e2bf]) by LV3PR03MB7707.namprd03.prod.outlook.com
 ([fe80::97e8:ef9c:9031:e2bf%4]) with mapi id 15.21.0662.012; Tue, 1 Dec 2026
 17:30:28 +0000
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
 b=jRSQVvhAH9HSDUCfdibqjrYQx+2HvGLUuUeCGNU5M6UDcFijGzRNr0FGshCBWu8zpSpALgX+NpKITbsc/Gg5pVzYxrTucWe23Ei+YcSKsIPqixPBRxzyhOLlmjPHTrzsabzsscMwHB1kYnLK/f4fOuvpP9y7IYOq2ZQOvJq4hDQ9Kl7MDbTYj7G/ya1BnxnJmZL/z6SSBaBiQ2AJ4RyrnzyiAdnnpjHlF67uqLJF9i1oPDr1Qat+fpz6s6eCiFs4Hi4AyZT4hgSDyn1WmYk9zOF34mRSdOZ1yunPbTQlPQdxifjmzzObYBKFZkpvTRq4k1R0cxM6huKPSd7pUu/sSw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=f34UU+zAn43Oa7qp354ZgTy42S0hwTh3k6EY0XK3594=;
 b=sIfZnQDazB91mzAPONFMjjKGv3MkCJaYe90TLXuXZ7lXmGLrNtrjaACJ6CGt0e63Bj75eCS+8Cdzof0CKiEO7XMhKVVqDuQQU8b2mGa3Ad7R2vbbbIFkgbDl1Y4rs6HFJ2C2gSv9CQ1B1I8Dfttb+e8R8sqoPZiRFrKfke7SviUq1sLHIix+vGpaEF5GhkXbOMn+jxhgQFSYKQrFCQ7nBLcYDU+EaIk1a4YLl1jVQQNhChuG0mIaPIS0MJkoT5Ez+v1k2xgl7oy2Naa9i21E4SLflj312SYSJIMi6hZq4um3azeOKe8LzqT0yjUW556rMpjSI9rippGlDB/uwKJ8cA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=citrix.com; dmarc=pass action=none header.from=citrix.com;
 dkim=pass header.d=citrix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=citrix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=f34UU+zAn43Oa7qp354ZgTy42S0hwTh3k6EY0XK3594=;
 b=KmRjBO3eLG6x6TqeiaIeWXO69eqfq4BWFZlMfMCxutW9k4lzRKds0L6/J77OgLUaPMlN99NRhJgm8O4KfETw5sfOmnS85VptUYsBzkX1kRsmw0x5OMlre4H6VompSji+w0nWJ34bWo5sy1ultJTUeUNVSw0uLNzvhB5iHDpKgW8=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=citrix.com;
From: Bernhard Kaindl <bernhard.kaindl@citrix.com>
Date: Tue, 01 Dec 2026 18:29:46 +0100
Subject: [PATCH v8 6/8] libxc: add xc_domain_set_memory_claims()
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-claims-main-v8-v8-6-d0e0d1630cc1@citrix.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796146196; l=3870;
 i=bernhard.kaindl@citrix.com; s=20261024; h=from:subject:message-id;
 bh=vKI/zRvyP26X1OyZxKDTd7MZsmtbORT40L8LK5kUX/I=;
 b=NxFPmboRaNtikQLfuBP4/aMnOTHCG3h0ZBbI4LIard/pPRJ4soskWD9aGwfHaHfD4ldgNT5UF
 O2G+GluIGTDB2tQclZg6k55UNbDqKDKmm18rNSvKG9NxCLAKFzZWtz6
X-Developer-Key: i=bernhard.kaindl@citrix.com; a=ed25519;
 pk=oIjnI/us0Uh5d/WP18V5IQq/FrLPUp+W0JAhJ9QCQIs=
X-ClientProxiedBy: VIUP296CA0149.AUTP296.PROD.OUTLOOK.COM
 (2603:10a6:800:34c::17) To LV3PR03MB7707.namprd03.prod.outlook.com
 (2603:10b6:408:28b::21)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV3PR03MB7707:EE_|DS0PPF05D0BD7C3:EE_
X-MS-Office365-Filtering-Correlation-Id: de8ff9bc-44e4-4a9a-b353-08df4fd0cae2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|7416014|11063799006|6133799003|261009223027099003|22082099003|18002099003|56012099006|10067099003|261021121427099003|261028144727099003|261102123227099003|261022105027099003|261026121527099003|261026140227099003;
X-Microsoft-Antispam-Message-Info:
	axeJuffkVkPtaWb6ehDyxCBliUUPJwoWQTEgiImUGobevlSN/IqkqnTGGUk0Q0w/wY0jPqz4dA1d21C7Q7YsKel2vuDADPv6T31dsfWWBtmBw0B6dPod302n3chGbN9Z9UgFithZ/cQFdcBw7HrdqR+WwUMLBF1mm/oc8Uw+whToy3Q4sWJ+vwJnnExuYqJCxH0+exEu2PRQQ4lOiRulYg4XZb5ByiQHNLNinVHSDqGeIM3F9jJtHIxHyWZRPslruTBoVjiiaNyJLPb7O5crhG15pU0KjyiOSQxNJo/NxDfsr7L/U92ZfZegzhnen/MyZoV8k98HRjt2OU5+mdxJYb4LetKErwQnX7k4On1jfOFu9QPtOnuQ3zt0wnoD/zcXHqK1e8tyr84IxJPqAfTJodBQhE7BcLDFCBh3UDuBfqKDeouXA0rLojK7+hcBKo88I80L2St5hcWTJFLEzsNs3V66Kpo2uIF7OtTA/iTJUAtN4d81qC4pcTsToEoqFTAvLuG0yl8YbDaqmiQKWz2A+bh3SmFe+VpEHZd0PiW+WHPSVfjOgSDIkHkOH5nm0RWirzzuqRNAFAC/RckeW3gRDtGxkz8mi72sSmlK3O/s514=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV3PR03MB7707.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(7416014)(11063799006)(6133799003)(261009223027099003)(22082099003)(18002099003)(56012099006)(10067099003)(261021121427099003)(261028144727099003)(261102123227099003)(261022105027099003)(261026121527099003)(261026140227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?bUptSzh4ZktRUTRnMGF1SmNhVEdhUTNrQ0dhMThiUTVVb3F1MUgvZmg2SEhn?=
 =?utf-8?B?ajdRUU5sSVlnTitzdnloZmdnajFBRUlZVmt1Q29pQ0RXMWRUWkZ6MHBzalFQ?=
 =?utf-8?B?dHBBdC8xNkdQZkc5cWxmcVpPdHlORERHUmZBcWYvazlTblpGV2FSV1RKWHVS?=
 =?utf-8?B?K0FmSGM0WmJSNURKblI5alFGZmRCaHE4cmsvSG9DZkpXSk85NE1Xak1uVkY1?=
 =?utf-8?B?V3pqL29rdlhmbk5SbDVRVEhuS2hPeWpUbjBlYVNmYWFnRzlNZStiSk5IT3J1?=
 =?utf-8?B?UndabDlYKzFHeGk2R0NEQ0lxMXFWTUdxRFV6cjZOdG1DcUZUYWJvRnJqSlQx?=
 =?utf-8?B?Q3F2eXN6cFFJelFTYkNpTFBnYldRaHBLNStGcVJicU9mQ1dKUi9wclBwaDQw?=
 =?utf-8?B?L1FvNjdGQ01qMEJUTW9LWVNuUDd0bitCaHFzYXNRaG1QdGR3Yk1lcFlDU3hE?=
 =?utf-8?B?MXFNVzdjZEY2cndxYm93M0JwV2FjVDZMSktOYThmZGJld2Z2cUhGKzB3MHJT?=
 =?utf-8?B?RFFsM3h2L2k3L0VlZkVqWGI0aGJuSDYzZ0MrNjRJN3lRUkFHRERRTlUzcU51?=
 =?utf-8?B?U05jcXlEN2NZbkVLYXVnY2dZWEhqM0JZZElUbFNIVU1heDVtSnZRaWZWUVY3?=
 =?utf-8?B?b3NCdVhUbC90b3RoZkJMcVZBblhxUE1XZ1FuZXIwcjQrVlNsZFRucU9tZlF6?=
 =?utf-8?B?T3Q3bVBmektmZ1doMFQrbUZ4cCtRdmtiVXc4UHcrak8vV0NjTEdvVFVVM3Bu?=
 =?utf-8?B?d2tjeHRicCtZVGJxWElKVWJzZ0NHWjRFekVRTlJOTk5oUmE4NkxmU1k0OFVl?=
 =?utf-8?B?U3ora0xWSFRGVW5WSlExdXZKUW41MC9JbXA4cjRMZ1BxenYyT1V3ZmswK2dU?=
 =?utf-8?B?T2F0NUNDVEZ5Z3Q1RE9QVzFudnZNSjFXT2toNXNLeWt3YWhHb3B4V0x1ZDd3?=
 =?utf-8?B?ZzB3QlRXWCs1L0o4bS9scVorR0V3R2toMGJacVBaYmUzK2U0Zi9wTWs0NXhs?=
 =?utf-8?B?SHNvTzRnNFl1WEh2czRrdlNsSVJ5Mjhkak90OU1STEJwSW56WWs3N2VsZnBK?=
 =?utf-8?B?ZjhmR1JMMlgwMCtEQTZraFByMGduVG10b1V6Zk1nUDNMUEFrcE1nWGxPQnN1?=
 =?utf-8?B?Ym9tQXVEc1FEbVlKVGRtWmdBazVZY3FsN1ZQaEtvdWVQL2JzN2t2Vzk2eTky?=
 =?utf-8?B?dlFlTlpZQ3hJcThmQ3YvckNZK296dDIvT3R2ZDlBSGhjN2FHZlFFSXdQUHIw?=
 =?utf-8?B?RDFQclB4aS8wYkk5UmtQUUlwK24yTHhkKzBIQ0k0VUlIZTk5YkpyMGd5MEhN?=
 =?utf-8?B?UU51Ymx1M054bWtOVXJ0aElBQjZPUVhweE9FelV3S0p1U0J3NmVZbzg5akt6?=
 =?utf-8?B?czRYdkdHOU0yYW9mSlEyWFFTR0dsTTFFSTVYdjN2cE5wZVNLS2pjWjArcldI?=
 =?utf-8?B?UkN1RExpZUFxUjJMeDdqV2lianBML0pyQXExSUova1BoUXU1SHc4RWJoekdp?=
 =?utf-8?B?Skt2YVlxaS9Lb29YZnFyb2R5empQcjRPYm03MVFvQk1OeHUvT2s2ZTliMWd6?=
 =?utf-8?B?MFpTdG9XOWR2djZmd2dYMUtpSGl6MHZZTC9qcE5nT2k2UTBnU1RBeEd1VmVr?=
 =?utf-8?B?QU03MkFUYU5hYnIzbHRZRXFpcG44VHQ5cW9QR3ZiNkJzN29UMFFpR2w1SEp1?=
 =?utf-8?B?TkpMSnhpWUZaRnZVY3FTUzF4WEIydEdnaTZIajNydmVRM2dMd01lQlZzaElC?=
 =?utf-8?B?blEwTEN1YnBuMVBkZmF2ZXlUaklhL0lGNVFBN2VvUmxwVkZMemp4NGF3QkxK?=
 =?utf-8?B?TEZmVytrc2w1MzdCMkNvalBPYWRvaFdVNml5NWtxWWpqMzBuT242Vkd6bGtv?=
 =?utf-8?B?RTFHeThMUnU2L3R0cCtHQmtPaWxpQ3dZYVhFeGUxRG0zTjN2cVY3RjQ4c29x?=
 =?utf-8?B?ajJOcmQwSWhQTEZBUVhGcXo3TTdmSkZqUE0xTUJVK3loT293bjFOWTJFdnJ6?=
 =?utf-8?B?M0twWDVnOXFBZzg2eXVnWU1OTmxEZE9qdjFMYjhKMm5iOVc2R1JScjdubW00?=
 =?utf-8?B?WHIvK1R4ZXRhVmxpOTJPQUFWUnFsajJKZWlqdEx0WkpxU3JwLzBNUnpHYTVj?=
 =?utf-8?B?cU5SSmRtVCsrOHp1MkZQNUlwYlhDWnBvVFhxUG1CbVdPWmFGd2lvNXZjWHdU?=
 =?utf-8?B?RXloNDVZc2txT2w4Y2J6TFRhZzRNTWpqYXFJSmNCK25SM2c4ZkFuYkt4dFZp?=
 =?utf-8?B?MFVHbGpIRWYvM3BCNXp3WWI3dUgxTnFHVk1aL0F3cGtEd2Nua3R6TkRlNTBU?=
 =?utf-8?B?MWRoTjg4TTJOVjJQNnNGWjMwazFncnJycmlheVJQNnBiYkFxeTNXdXIxMkk3?=
 =?utf-8?Q?A9lnhaZRzFvUiyIQ=3D?=
X-OriginatorOrg: citrix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: de8ff9bc-44e4-4a9a-b353-08df4fd0cae2
X-MS-Exchange-CrossTenant-AuthSource: LV3PR03MB7707.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 17:30:28.7800
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 335836de-42ef-43a2-b145-348c2ee9ca5b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ZgTYOwUSiZfTrVTg3eGRHuLtGJIuYQbwXouusC5EGWApS/Z6u6a2MT8tEB4yVOHtcBYvp0wkjV5CingxepDbvlToWYJUG3Stk/xmYtipT3c=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PPF05D0BD7C3
X-purgate-ID: tlsNG-ef75cf/1796146231-348C9AE4-CDDDEE25/0/0
X-purgate-type: clean
X-purgate-size: 3872
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add xc_domain_set_memory_claims() as the libxc wrapper for
XEN_DOMCTL_set_memory_claims.

Passing NULL for claims and zero for nr_claims releases
all claims without allocating an array buffer.

Suggested-by: Andrew Cooper <andrew.cooper3@citrix.com>
Assisted-by: Vibe:Mistral-Medium-3.5, Copilot:claude-opus-5-5 # review
Assisted-by: Copilot:gpt-6.2-astra, Copilot:gpt-6.2-sol # review
Signed-off-by: Bernhard Kaindl <bernhard.kaindl@citrix.com>
---
v8:
- Refactor the submission into smaller topic-focused patches.
- Split the get/set operations into dedicated code paths.
- Rename the operation to XEN_DOMCTL_set_memory_claims.
- Rename the wrapper to xc_domain_set_memory_claims().
- Drop the mode argument. This dedicated set wrapper uses
  DECLARE_HYPERCALL_BOUNCE_IN() because the array is input-only.
- Rename the arguments, pass the array before its count, add const
  where appropriate, and improve the documentation.
- Add a CHANGELOG.md entry for per-node NUMA memory claims, listing
  XEN_DOMCTL_set_memory_claims/xc_domain_set_memory_claims().
---
 tools/include/xenctrl.h     | 10 ++++++++++
 tools/libs/ctrl/xc_domain.c | 24 ++++++++++++++++++++++++
 CHANGELOG.md                |  4 ++++
 3 files changed, 38 insertions(+)

diff --git a/tools/include/xenctrl.h b/tools/include/xenctrl.h
index 6f4ea7ca62..f2ce836c9c 100644
--- a/tools/include/xenctrl.h
+++ b/tools/include/xenctrl.h
@@ -2670,6 +2670,16 @@ int xc_domain_set_llc_colors(xc_interface *xch, uint32_t domid,
                              const uint32_t *llc_colors,
                              uint32_t num_llc_colors);
 
+/*
+ * Atomically set a domain's host-wide and per-node memory claims before
+ * its creation finishes. The domain must have no outstanding claims.
+ * Each array entry reserves pages on one NUMA node or host-wide.
+ * Pass NULL for claims and zero for nr_claims to release all claims.
+ */
+int xc_domain_set_memory_claims(xc_interface *xch, uint32_t domid,
+                                const xen_domctl_memory_claim_t *claims,
+                                uint32_t nr_claims);
+
 #if defined(__arm__) || defined(__aarch64__)
 int xc_dt_overlay(xc_interface *xch, void *overlay_fdt,
                   uint32_t overlay_fdt_size, uint8_t overlay_op);
diff --git a/tools/libs/ctrl/xc_domain.c b/tools/libs/ctrl/xc_domain.c
index 94cfab0fa1..35143d00db 100644
--- a/tools/libs/ctrl/xc_domain.c
+++ b/tools/libs/ctrl/xc_domain.c
@@ -2222,6 +2222,30 @@ out:
 
     return ret;
 }
+
+int xc_domain_set_memory_claims(xc_interface *xch, uint32_t domid,
+                                const xen_domctl_memory_claim_t *claims,
+                                uint32_t nr_claims)
+{
+    struct xen_domctl domctl = {};
+    DECLARE_HYPERCALL_BOUNCE_IN(claims, sizeof(*claims) * nr_claims);
+    int ret;
+
+    if ( xc_hypercall_bounce_pre(xch, claims) )
+        return -1;
+
+    domctl.cmd = XEN_DOMCTL_set_memory_claims;
+    domctl.domain = domid;
+    domctl.u.memory_claims.nr_claims = nr_claims;
+    set_xen_guest_handle(domctl.u.memory_claims.claims, claims);
+
+    ret = do_domctl(xch, &domctl);
+
+    xc_hypercall_bounce_post(xch, claims);
+
+    return ret;
+}
+
 /*
  * Local variables:
  * mode: C
diff --git a/CHANGELOG.md b/CHANGELOG.md
index f967437eda..64c0f87062 100644
--- a/CHANGELOG.md
+++ b/CHANGELOG.md
@@ -17,6 +17,10 @@ The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/)
      afterwards.
 
 ### Added
+ - Support for per-node NUMA memory claims, so toolstacks can reserve memory
+   on selected NUMA nodes while building a domain:
+   - XEN_DOMCTL_set_memory_claims/xc_domain_set_memory_claims() atomically
+     sets a domain's host-wide claim and per-node claims.
 
 ### Removed
  - On Arm:

-- 
2.43.0


