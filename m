Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97B9B606A31A
	for <xen-devel@archiver.kernel.org>; Wed, 23 Dec 2026 10:42:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=3Dcbo9Ju
Received: from list by lists.xenproject.org with outflank-mailman.1546418.1721390 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgJnK-0000U6-EQ; Wed, 23 Dec 2026 10:42:06 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1546418.1721390; Wed, 23 Dec 2026 10:42:06 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgJnK-0000Tz-BF; Wed, 23 Dec 2026 10:42:06 +0000
Received: by outflank-mailman (input) for mailman id 1546418;
 Wed, 23 Dec 2026 10:42:05 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Roger.Pau@amd.com>) id 1xgJnJ-0000Tt-AW
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 10:42:05 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xgJnI-008Ety-JC
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 11:42:04 +0100
Received: from [10.42.69.3] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Roger.Pau@amd.com>)
 id 6b2ba571-8faa-0a2a0a5109dd-0a2a4503e88c-34
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 11:42:03 +0100
Received: from [40.93.201.50]
 (helo=CY3PR05CU001.outbound.protection.outlook.com)
 by tlsNG-33051d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Roger.Pau@amd.com>)
 id 6b2ba57a-b64b-0a2a45030019-285dc93264ab-3
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 11:42:03 +0100
Received: from SAWPR12MB999315.namprd12.prod.outlook.com
 (2603:10b6:806:560::13) by CH8PR12MB9766.namprd12.prod.outlook.com
 (2603:10b6:610:2b6::10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Wed, 23 Dec
 2026 10:42:00 +0000
Received: from SAWPR12MB999315.namprd12.prod.outlook.com
 ([fe80::5382:815f:5b37:73b9]) by SAWPR12MB999315.namprd12.prod.outlook.com
 ([fe80::5382:815f:5b37:73b9%6]) with mapi id 15.21.0731.011; Wed, 23 Dec 2026
 10:41:59 +0000
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=selector1 header.d=amd.com header.i="@amd.com" header.h="From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck"
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Mf9plk0nC5t9qV5KEUfHyc4go1oNA6844Dif36VNSS6nEOJAeddX2z8V3hd+X+eFg5H72SM4e5MNn5SV/nrf9E/JriDrWLKVtowbllHKPFMMXnlnJU68SLmz8X4qFXzuBbAK2t/VQtc/uJGxUWtnu6JsjxU05FcL4EA8F6j0Gye6Djo5scUkrYYXO78IWnG8zFnPFIJwHsfPhUdGXY5DEPr+0kbT1bbJ7XIt62lvCNb5VzrCY5nXhURw0AxLNkwuqg3hHFepDqRDAz8ZlltU6LbGTyyhnUDG9oRJQ1WCDZuT43BSKbEPboB/qolTlkNDzbFHjZf1iDkdp/cqh3vHjA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=q0j7OJHCjjNgqWTGE6D7elsL//udWmbtXvzX/fmrvOw=;
 b=mRZqZFcOkGHfZ1MbukFjP5fEmhbmD8PyHOIrROMfAyFFDTgS35lmDFUBSnXGoNOX4gW7dfLz51Y6xmeyD6VYKnHpPhiVp62S6ClE9hnG4wL6kBxzFW4M/sL5rvZSfJYMZPWbK9NzgwpAmIHIqk6hptQEQTRQNEw+jn8zBB5z25SNl9rbLaOxaXHIAVpInkTSX51nVks1Uz8DGZMRtIZ46ZPBK+ddB81lAp6GW1gmbXNqvfybDt2tpUGPq0EbC2Tj/Dszq1W6uPdl37ba31q9oy8IxZD2q2Vm+pOvJs+ERESk8sOxeYSYAmStxJnVZyJCTTY8GDJMp8uOmtRxzJkevA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=q0j7OJHCjjNgqWTGE6D7elsL//udWmbtXvzX/fmrvOw=;
 b=3Dcbo9Juhz+QqG2TZAlwh+pDPjIhJCS54qUp119LDrUYnRabsh0KET8bizbw7FV4j4u3+lkgIa0XrzfU2nt6asT0ogBvLrP3ah1eopZ7CXuoNF5mzHPGXnTf38A6OLypygzVHE1W7DOy8qDQ327D1ARF7Dg9LGP7nqx25jIrqJo=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Date: Wed, 23 Dec 2026 11:41:57 +0100
From: Roger Pau =?utf-8?B?TW9ubsOp?= <roger.pau@amd.com>
To: Vitalii Komisarenko <vitalii.komisarenko@mind.be>
Cc: xen-devel@lists.xenproject.org
Subject: Re: [PATCH] Add design note for using ceedling for tests
Message-ID: <ayuldR3t9gPR5hEO@Mac.lan>
References: <20261124152947.1403644-1-vitalii.komisarenko@mind.be>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261124152947.1403644-1-vitalii.komisarenko@mind.be>
X-ClientProxiedBy: MR1P264CA0186.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:501:58::15) To SAWPR12MB999315.namprd12.prod.outlook.com
 (2603:10b6:806:560::13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SAWPR12MB999315:EE_|CH8PR12MB9766:EE_
X-MS-Office365-Filtering-Correlation-Id: 8750bed6-23a1-4c5d-0149-08df60e15f8a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|56012099006|11063799006|5023799004|8126099003|6133799003|3023799007|22082099003|18002099003|260925021911599003|261022105027099003|260925022911599003|260925021311599003|261026140227099003|261021135927099003|261022113327099003|261026121527099003|261021123027099003|261022115727099003|261028144727099003|261022075727099003|261102123227099003|261102125427099003|261021121427099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	Ml3WAQOSMl2X02YwuJcPWR3wEOhmx4N+iVMJ5wQ0gCac+CWkeJVIjnEIjWzGaorUYG+ui4Vv4A2q2BlhX/2YQQmtGUqb3VlRQR4erUN10vGe0l8JsQ3Qh4FhT2dVp/YunSvDH9dXaQ3QHu+KWcD7aX+NGKM2uuCJVQU720rBS4qU3LLniWL+HT67ukcjADFDVBcNy05JP7O2E2G/rm0i70ywz8ncI4VbKCjlW+Hien/1h4NrKc+MhwoSgHNNft5n6Pjt4Dhvpgc5LQncSLHMyLQMvBvKgrexqpGoTBQRExBkxHuGzs01lrVcTFp9QvobGd5ho/GFN5eu8q0/Kl6iF/1UjFkr85hAeGjmKddawHXUvoEjPSf2SD9meXd/S7O2bBGLIba/8oUDbhButZVrza9XTpXsQiyiosMmULfV+2QsiYc7CQoAE5Lol1AWMu83IFbY2Xhh0GvzwfAgRABYciIiz2bngz4nS0xXRU2gx11u0kABb7KInG1M6p8A1BAzMfvSjVU22143sHihK7HHZ/Fm3+lt8Xv4zX+AVeEpTi5AbaokjH+vZAyOQaTgyyISuHVUXENaFvZwoZCFIhT6VIHNCnbAzWrAZF5fQAD1pHE=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SAWPR12MB999315.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(56012099006)(11063799006)(5023799004)(8126099003)(6133799003)(3023799007)(22082099003)(18002099003)(260925021911599003)(261022105027099003)(260925022911599003)(260925021311599003)(261026140227099003)(261021135927099003)(261022113327099003)(261026121527099003)(261021123027099003)(261022115727099003)(261028144727099003)(261022075727099003)(261102123227099003)(261102125427099003)(261021121427099003)(261009223027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?NG53WkovMzVXQzV2NjVDNzZmeElPRFlVb3p0dU9nR1VXS1YwRVhsRkppYkJy?=
 =?utf-8?B?cEIycUw0VzhOUS8xK2V2aUc1WTBZcUliQUhOUGl6Q1kxc3lhaHJqSVRzeTBs?=
 =?utf-8?B?Wk0zNGVqY21SSHZGUFQzaHFaMWhnV2ZsbXJ5dGhlWjJ6VEdnUzV2Qk51Y1RM?=
 =?utf-8?B?dWZtSzI1enkxZ0RoSVRHWHhwMHpVSlVVTm4yTjMwRU1uZUg3T2lYcGs5MVRM?=
 =?utf-8?B?ZFROeFpSbExQcjQ0b1dXK0xhbXlIRkQ5VUpQSG5oRU84MFJvZ1FYS0c5TUIv?=
 =?utf-8?B?L2pvZDMxQ1ZRV215b0JnOXZBcG5TdUNyWmdDa0tWTTFqQnNMUWNhbm9jVG1N?=
 =?utf-8?B?ZmpTY3k5NndrZjFWdmVVZWNHS3JpKytydTUrbDN4SWJEd3V5TEUreTVaMWFy?=
 =?utf-8?B?NXVMUDEwQ3IzWFVmOW9qTWJyaHZySlRNS0x1Yk9sVzVBY3lCNTRVRmFpLzFm?=
 =?utf-8?B?Ti9VRktwYW5ucTE5Wmk5TVBvMVh6V1I2LzVteGE0U3hUcXVNZnVVb2lQSXFQ?=
 =?utf-8?B?b1Bua0NKZ2dRTEJBenByQWJYQzh0MFNSTXMvTXM2OWNINkRVcnk5WHF1V3lN?=
 =?utf-8?B?NVk2TUtyWVhXUXRtL21uRjZJNTRsb1BOUVB0YU9NRjlHaU5NL1hoMmRCVDI5?=
 =?utf-8?B?MDBkNkhoK21UZTg2NkUvekc5c0tLTDJEcFMvQW1KdVJSTWxGTTBDUklzaWMy?=
 =?utf-8?B?Tm1JVHljZ3YwcW1paEFEUG96ajBvNG41MCs0bk1tbVJGLzB1c29PTXhHaVpT?=
 =?utf-8?B?Y1ZTNFpTUHJPTUZBb04xR1hNdjlhNE1wVGlsU2RXM0gvOFVydm8vT2JISjh4?=
 =?utf-8?B?N1BpZVc4dGdyb3ptSzBPeXRnQ2g2N1d0aHhQL01SSlZoS0JRZ3JFV1NvaUFv?=
 =?utf-8?B?TmJVR0RqcnpLbVpxNmpHMGxBSy9RSjNUVVdWUFBJY2hEQnA5WG9tK2x0czNp?=
 =?utf-8?B?UHBVK0w3eUxKeXFnaGMxeVBEaEhDL0FTVzdqWUdHdWRCdmlFcnFTYlp4QUtW?=
 =?utf-8?B?eURVdDRBZUNFamJsWVJOdERSUFdVQTZQS2RsS0kvZWZwRVAraHYvemhYckxI?=
 =?utf-8?B?L1pLMVg2RnhEOFRuUTFjOWJmQkFMOEdUV3U3V3ROYTZ2MG5PVWZmOG9HRlNY?=
 =?utf-8?B?M3dqSm1FdHUzL0Q5ZHFUbkxpU3hXWitjNW5BUnNuR1l1WjkxUmVZRENYU2lu?=
 =?utf-8?B?SHR5WmJxM3dHV2RJb0VFdUs1V1hCSjFxYVNmSFZ6YXdzNWM0Q0tZRGxMM0tK?=
 =?utf-8?B?T1FxVzNTb253bk9iMC9IMG1LeCt6aXE1bThuaXN4WXo5Rm5pVmpOOVd2OE5S?=
 =?utf-8?B?UHJjdVRzQ1Y4R1I2VnkwTzZnYXZLZDhZRnZDWm1pdGloalZtMGhKVklmMzRi?=
 =?utf-8?B?eG9Sb05vbHNIUVlFVzJ0U3VjTEEveEVja3FTVU9kS2FlQW9XRzZPcUtoNDhh?=
 =?utf-8?B?WGV6SDhXL0NEUndBSSs3Rm8rcTlqNXE1dVJSRlhQMDg3NXhZN1czS3FsaHJ4?=
 =?utf-8?B?bUhVN1ZuYnU5a2RSYWEzVmpjRUFVdkcxeXJyUk5qTUxXTlMwd05MeXFYdWs3?=
 =?utf-8?B?dCtGV2JNM3M4SFdCMnFHRzhPT1N1Ry8xNm9WN0dBRUxIMVBWcDUyNHRnRVJk?=
 =?utf-8?B?OGtpNWd1OStMQW5scWFicEZhcmRraUw3ZWI2akluT3IzdzdCSU9TdGVJTkUr?=
 =?utf-8?B?dkFNc0ZwNWFMcXg4VmNhcU9FYjl1S2RPZkFKc29OVVhXNVJiSmlIeGxRaEkv?=
 =?utf-8?B?MktGQkJGQ1BBbm9KMVpEbVI4RzJ2MmNKM0JXTC8vVk83d1BUcWg0QWVGQmdO?=
 =?utf-8?B?ZzlWeXVNTytvVWRuOG9YWTVIMThjcHU2LytZY3MxVDc4eVI1Ni80aEh0OFdJ?=
 =?utf-8?B?R0laRFZjRzQ0NUNUNllUSW15NXFQbHArQWFWU2JZY2NXS2xTUDZDeDZub3N2?=
 =?utf-8?B?YjU2U2FEYWlHNHF3NXZLUnlFZDVuTHRVbjQ4OU53NWl0RGU0c3ZEd3ZBbUhx?=
 =?utf-8?B?eHVzSUhXK0ZveENBMUNLSWhoWUV2OGwyT01qaEF5UXp2bnBKV1JsWitSM3FQ?=
 =?utf-8?B?NzY1Y2RkbXBWY0hmWHRIN2kzdVBhYUEyWk5KbEtzKzlmVmVtSzdQS29EaUtF?=
 =?utf-8?B?d1JzZzVTRXUrTnlYbG55azIxa1hKc0NEN3hKNDh5cmZrMzJTUlR6YWllYlp0?=
 =?utf-8?B?YTcwbFBDcU55VXYwekUrMEtXdjk4WVpENllvWjN1ZHdxV3E4TC9DMFFpNmNK?=
 =?utf-8?B?Rk9lNzE5czRHaitDbk83Y25FQkQzMC9nOHNaSkNKNWFGaUhsUERwbUdwRFFm?=
 =?utf-8?B?ekp3UkFja2hmRHpYbGd5em4wSjJ2TlpwbzZNcHZhclBTVkN0V2U5dz09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8750bed6-23a1-4c5d-0149-08df60e15f8a
X-MS-Exchange-CrossTenant-AuthSource: SAWPR12MB999315.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 10:41:59.8794
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: JCsPrqp+GZQvOwT5VmE62cqWXi3td3Z72ffh9AbjAYrOSWRTzJlGBMDra2nu8WRM3t0Oe+veK6voFka6wkYlEA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH8PR12MB9766
X-purgate-ID: tlsNG-33051d/1798022523-3114D87D-E04C0642/0/0
X-purgate-type: clean
X-purgate-size: 28274
X-Spam-Status: No, score=-22.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Nov 24, 2026 at 04:29:47PM +0100, Vitalii Komisarenko wrote:
> Signed-off-by: Vitalii Komisarenko <vitalii.komisarenko@mind.be>
> Signed-off-by: Hugo Cornelis <hugo.cornelis@essensium.com>
> ---
>  .../fusa-ceedling-design-note.rst             | 575 ++++++++++++++++++
>  1 file changed, 575 insertions(+)
>  create mode 100644 docs/fusa/test_framework/fusa-ceedling-design-note.rst
> 
> diff --git a/docs/fusa/test_framework/fusa-ceedling-design-note.rst b/docs/fusa/test_framework/fusa-ceedling-design-note.rst
> new file mode 100644
> index 0000000000..4bee0b9b74
> --- /dev/null
> +++ b/docs/fusa/test_framework/fusa-ceedling-design-note.rst
> @@ -0,0 +1,575 @@
> +:orphan:
> +
> +====================================================
> +Unit Testing Xen for Functional Safety with Ceedling
> +====================================================
> +
> +:Date: 2026-10-27
> +:Author: Vitalii Komisarenko, Hugo Cornelis
> +:Audience: Xen FuSa team
> +:Purpose: Design note -- the approach, rationale and developer guide for writing
> +          Xen functional-safety test procedures with Ceedling.
> +:Status: Draft
> +
> +.. contents::
> +   :local:
> +   :depth: 2
> +
> +Summary
> +=======
> +
> +The Xen Functional Safety (FuSa) effort verifies each low-level
> +requirement with executable test code -- a *test procedure* (TP) --
> +that traces back to the requirement it checks.  We write those TPs
> +with **Ceedling** (the Unity assertion library and the CMock mocking
> +generator, orchestrated by Ceedling).
> +
> +These three properties make Ceedling a good fit:
> +
> +* **Auto-mocking.** CMock generates mocks from headers, so a single
> +  Xen function can be isolated from its dependencies without
> +  hand-written stubs (such as device tree, platform, and per-CPU
> +  state).
> +* **Configurable toolchain.** Ceedling lets us override the compiler
> +  and the test runner, so tests are cross-compiled for ARM64 and
> +  executed under ``qemu`` on the target ISA.
> +* **Mature documentation.** Ceedling, Unity and CMock are well
> +  documented and the configuration is self-documenting.  This lowers
> +  onboarding cost and supports tool-qualification reasoning.
> +
> +Consequently, the FuSa effort does not need to modify the Xen source
> +under test.
> +
> +The rest of this note gives the rationale (why Ceedling), the
> +framework mechanics (how it works), and a step-by-step developer guide
> +with a complete worked example.
> +
> +
> +Context and goals
> +=================
> +
> +The FuSa approach is **requirements-based**:
> +
> +#. For each target function the control flow is analysed into
> +   low-level requirements (LLRs).
> +
> +#. Each LLR gets test cases (TCs) with boundary-value sub-cases.
> +
> +#. Each sub-case gets an executable test procedure (TP).
> +
> +#. Related LLRs trace back to the same high-level requirement (HLR).
> +   An HLR is authored by taking a product requirement plus the
> +   function's design spec and stating, in a "shall" form, what the
> +   implementation does to fulfil it.
> +

Extra newline?

> +
> +Traceability is maintained from the test code back up to the
> +high-level requirements.  TPs are at the bottom of the ``HLR -> LLR ->
> +TC -> TP`` chain.
> +
> +Testing Xen source at this granularity has to satisfy several
> +constraints:
> +
> +* **C, at function granularity.** The units under test are individual
> +  Xen functions in C code (for example ``preinit_xen_time``).
> +* **Isolation from the rest of the hypervisor.** A C code function may
> +  pull in device-tree lookups, platform hooks, per-CPU state and ARM
> +  system registers.  These must be replaced with controllable
> +  substitutes.
> +* **The ARM target ISA.** The code reads ARM CPU registers and is
> +  built for ARM64.  Tests should be executed on that ISA.

If this is an arm64 specific document, shouldn't it be in an arm64
prefixed folder?

> +* **Boundary-value, sub-case-structured tests.** TCs define
> +  equivalence classes, normal-range boundary values, and robustness
> +  conditions, with one TP per sub-case.
> +* **Traceability and evidence.** Each TP carries the TC ID it
> +  realises.  The effort must evidence requirement compliance and
> +  robustness alongside structural code coverage.
> +* **No source modification.** Instrumenting a function for testing
> +  must not change the Xen source under test.
> +
> +
> +The decision: Ceedling
> +======================

I'm not a native speaker, but this seems a bit weird.  Since the start
of the document the usage of Ceedling was kind of assumed.  I won't
call this a "decision", because there are no alternatives to Ceedling
suggested up to this point in the document.  A "decision" should
involve a choice over a set of options, but there are none discussed
here.

> +
> +What we chose
> +-------------
> +
> +**Ceedling** is a Ruby-orchestrated bundling of the **Unity**
> +assertion library and the **CMock** mocking generator.  It is chosen
> +as the unit-test framework for FuSa test procedures.  Tests live in
> +``xen-integration/automation/ceedling_test``, are built with an ARM64
> +cross-toolchain and are executed under ``qemu``.
> +
> +
> +How it meets our needs
> +----------------------
> +
> +Each constraint above maps onto a concrete capability (the mechanics
> +are detailed under `How Ceedling works`_):
> +
> +* **C-native testing.** Unity's ``TEST_ASSERT_*`` macros and CMock's
> +  generated mocks are plain C.  There is no C++/C impedance when
> +  asserting on C types or mocking C functions.
> +* **Auto-mocking of dependencies.** CMock generates a mock from a
> +  header by prefixing ``mock_`` (this is configurable) and isolating
> +  the unit under test without hand-written stubs.
> +* **White-box access to internals.** A TP compiles the unit under test
> +  so a test can drive internal paths and read file-scope state to test
> +  internals without editing the source.
> +* **Execution on the ARM target.** Ceedling's configurable tools
> +  cross-build with ``aarch64-linux-gnu-gcc`` and run the executable
> +  under ``qemu``, reflecting real ARM system-register
> +  behaviour.

As noticed before, you are making architecture-specific text to what
otherwise seems a generic document.

Also, "reflecting real ARM system-register behaviour." is a kind of
dubious claim to me.  ARM execution is out-of-order, and the emulation
in QEMU AFAIK is still sequentially translating each instruction.
Functional testing is likely fine, but it's not a microarchitectural
simulator.

> +* **A mocking model that matches boundary-value TCs.** Each sub-case
> +  is expressed as a small, explicit set of expectations with one TP
> +  per sub-case.
> +* **Coverage evidence.** Ceedling's ``gcov`` plugin produces statement and
> +  branch-coverage reports tying executed TPs to the LLR branches they
> +  cover (``./runtest.sh coverage``).  The same TPs also build with
> +  ``clang-19`` and ``llvm-cov`` source-based coverage
> +  (``./runtest.sh coverage-llvm``), which adds MC/DC.
> +* **Zero source footprint.** The source stays untouched at all times.
> +  A ``panic`` is intercepted by a small link-time shim.
> +* **Mature documentation and a self-documenting configuration.**
> +  Ceedling, Unity and CMock are well documented
> +  (`throwtheswitch.org <https://www.throwtheswitch.org/>`_),
> +  and the main Ceedling configuration file ``project.yml`` is
> +  commented option by option.  This makes onboarding straightforward
> +  and supports evaluation of tool workflows by users.
> +
> +
> +Alternatives considered
> +-----------------------
> +
> +* **Unity + CMock wired up by hand.** This is essentially what
> +  Ceedling *is*, minus the orchestration, mock generation and
> +  configuration.  Adopting Ceedling avoids rebuilding that
> +  boilerplate.
> +* **GoogleTest / GoogleMock.** These are C++-centric.  Mocking plain C
> +  functions and white-box testing of C static code is awkward and it
> +  adds an unused C++ toolchain.
> +* **In-hypervisor / kernel-style harnesses (e.g. KUnit-like).** These
> +  run tests inside or close to a running system rather than isolating
> +  a single function.  They do not give the per-function isolation or
> +  the requirement-to-test mapping that the FuSa process needs.
> +* **A bespoke harness.** Reinvents mocking and a runner, carries
> +  ongoing maintenance and has no ecosystem or documentation.

Oh, I see.  The alternatives are here.  Maybe this could be re-ordered
so it comes ahead of the formal selection of Ceedling?  You first
present each option with its pros and cons, and after the facts you
decide which one is more suited for the task?

The text presented here seems backwards to me: you first present
Ceedling as the chosen one, and the go over the alternatives.  It
makes more sense to cover them all first, and then explain why
Ceedling is the best for our use-case.

> +
> +Trade-offs and limitations
> +--------------------------
> +
> +* **Ruby / Ceedling dependency.** Ceedling is a Ruby gem; CI must
> +  install Ruby and the gem and it is version-sensitive (for example it
> +  is installed with ``--no-document`` to work around an RDoc crash on
> +  Debian bookworm's Ruby). Downstream safety baselines pin
> +  the exact gem version in ``test_configure.sh`` for reproducible verification.

The Debian specific issue seems like a nit, and I very much doubt you
want to have that written down in a formal document.  I doubt we will
go expanding this list with every possible quick needed for every
distro where people runs Ceedling.

> +* **CMock fragility on complex headers.** Generating mocks from real
> +  Xen headers needs tuning and sometimes post-processing of the
> +  generated mocks (this is explained in the harness ``README.md``).

What's "the harness" in this context?  I would avoid making references
to external repositories and file.  Those tend to go stale very
quickly, and no one notices.

> +* **White-box coupling.** Compiling the ``.c`` in and overriding
> +  macros ties a TP to the source's internal structure.  Consequently,
> +  refactoring a unit can break tests.
> +* **qemu execution cost.** Running on the ARM target adds build and
> +  runtime overhead and requires managing prebuilt kernel/rootfs
> +  artifacts and ``qemu`` images.
> +
> +
> +Partials (not used) and static functions
> +~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> +
> +Ceedling's ``partial`` module can expose ``static``/``inline``
> +functions and file-scoped ``static`` variables for direct testing, by
> +stripping the keywords and compiling a rewritten source file.  Xen
> +uses many ``static`` functions, so in principle partials would help.
> +
> +On this project, ``static`` functions are generally treated as
> +implementation details tested through public entry points, so the
> +``partials`` module is **not used**.  Note that because the ``.c`` file
> +is included directly, file-scope static functions and variables are
> +already in scope if an LLR or structural coverage objective requires
> +direct invocation.
> +
> +
> +How Ceedling works
> +==================
> +
> +Unity and CMock
> +---------------
> +
> +**Unity** provides the assertions (``TEST_ASSERT_TRUE``,
> +``TEST_ASSERT_EQUAL_*``, ...) and the test runner scaffolding.
> +**CMock** generates mock implementations of dependency functions so
> +the unit under test can be exercised in isolation and its
> +interactions checked.  Ceedling wires both together and drives the
> +build.
> +
> +
> +Auto-mocking (the ``mock_`` API)
> +--------------------------------
> +
> +Including ``mock_<header_filename>.h`` makes CMock generate a mock of
> +every function that ``<header_filename>.h`` declares (the ``mock_``
> +prefix is configured in ``project.yml``).  Each mocked function gains
> +a family of control functions, the ones used in the TPs being:
> +
> +* ``<fn>_ExpectAnyArgsAndReturn(value)`` -- expect a call (any
> +  arguments) and return ``value``.
> +* ``<fn>_IgnoreAndReturn(value)`` -- allow any number of calls, return
> +  ``value``; used for calls on the path that are not the point of the
> +  sub-case.
> +* ``<fn>_ReturnThruPtr_<arg>(ptr)`` -- fill an out-parameter through
> +  its pointer.
> +

Extra newline?

> +
> +
> +The white-box test file
> +-----------------------
> +
> +A ``*.tp.c`` file compiles the unit under test *in*, under a
> +``CEEDLING_TEST`` guard, after including the mocks and redirecting
> +anything that cannot be mocked through a header:
> +
> +
> +.. code-block:: c
> +
> +    #ifdef CEEDLING_TEST
> +    #include "test_support.h"
> +
> +    #include "mock_device_tree.h"     // CMock mocks of the dependencies
> +    #include "mock_platform.h"        // (mock_cpu.h, mock_event.h,
> +    /* ... mock_softirq.h, mock_vgic.h, ... */
> +    #include "panic_trap.h"           // trap panic() instead of aborting
> +    #include "unity.h"
> +    #include <asm/time.h>
> +
> +    #define SYSTEM_CLKFREQ (1000 * 1000 * 1000) // 1GHz
> +
> +    // Redirect what cannot be mocked through a header to local fakes:

This is a C file, so it should use C comments, ie: /* ... */, not the
C++ style (//).  This needs adjustment here and in all the other
examples.

> +    #define get_cycles        fake_get_cycles
> +    #define READ_SYSREG(reg)  fake_read_sysreg(#reg)
> +
> +    #include "time.c"                  // the unit under test, compiled in
> +
> +    #undef get_cycles
> +    #undef READ_SYSREG
> +    #endif
> +
> +``setUp`` runs before each test and resets the fixtures, including the
> +panic trap:
> +
> +
> +.. code-block:: c
> +
> +    void setUp(void)
> +    {
> +        test_device_node.used_by = 0;
> +        read_sysreg_count = 0;
> +        mock_rate = 0;
> +        mock_cntfrq_el0 = SYSTEM_CLKFREQ;
> +        cpu_khz = 0;
> +        panic_trap_reset();
> +    }
> +
> +
> +This is what "white-box" means here: the test sees the unit's
> +internals (file-scope variables such as a device node's ``used_by`` or
> +``cpu_khz``) and can inject fakes for low-level accessors -- all
> +without touching the Xen source.
> +
> +
> +Trapping ``panic``
> +------------------
> +
> +Some requirements are about calling ``panic`` (stopping
> +initialization).  A real ``panic`` would end the test process, so
> +``libpanic_trap`` provides a ``panic`` definition that records the
> +call and ``longjmp``\ s back:
> +
> +
> +.. code-block:: c
> +
> +    bool panic_trap_run(void (*fn)(void)) {
> +        panic_active = 1;

Why is this using 0/1 instead of true/false?  The variable declaration
and definitions are out of scope here, but I think it should be a
boolean.

> +        if (setjmp(panic_env) == 0) {
> +            fn();                 // returned normally -> no panic
> +            panic_active = 0;
> +            return false;
> +        }
> +        panic_active = 0;         // longjmp'd here from panic() -> panicked
> +        return true;
> +    }

You seem to use mixed coding styles in the examples.  The previous
example seemed to use the Xen coding style, with braces on newlines.
However the example here places the brace in the same line, plus there
are no spaces between parenthesis in the condition expressions.

> +
> +
> +So ``panic_trap_run(fn)`` returns ``true`` if ``fn`` panicked and
> +``false`` if it returned normally -- exactly what a pass/fail
> +assertion needs. (For functions with arguments or return values,
> +wrap the call in a parameterless local helper function).
> +
> +
> +Cross-compilation and execution under QEMU
> +------------------------------------------
> +
> +Ceedling's default runner executes the compiled test natively; the
> +Arm-target execution is built on its configurability rather than
> +provided out of the box.  In ``project.yml`` the ``:tools:`` point
> +compilation and linking at ``aarch64-linux-gnu-gcc``, and the test
> +runner is a project script (``test/script/run_qemu.sh``).  Tests are
> +therefore cross-built for arm64 and run under **full-system QEMU** (a
> +booted arm64 kernel/rootfs that executes the test), and the QEMU
> +return code becomes the pass/fail result.  The operational side of
> +this -- setup and commands -- is in `Developing a test procedure`_.
> +
> +
> +Developing a test procedure
> +===========================
> +

Double newline?  I find the usage of newlines is not equal, can you
please review the document to ensure single a double newlines are used
consistently?

> +
> +Prerequisites and one-time setup
> +--------------------------------
> +
> +The harness targets ARM64 and runs under ``qemu``, so it needs a
> +cross-toolchain, ``qemu`` and Ceedling.  ``test_configure.sh``
> +automates the setup:
> +
> +* installs ``gcc-aarch64-linux-gnu``, ``libc6-dev-arm64-cross``,
> +  ``qemu-system-arm``, ``ipxe-qemu``, ``ruby`` and the tools needed to
> +  build Xen, and a pinned ``ceedling`` gem (the version is set in
> +  ``test_configure.sh``);
> +* resolves ``XEN_SOURCE`` and builds Xen for arm64 if its
> +  autogenerated headers (``asm-offsets.h``, ``compile.h``) are absent;
> +* prepares the ``qemu`` kernel/rootfs images from prebuilt artifacts;
> +* generates ``project.yml`` from ``project.yml.in`` with
> +  ``XEN_SOURCE`` resolved.
> +
> +
> +Harness layout and configuration
> +--------------------------------
> +
> +
> +.. code-block:: text
> +
> +    automation/ceedling_test/
> +        project.yml.in                     configuration template (XEN_SOURCE substituted in)
> +        gcov.yml                           Ceedling mixin for "runtest.sh coverage" (gcov)
> +        llvm-cov.yml                       Ceedling mixin for "runtest.sh coverage-llvm" (clang)
> +        test_configure.sh                  one-time environment setup
> +        runtest.sh                         build / clean / run / coverage wrapper around ceedling
> +        test/
> +            test_xen_time.tp.c             TPs for the time target
> +            test_xen_pt.tp.c               TPs for the pt target
> +            script/run_qemu.sh             QEMU runner invoked as the test executable
> +            script/run_qemu_gcov.sh        QEMU runner for gcov runs; collects the .gcda files
> +            script/make_llvm_project.rb    derives project-llvm.yml (clang compiler and linker)
> +            script/compare_coverage.py     writes coverage/comparison.md from both reports
> +            support/llvm-profile-list.txt  limits clang instrumentation to xen/arch/arm/*.c
> +        libpanic_trap/                     link-time shim that traps panic()
> +
> +
> +Key choices in ``project.yml`` and what they do in practice:
> +
> +* ``:defines:`` adds ``CEEDLING_TEST`` to every test build.  The
> +  ``*.tp.c`` files use it to guard the mock includes, the macro overrides
> +  and the ``#include`` of the unit under test.
> +* ``:tools:`` sets ``:test_compiler:`` and ``:test_linker:`` to
> +  ``aarch64-linux-gnu-gcc``, so tests are built for arm64, and
> +  ``:test_fixture:`` to ``test/script/run_qemu.sh``, which runs the test
> +  executable under QEMU and turns its exit code into the pass/fail result.
> +* ``:cmock:`` controls how mocks behave:
> +
> +  * ``:mock_prefix: 'mock_'`` -- including ``mock_<header>.h`` in a test
> +    is what makes Ceedling generate a mock of that header.
> +  * ``:when_ptr: :compare_data`` -- for a pointer argument, an
> +    expectation compares the data pointed to, not the pointer value.
> +  * ``:enforce_strict_ordering: true`` -- expected calls must happen in
> +    the order they were set, across all mocks; an out-of-order call fails
> +    the test.  ``:fail_on_unexpected_calls: true`` also fails any call
> +    that has no expectation.
> +  * ``:treat_externs: :include`` -- functions declared ``extern`` in a
> +    header are mocked as well.
> +  * ``:treat_inlines: :exclude`` -- ``static inline`` functions in headers
> +    are not mocked; their real bodies are compiled into the test, so their
> +    own dependencies must be mocked or available.
> +
> +* ``:gcov:`` in ``project.yml`` is not used for coverage runs.  The
> +  ``gcov.yml`` mixin, merged by ``./runtest.sh coverage``, enables the
> +  ``gcov`` plugin and sets the arm64 tools, the ``qemu`` runner and the
> +  ``gcovr`` reports; see `Building and running`_.
> +
> +
> +Worked example: ``preinit_xen_time`` "no compatible timer node"
> +---------------------------------------------------------------
> +
> +
> +The requirement and test chain
> +~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> +
> +* **HLR** ``xen-req-a4fd1852-...`` (`time.hlr.req.md`_)
> +* **LLR** ``xen-req-a589eb2d-...`` -- *the* ``preinit_xen_time``
> +  *function shall, via* ``panic``\ *, stop system initialization when*
> +  ``dt_find_matching_node`` *fails to find a compatible timer node.*
> +  Trace Parent -> the HLR.  (`time.llr.req.md`_)
> +* **TC** ``xen-tc-9130877d-2309-468b-af15-d4d1bdabed98``
> +  (`time.tc.md`_), Requirement -> the LLR, with two sub-cases:
> +
> +  * **SC-01** -- a compatible node *is* found -> ``preinit_xen_time``
> +    must **not** panic.
> +  * **SC-02** -- no compatible node is found
> +    (``dt_find_matching_node`` returns ``NULL``) ->
> +    ``preinit_xen_time`` must panic.
> +
> +* **TP** -- one function per sub-case, in ``test_xen_time.tp.c``.
> +
> +
> +The test procedures
> +~~~~~~~~~~~~~~~~~~~
> +
> +.. code-block:: c
> +
> +    /// @procedureId xen-tc-9130_TP-01
> +    /// @testCaseId  xen-tc-9130877d-2309-468b-af15-d4d1bdabed98
> +    /// @subCase     xen-tc-9130-SC-01
> +    void test_xen_tc_9130_TP_01(void)
> +    {
> +        dt_find_matching_node_ExpectAnyArgsAndReturn(&test_device_node);
> +        dt_property_read_u32_IgnoreAndReturn(false);
> +        platform_init_time_IgnoreAndReturn(SUCCEED);
> +
> +        TEST_ASSERT_FALSE(panic_trap_run(preinit_xen_time));   // did not panic
> +    }
> +
> +    /// @procedureId xen-tc-9130_TP-02
> +    /// @testCaseId  xen-tc-9130877d-2309-468b-af15-d4d1bdabed98
> +    /// @subCase     xen-tc-9130-SC-02
> +    void test_xen_tc_9130_TP_02(void)
> +    {
> +        dt_find_matching_node_ExpectAnyArgsAndReturn(NULL);    // no timer node
> +
> +        TEST_ASSERT_TRUE(panic_trap_run(preinit_xen_time));    // must panic
> +    }
> +
> +
> +Reading it line by line:
> +
> +* ``dt_find_matching_node_ExpectAnyArgsAndReturn(...)`` drives the
> +  branch: returning a node exercises SC-01, returning ``NULL``
> +  exercises SC-02.
> +* ``_IgnoreAndReturn`` allows the other calls on the path without
> +  making them the point of the sub-case.
> +* ``panic_trap_run(preinit_xen_time)`` invokes the unit under test
> +  through the trap; ``TEST_ASSERT_FALSE`` / ``TEST_ASSERT_TRUE``
> +  assert the no-panic / panic outcome.
> +
> +The three tags are the links back up the chain: ``@subCase`` to the TC
> +sub-case, ``@testCaseId`` to the TC, ``@procedureId`` naming this TP.
> +The function name follows ``test_xen_tc_<first 8 digits of TC id>_TP_<nn>``,
> +one function per sub-case (using 8 hex digits avoids collisions across
> +large test suites).
> +
> +
> +Adding a test procedure
> +-----------------------
> +
> +#. **Find the TC and its sub-cases** and the LLR it verifies.
> +#. **Choose the target's *.tp.c** (e.g. ``test_xen_time.tp.c``); add a
> +   new ``test_<area>.tp.c`` only for a new target.
> +#. **Add mocks for any new dependency** by including its
> +   ``mock_<header_filename>.h``; for a dependency with no mockable
> +   header, add a local fake and a macro override (as with
> +   ``READ_SYSREG``).
> +#. **Write one function per sub-case**, named ``test_xen_tc_<first 8
> +   hexadecimal digits of TC id>_TP_<nn>``, with the three tags.
> +#. **Set expectations from the sub-case's Condition**, using the TC's
> +   boundary values.  For each valid partition these are ``min`` and ``max``,
> +   the values just inside them (``min+1``, ``max-1``), and the robustness
> +   values just outside (``min-1``, ``max+1``) where the type allows them, so
> +   the number of values depends on the partitions and the type.  Omit
> +   impossible combinations.
> +#. **Assert the expected output** with the appropriate
> +   ``TEST_ASSERT_*``; for a panic path, assert on
> +   ``panic_trap_run(...)``.
> +#. **Reset any new fixtures in** ``setUp``.
> +
> +
> +Building and running
> +--------------------
> +
> +From the harness directory, ``runtest.sh`` wraps ``ceedling``:
> +
> +.. code-block:: bash
> +
> +    ./runtest.sh build        # build all tests, do not run
> +    ./runtest.sh all          # run all tests
> +    ./runtest.sh time         # run only test_xen_time.tp
> +    ./runtest.sh rebuild      # clobber + build
> +    ./runtest.sh coverage     # clobber + build + coverage report
> +    ./runtest.sh clean        # clobber build output
> +
> +
> +or ``ceedling`` directly (``ceedling test:all``, ``ceedling
> +test:test_xen_time.tp``).  On first run ``runtest.sh`` generates
> +``project.yml`` from the template.  Tests are cross-built and run
> +under ``qemu``.  The ``qemu`` return code becomes the result (see the
> +"``qemu`` Return Code" section of the harness ``README.md``).  For
> +coverage, run ``./runtest.sh coverage``.  It merges the ``gcov.yml`` mixin,
> +runs every test under ``qemu`` with coverage, and writes ``gcovr`` reports
> +(HTML, text, Cobertura, JSON) to ``build/artifacts/gcov/gcovr/``.  Only the
> +Xen sources under ``xen/arch/arm/`` are instrumented and reported, so the
> +figures exclude the TPs, Unity, CMock and the mocks.
> +
> +
> +``./runtest.sh coverage-llvm`` builds the same TPs with ``clang-19`` and
> +``llvm-cov`` source-based coverage (``WITH_LLVM_COV=1 ./test_configure.sh``
> +installs the toolchain) and adds MC/DC, which ``gcov`` from gcc 12 does not
> +report.  ``./runtest.sh coverage-all`` runs both and writes
> +``coverage/comparison.md``.  The two reports are complementary.  ``gcov``
> +measures code built by gcc, the compiler ``test_configure.sh`` builds Xen
> +with, but its line and function attribution depends on what the optimizer
> +inlined or removed.  ``llvm-cov`` maps counts to source regions, so its
> +figures do not depend on the optimizer, and it measures MC/DC, but it
> +measures a clang build.  Where the two disagree on which lines or functions
> +are countable, the difference points at object code that is not directly
> +traceable to the source, which a Level A structural coverage analysis has
> +to account for.
> +
> +
> +Conventions
> +-----------
> +
> +* Mocks are prefixed ``mock_``; CMock enforces strict ordering and
> +  compares pointed-to data -- set expectations in call order.
> +* One TP function per TC sub-case; keep the three traceability tags
> +  accurate.
> +* Drive branches through mock return values and inputs; use the TC's
> +  boundary values.
> +* Keep the unit under test unmodified -- isolate with mocks, macro
> +  overrides and the panic trap, never by editing Xen source.
> +* ``static`` functions are normally covered through the public entry
> +  point.  This is not all or none: when an LLR or coverage objective needs
> +  one exercised directly, call it from the TP (the ``.c`` file is compiled
> +  in) or through a small test-only wrapper.
> +
> +
> +References
> +==========
> +
> +* Harness setup, run details, mock generation and QEMU return code:
> +  https://gitlab.com/xen-project/fusa/xen-integration/-/blob/test-airworthy/automation/ceedling_test/README.md

You are adding a link that references a "/test-airworthy" branch, I
think we possibly only want to add references to stable branches, ie:
master.

How stable is the referenced repo?

Thanks, Roger.

