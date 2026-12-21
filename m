Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F9B2606A337
	for <xen-devel@archiver.kernel.org>; Mon, 21 Dec 2026 11:22:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=valinux.co.jp header.i=@valinux.co.jp header.a=rsa-sha256 header.s=selector1 header.b=cf12p0oG
Received: from list by lists.xenproject.org with outflank-mailman.1543936.1719350 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfbTM-0008CD-QS; Mon, 21 Dec 2026 11:22:32 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1543936.1719350; Mon, 21 Dec 2026 11:22:32 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfbTM-00089C-5j; Mon, 21 Dec 2026 11:22:32 +0000
Received: by outflank-mailman (input) for mailman id 1543936;
 Mon, 21 Dec 2026 11:22:29 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <taka@valinux.co.jp>) id 1xfbTJ-0007TU-Gj
 for xen-devel@lists.xenproject.org; Mon, 21 Dec 2026 11:22:29 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xfbTI-00Gcwt-TS
 for xen-devel@lists.xenproject.org; Mon, 21 Dec 2026 12:22:28 +0100
Received: from [10.42.69.3] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <taka@valinux.co.jp>)
 id 6b290be7-8faa-0a2a0a5109dd-0a2a4503d11c-30
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 12:22:28 +0100
Received: from [52.101.229.130]
 (helo=TY3P286CU002.outbound.protection.outlook.com)
 by tlsNG-33051d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <taka@valinux.co.jp>)
 id 6b290bf0-fae8-0a2a45030019-3465e58211e2-5
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 12:22:28 +0100
Received: from OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM (2603:1096:604:458::18)
 by TYCP286MB1828.JPNP286.PROD.OUTLOOK.COM (2603:1096:400:101::13)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 11:22:27 +0000
Received: from OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 ([fe80::c8c9:25cd:8d13:96d6]) by OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 ([fe80::c8c9:25cd:8d13:96d6%4]) with mapi id 15.21.0731.009; Mon, 21 Dec 2026
 11:22:27 +0000
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=selector1 header.d=valinux.co.jp header.i="@valinux.co.jp" header.h="From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck"
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=XcGB62vFIzqHBh2t1aM/BIJxUKLFRqNhCMBhLcaDwyvjZNfCOwqSV3VN/XsMYIGwca4LuYjvfIX55URyeIw+Zbsg1lvqskAhrsXSskMoVUNepWpr3dXOGDr8S8LNziG98aFzzU5xUj4B2uJBQ+vOSiGT3bXb43NBd4VzRbw5BfUInAoYe8Q/C+1G3LGMIv/CLMKt9ILssnUlSK91CC5pg3pwohY8UNihEynGBGLN0fJ9v4BDu6lYmU0j+glJoJoQqep+LxrG0KpNUGnAMuCEJZlsOUV9/RRATS2c9gwqvEx2Q0oeRPEpxdJKZJDUl1N3b0QzYcF81Bm+BSz7tpWRNA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=oj9ZHtHr9flQPFTQVqiwX3MO0wlTCxNVO2UvxrqXvsc=;
 b=cOr6R1rYnF4z8D7ac9TymFwpiba35bCTGRsx1scFc4AtDs2uhWN42B1gorb+Fw+Me9jSArbsElXnpydFGX0KQ4MzJgjKy2KQnJeQ7n1JVjtliIqIP3ePtGllXMgPm+S/j35PfdoLNdKCe4dRGHU0PVsdUKwjpsV/1ih4XcSuvkfwP+sXhhC2WNQ1rn/lCb5At6IrxzVXi2kRQLEdHUcmhTIn7inRAdPM0jMu3gv1NPqRKNOK4KZeZwkvzkOzh4PufAPIkfGh4ZrjWoYNnRpUfByI/6fu2maidqPzoBcYeRVl3P6jRe9VJUDBOVrxQAGuPhpzF+nObcVIz/5GqTKgsg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=valinux.co.jp; dmarc=pass action=none
 header.from=valinux.co.jp; dkim=pass header.d=valinux.co.jp; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=valinux.co.jp;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=oj9ZHtHr9flQPFTQVqiwX3MO0wlTCxNVO2UvxrqXvsc=;
 b=cf12p0oGw+j+g/4NHSAN9VLmDN4MkXscLTPCq/wQPDry24vTMihHgPn7WO7fElgDMO5IZL68NJ3tRX+PkWsM3pVGNNmC8N1041imD8fTlKRZxl30gtLiz/8UhouyAh9JFvUBlVvC0Cqo3gfGmOChJFHENVFwT3Md3EkD1VqSRQ8=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=valinux.co.jp;
From: Hirokazu Takahashi <taka@valinux.co.jp>
To: xen-devel@lists.xenproject.org
Cc: michal.orzel@amd.com,
	jbeulich@suse.com,
	Hirokazu Takahashi <taka@valinux.co.jp>,
	Andrew Cooper <andrew.cooper3@citrix.com>,
	Anthony PERARD <anthony.perard@vates.tech>,
	Jan Beulich <jan@xenproject.org>,
	Julien Grall <julien@xen.org>,
	=?UTF-8?q?Roger=20Pau=20Monn=C3=A9?= <roger.pau@amd.com>,
	Stefano Stabellini <sstabellini@kernel.org>
Subject: [PATCH v4 25/30] docs/arm: Support numa and dom0_nodes boot options
Date: Mon, 21 Dec 2026 20:21:01 +0900
Message-ID: <20261221112107.338468-26-taka@valinux.co.jp>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221112107.338468-1-taka@valinux.co.jp>
References: <20261221112107.338468-1-taka@valinux.co.jp>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: TYCP286CA0348.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:405:7c::11) To OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:604:458::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: OS9P286MB7222:EE_|TYCP286MB1828:EE_
X-MS-Office365-Filtering-Correlation-Id: 06e1342f-44a6-4cd1-6c37-08df5f54b15b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|366016|23010399003|10070799003|1800799024|10067099003|3023799007|261021121427099003|261022113327099003|261022075727099003|261009223027099003|261021123027099003|261026121527099003|261102123227099003|56012099006|18002099003|22082099003;
X-Microsoft-Antispam-Message-Info:
	UlfP2wN3ipVIN4XcWbArNl5rzggF5Y6ujhY19Ej0jQf5auKK40R3pf0ywzisWbLw3KmYOoMopj8Nr5u7Yl2fW00nEgdMKg1qqAv1P+RspazJ51doJi7qX7rWPTY1vrjUbol/zjVUcbuf2EpjrqNz3rso1wFsfp9njsbXox+/jVKazeT9X/fk2VemiLrcL/ceD95gRbtN7yR8zseKkG4Dp9KgB9otEvOWlyEbzEj+etMyEEjiOWCXMCdE8tQoqJqZ/QB5SCwyEoJX5j9eeN7kmrF0n9jaBTWGjXAqqkhRmHbb0UW3RCXJUX/89JVwQquRnx9cOBh1PB2QnfeLplCXJ3n86nHTKe7KzY6TjKHrLEocZYDFP6Xr9G2r3FP4A7/9dQ09ZvtrrCT7u5aLGzTvlr49AEfVTGIHuuLiB8piVJc+aJC+0hiOD/ApDgrQSChfuoWbUbalXprUygfil+Z7o0zl00NzCg395QFWFqumQ0HNZ/fOSiAnLYeVzzXDJEXjhZNG1XRLYxHOKE5D4o/Kyz3SzYk8YvXZzoln4ibggouLbdiu9MNA1XhvWVt17X9TD1q53hLMdoWL4zaq+uuUWvJyG0FMkRJxb2oQXozjO30B+0sLX9hNJ2jyfI+D/obK
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(23010399003)(10070799003)(1800799024)(10067099003)(3023799007)(261021121427099003)(261022113327099003)(261022075727099003)(261009223027099003)(261021123027099003)(261026121527099003)(261102123227099003)(56012099006)(18002099003)(22082099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?nzEofygCDsVS5X0MDm4Bpxd71HP4woDZUJBWs0R31AUhO870ChR/MJQ+tF+v?=
 =?us-ascii?Q?WCKgH4W1zwJ7SES1FiYgjqdY6eCRrrWRGCaZq3yDOwq+nPDkRxRVvj1MBo6y?=
 =?us-ascii?Q?RyedXYUFpQo05U2NgJx6S8Thbn9+cCl5lxri7DdiX/PTa27u1x6ys92vB1TX?=
 =?us-ascii?Q?wRh/FaVnLsGeYB+vHfGMY4q9Cs/zrRGNDQ5EOqom81DlBMYTOVydfDJYbvf1?=
 =?us-ascii?Q?/p8v1iRh+l4tUIWBnGGL9+0ZwwybE6DJi2pPHUNPcVbftYo5BBXO5Rpyw1AX?=
 =?us-ascii?Q?GLr3K3s1MpGRd4nrBE5EH4PDTR84qHsTBwhBE3A0+dCDI5F6xzpNZvtCp8Sr?=
 =?us-ascii?Q?mjJWoebK1EQbACfMcTSFJv1Mo8tYD41x1AimF7p8bH8wYL90Wg/SLkg1RyTx?=
 =?us-ascii?Q?vZqQ01kI51gz72ANmbWnkZ7Kfk/EiEfOe+gABXwup7a6malSxz3/nGL7oxyi?=
 =?us-ascii?Q?kXPksEQ5yjtv52Kbw1GuigKN1YihBTiHBhPu+GeazcX1S7ediwzZ0jxAqaO2?=
 =?us-ascii?Q?04THEv4TZIrl6OmbXHXI13OlwvzpfHgbc/n2I/SrEPtFBhkF3MHlQB3XxrhK?=
 =?us-ascii?Q?yjocGFaJjhk2vrRLENel+jz3Pe9KFE9EFYIP3/sH3MfbtEf04KShgbHeI2uN?=
 =?us-ascii?Q?u14AMXHS849QqwdVhFSk1BVdzPomn1IsYpBv+Cy40F2Zoe2hqDhDSekwz48X?=
 =?us-ascii?Q?hRzSmmW3gMIgs7MLFtqJ4FFFaqdiHCzwcOInW5vP5RIwE5Q3Zi00EtfTc20V?=
 =?us-ascii?Q?I/c9W6mbmit3jd5ckbr2b47Xjs4p2g8yZu5dQJHIPC6aao6PP2n6m/L7TVzP?=
 =?us-ascii?Q?DBfUx1pPPOvyHykBkNPMEYiascTzaLIwjNLQIaEuZ8z3TsN2CdBSvq55vw69?=
 =?us-ascii?Q?000KQX4NfElL4AKQUDqA9ONHOUdr1qOC7Uu7HIw+hza4C09+kO+F+sO6F28q?=
 =?us-ascii?Q?o3buugMUmQWlu6V9eHqfuPKcz+q5AEetjO1beHXW4N8BdjmNlleNhgiyp0Om?=
 =?us-ascii?Q?UyolEMxDPpfQhOEVsomDUwXamyQ3h1Dwwg94B1nEQWvodQZ3vZEeMm/FbD9T?=
 =?us-ascii?Q?Tvj6617i/mMbrV8HiuydzjWpms/gUiAuBc6elyiTOboqCwPbhWwf0sJpyT67?=
 =?us-ascii?Q?tvb7Hsxy4sANCz3NmJGjrbE5KcwY6NKq4DPdjhbR186TUvOXm7d88lJxsBMz?=
 =?us-ascii?Q?3mO0bXyJPYRIKqf6kWktTU2yBKzkkypzLkuFmgutrj0QSDbg+Qw8B6NpeETB?=
 =?us-ascii?Q?a5wS0M6K4v+MC4GQ9w2U/ovTRfKNpGawYnxpKJQrufC0MU3znCwGWz/kXzle?=
 =?us-ascii?Q?OG/BX4DGpXU/kCkmFRDFMyscsd0OmSXg35dhve+f0Nxdg7vyDRhQFeV9Afps?=
 =?us-ascii?Q?yXbKeQazO80NdNLyH03IRAn0NejIrGbpyRDIOvGqOzT7iFxGbrKU+4iOi0sQ?=
 =?us-ascii?Q?Jb7OR729HmEXjZolK/HUXHlxPSXRG+9pQDDfX38s5TIKy6Ntd5IdH2ycE9xt?=
 =?us-ascii?Q?djmw4YBNTfp7EF7HaUZnaCvoXDJ6old5L4g3/yYMi2Sdp0OsRQhaBYiyQC5m?=
 =?us-ascii?Q?jMWEj64hT7+3bCWTiYIm2UdMBrDuiKyGKgJ92a2XvARTCaeovUYisBkvVMV4?=
 =?us-ascii?Q?SOhCFENk7MNj2H8AvWKB75S4NGthk4KlWrXawhjcTLbaLo3VAnarhnhg+Ql6?=
 =?us-ascii?Q?tjhvUucW4ZzgdHSm6kpwdOVFHp0tpF3CL+5t00+Kh/hKNRQsqD6FtU9LbZJK?=
 =?us-ascii?Q?I93f3uIakdGokv74Qe1HTQiH6gGHLVJwCeJS4WWsBOEd9zWfeZLLJmpJBAf0?=
X-MS-Exchange-AntiSpam-MessageData-1: PJ4WpNHGPVd64A==
X-OriginatorOrg: valinux.co.jp
X-MS-Exchange-CrossTenant-Network-Message-Id: 06e1342f-44a6-4cd1-6c37-08df5f54b15b
X-MS-Exchange-CrossTenant-AuthSource: OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 11:22:26.8705
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 7a57bee8-f73d-4c5f-a4f7-d72c91c8c111
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: o4ldcamCBc58fzb1Dv7rcDy7ZIbugzYAJuHBlMO6oDi0cO934CC4MNW9Of50ayJjSyclzS22WEb6ZXrMc9L8Kw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYCP286MB1828
X-purgate-ID: tlsNG-33051d/1797852148-76EF74E9-996BB04E/0/0
X-purgate-type: clean
X-purgate-size: 1717
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The numa_nodes command line option is now supported on ARM Xen.
Its usage is almost identical to x86 Xen. The key difference is that
while x86 uses ACPI PXM values to specify nodes, ARM uses the
values defined in the device tree (numa-node-id).

Signed-off-by: Hirokazu Takahashi <taka@valinux.co.jp>
---
 docs/misc/xen-command-line.pandoc | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/docs/misc/xen-command-line.pandoc b/docs/misc/xen-command-line.pandoc
index f14a989fe8..26399dff93 100644
--- a/docs/misc/xen-command-line.pandoc
+++ b/docs/misc/xen-command-line.pandoc
@@ -1064,7 +1064,7 @@ Practices](https://wiki.xen.org/wiki/Xen_Best_Practices#Xen_dom0_dedicated_memor
 
 This option doesn't have effect if pv-shim mode is enabled.
 
-### dom0_nodes (x86)
+### dom0_nodes (x86, arm)
 
 > `= List of [ <integer> | relaxed | strict ]`
 
@@ -1073,7 +1073,8 @@ This option doesn't have effect if pv-shim mode is enabled.
 Specify the NUMA nodes to place Dom0 on. Defaults for vCPU-s created
 and memory assigned to Dom0 will be adjusted to match the node
 restrictions set up here. Note that the values to be specified here are
-ACPI PXM ones, not Xen internal node numbers. `relaxed` sets up vCPU
+ACPI PXM ones when using ACPI (on x86 and Arm), and Device Tree node
+numbers when booting with Device Tree on Arm. `relaxed` sets up vCPU
 affinities to prefer but be not limited to the specified node(s).
 
 ### dom0_vcpus_pin
@@ -2044,7 +2045,7 @@ This option is ignored in **pv-shim** mode.
 ### nr_irqs (x86)
 > `= <integer>`
 
-### numa (x86)
+### numa (x86, arm)
 > `= on | off | fake=<integer> | noacpi`
 
 > Default: `on`
-- 
2.43.0


