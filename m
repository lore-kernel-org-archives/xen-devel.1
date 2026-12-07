Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29284606A32D
	for <xen-devel@archiver.kernel.org>; Mon,  7 Dec 2026 11:00:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=citrix.com header.i=@citrix.com header.a=rsa-sha256 header.s=selector1 header.b=s8LiSCfa
Received: from list by lists.xenproject.org with outflank-mailman.1517199.1705969 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xaWSB-00032e-OQ; Mon, 07 Dec 2026 11:00:19 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1517199.1705969; Mon, 07 Dec 2026 11:00:19 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xaWSB-00032X-Kc; Mon, 07 Dec 2026 11:00:19 +0000
Received: by outflank-mailman (input) for mailman id 1517199;
 Mon, 07 Dec 2026 11:00:18 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <andrew.cooper@citrix.com>) id 1xaWSA-00032P-AT
 for xen-devel@lists.xenproject.org; Mon, 07 Dec 2026 11:00:18 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xaWS9-007Vcd-Mg
 for xen-devel@lists.xenproject.org; Mon, 07 Dec 2026 12:00:17 +0100
Received: from [10.42.69.2] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <andrew.cooper@citrix.com>)
 id 6b1691be-2eae-0a2a0a5409dd-0a2a4502b09a-16
 for <xen-devel@lists.xenproject.org>; Mon, 07 Dec 2026 12:00:17 +0100
Received: from [52.101.193.66]
 (helo=CH1PR05CU001.outbound.protection.outlook.com)
 by tlsNG-720697.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <andrew.cooper@citrix.com>)
 id 6b1691c0-4900-0a2a45020019-3465c142d118-3
 for <xen-devel@lists.xenproject.org>; Mon, 07 Dec 2026 12:00:17 +0100
Received: from CH8PR03MB8275.namprd03.prod.outlook.com (2603:10b6:610:2b9::7)
 by DS0PR03MB989286.namprd03.prod.outlook.com (2603:10b6:8:395::23)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 11:00:14 +0000
Received: from CH8PR03MB8275.namprd03.prod.outlook.com
 ([fe80::a70d:dc32:bba8:ce37]) by CH8PR03MB8275.namprd03.prod.outlook.com
 ([fe80::a70d:dc32:bba8:ce37%4]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 11:00:13 +0000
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
 b=Qw+IOH3u9OqO/Y8h/zXCoVJiWNf2DEkpwyoltejvW9y0DdsDVCUnGxzUtiNkfuy8u1y99/rjNbZJT/GZNycOjy1lunkTsl3VnUbvzQkRb2PbZgPL9jZTNqAn/KkNjV3RAYXPrNAYLYxNCW6a157kAtuZZOE1adbfVMr35cGe/bnxT+7ebB8kJVeSPbyDUnuMMoSp5q7ssb1gaX2zPbKHpE4j+iUItLWtSP93XtqQQFGKVPHXDvdrVgytc7HMabiHQ193CpoKJVROJrWMRzOlPHLuN7XbkZQsvqnl/mB9Zsi8jxAuiKIaW/RSnonb5/ipcjHBA+mZfPWat8ddx/4zzQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=GjnT6egCqO7zno3pySV/ntQehvh484YjCUeOQg7AzVs=;
 b=Z4kPyeVIonEBawdlzsyzldGHEEy9unvmkYnzVTKCAk8AaI/Dj6gqM6it3b7KYczBKf18pdnpWWszgc8z4ajYuG1kkhomlTr6vQBAIiBwCS0/G+aVskXPNbQAiJMb85XTJ3zQWoh4FVcecSSOf3P++NU2K0IMNdvsZ3AJ1urrSS7jRMqAcKy7XFsuU5plx1azyBCa5xcvuwceYFfpMRvnr/GYuqBxFM+mPfFPgDVS7coWj8CTvpGaSrMMnXCQodMgzOUjD6N6qF4+0UjoJqwKlhDLvFkDe0Bcp6sz156P6h7xmQ4u5oUQuuduk/QOMrl0ajuNf3tDybQ1XTPR/OcUwQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=citrix.com; dmarc=pass action=none header.from=citrix.com;
 dkim=pass header.d=citrix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=citrix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=GjnT6egCqO7zno3pySV/ntQehvh484YjCUeOQg7AzVs=;
 b=s8LiSCfahwJli8er7kENcCz7dW9mjBCUcm7m3DgKOSITEktTEASJNPjYXkxWVIxH/4uSqB1R0/68nh93uVX2C+GhN0qxci7NgbKdHXZNDaUQx4qq+c67fyN6TMzH2u7UwcxNmEBgACRT3ma393G+5BQFyih4e291rCvRDJRNhiU=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=citrix.com;
Message-ID: <0e020c53-0db5-4913-a56c-4f719c695c90@citrix.com>
Date: Mon, 7 Dec 2026 11:00:08 +0000
User-Agent: Mozilla Thunderbird
Cc: Andrew Cooper <andrew.cooper3@citrix.com>,
 Doug Goldstein <cardoe@cardoe.com>,
 Stefano Stabellini <sstabellini@kernel.org>
Subject: Re: [XEN PATCH] CI: Update Arch Linux iasl dependency
To: Anthony PERARD <anthony.perard@vates.tech>, xen-devel@lists.xenproject.org
References: <1796641077.8631fc262581453bbf619ec5b2062170.1a2502736e80009f0f@vates.tech>
Content-Language: en-GB
From: Andrew Cooper <andrew.cooper3@citrix.com>
Autocrypt: addr=andrew.cooper3@citrix.com; keydata=
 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
 6+ahAA==
In-Reply-To: <1796641077.8631fc262581453bbf619ec5b2062170.1a2502736e80009f0f@vates.tech>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: LO4P123CA0483.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:1a8::20) To CH8PR03MB8275.namprd03.prod.outlook.com
 (2603:10b6:610:2b9::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH8PR03MB8275:EE_|DS0PR03MB989286:EE_
X-MS-Office365-Filtering-Correlation-Id: 277fe9fe-81f5-4971-368c-08df545144f5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|376014|1800799024|11063799006|261021121427099003|18002099003|22082099003|56012099006|261102123227099003|261026140227099003|261022075727099003|261028144727099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	aey6ysUqTqwZ1Xhwua0zPS87yKpAHXWAAXSM/N5ZdxVtsIYZE5St0e0wowdF9wv4nVsvfZkxL4hvRoWgd9YJaPTfuPau3OAHGG7L9Yp92FZvmBUjsoZrSMaejIFfNPhJLwxrSzEtev0ZPN1b5jQpD/Y3pGWldQs5/ldf+de9aQ/U7aZ5B8l51skaPfH09P8umX1iO6eHcREN/renwUiwzyKVGIyZA7Rqfn+jurMx+UWy/b99dzsqoH3WLc4P0fSnchQePlsr4NZr/MHCSjc5l7jLjVJPQuxnFZzySDNUBYfZyLTK/Rytl1ZWVeQIhXdymjmIrP8jQdijx45rYf105ggFMXamBzoAJavBAynrn/05I50NFHCLP6oSRC5VhXC6OUHjqrZC3uPm2UasQnrGJ9ZK6q8dDJG1lz7oMOjFNFJqvQndZ3IynPllCFEfOsjnZ7R9436QvOJ8/4ZnHIZBcoiQq35s2OwMQB9T3i36+LzIrKl4QDT8uLQdaF5Z9sNTut1tC/UlWP7TBuw4DmaCuS29whq5Snwn/iY2bxA/YpsRVNd9lO2Mk84dCelKhRT0SCoHLb1nKZem4cbrBNAEwuG8CTyqgo8k/AiGsWTwyK6P7cBqoOGi3FCyx3vWB3eO51/cdvbLUjmCT+RCAXHBydUVC8uPU1YSWxky7cWgIXo=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH8PR03MB8275.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(376014)(1800799024)(11063799006)(261021121427099003)(18002099003)(22082099003)(56012099006)(261102123227099003)(261026140227099003)(261022075727099003)(261028144727099003)(261022105027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?Ky9CT2I3QlcwTElqR1VyN01zUE1xeFZmMTVaY0EyOEFZV2VKSzV1Um1xR3pZ?=
 =?utf-8?B?NzRKNWNQUmtzL0tOQkJ4TXAza0EwY1psYksrdGF0WThKQmZ0cm12M25zZm1L?=
 =?utf-8?B?Mk5MUS96dWJKYmg2S05EbGc3UzJodWU5RHFlS0tkZTFNQU9QZFpmZ0FsVWIx?=
 =?utf-8?B?ckxsS2FrSzU0U2RHanVkamw2L3ZJT09NK2MzT3JzYVI2aFdwUHZOV0ZkaDMx?=
 =?utf-8?B?OHFORWtYZHd1YXZTTVFubjBIaWpHMnZSdzJJbC9TMVNIMFBmWlJtcUhuOGhZ?=
 =?utf-8?B?a3ZrQkI5Q0t4RTltNk5pckdnN0s2a242UVlZQVR4aDdNYnZkYjRWQXJPZTZt?=
 =?utf-8?B?SHVkRXVCUG43TTAvcUdZS25SSERKOWNaVDcyZTh3bjlOUmZPMDE3UGZEd0Yr?=
 =?utf-8?B?Z3Nsa3lZWnowcVlCMDREc0ZjZ3RraTk1MGRJSVdqZXBSOFVUVTNXOFNoT043?=
 =?utf-8?B?Q3dsR2xINE90UXlIS1pnODNFa0sxWFFrVGlUS3NaTVpYTlM3Y0F5SGtHb3k4?=
 =?utf-8?B?QVFqOXVYY2JzbGtPdytrQjAzVGlHT0lyVklHTGY4SVFzWSt2cnFuOGhWSlMv?=
 =?utf-8?B?NjdFRkFBenZVZk9ndXAxRXpvdEtVZi9Eb3AySmp2Vk14RXRyUm5Vd1U5V0dX?=
 =?utf-8?B?RmNoSi9VaXJsNHNkVXRsQmM3L1h3c09SdllqTXNkOFppY2xZclhJSE5GQ0wv?=
 =?utf-8?B?ZUVWREFraXdRK1FZSmZLVDlqZFVqWVI0L0kyMXRQcWdPTTQ0d2lGLzl3eGJX?=
 =?utf-8?B?YUZFSW1GT3B4enRIWUZ3c3FwYW1GcHZwR1NQak1OK1JIeXN2Wmo0eHMwVHk1?=
 =?utf-8?B?cTNXQVFVaWN6WCthL01NQkxiUFhFN0ZNMnduSlI3b3IxcFBhWE9kbFRCTXdX?=
 =?utf-8?B?cFJncHZOR1k3K2lGSW13SWZCbm5nZTJyTFpxclpKaGJiTG9uME1za3NNMVYw?=
 =?utf-8?B?QXlyRkFRR1dIcXd0R3hGaTNCQUQ5cXVSaHB4d1Z2ay9EOVJzajFyaXF2ZEg1?=
 =?utf-8?B?S1RMK25MMEEvZE8yN3UxdFdOWmV3UGovSmFwUnBQWlZjZHpOcDF1Y3RZQzRj?=
 =?utf-8?B?eStxZG4vT3RmVjNmbDNzSUNOeTIzdThIaFdEbkYreXN1UzZCeXZzNHE0d0s1?=
 =?utf-8?B?L09Wam1sNkR6R2h1aHRabkFDYUdpZUZUYjA2ZVUrOE1NRklhVzlVRDdoSDRY?=
 =?utf-8?B?Zk56VHN4cU1CWlgvUi9DSVJVNlJqZ3UzR0R4VWFWMlRqeUxBTTI2Zi9rVnFl?=
 =?utf-8?B?akExamdDY09wdmtWbnNCZFVlMlI2NFZmWVcyYjZoR2o2KzQxWTJ4ZG5ma0kr?=
 =?utf-8?B?bld5VHlTaE56Tk1kMnp1dW1RVmtud0ZXcExvcGRONk13S3lod0V2RHIwOVUx?=
 =?utf-8?B?b2VIekZrbDhtWjhLa0VGeXRXVm9WZi8wNlljd1htYXBCbE5xZ0UzRFQ2R29i?=
 =?utf-8?B?YzRLZk5wYTBqWGxxbUs0bTQrZlpGUmlFbmhNWnN4cjM2ancrS21peUc2N25O?=
 =?utf-8?B?SGE4QTY3Ymcvc3d5TWlmSFJleFRiaE5sd3NyOFhIOWRVRWJTbWwxNEFNR2tI?=
 =?utf-8?B?a2Z3ZlEzS3dSSEd0TlJHSWxrQTNKSDRjRjFob2hOaXJNbG1GUERWMEFEa2U1?=
 =?utf-8?B?YVVScGtHNTlQN1FLcEhsTkMxQjBGSDhrOVVYK3JqaTJzT25VVDgrTk5QNGxV?=
 =?utf-8?B?ZWlzTVZsWCtzeU5uSzhic3pxaVl6OFBLQzdRMGFpdE5TeVRSK1d0L0tXMXNH?=
 =?utf-8?B?TEVyVlMxRHJvSkE1SkJzQzhVNzdEUVZqdDd4UG5tY0RLaEkxclEwUDhEMWk5?=
 =?utf-8?B?VGFlMll2V0QxRkxVVGFNbWxxQ3RVZkx5YllodVAvUTN6Q3dzOUVhaURwYWtF?=
 =?utf-8?B?TGNpOVQ2bWRoRzFnSzdjTmdnMXFYRGFGYmM1WFN2OVNYbnp4V2RLSTR0Y01r?=
 =?utf-8?B?cjBPUlBwVU1RTmJzbmozeUc5UiswQ1ZvMldKMFpHaGdmMzFtbEVuQlg1Z0xj?=
 =?utf-8?B?UUdrc2Zyd0crZ3BiL085Sk81NjBBeVNIZFN3RHgzKy9xa3V2RW4xNTkxYlZB?=
 =?utf-8?B?L0k5d2pzNFhpOUNMQ3M2TFZUNFFqN1YyK3R5V2hxK3l4cm9ZR3NOMUtxYlVY?=
 =?utf-8?B?VlRFbC9Vbm8wZGU2MVZaNkRqcCtNekYrS0pqK2RTYmpEc3JPZm5CcGZpZkxn?=
 =?utf-8?B?M280MENyZnhudTRsdTJhUnZsUTh5NDI4NUl5STZYdkg1QjgyTW9DZGhlM0hq?=
 =?utf-8?B?KzM2bTY4a2JhN1E0ZWpWV0J5bE9DNTMwVC9TeThwcnErNFh1bTJVQUFYQ3dh?=
 =?utf-8?B?SUVnSSswMzd4NXE0RFRmQ3pYR2RuRWNnWjFYSXlkR3RRdTl6eWF5SmcwZ1VU?=
 =?utf-8?Q?raOvMP+TOZclTMpA=3D?=
X-OriginatorOrg: citrix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 277fe9fe-81f5-4971-368c-08df545144f5
X-MS-Exchange-CrossTenant-AuthSource: CH8PR03MB8275.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 11:00:13.7054
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 335836de-42ef-43a2-b145-348c2ee9ca5b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: GLKcG7CPkg/y1mWpOptBm2uCeZ7OS5W7sX1Ulsi1spcHCPTf/uev+rPGxo6YKaTwuXy0xB75GzrKE3hHxZ5miEX0418R0Dd16GaGx6TlXWM=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR03MB989286
X-purgate-ID: tlsNG-720697/1796641217-F0D806C6-C2128DC6/0/0
X-purgate-type: clean
X-purgate-size: 380
X-Spam-Status: No, score=-13.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 07/12/2026 10:57 am, Anthony PERARD wrote:
> Installing 'iasl' used to install the 'acpica' package, but that's not
> the case anymore. (The "provides:iasl" have been removed.)
>
> Signed-off-by: Anthony PERARD <anthony.perard@vates.tech>

Acked-by: Andrew Cooper <andrew.cooper3@citrix.com>

I presume this was the failure from the scheduled rebuild then?

~Andrew

