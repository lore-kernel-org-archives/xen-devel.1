Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37A83606A327
	for <xen-devel@archiver.kernel.org>; Wed, 16 Dec 2026 00:57:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=valinux.co.jp header.i=@valinux.co.jp header.a=rsa-sha256 header.s=selector1 header.b=BqUbmirF
Received: from list by lists.xenproject.org with outflank-mailman.1533510.1715389 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xddKp-0000VC-6H; Wed, 16 Dec 2026 00:57:35 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1533510.1715389; Wed, 16 Dec 2026 00:57:35 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xddKp-0000V5-2w; Wed, 16 Dec 2026 00:57:35 +0000
Received: by outflank-mailman (input) for mailman id 1533510;
 Wed, 16 Dec 2026 00:57:33 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <takakura@valinux.co.jp>) id 1xddKm-0000Ts-5a
 for xen-devel@lists.xenproject.org; Wed, 16 Dec 2026 00:57:33 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xddKl-005IxQ-9W
 for xen-devel@lists.xenproject.org; Wed, 16 Dec 2026 01:57:31 +0100
Received: from [10.42.69.9] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <takakura@valinux.co.jp>)
 id 6b21e1ea-bab6-0a2a0a5309dd-0a2a4509b594-14
 for <xen-devel@lists.xenproject.org>; Wed, 16 Dec 2026 01:57:30 +0100
Received: from [52.101.228.126]
 (helo=OS0P286CU011.outbound.protection.outlook.com)
 by tlsNG-bad1c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <takakura@valinux.co.jp>)
 id 6b21e1f7-be1a-0a2a45090019-3465e47ea2a4-3
 for <xen-devel@lists.xenproject.org>; Wed, 16 Dec 2026 01:57:29 +0100
Received: from TY5P286MB319683.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:403:511::19) by OSCP286MB875638.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:604:606::13) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 16 Dec
 2026 00:57:23 +0000
Received: from TY5P286MB319683.JPNP286.PROD.OUTLOOK.COM
 ([fe80::5f8d:a6bf:3b84:5a82]) by TY5P286MB319683.JPNP286.PROD.OUTLOOK.COM
 ([fe80::5f8d:a6bf:3b84:5a82%6]) with mapi id 15.21.0731.005; Wed, 16 Dec 2026
 00:57:23 +0000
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
 b=n3cW+L3yDKkrOPSdZmQGTfKV2g4314IYfVH8UMFKefR7JQV141qer6yLyTfk+JPUS1Np0SXKWglzjxwNXY8WgP6FQ1fk2yJHme53+9sUZLRvXld1u0jDAJBM+JrtjMI6kLZ6jHynIBSzUlUOBDEyU+1xxNMKJzfBwjjkFFlZKOvHmUtL/nQDZPGt1fS5wzgYt2YYI2eL/8kSNRM9gCLgHbcYsq9hmzEypGz8lAVD1ulPoEAOJw+xAqHg16kzaxzt+gA9f4Q/qeB8DGHPiBw0FVrLlE8SayOP1Tboy1Prc0r8BJHiaEbtZmCkjXL5tAcaQt++fjh02d3eGrLo/t0suw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=P6P85r2MhwGjldwYyQQZInwPkzclRjxd2MlNfM+MUVc=;
 b=gAX5bdK6iTysVRBHe2JfYEiYofPTK411/aGevC9jI55zMSX70rdEWQ0W3QOFxlqjSYEPmGuCu0hQoWT6Owau8AtOzajfGHm1zJ5g9w08JKUg6tmT5moj40RPnn/006H5Vtw4K8Cwddw6WcJzd7/rn8dCtaiI5p9oPG+qmyvDVuSbuYWkS4X3WnyY1zd+fuSB9rV70gldvlBbc5aummWAww14GsmdeID0qUir4fZAWO1s1+/mX+bmNP+luJIaJWWUv42EJvO3PqdvBgpJNma/oRVzrBd2js1KlEmpdULEt2F1OZaxJrcqmqOL8tDDIiYgMZ9EW8fyzbbBr6muUSkS8g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=valinux.co.jp; dmarc=pass action=none
 header.from=valinux.co.jp; dkim=pass header.d=valinux.co.jp; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=valinux.co.jp;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=P6P85r2MhwGjldwYyQQZInwPkzclRjxd2MlNfM+MUVc=;
 b=BqUbmirFdd1gtduN26BeTdBsT+v4hxqB9jZmzKdC/IoxZJKyaP4sFTK0uRdUbd5zubErzFSMffKS6DZ7E8NeuNqafCSSxDBdsNeTkKWNRKi0fuAJ1hv9p8j91K8DrKrT11HfF2cjFyemCWuFYvcsF/eMe+TEU0Y+tgZMCuwBK2k=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=valinux.co.jp;
From: Ryo Takakura <takakura@valinux.co.jp>
To: xen-devel@lists.xenproject.org
Cc: Ryo Takakura <takakura@valinux.co.jp>
Subject: [RFC v2 0/5] Introduce dynamic tracer using Livepatch
Date: Wed, 16 Dec 2026 09:57:13 +0900
Message-Id: <20261216005713.33645-1-takakura@valinux.co.jp>
X-Mailer: git-send-email 2.34.1
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: TYCP286CA0098.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:2b4::19) To TY5P286MB319683.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:403:511::19)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: TY5P286MB319683:EE_|OSCP286MB875638:EE_
X-MS-Office365-Filtering-Correlation-Id: 13c885cf-f8fd-4042-00f5-08df5b0f8b8d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|23010399003|366016|56012099006|6133799003|261009223027099003|3023799007|18002099003|260925021311599003|260925021911599003|260925022911599003|261026140227099003|261102123227099003|261022105027099003|261028144727099003|261021135927099003|261026121527099003|261022075727099003|261021123027099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	zfejzZdAz451g18OpZOlM/aGmhLrpZaUMhd6GR6/eSPfyZPJxOO8p3rd3bN/cpe9rmhmOk8VRrJPPK3Dv/QkzRTYUdgeBTeoh7nphtFdEf1k6pXD+h/8ATJgrLjcB2nxDaGorWogT8lOSyuGi5hYva1547coy5N1BaRzPYXWCr5bWrHwLtFc2X4nW+T2nk9NI4YGdCeR32EHC2iEa+RxrHEETw5S/Ocjs1rvESgVNCs3j3liyfVYxd1DsU50oVjYtubEKswMqBlBpSfuZBj5Eo8Fg0T+BMLWJbWyN+pV5U/UMBzrSWNSOTcLMLJG2TFV9wihQMFJNoloweCdviF8/mJZQw1uBhZf3plQFzhzownD+w6wbwJlC82YhN0UmV9wvu4QztnDsU/rj4iqfWIdmp9g6mAQZCawyinylVMmWxhG3ihGqESKvuOup1+7W0b99GM853uZ6ZJjkmUITVUWwviptqIycByM9rFriFt4SK1eTmS4dOPJartVblKfYVRUh+j8T7zWUGdMFxsbbRUZ0dCitaQaOXadpl8Anf0odrbHveXZ/qx207PajU6KxF5mYApLUnnIKmgpqoU1wCyXaig6AuEr0XuSM2PYcenLH3GREN8nyaEzbU2YfZyneYFs
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:TY5P286MB319683.JPNP286.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(23010399003)(366016)(56012099006)(6133799003)(261009223027099003)(3023799007)(18002099003)(260925021311599003)(260925021911599003)(260925022911599003)(261026140227099003)(261102123227099003)(261022105027099003)(261028144727099003)(261021135927099003)(261026121527099003)(261022075727099003)(261021123027099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?mvYB9lP63+ISD5fh6Iblkm25up0BiQqqtgDMukOm25uvtfwMGnY8YsEJbOAI?=
 =?us-ascii?Q?sA8QjhlHEK3haUBY1KdDXhlqwH1M4OOYcXDmIUl2XqNBuU+b1Qff/Fy/6Pce?=
 =?us-ascii?Q?TFYbdhoEsnP2TGk0WHGMcI/U0uQuGWL+w1xGO83WVzYVD9bYi6KERN1vr2kU?=
 =?us-ascii?Q?3U8iqi2UtFWpW4turUdzDSvD91WjWldacJxtSIXvd0pjnD0FY5LR9On1FJb0?=
 =?us-ascii?Q?42/znk4odlVcGMhXuiRnS/E2wL15jidUPwRsb4NTpIaWNCK+g9HZbdFC7+Wq?=
 =?us-ascii?Q?nIMURPXxz1yCiiemrG/gVtjwu/Bxo9bwvwhRgHL1rby5eG5PeQ9aggZT7XOk?=
 =?us-ascii?Q?eQlxkLtUJjhvt3y6JatARSNiTBvmfw7SwbgEz7tAlrguJO+6pyK9dWDCJK1g?=
 =?us-ascii?Q?l2oQ+l2kzi6JMF7UzArtYdxoKQhj1U5mvF3wqVA29IVMnEloLZ7wXYdQN6CD?=
 =?us-ascii?Q?mB/MsUlYxcFNvmnpKaZ/Rs2ssRlTZFIbT7gPjMKEaziwg/9siSg9zp/K8DKa?=
 =?us-ascii?Q?NTd4v1l3yG3IVZSPTZrwz7WkN+n/IOypKVTBr0+SOr7VbbNT4vVxU9wlLeP5?=
 =?us-ascii?Q?GfhrY1WSpdLbJJ+MfjgDM7ZgLjC37Wxz2Vf/EEeLbPP1NFf7rBoHq48OCyHR?=
 =?us-ascii?Q?g3f1DKmcAx2SNzPmnFZYAsYX3Ys9gvohNU73Lw8q2H+QyAdcdY+R+rIFfIL0?=
 =?us-ascii?Q?lXPDulrpE8UtGdnavZBIrcaU7007OzV5vigPvBxPpPqWAUtwwxc9Kx+x432X?=
 =?us-ascii?Q?Kr0zZ0pQhMwsvAb95OeOnK0vYJRC2HvQb8hxXsCmUFUSYLCbPcOpWkYRUUwg?=
 =?us-ascii?Q?9yWxdwQHeVCNQdCKdL2rGYdS+QnV0JlpUN/kumUahDXHRxW73wM8Ujb4bNVv?=
 =?us-ascii?Q?YATtySasCyJiyabClfuV0vi1VBpyDWb1i3yewaFkP6l7z6QkaW8HNgsnMIAT?=
 =?us-ascii?Q?oqQ5Q9NReVKwnT72xMCbthnTg2bLP4fGyChG3cxnMp2hf7TkRUAfZ3BfFgQb?=
 =?us-ascii?Q?MYiD1i1pkhtFP/9xi+uYQQtUaDQxRf5WDLd2MYN8uh1Ce5wj0VkAkF8o9UIM?=
 =?us-ascii?Q?acGlorx0TxCizK0Fb5urVfdrItxBD9vkQo4JDJ5zbRD60xhysp24Xl9pN1Ie?=
 =?us-ascii?Q?Xpsc04PtMkeBovF6tMmZVMUAgXRKw5DQ5BMZK3NoVDKiDpMsTlaRErRBXxMg?=
 =?us-ascii?Q?vvk2KhhxnpdzMT7VYA8fw/Z2Cb1eyisvF6le/bK3M4j3yOD9kqejtXflD1aV?=
 =?us-ascii?Q?LOZ9p59gBzMIaNC9XJpc/qt6BhwYj5QVCFqycynCcZIquqBiWmb45zhmSAnG?=
 =?us-ascii?Q?JMB6ly5uQRXfWTX18Z515GkhKJmz4V/fACi7iqhNGXQLacdiAxnh2Hvz58Jw?=
 =?us-ascii?Q?GjLS1DcaKTISM2JUz92EBuLcZgfES7VZZwmi+Ty4Af8t//23EKO0xm/hLdg9?=
 =?us-ascii?Q?b3zm5HQY0L5BgKZEfXDZFjJu02GCTq0R/C4Pj7QuETy/m3AFFrYd3tI+0FKw?=
 =?us-ascii?Q?55QpEpm19pAa4NDQk96CnFAfhRMjXLcs/cFXtYCWMKqfQ0v6I5lM/fketLg+?=
 =?us-ascii?Q?5l+B2moLT5RjGDsnYdCsuxhTDsSMut7RKZU52OPPmxPcijQy/ABxja6jsj6k?=
 =?us-ascii?Q?zJiICNw/CmwLffS5vIufSlqC8QZWh2713hXghNuFyA//XewPL6NpDXztI60D?=
 =?us-ascii?Q?R+QY49Z7Lg+zPJa9Ns+ohuCQhePB6Pbp6F+grx7sBhsYQCswQF387V7aK26D?=
 =?us-ascii?Q?eE3AprBfIQ=3D=3D?=
X-OriginatorOrg: valinux.co.jp
X-MS-Exchange-CrossTenant-Network-Message-Id: 13c885cf-f8fd-4042-00f5-08df5b0f8b8d
X-MS-Exchange-CrossTenant-AuthSource: TY5P286MB319683.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 00:57:23.4800
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 7a57bee8-f73d-4c5f-a4f7-d72c91c8c111
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: JPlRQ9OR54ReiYCWD15/FlBl0uQCmNY8poPHG6TC9QaeFWyucyx+AMm5mL/385fiIRq9jOgOEpNZb8CEgh/SDw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OSCP286MB875638
X-purgate-ID: tlsNG-bad1c0/1797382650-3BED6034-CD87A067/0/0
X-purgate-type: clean
X-purgate-size: 7515
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello!

This is the v2 of the RFC introducing Linux's Ftrace-like dynamic tracer
using livepatch. Thanks for all the feedbacks on v1.
https://lore.kernel.org/xen-devel/20261023044809.162759-1-takakura@valinux.co.jp/

They are mostly the same as v1, but I changed the ordering of the commits
to make the common tracing code comes before arch/tracer-specific code.

Here are some of the updates based on the feedback from v1:

- Reorganized the CONFIG dependency.
  V1 had arch-dependent CONFIGs which users need to select depending on
  their architecuture before selecting CONFIG_LIVEPATCH_TRACER.
  Now, there is only CONFIG_LIVEPATCH_TRACER which user need to select.
  The arch-dependent part is abstracted by HAS_PATCHABLE_FUNCTION_ENTRY.

- Added a minimal compiler version requirement
  Compiler version check is added bacause of the gcc's bug on the ordering
  of inserted NOPs with respect to ENDBR instructions. The minimal available
  version is GCC >= 11, which version contains the fix against the bug.
  https://gcc.gnu.org/bugzilla/show_bug.cgi?id=93492

- Added a new Hypfs file "filter_status"
  It was added to provide users with a means to track the status of livepatch
  which runs asynchronounsly. For example, the scheduling request for reverting
  succeeds but the later actual attempt could fail.
  In such case, the user will see the failure reported:
  
  $ xenhypfs cat /tracing/filter_status
  Function                                 | status     | rc
  -----------------------------------------+------------+----
  xen_extra_version                        | APPLIED    | -16
  
  The format follows the regular livepatch's report:
  https://xenbits.xen.org/docs/4.22-testing/misc/livepatch.html#xen_sysctl_livepatch_get-1


Below are some of the major technical fixes from v1:

- Added additional check when uploading/applying tracer payloads. It expects the exact NOP
  sequence when uploading/applying. And saves the original instruction when applying, and
  when reverting, it checks if the installed branch instruction still remains and restores
  the saved instructions.
- Added synchronization on tracer managing operations(e.g. stopping callbacks, removing tracers)
  using rcu read-lock, namely rcu_payload_lock.
- Added a means for tracers to read their recordings stably. Tracers are provided with ->enter
  (and ->exit)callbacks for capturing a snapshot of their recordings. Tracers can use the snapshot
  for keeping the subsequent ->get_trace_size and ->print_trace calls consistent.
- Filter out the init functions from tracable functions by checking is_active_kernel_text().
- Prepare x86 trampoline in C using compiler attributes(no_caller_saved_registers, force_align_arg_pointer).

Below are misc clean-ups:

- Use dashes instead of underscores for the file names.
- Remove xen_ prefixes from function names.
- Fix the MC3A2.R1.1 which was reported by the earlier Andrew's test.
https://gitlab.com/xen-project/hardware/xen-staging/-/pipelines/3000384733

Note I still have't run the Gitlab CI test. Please see Matrix :)

# Implementation

The implementation follows Linux ftrace's approach of reserving
function entries that can be later patched for tracing at runtime.
Those entries get patched with a branch instruction to a trampoline,
which preserves registers before calling function callbacks.

Livepatch is used for patching those reserved function entries.
Since Livepatch operates on struct payload, it prepares a dedicated
payload which can be used by tracers for requesting livepatch of the
target function. Please see patch 2 for the detail.

New tracers can be added by defining a struct tracer and registering it
during Xen initialization. Optional callbacks are for managing the tracer's
states and recordings through the HypFS interface under /tracing.
Tracers can register a callback for tracing by implementing their ->init.
Please see patch 5 for the example implementation.

# Configuration

Users need to enable LIVEPATCH_TRACER to use the livepatch tracer.
It requires LIVEPATCH, HYPFS, and selects PATCHABLE_FUNCTION_ENTRY.

```
CONFIG_LIVEPATCH_TRACER=y
```

PATCHABLE_FUNCTION_ENTRY is the config which inserts NOPs at the function
entries and prepares the livepatch code for tracing.

# Usage

The interface is exposed under HypFS /tracing directory.
It mostly follows the naming and usage of Linux ftrace:
https://www.kernel.org/doc/html/latest/trace/ftrace.html#the-file-system

```
available_tracers     List registered tracers.
current_tracer        Read or select the active tracer.
available_functions   List functions available for tracing.
set_function_filter   Read, select, or clear the target function.
tracing_on            Enable or disable recording.
trace                 Read or clear recorded output.
filter_status         Show the status of the latest livepatch attempt.
```

## Example

// List the tracable functions.
xenhypfs cat /tracing/available_functions

// List the available tracers. Currently "nop" and "function" tracers are available.
xenhypfs cat /tracing/available_tracers

// Select the function to trace.
xenhypfs write /tracing/set_function_filter xen_extra_version

// Select the tracer.
xenhypfs write /tracing/current_tracer function

// Check the livepatch status. It should be showing status=APPLIED, rc=0.
xenhypfs cat /tracing/filter_status

// Record calls to the selected function.
xenhypfs write /tracing/tracing_on 1

// Call xen_extra_version().
cat /sys/hypervisor/version/extra

// Stop recording and read the output.
xenhypfs write /tracing/tracing_on 0
xenhypfs cat /tracing/trace

// Reset.
xenhypfs write /tracing/set_function_filter ""
xenhypfs write /tracing/current_tracer nop
xenhypfs write /tracing/trace ""

Sincerely,
Ryo Takakura

Ryo Takakura (5):
  xen: livepatch: enable attaching callbacks
  xen/tracing: prepare a livepatch payload and its controlling interface
  xen/arm64: livepatch: Enable livepatch tracer
  xen/x86: livepatch: Enable livepatch tracer
  xen/tracing: Add a function tracer

 xen/Kconfig                           |  11 +
 xen/arch/arm/Kconfig                  |   1 +
 xen/arch/arm/arch.mk                  |   3 +
 xen/arch/arm/arm64/Makefile           |   1 +
 xen/arch/arm/arm64/insn.c             |   5 +
 xen/arch/arm/arm64/livepatch-asm.S    |  68 ++
 xen/arch/arm/arm64/livepatch.c        |  79 +++
 xen/arch/arm/include/asm/arm64/insn.h |   1 +
 xen/arch/arm/xen.lds.S                |   5 +
 xen/arch/x86/Kconfig                  |   1 +
 xen/arch/x86/arch.mk                  |   3 +
 xen/arch/x86/livepatch.c              | 118 ++++
 xen/arch/x86/xen.lds.S                |   5 +
 xen/common/Kconfig                    |  25 +
 xen/common/Makefile                   |   6 +
 xen/common/function-trace.c           | 361 +++++++++++
 xen/common/hypfs-trace.c              | 873 ++++++++++++++++++++++++++
 xen/common/livepatch.c                | 269 +++++++-
 xen/include/xen/hypfs-trace.h         |  55 ++
 xen/include/xen/livepatch.h           |  20 +
 xen/include/xen/livepatch_payload.h   |   7 +-
 21 files changed, 1910 insertions(+), 7 deletions(-)
 create mode 100644 xen/arch/arm/arm64/livepatch-asm.S
 create mode 100644 xen/common/function-trace.c
 create mode 100644 xen/common/hypfs-trace.c
 create mode 100644 xen/include/xen/hypfs-trace.h

-- 
2.34.1


