Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D94C606A31D
	for <xen-devel@archiver.kernel.org>; Thu, 17 Dec 2026 08:06:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=valinux.co.jp header.i=@valinux.co.jp header.a=rsa-sha256 header.s=selector1 header.b=TS5J1u6W
Received: from list by lists.xenproject.org with outflank-mailman.1536476.1716590 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xe6Ut-0007U6-CK; Thu, 17 Dec 2026 08:05:55 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1536476.1716590; Thu, 17 Dec 2026 08:05:55 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xe6Ut-0007Tz-9e; Thu, 17 Dec 2026 08:05:55 +0000
Received: by outflank-mailman (input) for mailman id 1536476;
 Thu, 17 Dec 2026 08:05:54 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <takakura@valinux.co.jp>) id 1xe6Us-0007Tp-3L
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 08:05:54 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xe6Ur-007I8s-4r
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 09:05:53 +0100
Received: from [10.42.69.12] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <takakura@valinux.co.jp>)
 id 6b2397d8-e002-0a2a0a5209dd-0a2a450c9ce0-44
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 09:05:53 +0100
Received: from [52.101.228.84]
 (helo=OS0P286CU011.outbound.protection.outlook.com)
 by tlsNG-d25034.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <takakura@valinux.co.jp>)
 id 6b2397de-f479-0a2a450c0019-3465e454ab71-3
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 09:05:52 +0100
Received: from TY5P286MB319683.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:403:511::19) by OS3P286MB1592.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:604:161::7) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Thu, 17 Dec
 2026 08:05:49 +0000
Received: from TY5P286MB319683.JPNP286.PROD.OUTLOOK.COM
 ([fe80::5f8d:a6bf:3b84:5a82]) by TY5P286MB319683.JPNP286.PROD.OUTLOOK.COM
 ([fe80::5f8d:a6bf:3b84:5a82%6]) with mapi id 15.21.0731.005; Thu, 17 Dec 2026
 08:05:49 +0000
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=selector1 header.d=valinux.co.jp header.i="@valinux.co.jp" header.h="From:Date:Subject:Message-Id:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck"
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ZI3KobyC041hjkv2+rx79Ie7Zmy1xBEX2PuZ3VTkoyu9elzQv/OqwV61fvRW1d54tX9WNdEImEraDPMo5t0WFy85u0KvqgEWpRvd3o7VRqKYjMBaJZJg8/GLFS/Nm0iixzWc0n4aHrwIajhFmVVf/0EtUOe2oBObwlTeDz30xJXDt9OUcEplAtUeVjKhnW+CNLln+AeBtSVU0surPy1z6AufN5gF4xNE9FxM/pFBL5GbnrQ9nH1EtQ2CGaTH7smOTJOqKfxwzbqmT9RqLRUq5lPOxNndiHp+uDxudIbRMbuwa+XzgR6e5BUd10x6v9Qoej2pMpBKeXGMkGVrZLv4AQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=T5GakyIv52YOdhlRGaNol1F6we2dN0IwqdfjfDrq3g0=;
 b=cJCObghL1RY6o8SLnLjea76Q3mkYklClZyAiHkd6pkpzF7Y2i/dA0jaytUo6m+G0wdNWiq5V2AeuKl3aN4rix6s1E9J7Ge2sI9SssX7ovjoL3XQdSDvgKhbMpW0SD7+GvNv5RpMotdtj521TTRn1bj+gwcy7Fd7nhLOhi/6VxbvPFwU516WA53qwleWJddFjNWa0fIAcB1upKYcuAHQhAfp2czOuckbkxm93UQ5Vb/vpIYMQp7Uhw5I/0xsxb9+LT5ItNwM/rkcceZgfWgn2sW96f+2b6pV70Hyv0rJH1dg+/uosejFcytepbo3j+ZoDT44pgevjwqjuOlf8Hr09wA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=valinux.co.jp; dmarc=pass action=none
 header.from=valinux.co.jp; dkim=pass header.d=valinux.co.jp; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=valinux.co.jp;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=T5GakyIv52YOdhlRGaNol1F6we2dN0IwqdfjfDrq3g0=;
 b=TS5J1u6W/UnuxdvNGLVZWUF3Y4D2e+4TcaVEQAGM+yL3Wxh80ne3aoxZHokSg3ScM6QrsTh+igavcigWYYom5xU0i+xCYIOvPFcpIBT2YorJs8e5CKzjPqM8aV0E9XZZgd96duTe6MWmlS8imACFmK8NpK9cnNwOZqdwkpLvx3U=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=valinux.co.jp;
From: Ryo Takakura <takakura@valinux.co.jp>
To: sstabellini@kernel.org
Cc: andrew.cooper3@citrix.com,
	anthony.perard@vates.tech,
	bernhard.kaindl@citrix.com,
	jbeulich@suse.com,
	julien@xen.org,
	michal.orzel@amd.com,
	roger@xenproject.org,
	takakura@valinux.co.jp,
	xen-devel@lists.xenproject.org
Subject: Re: [RFC v2 5/5] xen/tracing: Add a function tracer
Date: Thu, 17 Dec 2026 17:05:33 +0900
Message-Id: <20261217080533.40119-1-takakura@valinux.co.jp>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <54c26967-16fc-d3fa-14cf-a403c5a06169@kernel.org>
References: <54c26967-16fc-d3fa-14cf-a403c5a06169@kernel.org>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: TY4P286CA0065.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:405:371::7) To TY5P286MB319683.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:403:511::19)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: TY5P286MB319683:EE_|OS3P286MB1592:EE_
X-MS-Office365-Filtering-Correlation-Id: ececfabc-8c24-4731-6659-08df5c148fa3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|376014|23010399003|56012099006|5023799004|6133799003|22082099003|18002099003|260925021311599003|260925022911599003|260925021911599003|261028144727099003|261022105027099003|261026140227099003|261021121427099003|261022075727099003|261026121527099003|261102123227099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	6jdr6NAyOyrsRNvY40Z256grzpcKVRVLMNGVkukU0L0zb8DkH2+i1OfcgPUBHzmvWaB2hXVkyuJOlzT471dwAqO3Tz/c+LG6P1bbGHZPudZHMU7/JSXKNtO/CtrjSRfLAaQoo5l4YoEkkz7VtcWi8UUlMNHfNAY9vGGrnQRogzpj7kOSwKnsxfihncoWTrY3sH64GKDglkdSh0w3mo7EDflRAo+E7NnZj1m0ESDUxuCUzgHHPAOIc7fo36cEECWYfj5eAR58BW1G1uTnFqXgSD18FS0FsMNOLh2KRt+zMpKpkQrsahTmeE3HCOZFQ+o10FwGGUSJlq+6k2LSAPn0+d/72MtX2Rcb2MRcry/OYbcVC14Z0Mxhw0AwPyOdz5NQKPzefODxblf/ztvcoHOCNmZH8H8e8e9B/7aQACyqZmZx41LWtGOFNZMsXAMCzQru3nTaViRnEyN8D1SJvPnC4qhy9zWOjyQqmQU0CQjWflL6dPqgqtH/bylZhZTpfX5r4bC6XqUT5gDxeMeGc57ZUNcFkYuZMI3Q47Rvi08AKq0zYg4tflhw4DttC5DdhGlbm3gUi/dU/C/PDuhPU+KTbY4vfcbcvzQ5YgRKFvvbt2j65AZIMZZmo8KeexCUBXST4ouzs2Eisb7YsgfblkCdpSplVDu7qcF7l8vKUfRse3s=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:TY5P286MB319683.JPNP286.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(376014)(23010399003)(56012099006)(5023799004)(6133799003)(22082099003)(18002099003)(260925021311599003)(260925022911599003)(260925021911599003)(261028144727099003)(261022105027099003)(261026140227099003)(261021121427099003)(261022075727099003)(261026121527099003)(261102123227099003)(261009223027099003)(10067099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?egSK9pXmPVkZVHYZ5rWfFlsP2BEPwrbd+6++AO4IMkoFnIECGNjVgjSF1G7l?=
 =?us-ascii?Q?9dpjnE2sHzONrRl3vF07FQt7skYkDDMvPfhK0PJCRfXnQWqXarqWNme7xHc7?=
 =?us-ascii?Q?ZLtSqhsPSlnjx3HzDjn9HnKNbnG22IqU/27/IZ2MZxceMcuR5Meyrcp7yOUz?=
 =?us-ascii?Q?nHT8hcZU6vr/5XEcURzMudIZBd0mjkJGOQhiUWy1Mn0da0SCDpUf4YzjnPYf?=
 =?us-ascii?Q?E/1jh68kWvx0ZbctX0rZoLvBMFQWtJhwKbq/C0U9VIrJ3qdjbxy9rffkhMil?=
 =?us-ascii?Q?OeekFXmRFv5aTN4bxKfcIgOPBOXIPwN8dRB5R8qL+hR9/ujQEpgzViITJTua?=
 =?us-ascii?Q?OEON3fmkLRcmMP8/jTzWIFekTUXwqX73BgLwCGQFYGvLPR/A4XHkSfh8/vAU?=
 =?us-ascii?Q?VV1DttsHpvimtcr+fVBo7ymcwBf39KXwzgsf6ULZOyGfvyxQpR5UYfMxqu9w?=
 =?us-ascii?Q?hfkxFZLdVX7DpDMBmYOMWHX41TCylFJjvkQ21ZVMOvwk/h2mjjY5XvEjqHsh?=
 =?us-ascii?Q?IdW/ANnwTOGXbfbzN6dzoNTBTO0P383fFMqvun3sPeufruUAAt/6pKITnuVE?=
 =?us-ascii?Q?2DrEJ3rg4xfIpGQm3LP8ecDyD71rvnqv0sl+M3RdJ8FdBwWsCkABEDv/DSKc?=
 =?us-ascii?Q?EEU2uT0T4Cpik1Lr4gt3tqkFzgevhDRilrDqV27vWC9FRfVh/OU4zOkAd96p?=
 =?us-ascii?Q?1osPubPRrL4GMyYTsncbNjj32T9vscx+UVRfQO5L9O/l17b6xyQ5ZCyUEM8M?=
 =?us-ascii?Q?SoH5lo+mfUZTvWs6RTjiyZ9hJSG2W8tR8p4XpmfYgbhBb06aER4uQgVcJWBi?=
 =?us-ascii?Q?XPc/h2e36a2NuAVh+LCQvA7D+5flt/h8hhL5onGXDeyf3nY/2McvximpOncO?=
 =?us-ascii?Q?sWeZGtegO0rqUCLABpmls0OmGPDZEysUWIg6j7fi3CjFs8BApa0yljXIqNV5?=
 =?us-ascii?Q?9pVUVZ5XOixLLmawBQ6k5FGHVKg65zN+IugYJR8WBXAGgrI6hhKHee5qLFlI?=
 =?us-ascii?Q?IlyfuEIuwTZ7OzH/Wkjq2iLYcF9b2uczJ0FrcQIJDrqhN7kaXSjZdANS6T7l?=
 =?us-ascii?Q?SUhHrThcOuKZ7SCiKwkd/wPHPErOdJ0S9QVcs/hyb+Bt5mgqAtPnlMAj8Wf9?=
 =?us-ascii?Q?owndmHCLBOPRXGPILIy3gI2vMEg3AlNbOfLtzEptmn/mVYTHKA1njeEwML6X?=
 =?us-ascii?Q?CKX7B5+7KlgtvOLwsD8MxmrPnKa5p9Fiwuiw0lbASkiYaTh5b7BZRnxN8P0S?=
 =?us-ascii?Q?tfAobay0ZnBnmcFzTpLXEhySHecXhbHDsMaoAb09pwxLVtXe80LSoJrGw+XK?=
 =?us-ascii?Q?mi2NKLQOW7Nw00vWtWnNsOjoYC6jUXcOYBARZzXNvbQjhvwwd6O6eUxoYM3k?=
 =?us-ascii?Q?UveKic+ivFVhQ6x6rW8Ftl4P/mWc6hgJ+9+nKGdFs6LPtZN9FXwFi3Di8Twh?=
 =?us-ascii?Q?2nS+9nHKDPYXwTBeZ6y3o1AlKCbl7Yh2AplfqowbdDT7RyROLtwP8WRnULcr?=
 =?us-ascii?Q?9PriXV54EozHVsxt5GZRJvZmyhzyiECkc3ujUdoaPPhjJoc/Szus3ziy99C9?=
 =?us-ascii?Q?H3oRg5XrNQ8pEBdqqFLeW6/KUkQFMuaBH/1MBJNuKW2l8NRbx9tzmQ9SrN2s?=
 =?us-ascii?Q?cclINzoKBADIJ6uyHRc1tKTQC0INJBucyhspMAEWuPzHEyWCSnCFjy6Ooq4N?=
 =?us-ascii?Q?xvXqB5KvhbZqIH6gSkHXtw/4ORwggGfUdNgIqszs/4eW2Es4Q4PR4DMmmjlO?=
 =?us-ascii?Q?MvLLGqS+Mw=3D=3D?=
X-OriginatorOrg: valinux.co.jp
X-MS-Exchange-CrossTenant-Network-Message-Id: ececfabc-8c24-4731-6659-08df5c148fa3
X-MS-Exchange-CrossTenant-AuthSource: TY5P286MB319683.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 08:05:48.9760
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 7a57bee8-f73d-4c5f-a4f7-d72c91c8c111
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: o0sCf+EXbLazXvfB77ytcd3zsPDMa7HmxwDILJfDx70vFielyzU/6bUWxvOj41Cfcw6RW9hFqFbnqPGskTKHxg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OS3P286MB1592
X-purgate-ID: tlsNG-d25034/1797494753-030D9A5B-C300C68C/0/0
X-purgate-type: clean
X-purgate-size: 7339
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 16 Dec 2026, Stefano Stabellini wrote:
>On Wed, 16 Dec 2026, Ryo Takakura wrote:
>> Add a function tracer which records calls to the selected function
>> inspired by Linux ftrace's function tracer.
>> 
>> Each record includes things like timestamp, CPU ID, context info, ...
>> at the time the function was called.
>> 
>> ~$ sudo xenhypfs cat /tracing/trace
>> # tracer: function
>> #
>> # entries-in-buffer/entries-written: 10/10   #P:1
>> #
>> #                    _---------=> irqs-off
>> #                    |_--------=> need-resched
>> #                    ||_-------=> in-irq
>> #                    |||  _----=> preempt-depth
>> #                    |||  |
>> # DOMAIN/VCPU  PCPU  |||  |     TIMESTAMP         FUNCTION
>> #          |     |   |||  |              |        |
>>          d0/v0 [000] nnn  1           250.503170: xen_extra_version <-do_xen_version
>>          d0/v0 [000] nnn  1           250.562170: xen_extra_version <-do_xen_version
>>          d0/v0 [000] nnn  1           250.619251: xen_extra_version <-do_xen_version
>> 
>> Signed-off-by: Ryo Takakura <takakura@valinux.co.jp>
>> ---
>>  xen/common/Makefile         |   2 +
>>  xen/common/function-trace.c | 361 ++++++++++++++++++++++++++++++++++++
>>  2 files changed, 363 insertions(+)
>>  create mode 100644 xen/common/function-trace.c
>> 
>> diff --git a/xen/common/Makefile b/xen/common/Makefile
>> index f61bac3bea..61fc332fe6 100644
>> --- a/xen/common/Makefile
>> +++ b/xen/common/Makefile
>> @@ -81,8 +81,10 @@ obj-$(CONFIG_NEEDS_LIBELF) += libelf/
>>  obj-$(CONFIG_LIBFDT) += libfdt/
>>  
>>  obj-$(CONFIG_LIVEPATCH_TRACER) += hypfs-trace.o
>> +obj-$(CONFIG_LIVEPATCH_TRACER) += function-trace.o
>>  # Do not generate patchable entries for the tracer functions.
>>  $(obj)/hypfs-trace.o: CFLAGS-y += -fpatchable-function-entry=0,0
>> +$(obj)/function-trace.o: CFLAGS-y += -fpatchable-function-entry=0,0
>>  
>>  CONF_FILE := $(if $(patsubst /%,,$(KCONFIG_CONFIG)),$(objtree)/)$(KCONFIG_CONFIG)
>>  $(obj)/config.gz: $(CONF_FILE)
>> diff --git a/xen/common/function-trace.c b/xen/common/function-trace.c
>> new file mode 100644
>> index 0000000000..7dc93883dd
>> --- /dev/null
>> +++ b/xen/common/function-trace.c
>> @@ -0,0 +1,361 @@
>> +/* SPDX-License-Identifier: GPL-2.0-only */
>> +#include <xen/cpu.h>
>> +#include <xen/init.h>
>> +#include <xen/lib.h>
>> +#include <xen/percpu.h>
>> +#include <xen/preempt.h>
>> +#include <xen/time.h>
>> +#include <xen/hypfs-trace.h>
>> +#include <xen/symbols.h>
>> +#include <xen/sched.h>
>> +#include <xen/irq.h>
>> +#include <xen/smp.h>
>> +#include <xen/softirq.h>
>> +#include <xen/cpumask.h>
>> +#include <xen/xmalloc.h>
>> +
>> +#include <asm/system.h>
>> +
>> +#define FUNCTION_TRACE_CTX_NORMAL  0
>> +#define FUNCTION_TRACE_CTX_IRQ     (1U << 0)
>> +#define FUNCTION_TRACE_CTX_IDLE    (1U << 1)
>> +#define FUNCTION_TRACE_CTX_IRQS_OFF (1U << 2)
>> +#define FUNCTION_TRACE_CTX_RESCHED  (1U << 3)
>> +#define FUNCTION_TRACE_RECORD_TEXT_SIZE (2 * KSYM_NAME_LEN + 128)
>> +#define FUNCTION_TRACE_BUFSIZE 256
>> +
>> +static const char function_trace_header[] =
>> +    "#\n"
>> +    "#                    _---------=> irqs-off\n"
>> +    "#                    |_--------=> need-resched\n"
>> +    "#                    ||_-------=> in-irq\n"
>> +    "#                    |||  _----=> preempt-depth\n"
>> +    "#                    |||  |\n"
>> +    "# DOMAIN/VCPU  PCPU  |||  |     TIMESTAMP         FUNCTION\n"
>> +    "#          |     |   |||  |              |        |\n";
>> +
>> +struct function_trace_record {
>> +    uint64_t timestamp; /* Timestamp of when the event occurred */
>> +    unsigned long ip; /* The address of the traced function */
>> +    unsigned long parent_ip; /* The address where the traced function was called */
>> +    unsigned int pcpu; /* pCPU */
>> +    domid_t domid; /* Domain ID */
>> +    unsigned int vcpuid; /* vCPU */
>> +    unsigned int context_flags; /* Execution context */
>> +    unsigned int preempt_depth; /* Preempt count */
>> +};
>> +
>> +struct function_trace_cpu_buffer {
>> +    struct function_trace_record records[FUNCTION_TRACE_BUFSIZE];
>> +    unsigned int head;
>> +    uint64_t written;
>> +};
>> +
>> +struct buffer_iterator {
>> +    const struct function_trace_cpu_buffer *buffer;
>> +    unsigned int start;
>> +    unsigned int count;
>> +    unsigned int next;
>> +};
>> +
>> +static DEFINE_PER_CPU(struct function_trace_cpu_buffer, function_trace_buffer);
>> +static DEFINE_PER_CPU(bool, function_trace_recursing);
>> +
>> +struct function_trace_snapshot {
>> +    char *buf;
>> +    unsigned int size;
>> +};
>> +
>> +static DEFINE_PER_CPU(struct function_trace_snapshot, function_trace_snapshot);
>> +
>> +static void cf_check function_trace_callback(unsigned long ip, unsigned long parent_ip)
>> +{
>> +    struct function_trace_cpu_buffer *buf;
>> +    struct function_trace_record *rec;
>> +    unsigned int ctx = FUNCTION_TRACE_CTX_NORMAL;
>> +    unsigned long pending;
>> +
>> +    if ( this_cpu(function_trace_recursing) )
>> +        return;
>> +
>> +    this_cpu(function_trace_recursing) = true;
>> +
>> +    buf = &this_cpu(function_trace_buffer);
>> +    rec = &buf->records[buf->head];
>> +
>> +    rec->preempt_depth = preempt_count();
>> +
>> +    if ( !local_irq_is_enabled() )
>> +        ctx |= FUNCTION_TRACE_CTX_IRQS_OFF;
>> +
>> +    pending = softirq_pending(smp_processor_id());
>> +    if ( pending & ((1UL << SCHEDULE_SOFTIRQ) |
>> +                    (1UL << SCHED_SLAVE_SOFTIRQ)) )
>> +        ctx |= FUNCTION_TRACE_CTX_RESCHED;
>> +
>> +    rec->timestamp = NOW();
>> +    rec->ip = ip;
>> +    rec->parent_ip = parent_ip;
>> +    rec->pcpu = smp_processor_id();
>> +
>> +    if ( in_irq() )
>> +        ctx |= FUNCTION_TRACE_CTX_IRQ;
>> +
>> +    if ( is_idle_vcpu(current) )
>> +        ctx |= FUNCTION_TRACE_CTX_IDLE;
>> +
>> +    rec->context_flags = ctx;
>> +    rec->domid = current->domain->domain_id;
>> +    rec->vcpuid = current->vcpu_id;
>> +
>> +    buf->head = (buf->head + 1) % FUNCTION_TRACE_BUFSIZE;
>> +    buf->written++;
>> +
>> +    this_cpu(function_trace_recursing) = false;
>> +}
>> +
>> +static int cf_check function_tracer_clear(struct trace_context *tr)
>> +{
>> +    struct function_trace_cpu_buffer *buf;
>> +    unsigned int cpu;
>> +
>> +    /*
>> +     * Clear offline CPUs' buffer too so that the old
>> +     * records don't reappear.
>> +     */
>> +    for_each_present_cpu ( cpu )
>> +    {
>> +        buf = &per_cpu(function_trace_buffer, cpu);
>
>This could crashe Xen when a CPU is present but has no per-CPU area.
>
>On Arm, a CPU that fails to come up at boot or is taken offline gets its
>per-CPU area freed, but stays in cpu_present_map. per_cpu() for it then
>points at an unmapped address near 0. On x86 the same happens for a CPU
>that was hot-added but never brought online.
>
>The simplest fix is not to keep the buffers in per-CPU data. Allocate an
>array of nr_cpu_ids buffers once at init; then nothing is freed and
>these loops are safe as they are.

I see. Thank you for the advice.
I'll fix it following your suggestion.

Thanks,
Ryo Takakura

