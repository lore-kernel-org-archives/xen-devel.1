Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F489606A31D
	for <xen-devel@archiver.kernel.org>; Thu, 10 Dec 2026 03:21:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=citrix.com header.i=@citrix.com header.a=rsa-sha256 header.s=selector1 header.b=y50zvQ9o
Received: from list by lists.xenproject.org with outflank-mailman.1520680.1708343 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbUis-0004NU-N3; Thu, 10 Dec 2026 03:21:34 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1520680.1708343; Thu, 10 Dec 2026 03:21:34 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbUis-0004NN-JS; Thu, 10 Dec 2026 03:21:34 +0000
Received: by outflank-mailman (input) for mailman id 1520680;
 Thu, 10 Dec 2026 03:21:33 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <chunjie.zhu@citrix.com>) id 1xbUiq-0004NH-VJ
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 03:21:33 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xbUip-001t3H-Os
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 04:21:31 +0100
Received: from [10.42.69.4] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <chunjie.zhu@citrix.com>)
 id 6b1a1a7f-8faa-0a2a0a5109dd-0a2a4504d33e-24
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 04:21:31 +0100
Received: from [52.101.48.19]
 (helo=MW6PR02CU001.outbound.protection.outlook.com)
 by tlsNG-ebf023.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <chunjie.zhu@citrix.com>)
 id 6b1a1ab9-b57f-0a2a45040019-346530130a49-3
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 04:21:31 +0100
Received: from LVXPR03MB989161.namprd03.prod.outlook.com
 (2603:10b6:408:37e::6) by IA3PR03MB7692.namprd03.prod.outlook.com
 (2603:10b6:208:50b::10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Thu, 10 Dec
 2026 03:21:26 +0000
Received: from LVXPR03MB989161.namprd03.prod.outlook.com
 ([fe80::f728:f8a9:4e0c:d902]) by LVXPR03MB989161.namprd03.prod.outlook.com
 ([fe80::f728:f8a9:4e0c:d902%6]) with mapi id 15.21.0709.005; Thu, 10 Dec 2026
 03:21:26 +0000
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
 b=MtNbXxz+SXRlW4GozN6WNYYZLQbAXdqabWuj8wwNYGC5sdewIH2N38NTb2dTcM8kNNEbouSU3xQYayG8OtKT3BOPoBVxP5TOjrxzpkL7d77+21WByql7ANWOCiRbVOFq7PqxsKvsVUS3pbiEXr07olWBw2qD0cksrYne1N+0ExdlNtU5NOTTmmmPEhoXfAyzVRY9cORFKbysIinwNrPw1UpnG7isL2EkcJe3QgsZkCPmS32N2LMNfzeynKGTT/rs+aiTZHZkeZi5oiX7c7VhYTIDHizqZt4H3X6PSwUFnyxCKBKey7r56XmrJ98TYnRoBKwzX50ZN6FGlzYW2Ma6sQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=tAxEvsFB3gbUr6jpZJDmEvDNpOsgowAu46wHhkZa2qY=;
 b=MvQf9weWdA+Uf9H5ch1DF8XyIi8QqrydoSL1YuCiWRAQNitPHM96OhsVrXD55EOTHlpVyklw4BW2C5+agW7tZfJuUWsleeYbAA7BUX+RUoynEwRFvSHgDei7JEZT2mBGhPl7q2zcYRTgJhXiQ+lTIwHsG4YuRK2wa7UFn6QnEOajtLe3UpXJ6pkfXd6EMAn9JxPKCF+1+TOu4/eddvoLMgJVXnnBsXM7V8/yzVm3qpNbcsVD4EAybCB2Yzra8D0qJVC838yp5YYsxZMNjTOESE9oBCefAgVQbThOdvXT37VXDb2tNKJMtpO6Igvqyno2hyS7/Xxc0jV8Zz3gORHQrg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=citrix.com; dmarc=pass action=none header.from=citrix.com;
 dkim=pass header.d=citrix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=citrix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=tAxEvsFB3gbUr6jpZJDmEvDNpOsgowAu46wHhkZa2qY=;
 b=y50zvQ9ozhPdOjAFmdDv5rFkT/jsS8hUJTVYPS2ABmzEE4Rrb2fT4c7D8a+tS0PsY+Kth6dU/vc9T5krOXnww2P5zhddp/uM1u/M7D4l80DZWHatFo3cVOVgG1qwIIhQZpYBG82XSfq1BjXcujwXdcZbFVAczt6EEZ7NwjSDaIo=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=citrix.com;
From: chunjie.zhu@citrix.com
To: xen-devel@lists.xenproject.org
Cc: teddy.astie@vates.tech,
	andrew.cooper3@citrix.com,
	jbeulich@suse.com,
	roger@xenproject.org,
	Chunjie Zhu <chunjie.zhu@citrix.com>
Subject: [PATCH v3] x86/vvmx: offer RDRAND, RDSEED exiting to L1
Date: Thu, 10 Dec 2026 11:21:18 +0800
Message-Id: <20261210032118.465950-1-chunjie.zhu@citrix.com>
X-Mailer: git-send-email 2.34.1
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI1PR02CA0029.apcprd02.prod.outlook.com
 (2603:1096:4:1f4::20) To LVXPR03MB989161.namprd03.prod.outlook.com
 (2603:10b6:408:37e::6)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LVXPR03MB989161:EE_|IA3PR03MB7692:EE_
X-MS-Office365-Filtering-Correlation-Id: 4ba7a644-16b9-4e20-86c2-08df566cac46
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|5023799004|11063799006|56012099006|6133799003|18002099003|3023799007|10067099003|261021121427099003|261102123227099003|261022105027099003|261021123027099003|261022113327099003|261028144727099003|261026140227099003|261022075727099003|261009223027099003|261026121527099003;
X-Microsoft-Antispam-Message-Info:
	DNr8IIG+r0/W18Kj3j2RvGpOwVPc1V0aJxxy6FSgJSsl/x5sqgfqSt8Ac66gkP7H80dI7im87vb62HKpVGat5Yiqn1Xn74SmQ0qt88c6wfuc5mr2PKRJac0E/M0aoYPTuafODab5ZgvPYfOBrSVcDJ4KIG4BPwf4U/7vNIASQGFq8IrpQvwH1QITEkVjZgKi/XJ9u6smdevSjGLg+xWQLq7U6VQJ80paCz3/6RBW+m1ws17OeCSqOLZT5yFipS5yuUORAQcYlNwy3si1c8ngsLuGgOO1mXXT07SK5KC3Mm7QHmTTgC8Y+oY5BtIhcaHSK9Ci8aygE309wNFNEl7vhSYyatK1+v5QuP7Bx5n5UAyjvSnsIKMegC6GRqGojT3lzUnnxwL3r85xbVpUW/xg0IwB2Z8covDP5TD/tyPs1ENUUFuquxLtz+3NmyIqme0gtFlswPo2xKRe3Dviuy98v5gciVWgEQcN7jlS/N9VfoyCDsLP+OAfNXa+W+mrm+Vj9qseKskXEj1bdsq5oKUJz32lDTGrXhERB0DOI2uroSzSQRIyXHTU1G8sUUt5Z3/36aCO8hoAHVLQAFETl+h08MtKY0FELc7XT5GFWKMf11f9zbpEv+GWpMhwqqKry5OChIjWL0jc+bNL7clw2vSAahDIyqzfnQCV1KrD2rcMLU4=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LVXPR03MB989161.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(5023799004)(11063799006)(56012099006)(6133799003)(18002099003)(3023799007)(10067099003)(261021121427099003)(261102123227099003)(261022105027099003)(261021123027099003)(261022113327099003)(261028144727099003)(261026140227099003)(261022075727099003)(261009223027099003)(261026121527099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?TLzeto3m2LpIlBM9epYhSs8ocSzGqUIhDLvBCSUCnX6baPVV9qhaiQcyQQDx?=
 =?us-ascii?Q?Ehy+q0J6zy2pP36O59XjW6qvqxT7VZEqj1Vl6ASjZj/8OGehPEO2609cbPtR?=
 =?us-ascii?Q?ThUk5FFdfR2wJAZ/113biuXDL6GsahnKZ1ejqVOcvIckGG/Zn939HS71hbYa?=
 =?us-ascii?Q?m0udASmUY0SLc3ys02ykp7Asn7VrHZvGgzbGDpNuJqEDzK5QsnfDBkzCn5yQ?=
 =?us-ascii?Q?lsKBOhlzKPI3/JpiSRzaZF7R8XCGLBNJ2fXC+sPOFqSwmTX0d61OfrVw2lkR?=
 =?us-ascii?Q?T9icAPjzbnckqwyJ0+8RveiDMJoPKv93G5qUyycB+p+SRRtPPrZb5b3zcU+C?=
 =?us-ascii?Q?pEntSwOS5iI5ydUKLmDJGyPyZ98PlpIQBbSxdbvTV2fYDEDg/EQMtg7uTWnO?=
 =?us-ascii?Q?nGKCaeCaYaFdG65KD+kXXHXPJEWtBqhAKFP/aPG1vzr74c1twffJiMa59UkU?=
 =?us-ascii?Q?dPEeo3yPUYlThgxDIxWmOc+lbuKxfCXstYuyHlxUPYuGyQB7QaExuN0F+DgO?=
 =?us-ascii?Q?/AMrvZ4GWYhrNkehxHYvRdlZRiyyQKgb6qDCyHc/6mBmmvj0plZNuoOHK0eU?=
 =?us-ascii?Q?KnC7eSJOMd+6mkAeIPixx+TxSrtqPKDuEPYmaoopLN73qxaJ/X8uneUa+E53?=
 =?us-ascii?Q?plXJLTs9f2HdN30uTT14ir6MW0k8kggrrw836/A6aLQRBYs6P87khgYqJtiz?=
 =?us-ascii?Q?RAyGnhdxajbeDdzWvDbCUbYyNmlhN91Xqu90k5BZr7TzfPyluCByZL+5vjg0?=
 =?us-ascii?Q?QRiKVy0poA0nKaSI/44OR7caeX/p3uA6vjXrMFODfcuQWGxq+DzIIb3ESW8b?=
 =?us-ascii?Q?PpHffJgIUNGoqbGTvew4Wngifj1t1r0Bwwl+aAYXY7JUtFYrRiAeQ4eV/sQD?=
 =?us-ascii?Q?o/TxOZOR0E9OJKe8McHX4c4uPcI6oLhMoFwrNyw0Q61Jij763egTFA6zNhBh?=
 =?us-ascii?Q?jq5bjf+K0gQjRlNsuJXtnHba8noikpMrfB0P2vMvCB+D+yGn8nI7OsGcAi/H?=
 =?us-ascii?Q?+XfDp6pCFqTo8xBffSJiiJvMsTO1Lo6hJ04zsYmmIoakaDDMlqDOIBO0Faj4?=
 =?us-ascii?Q?v0m6jSaPgUnl/gH1+ifN48JP5l+dzJWBj8dr7HlDycvrbcKp+QeMtNAwLaHR?=
 =?us-ascii?Q?6WtOVZ0YrnLW5TaBs8vSe5wlMtQz/0CWnRsQLDZ1ml1UTxG1+Mz9Wu17Bvjx?=
 =?us-ascii?Q?IvL67qOVAvoC6fSP/8M9GJtVM1UzzitqluADig1dxoc3EXGkzrBEWHwM8ts+?=
 =?us-ascii?Q?8v/yt8E2WNpm6Q79kyQrGYKQIH6GNMLHeGttrfdJfGEZgEMqZ1UwdpBO2Z/B?=
 =?us-ascii?Q?IT41iFzif48TdBLWqn2u25JZfElak5PMbUHcXHRcPzxmTHYbVPebL/UTydt9?=
 =?us-ascii?Q?hybm+9CRmPhX7nCE2vaGLPHN9CrY2CX9TO6z+s6NChkwfvrYn4iNU+EobjuE?=
 =?us-ascii?Q?R3ysU/jeUqkkHz45pyjH+/zdmnpIUVqvHsTz5pcIj17nKDVrLZUrXNlHRhn3?=
 =?us-ascii?Q?Sx/T2JVf+98KWdIUFiR7JkJLcY9n73qnETSVMzmej8RYLPMtIVm3MuXH+5m0?=
 =?us-ascii?Q?9+l1g70IrBo3SBvhLmK/1i4JSG11/mD0unhTEwHJhQ6tkt9Fa8ljDWfT4nXh?=
 =?us-ascii?Q?gzkaNJ9XSuZZJO7vcCpmruXNub1cNki0uvJ6DwCGan69s8Vz+F1/VwLKpo0S?=
 =?us-ascii?Q?6Fy932kKXoQDl9FAnHyRizX3Rg29NFNmk8o3N/pAdS08v8X5siYB0yDRkn8s?=
 =?us-ascii?Q?vqO9PkqarA=3D=3D?=
X-OriginatorOrg: citrix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4ba7a644-16b9-4e20-86c2-08df566cac46
X-MS-Exchange-CrossTenant-AuthSource: LVXPR03MB989161.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 03:21:25.9900
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 335836de-42ef-43a2-b145-348c2ee9ca5b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: QXE8utrP5w3YrdGK7bwBLEyPJitWCQxfQyFfmv5+iB+iygU6mY/iXTxHN7xunJgkmUrqdw4K1WtrMEBIYY6wRg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA3PR03MB7692
X-purgate-ID: tlsNG-ebf023/1796872891-508D9B50-91D5BEEE/0/0
X-purgate-type: clean
X-purgate-size: 4085
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Chunjie Zhu <chunjie.zhu@citrix.com>

Hyper-V as an L1 guest fails to launch if CPUID reports a feature whose
matching secondary VM-execution control is missing from
IA32_VMX_PROCBASED_CTLS2.

Offer the RDRAND and RDSEED exiting controls (limited by host support via
gen_vmx_msr()), and reflect the resulting exits to L1 when L1 enables them.

The controls are nested-virt capabilities, not native features, so they are
not filtered by the guest's CPUID policy.

Signed-off-by: Chunjie Zhu <chunjie.zhu@citrix.com>
Reviewed-by: Teddy Astie <teddy.astie@vates.tech>
---
v3: Don't gate the controls on the CPUID policy.  Add Teddy's R-b.
v2: Drop the CPUID masking (XSAVES is now hidden by 8fbd8eb7a005); offer the
    exiting controls instead.

 xen/arch/x86/hvm/vmx/vvmx.c             | 12 ++++++++++++
 xen/arch/x86/include/asm/hvm/vmx/vmcs.h |  2 ++
 xen/arch/x86/include/asm/hvm/vmx/vmx.h  |  2 ++
 3 files changed, 16 insertions(+)

diff --git a/xen/arch/x86/hvm/vmx/vvmx.c b/xen/arch/x86/hvm/vmx/vvmx.c
index 8d730d7be853..bbb173850831 100644
--- a/xen/arch/x86/hvm/vmx/vvmx.c
+++ b/xen/arch/x86/hvm/vmx/vvmx.c
@@ -2275,6 +2275,8 @@ int nvmx_msr_read_intercept(unsigned int msr, u64 *msr_content)
                SECONDARY_EXEC_VIRTUALIZE_APIC_ACCESSES |
                SECONDARY_EXEC_ENABLE_VPID |
                SECONDARY_EXEC_UNRESTRICTED_GUEST |
+               SECONDARY_EXEC_RDRAND_EXITING |
+               SECONDARY_EXEC_RDSEED_EXITING |
                SECONDARY_EXEC_ENABLE_EPT;
         data = gen_vmx_msr(data, 0, host_data);
         break;
@@ -2568,6 +2570,16 @@ int nvmx_n2_vmexit_handler(struct cpu_user_regs *regs,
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


