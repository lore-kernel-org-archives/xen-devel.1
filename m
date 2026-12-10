Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23B90606A329
	for <xen-devel@archiver.kernel.org>; Thu, 10 Dec 2026 09:14:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=citrix.com header.i=@citrix.com header.a=rsa-sha256 header.s=selector1 header.b=E114ECcx
Received: from list by lists.xenproject.org with outflank-mailman.1521002.1708526 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbaEe-0007a4-Dr; Thu, 10 Dec 2026 09:14:44 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1521002.1708526; Thu, 10 Dec 2026 09:14:44 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbaEe-0007Zx-Ad; Thu, 10 Dec 2026 09:14:44 +0000
Received: by outflank-mailman (input) for mailman id 1521002;
 Thu, 10 Dec 2026 09:14:43 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <ross.lagerwall@citrix.com>) id 1xbaEd-0007ZP-Fb
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 09:14:43 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xbaEc-0015lY-So
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 10:14:42 +0100
Received: from [10.42.69.10] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <ross.lagerwall@citrix.com>)
 id 6b1a6d7d-8faa-0a2a0a5109dd-0a2a450ac052-12
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 10:14:42 +0100
Received: from [40.107.200.29]
 (helo=CH5PR02CU005.outbound.protection.outlook.com)
 by tlsNG-4011c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <ross.lagerwall@citrix.com>)
 id 6b1a6d81-f2d2-0a2a450a0019-286bc81de719-3
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 10:14:42 +0100
Received: from DS0PR03MB8272.namprd03.prod.outlook.com (2603:10b6:8:28f::23)
 by SA3PR03MB7304.namprd03.prod.outlook.com (2603:10b6:806:2fa::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Thu, 10 Dec
 2026 09:14:39 +0000
Received: from DS0PR03MB8272.namprd03.prod.outlook.com
 ([fe80::2e63:9a7a:3701:7654]) by DS0PR03MB8272.namprd03.prod.outlook.com
 ([fe80::2e63:9a7a:3701:7654%7]) with mapi id 15.21.0688.013; Thu, 10 Dec 2026
 09:14:39 +0000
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
 b=nb2Sp7sW3ES375WlX768VtK/hJua4pZ9kmWfL6nUGpGTHIHUoTgHBcG5XqXPUArKuF8Hm6SFu1jhKRTF07gcXL8KqedCJXWl7UrLW7KuIadyddfAyMd6B9UEWCU8XwfSPIChCiZR3rMHqBWo3ZHd3Zms12NwLXX9AMaW2a+U+8GLDila0ZAr16SaW8PmxKGWWyJycjODXeBty7Ydic5cgjIVMfcZVAXqfabCriMMXKVqIZGrDRlpwKYlUIZm2hk0zqYJWcPWE9fnktoB3/6NlBZnzAkLIvPsNCD+oi3BKNHxP7PygmsZQBlv8ZwqHHEhjHWKabrAan3NvAJTDVQiZw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ugAE50JCGVg+cqxZqH3JTNz1PdZnqMGn40yjNGGIcc0=;
 b=JUTMncdmctlzuGH2hEINusyQ092swvkTqJIRi5p426i9sANPnYnUgX+d1Rs/gfBfi0x1u7e7gcznOrhsal85yqlj0wahK1c8I9UBsQg7R844gBE20UyfaWEQwNzG8R7iGbt6DGbZ+JqIEEqMw9hJAA/e6iBOSiOUE4bDWpWjeuLL8ygJaRxLHOmQGvbsF6lHs2R4NjBV7Frkj8RwQTmc1VvGnOVmKvC/paqb9wbSk2I7isdFxcauNni8FdQ0ApI1wQoEV5AIwybUNym4EU2YNkoRSRZA1PPoYXS7ppgHGECrogGzh/lR5PmNhUXP4RFyClxw8JsCBnkpyENmOxyxIw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=citrix.com; dmarc=pass action=none header.from=citrix.com;
 dkim=pass header.d=citrix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=citrix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ugAE50JCGVg+cqxZqH3JTNz1PdZnqMGn40yjNGGIcc0=;
 b=E114ECcxYp5zOao90hXL/4HZhgR4jcqiU4Yq/JyS+9vV77NbmTO2UCk4ZqkLDwGMpAirJozNeeGf3CinraU/SyO2Lrz/ezCvg0XtDsVfDmix2lFCA2rVLuW13cTRHkmb7c3WgcHllzRBuKmFGBe/lTHW4bdiUQ1Hsc57bg/OtOI=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=citrix.com;
From: Ross Lagerwall <ross.lagerwall@citrix.com>
To: xen-devel@lists.xenproject.org
Cc: Ross Lagerwall <ross.lagerwall@citrix.com>,
	Jan Beulich <jbeulich@suse.com>,
	Andrew Cooper <andrew.cooper3@citrix.com>,
	=?UTF-8?q?Roger=20Pau=20Monn=C3=A9?= <roger@xenproject.org>,
	Teddy Astie <teddy.astie@vates.tech>
Subject: [PATCH v2 1/6] x86/vlapic: Assert the vLAPIC always exists
Date: Thu, 10 Dec 2026 09:14:22 +0000
Message-ID: <20261210091428.1754368-2-ross.lagerwall@citrix.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261210091428.1754368-1-ross.lagerwall@citrix.com>
References: <20261210091428.1754368-1-ross.lagerwall@citrix.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: PA7P264CA0056.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:102:34a::8) To DS0PR03MB8272.namprd03.prod.outlook.com
 (2603:10b6:8:28f::23)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR03MB8272:EE_|SA3PR03MB7304:EE_
X-MS-Office365-Filtering-Correlation-Id: d8ca62fd-6d5f-4d31-9ff9-08df569e04bd
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|376014|366016|5023799004|11063799006|261009223027099003|22082099003|18002099003|10067099003|261102123227099003|56012099006|261026140227099003|261026121527099003|261022105027099003|261028144727099003|261021121427099003|261021123027099003;
X-Microsoft-Antispam-Message-Info:
	CIidJS0Pu/XkgIYkUAw3hTh1TSQxocZOMT5YgmTBz72XDYv/0xdVRxO6x37GbUZJPf2u2TxkoMBJfkX8duIoFLLbs9ckyngoG9/Uxn2XXz+zQVtwhCCms5/31IMnUCzD7GJaN9ktzEgYww1kEnSlbJ+i0MVgIpgkcrjof22/cPHzJ/taa6bldUQlZKiPa0/JT2DA6yCvyk/XP0wUlWYCIUaaYrFON/v8gXlNCclAKR1YpJPBp0KmSlI8qIBBFW/crOu2UumkLG8TOBMrBJGCxoFCdC0LXQfoJXGYwjFyT3DAH3P2V3LA8075Oa9tin8Zopu1jPppMh9OjhqBvygAGHGTIcdqhkRfOF64iqZtcHtZsRb+NFeaRom0fhn21EdrdbDWuyarmv4kQXNlAhnkLDhfho5wP6418XKqo8on1EVOAbW1BOuoS60Pq7lZW5RGkL+PkMG8pf4RwJwqEwf73Yeoj3zXf0+2qIC+iSxB6d3JlXQrchQLDmTm749RlvSu5NxHZm1DUhromMDxXolfFtbDgOe6X0HEuCxhQEIBtB0vqSo+OQyG6fjY1p+IaGCm13lzjLjEQWPmG2iktPghBdHp2b33eIPwUIVlanFsCvtDPKZ+T6gpNSn4xxEuPIHnwFPa82Y4KUhp318tUBL+uwgs8bB/3s+rXMV2AquYBOY=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS0PR03MB8272.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(376014)(366016)(5023799004)(11063799006)(261009223027099003)(22082099003)(18002099003)(10067099003)(261102123227099003)(56012099006)(261026140227099003)(261026121527099003)(261022105027099003)(261028144727099003)(261021121427099003)(261021123027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?HcTlpH1ws8f3In7gdtis15S1cpcnjB8lE1kLvsJxtmbY5BKLCCaXUI4aZpDa?=
 =?us-ascii?Q?JkMJTLcZg7UDMZXruzTVazJQDWBb7cTYi+GNCflrUAPFKOHFdmZdfs7ff3BP?=
 =?us-ascii?Q?YRacGv2qPZarCbGHHUuGkKna1H7CVGxG5GTZG/r1qSvRMFZ9b8q/VcuB3rfw?=
 =?us-ascii?Q?T3+oE7PqrPuCEQPYvdJIKtpqayiJCMww0B+6aVZ+xLB/VZbBoQX+mopCJZLg?=
 =?us-ascii?Q?5N4KNQwjDVf1TaahGNahRHUz8Pdi9GPm55SSvh7f3ZzLavPRhqGsdoN+Bu9U?=
 =?us-ascii?Q?jS256BPYM2x4S+q3iOp670vzv9opaaNXSAIu2KSBD6Cq+smKo714c3gQyCwJ?=
 =?us-ascii?Q?RAWk++tgJF2537T/J9E6djXvCl2ySYTpjXMZzgvqkhyo/AEeFJTvxM3rmrUm?=
 =?us-ascii?Q?u7JEqrBhJm8rUQwCer9B3nglCNNR2VdsSzQ3KlsZibiPpTLkaKMhyhPZPPWt?=
 =?us-ascii?Q?HaGRYFdFPhXnYO1SBadKDgmPJn4na1RjejnXTzfldmb5MFCcsFegP4YrNqas?=
 =?us-ascii?Q?QOy/DxyOeR9U3MClfEdq0XuPXZp72PokcwCtodcZWPPY5EUWqqV6EjqThjgG?=
 =?us-ascii?Q?QHmu8aFyP8hAkCjFvLxx2quzy3/+SVya+Bahf3iAF+i3XTcuZW2ZGt/lXMXZ?=
 =?us-ascii?Q?PYGqGpRV83N9zkh+7XBjCSDXXOB3Kaja4pEH92eIGTNa62sKgSd8Q+L614ze?=
 =?us-ascii?Q?uvQSrqvd/pZ3LiWLhxewqbI/vuHeeANFdlt4pGKb7xm41CIyqf7xcf7YDlaw?=
 =?us-ascii?Q?kdiiAruSOy0ucl19HsfeWJe9fPpX/HdsWTUyfbXQaw/GsrHHMeBQ2b/lxmFh?=
 =?us-ascii?Q?QYZgmlmgVLtWmbj1GJ9lJCodWQ6eLm2dGkj59+cdffOQ74uROWK8chAnqfVz?=
 =?us-ascii?Q?6QRz9c8VuCEqSIXQflyDaPgcKCx7d7TietRo8g0fqdk2lXyWo8kq68E+W52g?=
 =?us-ascii?Q?jiWa4Ie5zSncQOPIahjIznm6jcByLnJxm901SwZK5FxZtg5GpfZfatfjG+TZ?=
 =?us-ascii?Q?jy2ddHHlZ6DIxiWmhw+IZL5ZbdufhyWkVo9y3Y5F//BHtZ84XXsW6wuu+Zr7?=
 =?us-ascii?Q?ApP1/tkxPJipm/+KKdJJhyK93Pu9SwSITGfMnSG5hJCIqCs9Ehct/7mckCrv?=
 =?us-ascii?Q?Alg+EbeiKBuwDQIqZrQWP0wLcq5Hdx7CWq2FuobpI7Kvv73PKJgyJo1ZRTUu?=
 =?us-ascii?Q?BpMZELH6orjNCBoYbFgqvqAZ2R3gGXRrcbq7/NeCwcU6KnDzbUVTADMm+EQi?=
 =?us-ascii?Q?TJni8nZbauORjeIDnszhKN0aZxyTMTQhb+DF/Dz0Z2bAjhYQQuvUypOb0mWU?=
 =?us-ascii?Q?MgPQreGgsINwWjmZ4L2L0uqyIh8w0JyjcZrEWg+GZzon3qk/dImXlYmcZ7hK?=
 =?us-ascii?Q?zrbKEAFA7yFtgWBkslcT/4pwIq9DHyBLVnAR9Zlpp2ZZjfyRBdA0IlQo8GRe?=
 =?us-ascii?Q?r3l2Q7MM6V/L/0q7Srnob0kNKlJhoZZdj/Cs0u55oeWwq4pxRpFEqG6pjsc6?=
 =?us-ascii?Q?Jmie+RW2003csyLrRvVCzzIKPWm4xi9x+079+oGaAJ/YhKzPkp36ZYkMZund?=
 =?us-ascii?Q?mUGv7EE32txGfXD9nTrDPM4w2nBqmFbmHnEQsFywcusQBMyWX4ZDgxFamtNF?=
 =?us-ascii?Q?CSwd9UGCX9tXqrjWpiFvG8+FQDLaKmll9uuv6kskB8tnMTVDUNIz8RdAiRxJ?=
 =?us-ascii?Q?UBsrLD9VQiHS2pjGfhAltZOWyheLykuWxmPF9Cf5iePM21iC/pnDd/BSmUT1?=
 =?us-ascii?Q?oqi5NUM/ge98H1O2a/4boubfjqD9nbA=3D?=
X-OriginatorOrg: citrix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d8ca62fd-6d5f-4d31-9ff9-08df569e04bd
X-MS-Exchange-CrossTenant-AuthSource: DS0PR03MB8272.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 09:14:39.4809
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 335836de-42ef-43a2-b145-348c2ee9ca5b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Ozl5hncmOKuqegSowJyWWIWg86l2fhAeAfjc3Oe/mFERYXmY+dM4PkEp5cw3OxAod3IYVX9dBl/JzL9m1MxZZfPsEWTDarDCrhWyMddW9rE=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR03MB7304
X-purgate-ID: tlsNG-4011c0/1796894082-53ED2CFC-A7215782/0/0
X-purgate-type: clean
X-purgate-size: 3105
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

HVM domains always have an APIC so the register page is always
allocated. Remove the misleading code indicating that the APIC may not
be enabled and replace it with an assert.

Signed-off-by: Ross Lagerwall <ross.lagerwall@citrix.com>
---
 xen/arch/x86/hvm/vlapic.c | 27 ++++++++-------------------
 1 file changed, 8 insertions(+), 19 deletions(-)

diff --git a/xen/arch/x86/hvm/vlapic.c b/xen/arch/x86/hvm/vlapic.c
index 712bfbc44e6e..ae4aa0949432 100644
--- a/xen/arch/x86/hvm/vlapic.c
+++ b/xen/arch/x86/hvm/vlapic.c
@@ -1112,8 +1112,7 @@ int guest_wrmsr_apic_base(struct vcpu *v, uint64_t val)
     const struct cpu_policy *cp = v->domain->arch.cpu_policy;
     struct vlapic *vlapic = vcpu_vlapic(v);
 
-    if ( !has_vlapic(v->domain) )
-        return X86EMUL_EXCEPTION;
+    ASSERT(has_vlapic(v->domain));
 
     /* Attempting to set reserved bits? */
     if ( val & ~(APIC_BASE_ADDR_MASK | APIC_BASE_ENABLE | APIC_BASE_BSP |
@@ -1427,8 +1426,7 @@ static void vlapic_do_init(struct vlapic *vlapic)
 {
     int i;
 
-    if ( !has_vlapic(vlapic_vcpu(vlapic)->domain) )
-        return;
+    ASSERT(has_vlapic(vlapic_vcpu(vlapic)->domain));
 
     vlapic_set_reg(vlapic, APIC_LVR, VLAPIC_VERSION);
 
@@ -1468,8 +1466,7 @@ void vlapic_reset(struct vlapic *vlapic)
 {
     const struct vcpu *v = vlapic_vcpu(vlapic);
 
-    if ( !has_vlapic(v->domain) )
-        return;
+    ASSERT(has_vlapic(v->domain));
 
     vlapic->hw.apic_base_msr = APIC_BASE_ENABLE | APIC_DEFAULT_PHYS_BASE;
     if ( v->vcpu_id == 0 )
@@ -1518,16 +1515,14 @@ static void lapic_rearm(struct vlapic *s)
 
 static int cf_check lapic_save_hidden(struct vcpu *v, hvm_domain_context_t *h)
 {
-    if ( !has_vlapic(v->domain) )
-        return 0;
+    ASSERT(has_vlapic(v->domain));
 
     return hvm_save_entry(LAPIC, v->vcpu_id, h, &vcpu_vlapic(v)->hw);
 }
 
 static int cf_check lapic_save_regs(struct vcpu *v, hvm_domain_context_t *h)
 {
-    if ( !has_vlapic(v->domain) )
-        return 0;
+    ASSERT(has_vlapic(v->domain));
 
     hvm_sync_pir_to_irr(v);
 
@@ -1580,8 +1575,7 @@ static void lapic_load_fixup(struct vlapic *vlapic)
 static int lapic_check_common(const struct domain *d,
                               const hvm_domain_context_t *h)
 {
-    if ( !has_vlapic(d) )
-        return -ENODEV;
+    ASSERT(has_vlapic(d));
 
     /* Which vlapic to load? */
     if ( !hvm_load_vcpu_instance(d, h) )
@@ -1684,11 +1678,7 @@ int vlapic_init(struct vcpu *v)
 
     HVM_DBG_LOG(DBG_LEVEL_VLAPIC, "%d", v->vcpu_id);
 
-    if ( !has_vlapic(v->domain) )
-    {
-        vlapic->hw.disabled = VLAPIC_HW_DISABLED;
-        return 0;
-    }
+    ASSERT(has_vlapic(v->domain));
 
     vlapic->pt.source = PTSRC_lapic;
 
@@ -1719,8 +1709,7 @@ void vlapic_destroy(struct vcpu *v)
 {
     struct vlapic *vlapic = vcpu_vlapic(v);
 
-    if ( !has_vlapic(v->domain) )
-        return;
+    ASSERT(has_vlapic(v->domain));
 
     tasklet_kill(&vlapic->init_sipi.tasklet);
     TRACE_TIME(TRC_HVM_EMUL_LAPIC_STOP_TIMER);
-- 
2.56.0


