Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B2F3606A31C
	for <xen-devel@archiver.kernel.org>; Mon, 30 Nov 2026 04:11:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=citrix.com header.i=@citrix.com header.a=rsa-sha256 header.s=selector1 header.b=RQWUlQc9
Received: from list by lists.xenproject.org with outflank-mailman.1507295.1700305 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xXsjJ-00084q-8E; Mon, 30 Nov 2026 04:11:05 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1507295.1700305; Mon, 30 Nov 2026 04:11:05 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xXsjJ-00084j-5V; Mon, 30 Nov 2026 04:11:05 +0000
Received: by outflank-mailman (input) for mailman id 1507295;
 Mon, 30 Nov 2026 04:11:04 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <chunjie.zhu@citrix.com>) id 1xXsjH-00084X-VI
 for xen-devel@lists.xenproject.org; Mon, 30 Nov 2026 04:11:04 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xXsjG-008uCk-NN
 for xen-devel@lists.xenproject.org; Mon, 30 Nov 2026 05:11:02 +0100
Received: from [10.42.69.7] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <chunjie.zhu@citrix.com>)
 id 6b0cf6f4-8faa-0a2a0a5109dd-0a2a45078892-36
 for <xen-devel@lists.xenproject.org>; Mon, 30 Nov 2026 05:11:02 +0100
Received: from [52.101.201.38]
 (helo=PH7PR06CU001.outbound.protection.outlook.com)
 by tlsNG-ef75cf.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <chunjie.zhu@citrix.com>)
 id 6b0cf755-b4ea-0a2a45070019-3465c9265318-3
 for <xen-devel@lists.xenproject.org>; Mon, 30 Nov 2026 05:11:02 +0100
Received: from DSWPR03MB989140.namprd03.prod.outlook.com (2603:10b6:8:362::8)
 by SAAPR03MB864143.namprd03.prod.outlook.com (2603:10b6:802:302::18)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 04:10:59 +0000
Received: from DSWPR03MB989140.namprd03.prod.outlook.com
 ([fe80::ffb:8708:b9c5:4f81]) by DSWPR03MB989140.namprd03.prod.outlook.com
 ([fe80::ffb:8708:b9c5:4f81%5]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 04:10:59 +0000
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
 b=BcYlZua6iCYDbGQjppM+fL0uNi090fvq/BU6Njxl6VmXdqU74CmvEzyLywh2GVB3NH3BHieicKFjzpTBAtZ14ZOenRDkYRvbQDqeOOFkPPJlbDO7EmZgd+aoCzMjcFVTOV6uwqBX7Qy6wlt0okQBeYLL4WZsTOOH/j4AxGzNUaMnRL7jnRDW2B0Myt1ov+xIepAp97EpRlE2IzMZYygT1GXI2MbdYXPwIr/ADeq+LBg/st2JrbsCzBPoAe4y91B7iV2Ya/9Z+M3QBgX+ScBRiColPc03b0wXcNkjMJ1fJ6xBSg1JnLA217oISwmuAbmzIces5KsrMHg8XPjaDnPfPg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7vNDDlMe5RTOqC4w2x46Nj+wBF7+h1LpFaGaCd7BQks=;
 b=RYT1+MErdVe7P5B1tvmTECnd38Gixc+IhDbEnKwEFkqczyo1kv9Y3cKmFsjfnoTnDTbN58fvPDGwXaSjiugJL/8fWRAEH4L6Cmme/ltaBcDceFhFGMj6tcmWB5e0d0NqXT6bK1pDW55+4NVpvyDyxENHmh/zCeQjERrQh1PVJilsaho/Uajt3laKlT8h4rWeDCLpSWHB9MHw1nVjXPlRuYres0tb9y2+Y4SXasCRUNCrSDCGF91lhokTrA/lXqeUedgb/6UF2rZWm8MtT7IErRCXzMpUvSNglGFLpWWwUjw5zy7yjsYFBt+jI+yUPJ5lNNJ7BNeICCD8S/4fj6Dz4w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=citrix.com; dmarc=pass action=none header.from=citrix.com;
 dkim=pass header.d=citrix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=citrix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7vNDDlMe5RTOqC4w2x46Nj+wBF7+h1LpFaGaCd7BQks=;
 b=RQWUlQc9D7ZpTW8+OuX5FIubiy3G13NIQijCN54fIlhxuE5wGuiQzE3IVakQUyJAzMMqxv5vYUc2IubD0p91wM9qe6eFR/Sb1TQt8NPb4EnvuPpXZ/bTbv6TW6I3zlPZASv86Cw2CvGXyJnqSeieGPv+FuhAMjg3oKH5rNWeRjc=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=citrix.com;
From: chunjie.zhu@citrix.com
To: xen-devel@lists.xenproject.org
Cc: jbeulich@suse.com,
	andrew.cooper3@citrix.com,
	roger@xenproject.org,
	teddy.astie@vates.tech,
	Xentrigued <xentrigued@comcast.net>,
	Chunjie Zhu <chunjie.zhu@citrix.com>
Subject: [PATCH] x86/vvmx: Advertise virtual NMI support to L1
Date: Mon, 30 Nov 2026 12:10:47 +0800
Message-Id: <20261130041047.17741-1-chunjie.zhu@citrix.com>
X-Mailer: git-send-email 2.34.1
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: KU2P306CA0062.MYSP306.PROD.OUTLOOK.COM
 (2603:1096:d10:39::16) To DSWPR03MB989140.namprd03.prod.outlook.com
 (2603:10b6:8:362::8)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DSWPR03MB989140:EE_|SAAPR03MB864143:EE_
X-MS-Office365-Filtering-Correlation-Id: 13a23f8b-c18b-4d39-5029-08df4e97f044
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|366016|1800799024|23010399003|11063799006|261009223027099003|18002099003|10067099003|56012099006|261028144727099003|261026140227099003|261026121527099003|261022105027099003|261022075727099003|261102123227099003|261021121427099003;
X-Microsoft-Antispam-Message-Info:
	WQmvVZce4E/BYnC8dVE94YcYqV418/4XL/IJak71peXvRoS564R7EtxSRDGRLPUmiDZbK9pA/Y5RA3sHPrcwZqYoXuNHnMUbY/o9oWawMv4iYk7Np0MscEwwV2TcG2WAAukpOqUZ8uQ86hTekkYIvpNvBJiXHbkKwNxWV02Y4+yoAjCOLFmbMZjhlR5MDDkqYI/qefJ3+0bUTyjPAqQ7HYKf48eg1lX+P2FEunm94uBIrI+6q2jVpTkWqrJMm5kJ6N5A5Re1LNyfMQN5YTm2OyArXgLnZgYsvFJ5TCfQSYFM9VyFr4DZZG45BvyYLzFqj/CFc2sybwI5dZaRYag202fTVtHAaiDmSioFTLO8l4ITPaCWjutw9uB1g7ok/9VAsgssyewpLD37nZSARbK/sXe3D9rZw4tGut03JRa5fovddmSWYzwSrW+B1vOWeUZOF9Yp1ipFdbQyrTr69RnSFHH364NUfdfoDsFXyiggFLHIsKQSrpzEthzHGkoo0XOwNO3mIW4H00bJtzVFFCZdjZvcFT3yGICk863OuiM3neow1Awz0+uKViJbRj+WtGfCetsqV1p0DaB2D8vN1w0iADlNZNh272mSgfj//2ouKZH37IJ2bV547G2ciJaWgV8x
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DSWPR03MB989140.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(1800799024)(23010399003)(11063799006)(261009223027099003)(18002099003)(10067099003)(56012099006)(261028144727099003)(261026140227099003)(261026121527099003)(261022105027099003)(261022075727099003)(261102123227099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?30JuHvFLAivgimYc0JqLJh6CR+ZxHbMzaMm70iqNGfNica37rF6Sl4L6g5zR?=
 =?us-ascii?Q?7iddITbK5NboV4129Kq1MGzGp2akOtNYgJ4icro9L4/+vIXufXKt9y8Lmgqh?=
 =?us-ascii?Q?Ag8hHV0jN3IpgheO+wKG9aO+HEeCfF/Ox1osY9TSQRZZVbhPXIttt7CGwJtj?=
 =?us-ascii?Q?MeYhr/IzfoaPeh2zg/1lJ3w5TXGe/Y6PrrdnRJDhL8bS2IEhCGUn8D4wcX4a?=
 =?us-ascii?Q?h81cjVyEu2WPIxSIBQh54hu4Fn5XBrLXVLryakjKnUo2NPoWdJdN5xjtTEpW?=
 =?us-ascii?Q?coGeSFiO5ukS8H+oihXpR+MnxtrL72OHId5mnCeN1ozo960ewslf1Vun53n9?=
 =?us-ascii?Q?gJMAnlycGlS+TbsRTiISajBmx5Zis6verMQqfI8yhC2+PLOIbSZ62RxD5pcC?=
 =?us-ascii?Q?21slN/xOruuhROKJkJSc/uo01ydB2EQ8ORvXKDeJik3hJP8pihwo2Icz1fgZ?=
 =?us-ascii?Q?tFXH/Z7ymekMpUIvtlTWEuQkWg4KMrYSLqJqEyFKCUNvXBw+btbGFlvkX+qu?=
 =?us-ascii?Q?e+T4sXKP7Lp264NrzeilHFt7z4gOB3NEYLTiCGEkVGllyLmjW893rpm60qgH?=
 =?us-ascii?Q?1UFseDk39/KRnj+2RJv9vkcQGnPt9l9BcLO180D+WZ9yxAyu2ViuGBPyPZdv?=
 =?us-ascii?Q?uhQPxOYuWIix9s3rFfizXGPDY9MH0W98lG7nI6a5/das0DNHLHdJHyGytYxR?=
 =?us-ascii?Q?34SdaO/FN0X1On0NxNpa/DxSmp0u/Zz3DfhGF8nNfLp/Rw64Kyxk7Il4RRAF?=
 =?us-ascii?Q?YBgyxLpkS9dn8bDEUms3+azhQ12XcmhcFU+Ls4cu1m75MHc9v4WPIEfWgU2a?=
 =?us-ascii?Q?Rt3TCB2xz8Dl8ouedV3UWkFGs6ChWjLoYGCX1BmRE6M53F+o7CdMpoiogYh8?=
 =?us-ascii?Q?E2zkPRNDwAw2AcW1IuXelvqiD3evZ3LKn3eKoUUUR+7br8rezeiIFMyJIzqG?=
 =?us-ascii?Q?hAqsXfbD8oAZvQrwW72RaQDTlzM2ppEXnfDb4FtGSQDuB1kFiDkPqbkvvJgN?=
 =?us-ascii?Q?QRnD0MQWrlpYx3KeHSfrwVa7DZ0xxd5nd+DxbGkmwm7wKHP8u6XheW2ohPG8?=
 =?us-ascii?Q?C9y/AH32dre0P8oyKQ8c0r0ZaXTs7KvIdYhXlABIHCUkW4XIVeD8WT776DGC?=
 =?us-ascii?Q?E/TpU1tlQzWHrdE0SjMV6CEBw6FcIGC++VbTqUCNI4B1JgGYhmjMo3tDbVuu?=
 =?us-ascii?Q?RaPiBDhLDGojKEAWuqf+hqCzT6G4ztZ/CrAGeGYjIcReUE4JyCExyJfYiS9C?=
 =?us-ascii?Q?hYpu2bUdbbbA4bjBgdRDjXibQe2KuIFL/wVaWXcv4zWsouf3iIiG8Xzh0mwQ?=
 =?us-ascii?Q?rSBPDhycvRxnM4d26ZXmZ+LZRXGkZ4wIoqOnVnCJSKwbdeuqiZFc07b+RFbG?=
 =?us-ascii?Q?Z2T38biKiEBgjl4rfbzioQGpmTHLScD07aWOEwSCdCiVPeYe1H3QVQw58NF/?=
 =?us-ascii?Q?52jOJib44hOIK2z6cJauiCFt7PYLDwkWRGozEUvcYs/jyaG6WpT9tpfap1WA?=
 =?us-ascii?Q?SfRnlDCe4K0vIpEIiovQgloZ5/U51TB8yKZymI1z8T98oSF/Y40IcyrkXVDb?=
 =?us-ascii?Q?647G9r2UbCpAI6yZOZ8y1BnlHG8j8THaAw4k7PSAw4yzTpI+ZfnPqajrKRtz?=
 =?us-ascii?Q?DyTtGeAcK/ZaJpX+afwB27YrSR+naLjUi7F6upndeI39D4ZQxHmvrL/TRCsr?=
 =?us-ascii?Q?LaY4arIH3+3qR9zIyDl1BHGDtwNU385aH8tZvyh+7T65eWFWNBqK4yf4ddWM?=
 =?us-ascii?Q?TWrJvMv2jg=3D=3D?=
X-OriginatorOrg: citrix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 13a23f8b-c18b-4d39-5029-08df4e97f044
X-MS-Exchange-CrossTenant-AuthSource: DSWPR03MB989140.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 04:10:58.9015
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 335836de-42ef-43a2-b145-348c2ee9ca5b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: GcmOxbUKsp9eoUtJ1q4nJkz3AQjfEV7e5X3SrLUqnx8sgelFioFpdrqJ6oghCOZsRh75a2PTC72Hs9tbpsEKNg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SAAPR03MB864143
X-purgate-ID: tlsNG-ef75cf/1796011862-A44CBAE4-016C406F/0/0
X-purgate-type: clean
X-purgate-size: 1509
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Andrew Cooper <andrew.cooper3@citrix.com>

Virtual NMIs are available to a nested hypervisor, as
vmx_vmexit_handler() and the virtual VMCS handling already cope with
PIN_BASED_VIRTUAL_NMIS being set by L1, but nvmx_msr_read_intercept()
does not advertise it in the IA32_VMX_PINBASED_CTLS (and TRUE_
pin-based) MSR.

Most hypervisors, Hyper-V included, refuse to run without virtual NMI
support and fail early during boot when they find it absent.  Add
PIN_BASED_VIRTUAL_NMIS to the allowed 1-settings.

Reported-by: Xentrigued <xentrigued@comcast.net>
Link: https://lore.kernel.org/xen-devel/4c46f245-abeb-c6d7-9651-60eaf36adc1b@citrix.com/
[TODO: Signed-off-by: Andrew Cooper <andrew.cooper3@citrix.com> - pending Andrew's confirmation]
Signed-off-by: Chunjie Zhu <chunjie.zhu@citrix.com>
Tested-by: Chunjie Zhu <chunjie.zhu@citrix.com>
---
 xen/arch/x86/hvm/vmx/vvmx.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/xen/arch/x86/hvm/vmx/vvmx.c b/xen/arch/x86/hvm/vmx/vvmx.c
index 29e48387a110..f34d148f11f4 100644
--- a/xen/arch/x86/hvm/vmx/vvmx.c
+++ b/xen/arch/x86/hvm/vmx/vvmx.c
@@ -2231,6 +2231,7 @@ int nvmx_msr_read_intercept(unsigned int msr, u64 *msr_content)
         /* 1-settings */
         data = PIN_BASED_EXT_INTR_MASK |
                PIN_BASED_NMI_EXITING |
+               PIN_BASED_VIRTUAL_NMIS |
                PIN_BASED_PREEMPT_TIMER;
         data = gen_vmx_msr(data, VMX_PINBASED_CTLS_DEFAULT1, host_data);
         break;
-- 
2.34.1


