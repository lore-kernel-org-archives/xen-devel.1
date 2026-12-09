Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23D85606A32D
	for <xen-devel@archiver.kernel.org>; Wed,  9 Dec 2026 09:45:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=citrix.com header.i=@citrix.com header.a=rsa-sha256 header.s=selector1 header.b=pD/oM9An
Received: from list by lists.xenproject.org with outflank-mailman.1519139.1707583 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbEE8-00087O-Jv; Wed, 09 Dec 2026 09:44:44 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1519139.1707583; Wed, 09 Dec 2026 09:44:44 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbEE8-00087H-Gw; Wed, 09 Dec 2026 09:44:44 +0000
Received: by outflank-mailman (input) for mailman id 1519139;
 Wed, 09 Dec 2026 09:44:43 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <chunjie.zhu@citrix.com>) id 1xbEE7-00087B-Bi
 for xen-devel@lists.xenproject.org; Wed, 09 Dec 2026 09:44:43 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xbEE6-00DuaB-JZ
 for xen-devel@lists.xenproject.org; Wed, 09 Dec 2026 10:44:42 +0100
Received: from [10.42.69.11] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <chunjie.zhu@citrix.com>)
 id 6b1922f8-e002-0a2a0a5209dd-0a2a450b8dbc-46
 for <xen-devel@lists.xenproject.org>; Wed, 09 Dec 2026 10:44:42 +0100
Received: from [52.101.48.12]
 (helo=MW6PR02CU001.outbound.protection.outlook.com)
 by tlsNG-42698a.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <chunjie.zhu@citrix.com>)
 id 6b192308-b7e8-0a2a450b0019-3465300cfdfa-3
 for <xen-devel@lists.xenproject.org>; Wed, 09 Dec 2026 10:44:41 +0100
Received: from LVXPR03MB989161.namprd03.prod.outlook.com
 (2603:10b6:408:37e::6) by EAYPR03MB989254.namprd03.prod.outlook.com
 (2603:10b6:303:2ca::19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 09:44:37 +0000
Received: from LVXPR03MB989161.namprd03.prod.outlook.com
 ([fe80::f728:f8a9:4e0c:d902]) by LVXPR03MB989161.namprd03.prod.outlook.com
 ([fe80::f728:f8a9:4e0c:d902%6]) with mapi id 15.21.0709.005; Wed, 9 Dec 2026
 09:44:37 +0000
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
 b=TEj0NytIUSVkCVLmgu56p+7fY3Qzn4NwMUZKeF0lreELJUgGug0CO3TvZv5yTDRk6c7ptcQeQhz2bnQsZtyTclI/SCl/MDIz0GLVty6N75c9A2xVzf80Bg8gPRdZvSf3/JzyFD/X7PV13x8VFPyMrzZVploIN1cJG9cpL0vkmtxFBXTT+Noj7CQvMBF260tiz06IBXGbmriXTP0vHm6JNE4GBG5u+O+HCLn8t2SvVwtnQGD0eF+b81RyB8xaqf5Qoj6CR2oTV9b3JCdj4CsjKBPbyGx7ZiFfN3FJud3B6xUi671N+u0xoS111YENzjw12iPBv9LIWn/EYoTVGa8Gxw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=rcpwoNqAdz3rfi04RFANdP3PszyzE76NnezL0/S4ZIA=;
 b=r+1oLJOT6e2bFv7o70Mas6mgzPR6xooRRh3ff7EBJwVk2ZEEKR9U8Fbz/6Xl9+4qEJ0qQ7+V5oQhfsM8lzDPz01SUuauDbKsPZq8oB6kYKJFXBZfIvY4DkLCk+T5uOsKpgIZpcmpdZbgfd+TuH6nto+mB89/WJP/I5uaQAkkvnb1/ws7I4LwjlLdkL4wHqUZfSOoWJadEpb/UInW3z0ykTlu8L8poO1vXByXRB215L2qysLC0LqoSkvL1U9cPQUI9L3SnFJnTeDAH/bHqrVvtmpzQXZwT9TB+raFQxeJ8xsKhr/l0wK1ELl7+twS3HJR/S4nG66vPwDCirj5hvoq2w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=citrix.com; dmarc=pass action=none header.from=citrix.com;
 dkim=pass header.d=citrix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=citrix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=rcpwoNqAdz3rfi04RFANdP3PszyzE76NnezL0/S4ZIA=;
 b=pD/oM9An9oaMiS2QsoYlDFBvsYFGjVuD/f8CtQKD3gNxxq6vJdRqniSp6TjN36UdwDDd6jjqT1Chspq1KtbXq5VUsZbhGTps12Pqjug961GtcsVADxnAt9WEWuvNzQ61WH3kh+LrEfLegjmdCjsYLezJu25AzzD7+8VMG2NqW6s=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=citrix.com;
From: chunjie.zhu@citrix.com
To: xen-devel@lists.xenproject.org
Cc: andrew.cooper3@citrix.com,
	teddy.astie@vates.tech,
	jbeulich@suse.com,
	roger@xenproject.org,
	Chunjie Zhu <chunjie.zhu@citrix.com>
Subject: [PATCH v2] x86/vvmx: offer RDRAND, RDSEED exiting to L1
Date: Wed,  9 Dec 2026 17:44:26 +0800
Message-Id: <20261209094426.437559-1-chunjie.zhu@citrix.com>
X-Mailer: git-send-email 2.34.1
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: TP0P295CA0053.TWNP295.PROD.OUTLOOK.COM (2603:1096:910:3::8)
 To LVXPR03MB989161.namprd03.prod.outlook.com (2603:10b6:408:37e::6)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LVXPR03MB989161:EE_|EAYPR03MB989254:EE_
X-MS-Office365-Filtering-Correlation-Id: 4522052a-2b6a-409e-992c-08df55d909e6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|376014|23010399003|261102123227099003|18002099003|10067099003|56012099006|261026140227099003|261022105027099003|261028144727099003|261026121527099003|261021123027099003|261009223027099003|261021121427099003|5023799004|11063799006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info:
	fXVbK9uDf1DtJ9AUiKjiZhmGGb53LKsp5DfnXOQICW75aSGgFtf/wMsXNlIDj9fQLK5KsKAuPxn4CuKebSjTomB3JPuR6xGW9JB6irwHoUjFSdNifLyDJw/3VnSY24HTDk9v2HYfA7Lb1hrcH8qb4M40o0inz5ngKmkAyDUMPUVyvb4BbdCZ/NATXy655RYAqDpXQ5stPd5DIgkzxzcsEqMcCXW371FYGCm6QECIlr+pkvH2lhqXmMNkmtZ90uE+RzG2xUwOi36Sat+zGbaFZS9trJIquh2QAcEmdD3/0zghyBB+RJ+WzAyHqcaFbb4uz+P2uJgN3LRoGJ098jff846vgfS1IRr2uU1Zqn0sLxiV5JsfWQLjkcolS/1w+m4MoESnf+xcfxZ9b66sPIvpuomrghNOaJaeJWrwd1gn0D4kHFyF75CbtLi+XdQnDDdn3ktRpimE8AbuXULaPlu3aFRi3wheOTGgFHkkPpk0/K9vMy3uRv0owuldRY++Gkne60R+RxAzn0J5gn6U+PnLrq8avlm0RLUhoixIiqIiOHCcS7mIMbkUwKTPpCn8fa8IukegC1gU5gXMPEO3W5/o2ERbS6KcO3TNiLbdLS5P7kcFrqiWJfjwzYoLdPPQCYibGGYThZ1How5HtXtAuxWSOZXI/D4t5rltF/L2SR4Do2g=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LVXPR03MB989161.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(376014)(23010399003)(261102123227099003)(18002099003)(10067099003)(56012099006)(261026140227099003)(261022105027099003)(261028144727099003)(261026121527099003)(261021123027099003)(261009223027099003)(261021121427099003)(5023799004)(11063799006)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?ccXzeaEESvc4qnuW7S7JxbvH/qFkN5hOxLlxMs9cWs4/IdtLjJzjijrpeMrC?=
 =?us-ascii?Q?aS6lNE4HdQO4/ZCILZA3+tKbrMOuY+hT8k5AtrAoAxDSQ2OMoxgmLKxk6rde?=
 =?us-ascii?Q?kVZzftsdKIDH+ApW9jqWVIoC0iUJGMsLd/kN1SUtWEUO7VkFc5BoNi6RMgzq?=
 =?us-ascii?Q?j/1BFcAiLpuxubpYhCLtLcDloLZX3obzYuCVajdu2aWiEGE8aNHy00hV8nJV?=
 =?us-ascii?Q?o6OwwPul09KQUMFjakhxtFgS2BevCtREGp19t18AO8ZF+FSNl0edLR1s6zND?=
 =?us-ascii?Q?nteKMzdBy2kR4qgHbSrexhnxdhxdn3lXP5lh62DCwfTp4qqVY2g6R4ALduH4?=
 =?us-ascii?Q?dtxzOZg6P3twLSF5GXoHKakSaJ84IWubHx4bED+s7KwLSxd6dSJxoIeBvJrO?=
 =?us-ascii?Q?lbj3QwtMlalg7GHHomEd3q1ZKeNgmo9Wt6w1SwoHV+rCGKjBTJyYhogagpjY?=
 =?us-ascii?Q?cP8DIlrz4JmQzmi3eI+w5iqH2mXkgjni/l2TCY+Xal4bly5ciBUL+g9PmFoc?=
 =?us-ascii?Q?iBPnvjnDL8QAKUSZAPA60Eck4ZjwlzmTuM5psKzEyWDuEu8+GG4eTKdh3PvT?=
 =?us-ascii?Q?oNfuiRJICGBpKSdYc+V8N5T2mVEdobk6N6wS47OwmIP7V5MU/1bkCGcY6f23?=
 =?us-ascii?Q?UXyzfpTEnV4ZBGwKt+nmXos/oOufq2aWwbq8B817LcyfTnmCDE/wMzrAx4L4?=
 =?us-ascii?Q?y9mbO1l4SA0xSfULYsNJLRY/Za2ivX23GcAJTqMidsbN28KIKKn4g9K0XHUg?=
 =?us-ascii?Q?RT8uaF7UyQ3Areg4Nysf1sI98vNitAPv/4XT1SLT2/CZru2qzm/lGPFwPY7a?=
 =?us-ascii?Q?YKw2TVEzsQX+6vUHslyBsOZuvRYh920CHdWtJBSzoYbjjN9ABdPw8CXcAbz4?=
 =?us-ascii?Q?sMt9AqnfQ2ygFAYk09mL/umIlyT7hhccckrzLZm3VaX5YA6lsnhFxrnHDQDu?=
 =?us-ascii?Q?o1QTlu2q8BYXlbpUvI+7gelvCdCIFGQI6zQQDaellNxgeLdec7RRu2Umz3z4?=
 =?us-ascii?Q?1AQ+ch0lBFl+CiegXUkmxNZcr+2F6epYSZpqaVa+sXK+2XQtWtuzjXOTIe0E?=
 =?us-ascii?Q?tGXccKayxD/AnagRy+ZFXsmnxVgZOweE75Ee79TbPsKWZDk9+44a/7O9n4uH?=
 =?us-ascii?Q?GULwEZuHATo5pnq2l4hCKAzxpwSrrNuwAkubs4IN25Cu+f5C6cpBhwKQajyU?=
 =?us-ascii?Q?SfgmUdbkSCJFbipjLV3vGC+mAR7nzuObYsKwNErv3vxbHGUVGafFrV7Z9WhJ?=
 =?us-ascii?Q?t78DKACr7kd3D57cqXfaCVEGzp15DRywRDO5Y6caD+CGFuHT/vAV+gW7bnRB?=
 =?us-ascii?Q?60aH3FmhFR042qoMEFETPb+PZX9uHmieOVgwgohUuTvyHrPGgBYU/AMT1B2/?=
 =?us-ascii?Q?KIC2ubcBIq0JNcUaAIxSYt45+Y2P3z/gj976f7/Rq1JdS9gkeDqkg/x/leVC?=
 =?us-ascii?Q?vEp6oodo7BHf7rxRKB8STG32nfJoQf0VnAG+FKpbuy6APMOQ8dhLHL5RQXeP?=
 =?us-ascii?Q?co/3fga8YT2TVstJmiU7GB4u97Q4tjHKfrNptRRRwI6As4oyECCDvTJD7W6M?=
 =?us-ascii?Q?BePRTwdNJq1oYWfzD3StYDAXeENh3VGdYlntm/6FPx5Kd6rthv1pBdKexUqG?=
 =?us-ascii?Q?+N6wpJNPKcRtJniqCHHJHBzRlnwDRTVA3WtNL664E9MhKx1nPBR7rB+2d/GZ?=
 =?us-ascii?Q?aUeNLn7ATUkAOXFlZzh6j66xtkhjRs3caFrEIhdIfO6ZM340i9q/MzPuMGVR?=
 =?us-ascii?Q?cIwbKef6ag=3D=3D?=
X-OriginatorOrg: citrix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4522052a-2b6a-409e-992c-08df55d909e6
X-MS-Exchange-CrossTenant-AuthSource: LVXPR03MB989161.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 09:44:37.3385
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 335836de-42ef-43a2-b145-348c2ee9ca5b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: mWvL7wu7gPhncF/lwqKS+PI+gIQhC0RYB+/I0/OoWhf6mL8gUrvqVr763ApIuszPqn3MXNyNndf53fMZWJkWsg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: EAYPR03MB989254
X-purgate-ID: tlsNG-42698a/1796809482-184CB9EA-F930935E/0/0
X-purgate-type: clean
X-purgate-size: 4055
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Chunjie Zhu <chunjie.zhu@citrix.com>

Hyper-V refuses to launch unless it sees each CPUID features is
consistent with VM-EXECUTION control.

Offer RDRAND and RDSEED exiting, and reflect the resulting exits to L1.

Signed-off-by: Chunjie Zhu <chunjie.zhu@citrix.com>
---
v1 -> v2:
 * Dropped the CPUID masking of XSAVES/RDRAND/RDSEED.  XSAVES is now hidden
   by default by 8fbd8eb7a005 ("x86/cpu-policy: Hide XSAVES from guests by
   default").
 * Instead, offer RDRAND/RDSEED exiting to L1, gated on the CPUID policy, and
   reflect the exits to L1.

v1 was "[PATCH v1 0/2] x86/cpuid: Hide XSAVES/RDRAND/RDSEED from nested VMX
guests".

 xen/arch/x86/hvm/vmx/vvmx.c             | 14 ++++++++++++++
 xen/arch/x86/include/asm/hvm/vmx/vmcs.h |  2 ++
 xen/arch/x86/include/asm/hvm/vmx/vmx.h  |  2 ++
 3 files changed, 18 insertions(+)

diff --git a/xen/arch/x86/hvm/vmx/vvmx.c b/xen/arch/x86/hvm/vmx/vvmx.c
index 8d730d7be853..1b6f6323a648 100644
--- a/xen/arch/x86/hvm/vmx/vvmx.c
+++ b/xen/arch/x86/hvm/vmx/vvmx.c
@@ -2276,6 +2276,10 @@ int nvmx_msr_read_intercept(unsigned int msr, u64 *msr_content)
                SECONDARY_EXEC_ENABLE_VPID |
                SECONDARY_EXEC_UNRESTRICTED_GUEST |
                SECONDARY_EXEC_ENABLE_EPT;
+        if ( d->arch.cpuid->basic.rdrand )
+            data |= SECONDARY_EXEC_RDRAND_EXITING;
+        if ( d->arch.cpuid->feat.rdseed )
+            data |= SECONDARY_EXEC_RDSEED_EXITING;
         data = gen_vmx_msr(data, 0, host_data);
         break;
     case MSR_IA32_VMX_EXIT_CTLS:
@@ -2568,6 +2572,16 @@ int nvmx_n2_vmexit_handler(struct cpu_user_regs *regs,
         if ( ctrl & SECONDARY_EXEC_DESCRIPTOR_TABLE_EXITING )
             nvcpu->nv_vmexit_pending = 1;
         break;
+    case EXIT_REASON_RDRAND:
+        ctrl = __n2_secondary_exec_control(v);
+        if ( ctrl & SECONDARY_EXEC_RDRAND_EXITING )
+            nvcpu->nv_vmexit_pending = 1;
+        break;
+    case EXIT_REASON_RDSEED:
+        ctrl = __n2_secondary_exec_control(v);
+        if ( ctrl & SECONDARY_EXEC_RDSEED_EXITING )
+            nvcpu->nv_vmexit_pending = 1;
+        break;
     case EXIT_REASON_VMX_PREEMPTION_TIMER_EXPIRED:
         ctrl = __n2_pin_exec_control(v);
         if ( ctrl & PIN_BASED_PREEMPT_TIMER )
diff --git a/xen/arch/x86/include/asm/hvm/vmx/vmcs.h b/xen/arch/x86/include/asm/hvm/vmx/vmcs.h
index 0bf97733cdb6..c3eb68aad83b 100644
--- a/xen/arch/x86/include/asm/hvm/vmx/vmcs.h
+++ b/xen/arch/x86/include/asm/hvm/vmx/vmcs.h
@@ -262,9 +262,11 @@ void vmx_vmcs_reload(struct vcpu *v);
 #define SECONDARY_EXEC_APIC_REGISTER_VIRT       0x00000100U
 #define SECONDARY_EXEC_VIRTUAL_INTR_DELIVERY    0x00000200U
 #define SECONDARY_EXEC_PAUSE_LOOP_EXITING       0x00000400U
+#define SECONDARY_EXEC_RDRAND_EXITING           0x00000800U
 #define SECONDARY_EXEC_ENABLE_INVPCID           0x00001000U
 #define SECONDARY_EXEC_ENABLE_VM_FUNCTIONS      0x00002000U
 #define SECONDARY_EXEC_ENABLE_VMCS_SHADOWING    0x00004000U
+#define SECONDARY_EXEC_RDSEED_EXITING           0x00010000U
 #define SECONDARY_EXEC_ENABLE_PML               0x00020000U
 #define SECONDARY_EXEC_ENABLE_VIRT_EXCEPTIONS   0x00040000U
 #define SECONDARY_EXEC_XSAVES                   0x00100000U
diff --git a/xen/arch/x86/include/asm/hvm/vmx/vmx.h b/xen/arch/x86/include/asm/hvm/vmx/vmx.h
index b7b8bc0c8480..a19ad9028f38 100644
--- a/xen/arch/x86/include/asm/hvm/vmx/vmx.h
+++ b/xen/arch/x86/include/asm/hvm/vmx/vmx.h
@@ -194,8 +194,10 @@ static inline void pi_clear_sn(struct pi_desc *pi_desc)
 #define EXIT_REASON_WBINVD              54
 #define EXIT_REASON_XSETBV              55
 #define EXIT_REASON_APIC_WRITE          56
+#define EXIT_REASON_RDRAND              57
 #define EXIT_REASON_INVPCID             58
 #define EXIT_REASON_VMFUNC              59
+#define EXIT_REASON_RDSEED              61
 #define EXIT_REASON_PML_FULL            62
 #define EXIT_REASON_XSAVES              63
 #define EXIT_REASON_XRSTORS             64
-- 
2.34.1


