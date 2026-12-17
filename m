Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F5DC606A31D
	for <xen-devel@archiver.kernel.org>; Thu, 17 Dec 2026 12:23:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=citrix.com header.i=@citrix.com header.a=rsa-sha256 header.s=selector1 header.b=atJe2ZJF
Received: from list by lists.xenproject.org with outflank-mailman.1537068.1716744 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeAVi-0000vN-2B; Thu, 17 Dec 2026 12:23:02 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1537068.1716744; Thu, 17 Dec 2026 12:23:02 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeAVh-0000vG-US; Thu, 17 Dec 2026 12:23:01 +0000
Received: by outflank-mailman (input) for mailman id 1537068;
 Thu, 17 Dec 2026 12:23:00 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <andrew.cooper@citrix.com>) id 1xeAVg-0000vA-3b
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 12:23:00 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xeAVf-00DvtC-7b
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 13:22:59 +0100
Received: from [10.42.69.5] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <andrew.cooper@citrix.com>)
 id 6b23d420-8faa-0a2a0a5109dd-0a2a4505aac4-8
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 13:22:59 +0100
Received: from [52.101.48.28]
 (helo=MW6PR02CU001.outbound.protection.outlook.com)
 by tlsNG-c201ff.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <andrew.cooper@citrix.com>)
 id 6b23d421-4cb1-0a2a45050019-3465301c1929-3
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 13:22:58 +0100
Received: from CH8PR03MB8275.namprd03.prod.outlook.com (2603:10b6:610:2b9::7)
 by IA3PPFBDF8DF1D2.namprd03.prod.outlook.com
 (2603:10b6:20f:fc02::2d2) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.11; Thu, 17 Dec
 2026 12:22:55 +0000
Received: from CH8PR03MB8275.namprd03.prod.outlook.com
 ([fe80::a70d:dc32:bba8:ce37]) by CH8PR03MB8275.namprd03.prod.outlook.com
 ([fe80::a70d:dc32:bba8:ce37%4]) with mapi id 15.21.0709.014; Thu, 17 Dec 2026
 12:22:55 +0000
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=selector1 header.d=citrix.com header.i="@citrix.com" header.h="From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck"
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=UdguxNKNEy2XAUkcgrUMFS5DPrWLEUmIFyxAWaY9eJrusZD71WVmLMMfuIqa0jhzQkUdFgIi6nSTmX1zTwJL8a+eZrtBZHbReBhmdHi+48chdODniSfdT4JLjkRKJk7PFYbpWPMIDSg/MBwEZAqmAZ6SIha/LOdNnfHxBkqdvEz/zeA9u9VDsMvssMqtK3QafglP3lKc61bPbPNOq/cNnEpQssdpAxxnfncpul6IYzrBIGxbxywhojS99SNjQwVtuxmbaIIz0pe4qtE1P1MZSZS58ZBnD/5Sq3BiHLbo9oXM5yPw97nfc9+eqk+Y9DhBMnfGmkUbwvY5B6UEaryICA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=28UTFzzcb0Jj/xLglLgCC+OTRErwLm2P8pf7lI6r7xc=;
 b=TLB+yNSj0aCEau2nx30MdAFH6iuWSiREoJoIWKdDP5+Isi7mmGeCFRh4dMOqogKTTHeI3+f674cSHy6ZLa5xvgvI7XwREUw83vEY3Q/rcKS9nrA/H7+MHg+ecAmgmSzWsXQ8nJj5afUFQcsT+HsJMHcXIsOplp/rYmsPt4XVG5SaSUfBnnbf/EEah9Qzh/v0LtYFVk7ViLMkwz3AuRjLtxlv+ajSTfKrZYzAxnaFA6xtxaAHG070bjzevGYA3fBoxBAhIu2tmPjgNUDfgzDNZNZuiQIQ3ZPI+rv49IYE8C1ZwIUgWivvwEtSiQ1+4ucQ9XOl4lic3wrVK4akHYFmXw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=citrix.com; dmarc=pass action=none header.from=citrix.com;
 dkim=pass header.d=citrix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=citrix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=28UTFzzcb0Jj/xLglLgCC+OTRErwLm2P8pf7lI6r7xc=;
 b=atJe2ZJFVhYLrI9SNUZQ2U8mHRXXztWTjEKCG6Af6KUxSID0Pf7VSgsuAZd7pbZBgJchUn6hOz3YZXtI3CHVkok2Cf8ZZ5vr4z3OkwwHLK5HtRhjIhdNJp3WZRZn2AiUCFJ9tsRoegaNJaULCwmbmFaWy5MbfxOdFW0P683qAEE=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=citrix.com;
Message-ID: <ededd86a-5d43-4c6b-9399-215888314e64@citrix.com>
Date: Thu, 17 Dec 2026 12:22:50 +0000
User-Agent: Mozilla Thunderbird
Cc: Andrew Cooper <andrew.cooper3@citrix.com>,
 Jan Beulich <jan@xenproject.org>, =?UTF-8?Q?Roger_Pau_Monn=C3=A9?=
 <roger@xenproject.org>, Teddy Astie <teddy.astie@vates.tech>,
 Stefano Stabellini <sstabellini@kernel.org>, Julien Grall <julien@xen.org>,
 Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>,
 Bertrand Marquis <bertrand.marquis@arm.com>,
 Michal Orzel <michal.orzel@amd.com>,
 Baptiste Le Duc <baptiste.le-duc@vates.tech>,
 Timothy Pearson <tpearson@raptorengineering.com>
Subject: Re: [PATCH v2] xen/link: Move SCHEDULER_ARRAY into
 .data.ro_after_init
To: Oleksii Kurochko <oleksii.kurochko@gmail.com>,
 Xen-devel <xen-devel@lists.xenproject.org>
References: <20261216183358.1823129-1-andrew.cooper3@citrix.com>
 <b561dada-ad94-4440-ba95-82d78b5cf26b@gmail.com>
Content-Language: en-GB
From: Andrew Cooper <andrew.cooper3@citrix.com>
Autocrypt: addr=andrew.cooper3@citrix.com; keydata=
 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
 6+ahAA==
In-Reply-To: <b561dada-ad94-4440-ba95-82d78b5cf26b@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: LN2PEPF000202AE.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:608:1::5c8) To CH8PR03MB8275.namprd03.prod.outlook.com
 (2603:10b6:610:2b9::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH8PR03MB8275:EE_|IA3PPFBDF8DF1D2:EE_
X-MS-Office365-Filtering-Correlation-Id: cdc6fbad-fd1a-48e4-9650-08df5c387a0c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|7416014|1800799024|376014|366016|4143699003|56012099006|11063799006|22082099003|18002099003|261021121427099003|261021135927099003|261102123227099003|261028144727099003|261026140227099003|261022075727099003|261026121527099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	d1DqBWjsk6bED20csh72vNNQvsoXgiL7ERtnBKi+RiS/RYX09d5b2js1YnmX0IDPyMGEGK5SjxuDEShyV+KgumdG0FsKh0ZKsmgi3Ftn1ulhfmRHNO6MGN42drveN0gCe51yrS+xL2hrr7NJ5EIXFUeST8ZdK/2LxEFU6unmz/Pxlf8eFWVoMcUH0dVsoFqOAnWD7MeCEB+T96XhZiPLahyYid/QXtUItoIbK3+CVwBMM8p5BqQyIri8s5XtD0OcWQHvxmLdrZVhjUtpclbtjmlg8L2A65DMp8ouNFSCPB3mIKPmGivqiReNXBoyuQHwZ33nqwxqx4nO3Qu0VRj4GlQ7IexoPqeeFj4XjSoXbp/bga9pfS/VtOX/gNjmLxscAYxexSDese7nvZ7QAx5YzoJK5YOPMyJeT6e8NUEFWaUzpGB7CaqZAMxvihjKjhC1cliumYeHjJEroCqpo1uT5Tkn47u9yrgyK4n++bsdUzW2jkz7AkjGveSvAUjm3lNfvFefbsYXlFC1f6crNAZWAVVZGZiSd2TAIyCbLWr0Et6g9HLY/Xer6MdlMLtzN+Z08f3HB6v8bF67+rQFIzU4SOXzsruvFlaX7NtUxdrM6kA8kTP5sHyFvvflNhN1haAGeK+wXI5R00lq/Znm19x4W6rbSSgL6xC4tfUk/xvXlXQ=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH8PR03MB8275.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(7416014)(1800799024)(376014)(366016)(4143699003)(56012099006)(11063799006)(22082099003)(18002099003)(261021121427099003)(261021135927099003)(261102123227099003)(261028144727099003)(261026140227099003)(261022075727099003)(261026121527099003)(261022105027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?U2xaUDBCMkh2b0RHVExjOHNSbTh6MXhHSGNaUGIyNXdFc2pmNXg3emNCdzNS?=
 =?utf-8?B?ckJnYUtjV2FIL2NJbEJOT3FUOW1kcERxVWFSbUtsQldzWEtHWjdlR1ZEek1C?=
 =?utf-8?B?bXhVK0JiWlNlU0F3dmNwL3hWT3FXdE9JVWZGZk5nRERIREg4VytlY2Fxb3FU?=
 =?utf-8?B?MnkzQ29TSUxMckpWNVY0U1V5TW1XT2FEalE5ditkR05haXZ2clRiWkhyMDFY?=
 =?utf-8?B?SnBSZW1tdjF1Q2FEdzRSb3l6Ty9seTVmbmJxZzVuQnZFQnNaaGFUcy9tVCto?=
 =?utf-8?B?UDI5eWk3U0tLMzVLZmtIT3VaSTU4KzhaRGVkak1GRXpPSFMyUWRzYzlxRStR?=
 =?utf-8?B?VnpYZUZBTWRiZk9WeDZQSy8rS2g2MDVLcktTN1BkdUFjVzlyeGJqMEQ0SXBK?=
 =?utf-8?B?RWdxRWM2Z3RUZlBsWUhlLysxZTNlTUphRFlibDNnRytscVM1RC9mdHh3a04x?=
 =?utf-8?B?SU01ZTI3bWZvaERYOUtGL3VDM25aVUhyZzlWc2gvY0dGVHpLUnhQQlF6RU40?=
 =?utf-8?B?dG5QL2tMN3pKZEJVRU4wVFRUWUd5ZTZLbEpVVGdWK0JsYlVTc20vd2tud0wv?=
 =?utf-8?B?QzBCLzhZOFBaOGpnYWgrQURXMjdVa05rS2ZldStXR3FCQWY4bm1yMG92eml6?=
 =?utf-8?B?Q1ZIaTljSWovbDlTUGRONVVWbjA5VHNEY1lPZFRPYmpOQmZDdE5wUEpUbDd5?=
 =?utf-8?B?b1R0T0ZMaldmSmROR3J4bGRtMGhkY051N3BXRjMxaHozMDQ3UmxFMlZXQVE0?=
 =?utf-8?B?T0VZTWpyTURUbHE2bGJYNStYN3RxaDQ4eEtLRlV5TXkyazhrZG5SUy9BdFdn?=
 =?utf-8?B?dU5FeUtYejZBbnEvcHBnN3JleWx1QWJpaDcwZldkT0xJMWlhNDBtOUhaZUhF?=
 =?utf-8?B?QnEwR3RSWWFpZTJrSmR1Sll4eXg3VWFoQWpQUkdPSGdsQ3FqankrV0p5YUha?=
 =?utf-8?B?YUNZNStIRmxOdWFoZm0vOFFlTE9FZTZ1ZjgzVFlmZk4xUVp3OVVtTlpuK0t5?=
 =?utf-8?B?OW5JZHBoKzV4bkRGeHNWOGFENU0rWGp4SnBDdTZuRmxPU0dEaUJ0a3lzLzZq?=
 =?utf-8?B?aUprbTByN1p3UVRTZHlkcmFrMUdtQVphbWhram4vMmVSbkVadVB2WHlXQlkv?=
 =?utf-8?B?dkxhQWZqMUliMFI0LzFlZnBvMlVhbzJyR2xGRFp1VCtlc1N2ZkFIaktsbXVp?=
 =?utf-8?B?dlkrV0VXaGIzODYwMjBkcmdSeUVxME1yMlE5OEo5QUgxY2RCdWxJNmh0QU5l?=
 =?utf-8?B?UDE3bXluZHNmSk83RzB2WWdCL2E1dFZHMkNucmZRWnJwWTJZN2lPS1N6bTNk?=
 =?utf-8?B?cnpoV2hoYlZHa0hPOHBEelZNTTBEckFiczAzWFNQWVYrWHFSK0RCUDV1eE9V?=
 =?utf-8?B?bU5od29Sd3lZWTA5c1F2cWNkTmk0UGlMYVJnQXVMNEJ4cTRGdTdVdHBIOHV3?=
 =?utf-8?B?b3JwdDVRcDdTemthM3cvQmVmNjBWaW9Hb3d2NDNvcmNUNTlRTmg3RnRJdGd1?=
 =?utf-8?B?RnVTeFRJSENkOXU3YTR1cStiblZWMEg4QmYrZUpEcWk2U1VPcXdZT0x6TFhi?=
 =?utf-8?B?dWE4UzdyQWl3L0N6cXg4K0gxZHk2Um1kOHZObFJIT1d5dDQvTVJ4WUZqZmE2?=
 =?utf-8?B?R2krbmtDMG4zcVBWK2xWMUZKbmMvVDd0NEZReHBDc1pVTEJSTzUyK2xuQ1NY?=
 =?utf-8?B?S0NSL2lXWlA5cTQ5Z2p0WlJJVktzOVlVU2dIeWpyY3E5QjJodjZ5b2x2bFo5?=
 =?utf-8?B?TC94eWhwakRWQmpvOGJmdkQxd3dBVGdjNW5Id0dBYTVtT2NXeis1b3JLS1lh?=
 =?utf-8?B?S05GQm84R1NUajVDM2FnUnk3WEJyTjlabWZWd1FqTU54MkN5YlJzRjh3K3Fh?=
 =?utf-8?B?bTBuQmo4bzFBd093SGpHejJjNHNNU3A1RkYxTlZGQWVzTnZMQ21ZUWdWdEh4?=
 =?utf-8?B?MlJnRnN4a3h4R2VxZlgvL2l1ZTNMQmtpQ1VpQkUxTWVNNGZLZkR5UjNBVHE1?=
 =?utf-8?B?aTlMdjVpUkY1aUFXVStGdkFxclRIOHBNbU94K1YwV0hESmNBZHdQY3ZhYXZz?=
 =?utf-8?B?QnZ0NkdEVWpQZ3U1Q255dWk4M1JDR3VWQml2blFtMStLMitBd1NNc3VGL2ts?=
 =?utf-8?B?RFVOcm1CemswMTZNSW04RDFrYlpsU0RzMzJwK0c4QnRLcVR0cFdxUjd2dXlv?=
 =?utf-8?B?dENnYnhQajQxVThuSFo5T1dxSUNqZGdjTGdZUFNSYm9wdEhBSHp4YUFvZm9a?=
 =?utf-8?B?Nmp0TzJXQ3duMFpMdStib25vc1N0N2ozbjBKRTI4clp0aGptMzAyYWkydWY5?=
 =?utf-8?B?MFEwUFlOaEd3OU45cVZ0MGRmOWQ4MHN1TkwxMkJBUEduVEtqNE5rUT09?=
X-OriginatorOrg: citrix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: cdc6fbad-fd1a-48e4-9650-08df5c387a0c
X-MS-Exchange-CrossTenant-AuthSource: CH8PR03MB8275.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 12:22:54.7372
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 335836de-42ef-43a2-b145-348c2ee9ca5b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: rQK58i4U7sT0MfIbHDAHHcvOqeJMH/KvpBvESRn493ZmedDYYRo9j69uz3zO/wURSlno+QbXlhcBwbzQs9fl5snQXq0R5UWfWdZqIF4ddN0=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA3PPFBDF8DF1D2
X-purgate-ID: tlsNG-c201ff/1797510179-24D1E2A1-E98B75EE/0/0
X-purgate-type: clean
X-purgate-size: 762
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 17/12/2026 8:23 am, Oleksii Kurochko wrote:
>
>
> On 12/16/26 7:33 PM, Andrew Cooper wrote:
>> These pointers are only written by scheduler_init(), and read therafter.
>>
>> Signed-off-by: Andrew Cooper <andrew.cooper3@citrix.com>
>
> LGTM:
>
> Reviewed-by: Oleksii Kurochko <oleksii.kurochko@gmail.com>

Thanks.

> Looking at this patch series and the two more which touch linker file.
> Don't we want to have common linker file for all architectures?

Yes, we should.  ARM, RISC-V and PPC are very similar and mostly differ
only in buggy ways like this.

x86 has two substantial differences from the others (repositioning load
sections, and xen.efi support) which make it hard to merge, but it would
still be nice to try.

~Andrew

