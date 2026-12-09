Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6049606A32D
	for <xen-devel@archiver.kernel.org>; Wed,  9 Dec 2026 19:55:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=C49a6cte
Received: from list by lists.xenproject.org with outflank-mailman.1520383.1708178 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbNlG-0002Sl-AC; Wed, 09 Dec 2026 19:55:34 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1520383.1708178; Wed, 09 Dec 2026 19:55:34 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbNlG-0002Se-7b; Wed, 09 Dec 2026 19:55:34 +0000
Received: by outflank-mailman (input) for mailman id 1520383;
 Wed, 09 Dec 2026 19:55:33 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Jason.Andryuk@amd.com>) id 1xbNlF-0002RQ-9B
 for xen-devel@lists.xenproject.org; Wed, 09 Dec 2026 19:55:33 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xbNlE-003O5r-Ed
 for xen-devel@lists.xenproject.org; Wed, 09 Dec 2026 20:55:32 +0100
Received: from [10.42.69.3] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Jason.Andryuk@amd.com>)
 id 6b19b1fe-2eae-0a2a0a5409dd-0a2a4503a3a2-38
 for <xen-devel@lists.xenproject.org>; Wed, 09 Dec 2026 20:55:32 +0100
Received: from [40.93.196.69]
 (helo=SA9PR02CU001.outbound.protection.outlook.com)
 by tlsNG-33051d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Jason.Andryuk@amd.com>)
 id 6b19b232-fae8-0a2a45030019-285dc4451f91-3
 for <xen-devel@lists.xenproject.org>; Wed, 09 Dec 2026 20:55:31 +0100
Received: from MW4PR04CA0366.namprd04.prod.outlook.com (2603:10b6:303:81::11)
 by IA0PR12MB8748.namprd12.prod.outlook.com (2603:10b6:208:482::17)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Wed, 9 Dec
 2026 19:55:23 +0000
Received: from MW1PEPF00018893.namprd03.prod.outlook.com
 (2603:10b6:303:81:cafe::1a) by MW4PR04CA0366.outlook.office365.com
 (2603:10b6:303:81::11) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Wed, 9
 Dec 2026 19:55:22 +0000
Received: from satlexmb08.amd.com (165.204.84.17) by
 MW1PEPF00018893.mail.protection.outlook.com (10.167.249.170) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 19:55:22 +0000
Received: from satlexmb07.amd.com (10.181.42.216) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 9 Dec
 2026 13:55:19 -0600
Received: from amd-BIRMANPLUS.mshome.net (10.180.168.240) by
 satlexmb07.amd.com (10.181.42.216) with Microsoft SMTP Server id 15.2.2562.57
 via Frontend Transport; Wed, 9 Dec 2026 13:55:18 -0600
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
 b=O9me26ljcBI3Nm4XXVeglGBebzyHg3jh7aBHU/xN5hRqwtLYpUIJhc82eLZdigkRpMpDLpgLQ6gy60t2DCAJ7q+lsE1XcriZJbaP577Px0a1Pbk2BlixfaAjwFv4UhmEOl/k64BMIhdsUvYS2wmRdGF3FhKNvyaiwlzKso8ElPlfJ2uv9yYz9k1/im3T//d1xsvH1mMouYiNowtp09N7ed9TlcOI9UQjGdGKEDocJrprQenzJ7JNkWf3DeRGBikXuZnTu5I1/2AH6YzHbGozD+o4GU33JG9mp+gFcAijjcpS/OTcTiKIC4fk2Y1KIb8xDV1Ffg6TVsnVi6zZMf2WUA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=L8B6w8Qz+jyvgaoEPch4McwGLgg1F9a+SBuavd6f5t0=;
 b=P1nx06U4V3t2AwZ9EM+qUpf487vu/HXScxWMyXtqTEWsOLjMZ8ZDKvIylYdPZs9VKjKRIZCQkafoXcDdVOvL4Y6uS/7cAGoZM34t7crR5JZpyewMkIGl9niO32lBxkFEloe2o+uhJKkhoYQro5PS+4s4yuFK/oHHAzyaGDdXxFALmrUobHVp39NVFPoB4UGLEDkH611uqTG773LQ06UlU3p8Z+KnANUe/u2Isr9/+zT6PAcLmjpgRScmHHJJNHB1lunBIQJcZyQORHaCV+v/n4K8hfrLbjR78R+dZYV1x4BU81zdnZjuhxHukfWids625vfhXo+kR+DzQZnY80fVQw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.xenproject.org smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=L8B6w8Qz+jyvgaoEPch4McwGLgg1F9a+SBuavd6f5t0=;
 b=C49a6cteY28dq/lVih5z8gi53BOJGg4BzQyiJvW5yb1LizUgQ1UxpbBxbeVNsBtAbgn3dmzdRdUI0rRGe1Dk4NhNZkC31MzOgQfs6o/RB5x39+0uvhOVe5TYE+vJSWeK6A+ZR9c9sWVrdFxyir14hjhx5hxLLxlmK1Yy33o6Thk=
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
From: Jason Andryuk <jason.andryuk@amd.com>
To: <xen-devel@lists.xenproject.org>
CC: Jason Andryuk <jason.andryuk@amd.com>, Stefano Stabellini
	<sstabellini@kernel.org>, Julien Grall <julien@xen.org>, Bertrand Marquis
	<bertrand.marquis@arm.com>, Michal Orzel <michal.orzel@amd.com>, "Volodymyr
 Babchuk" <Volodymyr_Babchuk@epam.com>, "Daniel P. Smith"
	<dpsmith@apertussolutions.com>, =?UTF-8?q?Marek=20Marczykowski-G=C3=B3recki?=
	<marmarek@invisiblethingslab.com>, Jan Beulich <jbeulich@suse.com>, "Andrew
 Cooper" <andrew.cooper3@citrix.com>, =?UTF-8?q?Roger=20Pau=20Monn=C3=A9?=
	<roger@xenproject.org>, Teddy Astie <teddy.astie@vates.tech>
Subject: [PATCH v3] xen/efi: Handle efi_memmap with Xen relocating itself
Date: Wed, 9 Dec 2026 14:55:09 -0500
Message-ID: <20261209195509.25125-1-jason.andryuk@amd.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW1PEPF00018893:EE_|IA0PR12MB8748:EE_
X-MS-Office365-Filtering-Correlation-Id: dd39d443-0670-488c-75c8-08df562e5c1b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|36860700016|1800799024|7416014|82310400026|376014|18002099003|56012099006|261026121527099003|261102123227099003|261028144727099003|261022075727099003|261026140227099003|261021121427099003|261022115727099003|261021123027099003|10067099003|261022105027099003|261009223027099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info:
	ReIdc/bq66YqhwXdU+aQHbGHzz3QXZbEympVMnxksjmRp0PG7Pag65qjjHFW7gsY4S6S7J0Jlc1YQ+Rja9azjuR+vBy8Z5CqIxcOf091OqJ1PYaK1Tkrbsg2bvFlDN5bVne/8L5TErWKKPT0zJ7eHy4QN24sHvEN17PDtd7MDYyoGCcboOnRXrwhbPOHB/vxVWLFqmw2K1UNsLC5g/2lZDSQkD0F+lIxWdZ+SV0e3CVbQMOuq8sVadjh+5glnsPAcQFjzSW7NY6E191D8Y4GsGl3B1vNe8vAfbbVWs1CvnpJ2je1MKFaymw6kjh3EeMit2/uE0knMbBtCQbGpburjH8+sMRiPEiE77vaVmPnPf9v2wF0LSDQpy3ygSYtgSQ3hiRBDeUWwTfc1TYjSUoZdOpPB8ioG/3tYbaiIQOmZb3Zu7a6vlawUG2WGkk0sYwFdfwRa63CP1Einxhs0tetNaZuixVX4Q1HWmeYEZxSS1ERJ2+XGwpxvyfg2hiZnn0Zkek4T2Up6XUL3Tery3ENwGII9GePZiFHArBLurugbi8iqtQJ7Lhp/FBMumzI6en3JbDiPp8Tkg3yIHX2c81oK9CXBmkZUYudy48cCkOUTCz7xuagbiVVnphW1rYYHeVYwLoY/vQEExvD7blRamgOidahTUaYzKUnTBwPi326svr/6tFGFscJXgVIJY5SZbTWlQIhjIjGrkpmg8bCKjFD6A==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb08.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(36860700016)(1800799024)(7416014)(82310400026)(376014)(18002099003)(56012099006)(261026121527099003)(261102123227099003)(261028144727099003)(261022075727099003)(261026140227099003)(261021121427099003)(261022115727099003)(261021123027099003)(10067099003)(261022105027099003)(261009223027099003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	AaIhJEZXC78RBDh1Yr3ifEMoAKsXrHnkXQevJyCRPGwBn7nga29m2ISwC86fgqReM65o2GfoxE2qZyx8SV5/exvHFcu3esCe7m7gM3scIrGFk74VVnUs3Xu949uThXLlzg4g85Cw6Zt2SR1pHJDN6yv2T0TebadczfMMj53Xnl8C/WUDfEzC/yJ49ZojNn4XHNKrUdLgPeMfsLPH6DeCoqtbbjNFdV2BPshGRAcAwNS0ofB8XyYFhtYcGqqS5VXPmKT7GytBSeyzqznd8aSO6xR9Xyo+uS5b1r20a6j3sOlPx9DjWbWLc5SW2624kmOnZJa410mrN0il7DE6NT3EnU7d+9tL1zYL5RXxrzOES3Jc66gF5a7Yaftg9Fjwunt4MuDURIzYSsKnrYMHHD6+GdMUKA/JUQP7cjoc4A096l4K192eKCvGPCic/OAZexmp
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 19:55:22.2335
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: dd39d443-0670-488c-75c8-08df562e5c1b
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MW1PEPF00018893.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PR12MB8748
X-purgate-ID: tlsNG-33051d/1796846132-764FC4E9-9B2D1343/0/0
X-purgate-type: clean
X-purgate-size: 4377
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

With Xen booting via Multiboot2/GRUB on an EFI platform, and modified to
use MULTIBOOT2_LOAD_PREFERENCE_LOW, Xen relocates itself with
move_xen().

However a PVH dom0 shows:
kernel: Failed to lookup header 0x77ffd000 in Xen memory map: error -3
kernel: ACPI=0x77ffd000

... for all the Xen efi memory map lookups.  Dumping the memory map at
runtime showed it was scrubbed.  Because Xen relocated itself, the
original physical address referenced through a directmap address goes
stale.

Add efi_arch_mmap_buffer_virt() to convert from the initial value to an
appropriate runtime value.  ARM uses Boot Services AllocatePool(), so it
must continue to use DIRECTMAP_VIRT_START.

For x86, we use an offset into the loaded Xen binary at the time of the
call and add the to XEN_VIRT_START.  ebmalloc() allocates from the Xen
image memory, so it moves during relocation.  xen_phys_start is set for
xen.efi in efi_exit_boot(), but not for xen.gz, so it cannot be used.

Add a generic helper to convert the 1:1 physical mapping to a Xen
virtual addresss.  It relies on Xen compiling with -fpic so variables
like _start and _end are rip-relative.  The offset from the runtime
_start is the same offset in the Xen virtual address space from
XEN_VIRT_START + XEN_IMG_OFFSET.  The ASSERT()s ensure conversion is
only performed within Xen's image.  Use the generic helper to implement
efi_arch_mmap_buffer_virt().

Fixes: c5b9805bc1f7 ("efi: create new early memory allocator")
Signed-off-by: Jason Andryuk <jason.andryuk@amd.com>
---
I think it could be seen without MULTIBOOT2_LOAD_PREFERENCE_LOW if xen
chose to relocate itself.  But since grub usually loads xen high, it
doesn't relocate itself.

v3:
Rely on -fpic for RIP-relative _start and _end
Use _start/_end for range ASSERT
Calculate with unsigned longs to avoid casts and mismatched pointer
types (MISRA)
Only _p() cast at the end to avoid pointer arithmetic (MISRA)

v2:
Use common helper
Add ASSERT()s
---
 xen/arch/arm/efi/efi-boot.h |  5 +++++
 xen/arch/x86/efi/efi-boot.h | 21 +++++++++++++++++++++
 xen/common/efi/boot.c       |  2 +-
 3 files changed, 27 insertions(+), 1 deletion(-)

diff --git a/xen/arch/arm/efi/efi-boot.h b/xen/arch/arm/efi/efi-boot.h
index 069cc68b0a..717bd8d607 100644
--- a/xen/arch/arm/efi/efi-boot.h
+++ b/xen/arch/arm/efi/efi-boot.h
@@ -449,6 +449,11 @@ static void *__init efi_arch_allocate_mmap_buffer(UINTN map_size)
     return ptr;
 }
 
+static void *__init efi_arch_mmap_buffer_virt(void *ptr)
+{
+    return ptr + DIRECTMAP_VIRT_START;
+}
+
 static void __init efi_arch_edd(void)
 {
 }
diff --git a/xen/arch/x86/efi/efi-boot.h b/xen/arch/x86/efi/efi-boot.h
index 65eb240a8c..b8470a334c 100644
--- a/xen/arch/x86/efi/efi-boot.h
+++ b/xen/arch/x86/efi/efi-boot.h
@@ -232,11 +232,32 @@ static void __init efi_arch_process_memory_map(EFI_SYSTEM_TABLE *SystemTable,
 
 }
 
+/*
+ * Convert a runtime 1:1 physical address within the
+ * Xen image to a Xen virtual address.
+ */
+static void *__init efi_arch_image_phys_to_virt(void *ptr)
+{
+    unsigned long addr = (unsigned long)ptr;
+    unsigned long phys_start = (unsigned long)_start;
+    unsigned long virt_start = XEN_VIRT_START + XEN_IMG_OFFSET;
+
+    ASSERT(addr >= phys_start);
+    ASSERT(addr < (unsigned long)_end);
+
+    return _p(addr - phys_start + virt_start);
+}
+
 static void *__init efi_arch_allocate_mmap_buffer(UINTN map_size)
 {
     return ebmalloc(map_size);
 }
 
+static void *__init efi_arch_mmap_buffer_virt(void *ptr)
+{
+    return efi_arch_image_phys_to_virt(ptr);
+}
+
 static void __init efi_arch_pre_exit_boot(void)
 {
     if ( !trampoline_phys )
diff --git a/xen/common/efi/boot.c b/xen/common/efi/boot.c
index 345dcc0bd4..76d757ba88 100644
--- a/xen/common/efi/boot.c
+++ b/xen/common/efi/boot.c
@@ -1436,8 +1436,8 @@ static void __init efi_exit_boot(EFI_HANDLE ImageHandle, EFI_SYSTEM_TABLE *Syste
     /* Adjust pointers into EFI. */
     efi_ct = (const void *)efi_ct + DIRECTMAP_VIRT_START;
     efi_rs = (const void *)efi_rs + DIRECTMAP_VIRT_START;
-    efi_memmap = (void *)efi_memmap + DIRECTMAP_VIRT_START;
     efi_fw_vendor = (const void *)efi_fw_vendor + DIRECTMAP_VIRT_START;
+    efi_memmap = efi_arch_mmap_buffer_virt(efi_memmap);
 }
 
 /* SAF-1-safe */
-- 
2.34.1


