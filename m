Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B84B606A325
	for <xen-devel@archiver.kernel.org>; Thu, 10 Dec 2026 09:15:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=citrix.com header.i=@citrix.com header.a=rsa-sha256 header.s=selector1 header.b=D5xaLdOg
Received: from list by lists.xenproject.org with outflank-mailman.1521009.1708552 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbaEq-0008Nu-A4; Thu, 10 Dec 2026 09:14:56 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1521009.1708552; Thu, 10 Dec 2026 09:14:56 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbaEq-0008Nf-6b; Thu, 10 Dec 2026 09:14:56 +0000
Received: by outflank-mailman (input) for mailman id 1521009;
 Thu, 10 Dec 2026 09:14:55 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <ross.lagerwall@citrix.com>) id 1xbaEp-0008LE-Bh
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 09:14:55 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xbaEo-004xK1-Or
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 10:14:54 +0100
Received: from [10.42.69.8] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <ross.lagerwall@citrix.com>)
 id 6b1a6d82-2eae-0a2a0a5409dd-0a2a4508acdc-20
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 10:14:54 +0100
Received: from [52.101.201.63]
 (helo=PH7PR06CU001.outbound.protection.outlook.com)
 by tlsNG-c1860d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <ross.lagerwall@citrix.com>)
 id 6b1a6d8d-f659-0a2a45080019-3465c93fdb93-3
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 10:14:54 +0100
Received: from DS0PR03MB8272.namprd03.prod.outlook.com (2603:10b6:8:28f::23)
 by PH0PR03MB7020.namprd03.prod.outlook.com (2603:10b6:510:160::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Thu, 10 Dec
 2026 09:14:51 +0000
Received: from DS0PR03MB8272.namprd03.prod.outlook.com
 ([fe80::2e63:9a7a:3701:7654]) by DS0PR03MB8272.namprd03.prod.outlook.com
 ([fe80::2e63:9a7a:3701:7654%7]) with mapi id 15.21.0688.013; Thu, 10 Dec 2026
 09:14:51 +0000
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
 b=W56I+mk2kj1oDprg6+Gzvn0Z9FmgRtezyJQrNHzDxit1B8N7sGgPAYFlk8sL5zB+Ir6xu8Dwm6bTSMvbB6vMZo9aUC7281x5LZhZ7QPGVVyccfprv5be8SFl5rE3B9DzjdLjjbcBiGa2f6IvHDjybt1NfGkSv2GaKvVAWfJJIxIJSVz3UHnGO8vqyC6HDBaoNPPVx9BrsJ0ZAIWT6UkzmUBDIanl6SprYCLvfHPCqJjmeBDI9RrMHC6I7Z+8m2U6Kd227oH9UwSJ984NtmGkZ70Oq+aCwawVPB28FqCBpRE3bhUc+JqWRnKuyptpS8QmyzCm+J5+Ro35fr+KDeJ5Hw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Iy2AvsxGg2fsVsaLgZWZrtLGddjJJFtFhlF4spX4YZ0=;
 b=ZRBkCCaFr7JpR1SWfXF7Ep4P7lc/2g+3TE4qYjVjVOS+ONX52aeI+qKNW6u5NM0tOq7rJ6PezLIRwSE7onUaK1breg4htzCjLlpNKA4MkGs8ALrXCXRlbrD/Etg7LmUYaVjyZDEDCCtcnwAF9ON7frt12JQr0tykjOoIPFlOSEbOi2oC8f9K3pBuk8cIxIXw8jpB78Z2TXTqTaeVW9r8497vIwGsw4Q8CpuIQnEVAR5wHile65/r5T291/D0uRo5MKHtnHGksX8ftpAS6kXfEY2gnLUARMEQGzX5Dsdp/9ThnMyGjcJch59Jw31GeWGDDvAgcKb1zgInBLGPzaea/g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=citrix.com; dmarc=pass action=none header.from=citrix.com;
 dkim=pass header.d=citrix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=citrix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Iy2AvsxGg2fsVsaLgZWZrtLGddjJJFtFhlF4spX4YZ0=;
 b=D5xaLdOgrFRMcoFUpsRfgMdcrn8qUWFyBMg3XzohEbwSSyrN1v8KzujWCDDiHkD9YDxnEoRu9PGD1NGqOf8HEK6TFwko90wTKJHzKHXpMIY5FEApnR72tZQvth7eSIcpwyyjxnZKHr0eY+LsPC1ZvHW+51UfTAFP9Q1yzrila80=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=citrix.com;
From: Ross Lagerwall <ross.lagerwall@citrix.com>
To: xen-devel@lists.xenproject.org
Cc: Ross Lagerwall <ross.lagerwall@citrix.com>,
	Jan Beulich <jbeulich@suse.com>,
	Andrew Cooper <andrew.cooper3@citrix.com>,
	=?UTF-8?q?Roger=20Pau=20Monn=C3=A9?= <roger@xenproject.org>,
	Teddy Astie <teddy.astie@vates.tech>,
	Jason Andryuk <jason.andryuk@amd.com>
Subject: [PATCH v2 4/6] x86/hvm: Move CR8 handling into callbacks
Date: Thu, 10 Dec 2026 09:14:25 +0000
Message-ID: <20261210091428.1754368-5-ross.lagerwall@citrix.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261210091428.1754368-1-ross.lagerwall@citrix.com>
References: <20261210091428.1754368-1-ross.lagerwall@citrix.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: LO4P123CA0250.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:1a7::21) To DS0PR03MB8272.namprd03.prod.outlook.com
 (2603:10b6:8:28f::23)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR03MB8272:EE_|PH0PR03MB7020:EE_
X-MS-Office365-Filtering-Correlation-Id: 842750aa-7561-4723-f55a-08df569e0be0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|11063799006|18002099003|56012099006|22082099003|261021121427099003|261021123027099003|10067099003|261028144727099003|261026140227099003|261022105027099003|261026121527099003|261009223027099003|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	yavsFiBtepwAVTVEc096PR3NbaD7k5NN0nuq9oI0SB9T7o8vBWrjJ9rY5ceSXgbmHvjJ/EEE7YiOV6KVgyAl4NtufbxzWS2iYwTbiNKZnwTubJ3GZ5DKyjQ24LW/vfLOvHqnTG9YZ3o9+mC/GnkisI2il7RPsTa26mUSF54lfq+dojUVpJyepBBoY+cbVNsf8kxa31LkL/ZvwaRIjyFOUBoP8GaV5r6MzH/oxHw95PD++fYIgd3v/lHnXbnpKmiHnA9EDJ4ocgusGQlUXtopYPmr2+OB7jTUhDiSyVVHdiga4ds2Vxik56GSI1HcGgpiMGzPmjzbu2Mq6If4glfSEwyXsXkKdvXd9Es6CWaxhx8SYVLisG8zN19XzfCTCcdKvyUFifGxZQ5jSHEhbKGp+YTkTEBQsDcLfwHlm5WL137c//6H0qZf2scBtP9Od6+7/KgwnMRkxTKgptOqQlphX9Vn2KMS1xPrfUsq1uIpFZCdqb/fZLDNfJ8+ndSAIgb36rACUgafUauVJfm6wvPWlUKzuQsoUex18X8/D/jOqLaRJA1812ENDO/T66oyKSo6eaJhnb5hLsXPTbgidED2UigXm51UuHYUc+K+x29g9JcJYDC91pkS6h8lLgDmpOjYhXmSIReRW2p1545rmrIRBuV0jQTu2XHrwLQCZa5QoYo=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS0PR03MB8272.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(11063799006)(18002099003)(56012099006)(22082099003)(261021121427099003)(261021123027099003)(10067099003)(261028144727099003)(261026140227099003)(261022105027099003)(261026121527099003)(261009223027099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?r4gFtdT9BwFNN0bIJ/lybCmdZrOuUY8gahkhmx4JWaj5CWIMf25HkpofJAl2?=
 =?us-ascii?Q?gnsbyJzBIwbCtzS0doo+6IBK4Fo/psvOcLiWhpwMHW9SUulDbLm22+2gGRZ9?=
 =?us-ascii?Q?53We8yiOM3oYFcXTOAA7bbcUhGjgoi7wy2NyS7pJQRkJx3VqTuvPlaaZbztw?=
 =?us-ascii?Q?23oW0rr0yZX+FurXIljSkbj66fH4NUMBBBi/sufuhhc9s/bdA4w2zEWKOqOG?=
 =?us-ascii?Q?i8h77Vl+rP8RIAhpduXyhbnBauMLc/WaXm2SY4EI3Sgv9uVP0f/jsN3x0IaH?=
 =?us-ascii?Q?PVkgy2ACAfOyuKTGxQcPhpujMzxymQDXJyoHavXfwd8DzN0fEU24hxBztVva?=
 =?us-ascii?Q?ou0eNKQQGLEGsWqkVzkZk1atqadMZmVnlb6gmKfdEW3UhIX/vgwW5px6wRjA?=
 =?us-ascii?Q?J0RqZf3dkXT5I2/qI3S+BkeztoX5kz5dqtNqdxzFEQ0lB1UVw4x6RtYXHS/1?=
 =?us-ascii?Q?Zczsga7i0U00E40X/lYToSK1tvaDwxX3lZcleDztbxLoOnNmNpHWnA6iJOnF?=
 =?us-ascii?Q?HsTLdsOkU8IiGRpEEvrlRjDnog23BPWnvOCHIKonxasgjm/dpGkByPLUiZTD?=
 =?us-ascii?Q?Te7C+SxQ0HxcB47IyNqmj2vtq01i8pVBUXNT3cdBg0t32DId5ZrblY3G0Xi0?=
 =?us-ascii?Q?rSgghXVliIjwiziZWFMKCSqAHNPT+zz+hTRdFRqOC2iI2PCBWRfoPq43QRmL?=
 =?us-ascii?Q?eP+XmWzgyhk9zwAGL+hNnY1WqWSlVUQccvww3KtnIl4KSjLDau3VoXuK0GTk?=
 =?us-ascii?Q?g4Xfap8n66lPOnRv2D+LfpY/j+OiMaA6TUVBL4qAedzLst8gbkQByFsQqjIh?=
 =?us-ascii?Q?Pd2DwyQNTWsj+/BhYcFuuOT2UsiRC+BE+XgQIXhfgr016F1fXLqAi6/D5o0N?=
 =?us-ascii?Q?9mf53Tcy38BeFWSNlcvntex08IZXy0itJebvPqXIhljPPxPyqg1JLcJfySQC?=
 =?us-ascii?Q?Xa1oQeKgQ2Xr2mTGr5rkHJIC+56vEgPx36FauiHEZ6QFypAqqvOg9VHtpaSo?=
 =?us-ascii?Q?qu9xGm9R2qKzkOVyT56NNiV/mMWRIGt77OPiaI3ns56DZVcKQQBTwwVQc9u2?=
 =?us-ascii?Q?ir1n95OFv0Gmocq9JVTsJY+SAOyWxatRgPzO/awX5glqlIV+a+GyxFKt0o5A?=
 =?us-ascii?Q?lr6YHDWzgkWz3J9djYpSm31E6ZCMFWYpu/oIDuYqBB3AKv76vQYJibl9fCjz?=
 =?us-ascii?Q?CbToT9B6cuqAiPL0Zi1LAee13N0PO4f0E6LGszoxYgfeTqtqU/whCMR4Z7PP?=
 =?us-ascii?Q?Vsr+cmWmS+/9IroSWBdG6v0ZgLvJOkGlO/HP1YxSFfvHaOZP3xJzUq9UDymZ?=
 =?us-ascii?Q?Qy5/cu8rydMszGAC69aJY0lSSPEpQuRx+2z1rUHc5kgiJnNDUPMfWEVJmszh?=
 =?us-ascii?Q?5ko/cc/yJ1iUeA6RxG41IA5N0MkJpBAu/bYenqJn1l5p11Zq/3NI+FZPt+7h?=
 =?us-ascii?Q?o840btyv6s4YNWbkV+fD4MgHM460BUp8YKb8BEZ65yF1suw9iUIG97AhMf9U?=
 =?us-ascii?Q?BpqCRPETXA1lRtj/Jpo2DUv7Is+KDLlCAFkFyQD1YXTjFw5goJnKHLuMgN3m?=
 =?us-ascii?Q?XGWoVqZBpkGBF3riJbiTJpmJLV2ogeEAzf1kW5lOqkBDjvTxnWgz9k9SIhjH?=
 =?us-ascii?Q?SDb1WKJFZQa1KInGTNyupvDg0xfyZ67Y/1K7RqP+VzxQdZP8TO09SRdNbFIo?=
 =?us-ascii?Q?OnVu07gddM2Xs6JXhztCQBHF+Z35jCaVVWwOgEXVGropGDd0i8LKzDgOkAlw?=
 =?us-ascii?Q?F0Z9xUe+ar435ZBx0L+3PzN2wAuP8Us=3D?=
X-OriginatorOrg: citrix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 842750aa-7561-4723-f55a-08df569e0be0
X-MS-Exchange-CrossTenant-AuthSource: DS0PR03MB8272.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 09:14:51.4472
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 335836de-42ef-43a2-b145-348c2ee9ca5b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: QL+5zS74a0Zx0aLVbEW4A8UJGul8Wt8oNFbiUADKdVljTvHjHYNcKLe9j+JAHrtBfP1YzAlE4F4AP2UJ8d7dx0cZEbvYcJSKWRWgemPwi9w=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR03MB7020
X-purgate-ID: tlsNG-c1860d/1796894094-DFCD387B-C5A3B8E0/0/0
X-purgate-type: clean
X-purgate-size: 5593
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This prepares the code for handling CR8 differently on VMX and SVM.
No functional change intended.

Signed-off-by: Ross Lagerwall <ross.lagerwall@citrix.com>
---
 xen/arch/x86/hvm/emulate.c         |  5 ++---
 xen/arch/x86/hvm/hvm.c             |  5 ++---
 xen/arch/x86/hvm/svm/svm.c         | 13 +++++++++++++
 xen/arch/x86/hvm/vmx/vmx.c         | 12 ++++++++++++
 xen/arch/x86/include/asm/hvm/hvm.h | 14 ++++++++++++++
 5 files changed, 43 insertions(+), 6 deletions(-)

diff --git a/xen/arch/x86/hvm/emulate.c b/xen/arch/x86/hvm/emulate.c
index cb9df1283f0f..47f15929a84c 100644
--- a/xen/arch/x86/hvm/emulate.c
+++ b/xen/arch/x86/hvm/emulate.c
@@ -2319,7 +2319,7 @@ static int cf_check hvmemul_read_cr(
         break;
 
     case 8:
-        val = (vlapic_get_reg(vcpu_vlapic(curr), APIC_TASKPRI) & 0xf0) >> 4;
+        val = hvm_get_guest_cr8(curr);
         break;
 
     default:
@@ -2375,8 +2375,7 @@ static int cf_check hvmemul_write_cr(
             break;
         }
 
-        vlapic_set_reg(vcpu_vlapic(curr), APIC_TASKPRI, val << 4);
-        hvm_update_tpr(curr);
+        hvm_set_guest_cr8(curr, val);
         rc = X86EMUL_OKAY;
         break;
 
diff --git a/xen/arch/x86/hvm/hvm.c b/xen/arch/x86/hvm/hvm.c
index 2f2d05817243..f82b37f014de 100644
--- a/xen/arch/x86/hvm/hvm.c
+++ b/xen/arch/x86/hvm/hvm.c
@@ -2197,8 +2197,7 @@ int hvm_mov_to_cr(unsigned int cr, unsigned int gpr)
         break;
 
     case 8:
-        vlapic_set_reg(vcpu_vlapic(curr), APIC_TASKPRI, ((val & 0x0f) << 4));
-        hvm_update_tpr(curr);
+        hvm_set_guest_cr8(curr, val);
         rc = X86EMUL_OKAY;
         break;
 
@@ -2231,7 +2230,7 @@ int hvm_mov_from_cr(unsigned int cr, unsigned int gpr)
         val = array_access_nospec(curr->arch.hvm.guest_cr, cr);
         break;
     case 8:
-        val = (vlapic_get_reg(vcpu_vlapic(curr), APIC_TASKPRI) & 0xf0) >> 4;
+        val = hvm_get_guest_cr8(curr);
         break;
     default:
         gdprintk(XENLOG_ERR, "invalid cr: %u\n", cr);
diff --git a/xen/arch/x86/hvm/svm/svm.c b/xen/arch/x86/hvm/svm/svm.c
index aedb3f74ef40..b29955fc0567 100644
--- a/xen/arch/x86/hvm/svm/svm.c
+++ b/xen/arch/x86/hvm/svm/svm.c
@@ -191,6 +191,17 @@ static void cf_check svm_update_guest_cr(
     SVM_UNMAP_VMCB(v, vmcb);
 }
 
+static unsigned int cf_check svm_get_guest_cr8(const struct vcpu *v)
+{
+    return (vlapic_get_reg(vcpu_vlapic(v), APIC_TASKPRI) & 0xf0) >> 4;
+}
+
+static void cf_check svm_set_guest_cr8(struct vcpu *v, unsigned int val)
+{
+    vlapic_set_reg(vcpu_vlapic(v), APIC_TASKPRI, ((val & 0x0f) << 4));
+    svm_update_tpr(v);
+}
+
 static void cf_check svm_update_guest_efer(struct vcpu *v)
 {
     struct vmcb *vmcb = SVM_MAP_VMCB(v);
@@ -2458,6 +2469,8 @@ static struct hvm_function_table __initdata_cf_clobber svm_function_table = {
     .set_segment_register = svm_set_segment_register,
     .update_guest_cr      = svm_update_guest_cr,
     .update_guest_efer    = svm_update_guest_efer,
+    .get_guest_cr8        = svm_get_guest_cr8,
+    .set_guest_cr8        = svm_set_guest_cr8,
     .cpuid_policy_changed = svm_cpuid_policy_changed,
     .set_guest_pat        = svm_set_guest_pat,
     .get_guest_pat        = svm_get_guest_pat,
diff --git a/xen/arch/x86/hvm/vmx/vmx.c b/xen/arch/x86/hvm/vmx/vmx.c
index 6d2bddc3f8b7..24c6bd8b023f 100644
--- a/xen/arch/x86/hvm/vmx/vmx.c
+++ b/xen/arch/x86/hvm/vmx/vmx.c
@@ -1964,6 +1964,16 @@ static void cf_check vmx_update_guest_efer(struct vcpu *v)
         vmx_set_msr_intercept(v, MSR_EFER, VMX_MSR_R);
 }
 
+static unsigned int cf_check vmx_get_guest_cr8(const struct vcpu *v)
+{
+    return (vlapic_get_reg(vcpu_vlapic(v), APIC_TASKPRI) & 0xf0) >> 4;
+}
+
+static void cf_check vmx_set_guest_cr8(struct vcpu *v, unsigned int val)
+{
+    vlapic_set_reg(vcpu_vlapic(v), APIC_TASKPRI, ((val & 0x0f) << 4));
+}
+
 static void nvmx_enqueue_n2_exceptions(struct vcpu *v,
             unsigned long intr_fields, int error_code, uint8_t source)
 {
@@ -2873,6 +2883,8 @@ static struct hvm_function_table __initdata_cf_clobber vmx_function_table = {
     .handle_cd            = vmx_handle_cd,
     .set_info_guest       = vmx_set_info_guest,
     .set_rdtsc_exiting    = vmx_set_rdtsc_exiting,
+    .get_guest_cr8        = vmx_get_guest_cr8,
+    .set_guest_cr8        = vmx_set_guest_cr8,
     .nhvm_vcpu_initialise = nvmx_vcpu_initialise,
     .nhvm_vcpu_destroy    = nvmx_vcpu_destroy,
     .nhvm_vcpu_reset      = nvmx_vcpu_reset,
diff --git a/xen/arch/x86/include/asm/hvm/hvm.h b/xen/arch/x86/include/asm/hvm/hvm.h
index 09b6bba73896..a21568b1ab64 100644
--- a/xen/arch/x86/include/asm/hvm/hvm.h
+++ b/xen/arch/x86/include/asm/hvm/hvm.h
@@ -199,6 +199,9 @@ struct hvm_function_table {
     void (*enable_msr_interception)(struct domain *d, uint32_t msr);
 #endif
 
+    unsigned int (*get_guest_cr8)(const struct vcpu *v);
+    void (*set_guest_cr8)(struct vcpu *v, unsigned int val);
+
     /* Nested HVM */
     int (*nhvm_vcpu_initialise)(struct vcpu *v);
     void (*nhvm_vcpu_destroy)(struct vcpu *v);
@@ -643,6 +646,17 @@ static inline void hvm_sanitize_regs_fields(struct cpu_user_regs *regs,
 #endif
 }
 
+static inline unsigned int
+hvm_get_guest_cr8(const struct vcpu *v)
+{
+    return alternative_call(hvm_funcs.get_guest_cr8, v);
+}
+
+static inline void hvm_set_guest_cr8(struct vcpu *v, unsigned int val)
+{
+    alternative_vcall(hvm_funcs.set_guest_cr8, v, val);
+}
+
 /*
  * Nested HVM
  */
-- 
2.56.0


