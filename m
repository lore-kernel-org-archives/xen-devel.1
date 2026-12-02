Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 627CF606A332
	for <xen-devel@archiver.kernel.org>; Wed,  2 Dec 2026 07:32:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=valinux.co.jp header.i=@valinux.co.jp header.a=rsa-sha256 header.s=selector1 header.b=TE2cxVW1
Received: from list by lists.xenproject.org with outflank-mailman.1509432.1702064 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYep9-0007AI-1x; Wed, 02 Dec 2026 07:32:19 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1509432.1702064; Wed, 02 Dec 2026 07:32:19 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYep8-0007A6-UY; Wed, 02 Dec 2026 07:32:18 +0000
Received: by outflank-mailman (input) for mailman id 1509432;
 Wed, 02 Dec 2026 07:32:17 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <taka@valinux.co.jp>) id 1xYep7-00078A-3N
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 07:32:17 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xYep6-007PRQ-12
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 08:32:16 +0100
Received: from [10.42.69.7] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <taka@valinux.co.jp>)
 id 6b0fc97e-bab6-0a2a0a5309dd-0a2a4507a8e4-6
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 08:32:16 +0100
Received: from [40.107.74.122]
 (helo=OS0P286CU010.outbound.protection.outlook.com)
 by tlsNG-ef75cf.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <taka@valinux.co.jp>)
 id 6b0fc97d-b4ea-0a2a45070019-286b4a7afd51-3
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 08:32:15 +0100
Received: from OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM (2603:1096:604:458::18)
 by TYCP286MB2549.JPNP286.PROD.OUTLOOK.COM (2603:1096:400:20f::10)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 07:32:05 +0000
Received: from OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 ([fe80::c8c9:25cd:8d13:96d6]) by OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 ([fe80::c8c9:25cd:8d13:96d6%4]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 07:32:04 +0000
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
 b=ce5V7jPx+oiCnHfs0Oxvv3BnmJN4wvaZlJz4zAlrkAXdl2CdDZEzFEGLNB9d2IJ+BvPuJfFtZ7Uqx7kX+98kj5Kg0DQtUtuZ4TfCIyMN1SHhIAg8Ss9rxxp4gXnyalWp7zhs1ixF8FsHzEDiUsYJuSGTCBhvjyUMhulO3FGxBSHJIm/d1R0sdgqqQza6fwJmCGktIVniwVA2yPS+8NkKzO302UcRC1/cuudSFq/MaYAog676ztSsbdefWtYRQSC/XDPTBZg/bA6vNmCeQ7Z4D8S+eY4BarxJskQc2bQSadthvueuj4L9IjXiR+IU+wordWu3xr7Fl7p0/8PK+WBwxg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=o3NgC/2cObahSBHiLGgT1QWdeZNUVr/7ofu2L+HROFY=;
 b=Hyl/QkUNqFz3ZdkFrWIYEmfeVs50eDX/UbAgKkTomS/toA95PHdFbGMe0M+OsADdYLlgaeU/yPbwTTiAiZ2ry8wVuvRElhktxVUgoI54ZCwafQFuQSb85ZVxwO0z2PLqlG5K4hsyxSaFdKWFdhA/ShjibPf5fUE2DRkBiZLzJZ0P1QuA/jk7K3H2kRpSqKae8QRUazDUc4eNJ2pK3MvOMvMBF7sKtDR29vG7sy3Sqqv8BXdSAWadnxU62/s97e4Rmgzzqi1ckh8zgLDK2EAh1XXmzTUUT/VGx8/TH/hb1WTX7LOTaoOAvH5fQ7ZkoI4IaeC9DASSQhFPbfg2GjA9Jw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=valinux.co.jp; dmarc=pass action=none
 header.from=valinux.co.jp; dkim=pass header.d=valinux.co.jp; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=valinux.co.jp;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=o3NgC/2cObahSBHiLGgT1QWdeZNUVr/7ofu2L+HROFY=;
 b=TE2cxVW1C3C5qc2srNjHaY2JAftMYTkWQzQCTtdB6VEJZzmSHbFXPk4+Ej/2ZBGyfCVV8SVCXWBVna5X83wX9ESAdWKfEGkIrns7+Jfsg4CPFjkqy8dkPTCBjI8XUo2dhXcJ6z7Bu3aNfxlZuytL6n4cPuU1E4MnhKFE/mu9aQE=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=valinux.co.jp;
From: Hirokazu Takahashi <taka@valinux.co.jp>
To: xen-devel@lists.xenproject.org
Cc: michal.orzel@amd.com,
	jbeulich@suse.com,
	Hirokazu Takahashi <taka@valinux.co.jp>,
	Juergen Gross <jgross@suse.com>,
	Stefano Stabellini <sstabellini@kernel.org>,
	Julien Grall <julien@xen.org>,
	Bertrand Marquis <bertrand.marquis@arm.com>,
	Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>,
	Andrew Cooper <andrew.cooper3@citrix.com>,
	Anthony PERARD <anthony.perard@vates.tech>,
	=?UTF-8?q?Roger=20Pau=20Monn=C3=A9?= <roger@xenproject.org>,
	Timothy Pearson <tpearson@raptorengineering.com>,
	Alistair Francis <alistair.francis@wdc.com>,
	Baptiste Le Duc <baptiste.le-duc@vates.tech>,
	Connor Davis <connojdavis@gmail.com>,
	Oleksii Kurochko <oleksii.kurochko@gmail.com>,
	Dario Faggioli <dfaggioli@suse.com>,
	George Dunlap <gwd@xenproject.org>
Subject: [PATCH v14 2/4] xen/sched: Link CPU topology to scheduler
Date: Wed,  2 Dec 2026 16:31:33 +0900
Message-ID: <20261202073135.160416-3-taka@valinux.co.jp>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261202073135.160416-1-taka@valinux.co.jp>
References: <20261202073135.160416-1-taka@valinux.co.jp>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: TYCP301CA0011.JPNP301.PROD.OUTLOOK.COM
 (2603:1096:400:386::14) To OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:604:458::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: OS9P286MB7222:EE_|TYCP286MB2549:EE_
X-MS-Office365-Filtering-Correlation-Id: 2b551a38-3e5c-4e2c-0931-08df50465d01
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|7416014|376014|10070799003|18002099003|6133799003|261009223027099003|22082099003|10067099003|56012099006|261021121427099003|261026121527099003|261021123027099003|261028144727099003|261102123227099003|261026140227099003|261022075727099003|261022105027099003;
X-Microsoft-Antispam-Message-Info:
	pMUt9NPcJ5lGBRvKHIwlK19wxQiiWY7zN93O3jlH/IW/lsmNOVwa8Oa9Nz7ASR2pat8pouCb4f/qGAosGVE7m22A6YqhrCdVwh+SZnSXmDlruwrWxclKrgq5rvQQG6TqxfazxI/w8+uX1iR34kQvD/tO4K6RSGo1Oo5FdY4pbVUlXctIxZg8odIKW40y0Ki53KObtWHQFHXSWuC43nIY3Zr5V1Y6PEuyNZjzy0L8guMtLFNNsJGvJbUY3IkedpPsH/TgCyzlRIbuQNHtRdFX9zgllpoyVlhIh/HQIN1PyUSfmWd3zTKk9K9mUW5vknd2scLDs7rbKno5YFbIKgQYQSlIlnNnYSrixDsEZdwYWSKit72cT/cBG89m8UMeBTgKDDbgxnjKtc0AeSKnG0afRHGZaBhC48DBqpZ1BfBh3Tn9c5x2cPQfAXz/vp6iMPJ0j3IRJq+DEib4xKtLyFIte9jAENoyvRoFo96iBYpxmuLzAohb51+Ofoe9bpOmdsECYcU1KWVk8CQyXPRuC3nXb5DuPfPpbFNDRfdZCWKWro5pbD40QGGz/YG/XPwCYuzb6YI+zuOyDgpb8m0kXCnmtt1E9hZzIXXjz90Oxbj2IsFhWHHjYdhm4LFL7BNBkGBTXMce9T+IpjosXS0r2W7KCVxrkiUz/P0OC94WdIzNTB8=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(7416014)(376014)(10070799003)(18002099003)(6133799003)(261009223027099003)(22082099003)(10067099003)(56012099006)(261021121427099003)(261026121527099003)(261021123027099003)(261028144727099003)(261102123227099003)(261026140227099003)(261022075727099003)(261022105027099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?tbnqKhA/eEiGHel8j3nb7gfsK35tRZRyTmFAS5Raps4F1mhzOPZT4FlgAacC?=
 =?us-ascii?Q?ZaAn7YhPR+PCf1qGeHioMzobv9YvsmNQF+arPhaAj/2elHmx8leX38GjoBmf?=
 =?us-ascii?Q?RrCvpvCa9mXGbte/6B0VfFW6ynH5iOTlol9MwWwYpe6DWZ7zbZjkZXjGMiqY?=
 =?us-ascii?Q?jl76WsibPMso8pcJ7u3RMAOCgCz82V32NRCC3acy+0alp5qMlkakdH4xEeK4?=
 =?us-ascii?Q?4wF0qnzGXrxa2lgYNWMsOKFotMUQX7VwHTnGBy+F2aOj1e8LMSfsiogj6tI7?=
 =?us-ascii?Q?LQdxRhaNtC2mSfmOeYej2ucjprnuY/17L/ceVgtbJY5qpEKD5XeKffg1c1at?=
 =?us-ascii?Q?W6oin0olQkezU7avZvEuHQhGJWeGdhCe1/tbYvOpjOZaJAJwlNXHgIyGfBJi?=
 =?us-ascii?Q?Cpg4mVoReLW/w4d0+ypltzxwFpDe5kUqUJiULcvqG5Ez69ie8zlpJdGVwb8p?=
 =?us-ascii?Q?7iir992Bb5VH4dH/R1OhdMaTmF0gx4jYVi9muOenh7fQsuAVIhlNqpxxdZUx?=
 =?us-ascii?Q?tKWBivegGOqIsMPCi0tOMtRVhO5js3ZYX79LazqSh6DbOi/Fkndt5TV4PvBi?=
 =?us-ascii?Q?HGKNAVm8fnO+/dxD160tAY5zAaDUmAnkaM+DwI6phnDssEa0x3UyvGcHy1XZ?=
 =?us-ascii?Q?SNcpWo5ewyeCUNJvqBzTNcE0NzOzZmcmGYvacd1Jm1TubxuahfZFUrX9DhgV?=
 =?us-ascii?Q?f5GjCq2C3o3WDsPdjjdegXgQU5iBKfUzgC9PJc5GMMvSkcYYSrQ7oL0gJKeq?=
 =?us-ascii?Q?JWIN7cDSZsqYqR4tJKBinxG0acFG8dNvgjp98qcyCzrSl2UiPTS3sqkiWEpO?=
 =?us-ascii?Q?f/aWJF0YcuNC5fk4XXGG+1vsaUXd5JvjLChjl/HK/NGocLHNoe1DTVt0YZST?=
 =?us-ascii?Q?Mu9VGf9kGWUEbyn4scU9LY+LwRdaH8K08SbU708WUnzIygxHP0IgHhUqDjZ9?=
 =?us-ascii?Q?jEXohwGs2b5mm/xOo7v/IxkG4K5OdpfYEwHTkrsExr6pUV313UjrOxIccErP?=
 =?us-ascii?Q?iOq6to2B+93/Xlr6yg/gdiuJHt7h6THWkTW9ybQ2jfG0o+7l1ra7At9o4p4Y?=
 =?us-ascii?Q?oZLTMUcB8fEoOwI7TOZH2cBUOzS9MuixF9b0M/XaLBGYj2npRfOxXAEBBXTJ?=
 =?us-ascii?Q?HtTx93DqM1JDDtogbjL2sNkdVNqr/QViA7BtCIJa3U1xPCao4oCOx6IsEe2v?=
 =?us-ascii?Q?hEXbj+HPQSul9NsOUAVli43NnqwjZ6iIi33ukznq/zPGNtiCrZd1998U5WoD?=
 =?us-ascii?Q?azzxrRjY7uRLfvMZPF8Qzw5oiFflWXklfbpvkySCVcSA9GEHKRPDaYoODVmN?=
 =?us-ascii?Q?9pTLC9XA4Jfqr9w/xO+WVecoKmUPRyun8u+AvMcKLqoFqbmn7gQYbZn+dTrc?=
 =?us-ascii?Q?+TAFlLfidIah+Ry+oORpYHLw1L6Gap6AGOc/PqU1vNh8TLRndBohsRsILBTs?=
 =?us-ascii?Q?7Pk+8Vz7ec5qF1IWkSaQ25YVgeC2Uy2+0bc9LWkr1KBY0zvfYBgMDqs3Ayd0?=
 =?us-ascii?Q?PqrODJXOkbi5I00xupZFqlDASo+nTIDdo2TlakMm2FYJ9sJfU9UVFhoqg3x5?=
 =?us-ascii?Q?ZqXF/y6Mf3CkDWzxS7pWj+B9bcGlIPkbD/5Bqh8FN5GwgjZ8zVdzVbaUiBZu?=
 =?us-ascii?Q?1ozDI/ap6io5be9GNIq+Sy3Jb3H/47EgITRw01Gg9vInSv6hcUWda8LbNTYC?=
 =?us-ascii?Q?eU9hWuQN2p/OSBNfIrE8Q/nJl7vAhr9msAY2S3ijes4LUOJPWtgyVDRS0wL5?=
 =?us-ascii?Q?2/LkYsNWn8hmqyy+TbTffDLsb+6lU/QGtZ6LV8JlSqfdzo+nr10qQoCuItFe?=
X-MS-Exchange-AntiSpam-MessageData-1: nlCuf/xOMOv4aQ==
X-OriginatorOrg: valinux.co.jp
X-MS-Exchange-CrossTenant-Network-Message-Id: 2b551a38-3e5c-4e2c-0931-08df50465d01
X-MS-Exchange-CrossTenant-AuthSource: OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 07:32:04.8867
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 7a57bee8-f73d-4c5f-a4f7-d72c91c8c111
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: T+mHd+O7UmUjb0N4zKPuPJZNr6XA05EdSLUpJRup75Uiw49aOH0buTRI7PBCXxEUnLPn4DqK/94Onrt316RQtw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYCP286MB2549
X-purgate-ID: tlsNG-ef75cf/1796196735-3C212AE4-59A137F5/0/0
X-purgate-type: clean
X-purgate-size: 8864
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Make CPU topology information available to the Xen scheduler.
Additionally, ensure that this topology information is displayed
when executing the 'xl info -n' command.

Signed-off-by: Hirokazu Takahashi <taka@valinux.co.jp>
Acked-by: Jan Beulich <jbeulich@suse.com>
Acked-by: Michal Orzel <michal.orzel@amd.com>
Reviewed-by: Juergen Gross <jgross@suse.com> # scheduler part
---
Changes in v14:
- Remove the stale comment stating that Xen on Arm does not support
  multithreading.

 xen/arch/arm/include/asm/processor.h   |  4 ---
 xen/arch/arm/smpboot.c                 | 39 +++++++++++++++++---------
 xen/arch/ppc/include/asm/processor.h   |  4 ---
 xen/arch/riscv/include/asm/processor.h |  4 ---
 xen/common/device-tree/cpu-topology.c  |  5 ++++
 xen/common/sched/credit2.c             |  6 ++++
 xen/common/sysctl.c                    |  1 +
 xen/drivers/acpi/cpu-topology.c        |  3 ++
 xen/include/xen/cpu-topology.h         | 24 ++++++++++++++--
 9 files changed, 62 insertions(+), 28 deletions(-)

diff --git a/xen/arch/arm/include/asm/processor.h b/xen/arch/arm/include/asm/processor.h
index 8ee8f88fb4..fe4125cd75 100644
--- a/xen/arch/arm/include/asm/processor.h
+++ b/xen/arch/arm/include/asm/processor.h
@@ -614,10 +614,6 @@ void show_stack(const struct cpu_user_regs *regs);
 
 #define cpu_relax() barrier() /* Could yield? */
 
-/* All a bit UP for the moment */
-#define cpu_to_core(_cpu)   (0)
-#define cpu_to_socket(_cpu) (0)
-
 struct vcpu;
 void vcpu_regs_hyp_to_user(const struct vcpu *vcpu,
                            struct vcpu_guest_core_regs *regs);
diff --git a/xen/arch/arm/smpboot.c b/xen/arch/arm/smpboot.c
index 97e227cd92..baf1136fee 100644
--- a/xen/arch/arm/smpboot.c
+++ b/xen/arch/arm/smpboot.c
@@ -70,11 +70,6 @@ static bool cpu_is_dead;
 
 /* ID of the PCPU we're running on */
 DEFINE_PER_CPU(unsigned int, cpu_id);
-/*
- * Although multithread is part of the Arm spec, there are not many
- * processors supporting multithread and current Xen on Arm assumes there
- * is no multithread.
- */
 /* representing HT siblings of each logical CPU */
 DEFINE_PER_CPU_READ_MOSTLY(cpumask_var_t, cpu_sibling_mask);
 /* representing HT and core siblings of each logical CPU */
@@ -103,17 +98,30 @@ static void set_cpu_sibling_map(unsigned int cpu)
     BUG_ON(!per_cpu(cpu_sibling_mask, cpu));
     BUG_ON(!per_cpu(cpu_core_mask, cpu));
 
-    /*
-     * Currently we assume there is no multithread and NUMA, so
-     * a CPU is a sibling with itself, and the all online CPUs
-     * are supposed to belong to the same socket (NUMA node).
-     */
+    if ( IS_ENABLED(CONFIG_GENERIC_CPU_TOPOLOGY) && cpu_topology )
+    {
+        cpumask_and(per_cpu(cpu_sibling_mask, cpu), &cpu_online_map,
+                    cpu_topology[cpu].thread_sibling);
+
+        for_each_cpu(sibling, per_cpu(cpu_sibling_mask, cpu))
+            cpumask_set_cpu(cpu, per_cpu(cpu_sibling_mask, sibling));
+
+        cpumask_and(per_cpu(cpu_core_mask, cpu), &cpu_online_map,
+                    cpu_topology[cpu].core_sibling);
+
+        for_each_cpu(sibling, per_cpu(cpu_core_mask, cpu))
+            cpumask_set_cpu(cpu, per_cpu(cpu_core_mask, sibling));
+    }
+    else
+    {
+        cpumask_copy(per_cpu(cpu_core_mask, cpu), &cpu_online_map);
+
+        for_each_online_cpu(sibling)
+            cpumask_set_cpu(cpu, per_cpu(cpu_core_mask, sibling));
+    }
+
     cpumask_set_cpu(cpu, per_cpu(cpu_sibling_mask, cpu));
-    cpumask_copy(per_cpu(cpu_core_mask, cpu), &cpu_online_map);
     cpumask_set_cpu(cpu, per_cpu(cpu_core_mask, cpu));
-
-    for_each_online_cpu(sibling)
-        cpumask_set_cpu(cpu, per_cpu(cpu_core_mask, sibling));
 }
 
 static void remove_siblinginfo(unsigned int cpu)
@@ -123,6 +131,9 @@ static void remove_siblinginfo(unsigned int cpu)
     for_each_cpu(sibling, per_cpu(cpu_core_mask, cpu))
         cpumask_clear_cpu(cpu, per_cpu(cpu_core_mask, sibling));
 
+    for_each_cpu(sibling, per_cpu(cpu_sibling_mask, cpu))
+        cpumask_clear_cpu(cpu, per_cpu(cpu_sibling_mask, sibling));
+
     cpumask_clear(per_cpu(cpu_sibling_mask, cpu));
     cpumask_clear(per_cpu(cpu_core_mask, cpu));
 }
diff --git a/xen/arch/ppc/include/asm/processor.h b/xen/arch/ppc/include/asm/processor.h
index 242346cab9..1bf6f6c66c 100644
--- a/xen/arch/ppc/include/asm/processor.h
+++ b/xen/arch/ppc/include/asm/processor.h
@@ -141,10 +141,6 @@
 /* Macro to adjust thread priority for hardware multithreading */
 #define HMT_very_low()  asm volatile ( "or %r31, %r31, %r31" )
 
-/* TODO: This isn't correct */
-#define cpu_to_core(cpu)   (0)
-#define cpu_to_socket(cpu) (0)
-
 /*
  * User-accessible registers: most of these need to be saved/restored
  * for every nested Xen invocation.
diff --git a/xen/arch/riscv/include/asm/processor.h b/xen/arch/riscv/include/asm/processor.h
index 007c22d2e6..5a0d351974 100644
--- a/xen/arch/riscv/include/asm/processor.h
+++ b/xen/arch/riscv/include/asm/processor.h
@@ -52,10 +52,6 @@ struct cpu_user_regs
     unsigned long hstatus;
 };
 
-/* TODO: need to implement */
-#define cpu_to_core(cpu)   0
-#define cpu_to_socket(cpu) 0
-
 static inline void cpu_relax(void)
 {
 #ifdef __riscv_zihintpause
diff --git a/xen/common/device-tree/cpu-topology.c b/xen/common/device-tree/cpu-topology.c
index 556c1b9816..a04d9f15c4 100644
--- a/xen/common/device-tree/cpu-topology.c
+++ b/xen/common/device-tree/cpu-topology.c
@@ -349,7 +349,10 @@ static int __init parse_dt_topology(void)
 }
 
 <<<<<<< HEAD
+<<<<<<< HEAD
+=======
 =======
+>>>>>>> 8d3d2f8bf2 (xen/sched: Link CPU topology to scheduler)
 static void __init setup_cpu_topology_ids(void)
 {
     unsigned int cpu;
@@ -432,6 +435,8 @@ int __init dt_init_cpu_topology(void)
     for_each_possible_cpu(cpu)
         setup_siblings_masks(cpu);
 
+    setup_cpu_topology_ids();
+
     return 0;
 }
 
diff --git a/xen/common/sched/credit2.c b/xen/common/sched/credit2.c
index 042168e531..be20ca316b 100644
--- a/xen/common/sched/credit2.c
+++ b/xen/common/sched/credit2.c
@@ -9,6 +9,7 @@
  * Based on an earlier verson by Emmanuel Ackaouy.
  */
 
+#include <xen/cpu-topology.h>
 #include <xen/errno.h>
 #include <xen/init.h>
 #include <xen/lib.h>
@@ -35,6 +36,11 @@
  */
 static unsigned int cpu_nr_siblings(unsigned int cpu)
 {
+#ifdef CONFIG_GENERIC_CPU_TOPOLOGY
+    if ( cpu_topology )
+        return cpu_topology[cpu].num_siblings;
+#endif
+
 #ifdef CONFIG_X86
     return cpu_data[cpu].x86_num_siblings;
 #else
diff --git a/xen/common/sysctl.c b/xen/common/sysctl.c
index 8fb5ff0af3..6f1839b359 100644
--- a/xen/common/sysctl.c
+++ b/xen/common/sysctl.c
@@ -28,6 +28,7 @@
 #include <xen/pmstat.h>
 #include <xen/livepatch.h>
 #include <xen/coverage.h>
+#include <xen/cpu-topology.h>
 
 long do_sysctl(XEN_GUEST_HANDLE_PARAM(xen_sysctl_t) u_sysctl)
 {
diff --git a/xen/drivers/acpi/cpu-topology.c b/xen/drivers/acpi/cpu-topology.c
index f9836447b2..32f5b97c3e 100644
--- a/xen/drivers/acpi/cpu-topology.c
+++ b/xen/drivers/acpi/cpu-topology.c
@@ -24,6 +24,9 @@ int __init acpi_init_cpu_topology(void)
     {
         struct cpu_topology *topo = &cpu_topology[cpu];
 
+        topo->phys_core_id = cpu;
+        topo->num_siblings = 1;
+
         cpumask_set_cpu(cpu, topo->thread_sibling);
         cpumask_copy(topo->core_sibling, &cpu_possible_map);
         cpumask_copy(topo->cluster_sibling, &cpu_possible_map);
diff --git a/xen/include/xen/cpu-topology.h b/xen/include/xen/cpu-topology.h
index 27b9bd443e..e70d14b581 100644
--- a/xen/include/xen/cpu-topology.h
+++ b/xen/include/xen/cpu-topology.h
@@ -3,23 +3,43 @@
 #ifndef XEN_CPU_TOPOLOGY_H
 #define XEN_CPU_TOPOLOGY_H
 
-#ifdef CONFIG_GENERIC_CPU_TOPOLOGY
-
 #include <xen/cpumask.h>
+#include <xen/percpu.h>
+
+#include <asm/processor.h>
+#include <asm/smp.h>
 
 struct cpu_topology {
     cpumask_var_t thread_sibling;
     cpumask_var_t core_sibling;
     cpumask_var_t cluster_sibling;
+    unsigned int phys_core_id;
+    unsigned int phys_cluster_id;
+    unsigned int phys_socket_id;
+    unsigned int num_siblings;
 };
 
 extern struct cpu_topology *cpu_topology;
+
+#ifdef CONFIG_GENERIC_CPU_TOPOLOGY
+
 void init_cpu_topology(void);
 
+#define cpu_to_core(cpu) (cpu_topology ? cpu_topology[cpu].phys_core_id : 0)
+#define cpu_to_socket(cpu) (cpu_topology ? cpu_topology[cpu].phys_socket_id : 0)
+
 #else /* CONFIG_GENERIC_CPU_TOPOLOGY */
 
 static inline void init_cpu_topology(void) {}
 
+#ifndef cpu_to_core
+#define cpu_to_core(cpu)   (0)
+#endif
+
+#ifndef cpu_to_socket
+#define cpu_to_socket(cpu) (0)
+#endif
+
 #endif /* CONFIG_GENERIC_CPU_TOPOLOGY */
 
 #endif /* XEN_CPU_TOPOLOGY_H */
-- 
2.43.0


