Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99AD8606A32F
	for <xen-devel@archiver.kernel.org>; Wed,  2 Dec 2026 08:40:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=citrix.com header.i=@citrix.com header.a=rsa-sha256 header.s=selector1 header.b=ByFkU3EQ
Received: from list by lists.xenproject.org with outflank-mailman.1509629.1702252 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYftO-0004DM-5R; Wed, 02 Dec 2026 08:40:46 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1509629.1702252; Wed, 02 Dec 2026 08:40:46 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYftO-0004DF-2l; Wed, 02 Dec 2026 08:40:46 +0000
Received: by outflank-mailman (input) for mailman id 1509629;
 Wed, 02 Dec 2026 08:40:44 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <chunjie.zhu@citrix.com>) id 1xYftM-0004Cd-J6
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 08:40:44 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xYftL-00ATZH-G1
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 09:40:43 +0100
Received: from [10.42.69.10] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <chunjie.zhu@citrix.com>)
 id 6b0fd98a-2eae-0a2a0a5409dd-0a2a450a8564-10
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 09:40:43 +0100
Received: from [52.101.201.57]
 (helo=PH7PR06CU001.outbound.protection.outlook.com)
 by tlsNG-4011c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <chunjie.zhu@citrix.com>)
 id 6b0fd989-f2d2-0a2a450a0019-3465c939ed3a-3
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 09:40:43 +0100
Received: from LVXPR03MB989161.namprd03.prod.outlook.com
 (2603:10b6:408:37e::6) by SA2PR03MB5754.namprd03.prod.outlook.com
 (2603:10b6:806:11a::13) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Wed, 2 Dec
 2026 08:40:40 +0000
Received: from LVXPR03MB989161.namprd03.prod.outlook.com
 ([fe80::f728:f8a9:4e0c:d902]) by LVXPR03MB989161.namprd03.prod.outlook.com
 ([fe80::f728:f8a9:4e0c:d902%6]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 08:40:40 +0000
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
 b=xwsCzW+4UkDbcrcXoovtwf9tQ9rgy2POeVP2M9cZXbizgKbFcuY845HvXJR8y1IVzyRjVO+5E17s4Zy+uVOnSv5SgEq/2Yy3/tAQzfY/4+0UPrru9TRKvR7MRZmjTxRosKB/977qa4JCYC2TrHS24IKq2X/EEum9mE11wDOWmV6+95DSNOlw3/4vOdvQ5yfE+Nrox8x1FYqbT0OfdZPRv4bjYoADyAnmcaFFo9ixjpCC20KfLxeH6Gyvz6GgH09NHPNmXXr1ai1nyJ2Xe5vbhnt71nqGoFQGMTIcaYXLWy8UEn4miVs3SbLF6W68BckiI/OJATBbcs3dm1BRbZBMGQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=4VfGLVtl09HauACfb4x24iYLvqWK+UPcXPVjWN3g+0Q=;
 b=M4lg0lXricmSJNPAf2rBe3mzzebiQ6vCZ1bQvZYxMNaW0x0McPhl4Uo12johLiAyzopqmGeUkE9U9j6J7ZnxgEg/qy5hX3Fs34eXzQzP2x4fhRXNwdb3lXQIgZZbh6YKBwpskq86qr4GFOx3SYBs3/iP9HlbSXXhsdKHmgYwI8BRgZZvWeSps1LNTOpcC1OQzt6pdYs0YGlpdoXmLGR1S5ZsrKySG0WTiQSTC3RE3fwjeWLA5MLq9+elMMqeUMUrXkLVUfhusPlJmNpELtOcTFU37Y+2DtY+VeNQbIPa4NyX3S/oUWjvia6N+h1gqxFFJuMvspnjNSHvdt74wBwv2g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=citrix.com; dmarc=pass action=none header.from=citrix.com;
 dkim=pass header.d=citrix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=citrix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=4VfGLVtl09HauACfb4x24iYLvqWK+UPcXPVjWN3g+0Q=;
 b=ByFkU3EQCMjluscsWoNnyNaYxYyIxJU1PSdWV08BMffXpM4obzo3EiII+hSx9q93ojn9phQU0JSFWVuE4LvZ/kbefx/tww/e4E0haCB0wGnCnwZmv6pQ8xrwzq9yiHC9Y+pDI8jZooTxG5oDt2X7JRlOEDaiAyywOJ1GMhOUiZU=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=citrix.com;
From: chunjie.zhu@citrix.com
To: xen-devel@lists.xenproject.org
Cc: teddy.astie@vates.tech,
	jbeulich@suse.com,
	andrew.cooper3@citrix.com,
	roger@xenproject.org,
	Chunjie Zhu <chunjie.zhu@citrix.com>
Subject: [PATCH v2] x86/nested-vmx: Only log L0-handled PIO in debug builds
Date: Wed,  2 Dec 2026 16:40:30 +0800
Message-Id: <20261202084030.152598-1-chunjie.zhu@citrix.com>
X-Mailer: git-send-email 2.34.1
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: KU2P306CA0080.MYSP306.PROD.OUTLOOK.COM
 (2603:1096:d10:3a::17) To LVXPR03MB989161.namprd03.prod.outlook.com
 (2603:10b6:408:37e::6)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LVXPR03MB989161:EE_|SA2PR03MB5754:EE_
X-MS-Office365-Filtering-Correlation-Id: 283a1765-2678-4da6-caa7-08df504ff1ad
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|366016|23010399003|1800799024|11063799006|6133799003|261009223027099003|18002099003|56012099006|261102123227099003|261026121527099003|10067099003|261021121427099003|261022113327099003|261021123027099003|261022075727099003;
X-Microsoft-Antispam-Message-Info:
	x0AYsO104kZNimgRolHqexFe+fO51qWgYCFWgf7Gg5iqFJ4JfZNkRmmKsKkwa63bCKv4/zuOpbF/cdwCj4OZE4ItEaH9mJY3Kx1quRGjwT+INbYsNs4hU2/RTijIFA07v/WxJ5/qUqhNILz8KH/5LA40tlzESlvDQPLq3dg4SJ2MIlirJfv8VFZh0Wu5IAPjODN1CVRwWNEvfHOkYHRq0yS8WncoopiwQEarGHTAqkZ+NVa+Te5S6WOZYsCkmKvLD6XxL5po+GZ6iVq5hn8MC9HXCKnIuFjjqUxiTD8Cih0nLRfmXVrFhS3NEEhUCTUf93n4lQSTdYo6ygx2GIM/DZ5lLFcP9pU9NuC+jIHVQMZDSL6p/9ssUi2xRUHZtNBmg0MRv/PneOobWTdjK0cqOTY0MpQpUvAQCrIC4TAE/wMD5osboL3bPKGhcSw9iqMVDPo3r6N9Rl074gP+ODOaYUeI9S6jHzODtMgLItwYrRUKqw3ap8UzHvViUW0Tw/QmfYk0r6N6Y6fr71SpSfKzbnOvO2iPVQqZHC+Lxf5uNgiHnubLPwl3j0ZL5XZu8kshEb2phq2U4X/waYqoLYy7SP7n+13AsemcYrs0R9w6lxM1JYZo9NTxk+fGWX68w0v2exnn48rOczwX1OH3W0GNz236bYdN/ifx410k7YIKJEk=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LVXPR03MB989161.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(11063799006)(6133799003)(261009223027099003)(18002099003)(56012099006)(261102123227099003)(261026121527099003)(10067099003)(261021121427099003)(261022113327099003)(261021123027099003)(261022075727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?v8HviT5e9ZOgeNwahz0XSSd2qi0/PWdknsUYoTtXjP50mtCAIr+sC5n3MdSC?=
 =?us-ascii?Q?DYps1gYhHCHdXDqqcEWW1TlBKz5qhrHR6EwxlYKY0yyZOKwRn6uyObOo3J68?=
 =?us-ascii?Q?TEd72izkAuwKgJ114nwGWXO5at16A6GJ6cT/47ui6yq9ttn6Ih5+cRPX3UmG?=
 =?us-ascii?Q?ZVp367RP6LHOjUrz4fni9dnmZcG3KKrs/ks3zSzED94OXBlvfefZ7Etx9c+7?=
 =?us-ascii?Q?RYnVOUpYcsr4X8K5ra/XPlqSTBwu+3EYbnbiIlrAEN/dUoD1QWIO8m0UPSiG?=
 =?us-ascii?Q?bho1c0Xt3m6Vql1NVJ4HO118ebvi/IPKpxt7s5jdZtamfId+TcvFbpeluMWe?=
 =?us-ascii?Q?AQImJbGz77AkYU28hrl3l1QYDPEQtmjyyu3GNQ+mEwNGpdMcZqZMZJIDIEMB?=
 =?us-ascii?Q?SScxWResQfc9wtJW9wAtN8LJ357gexRcTgXN0E+S7oN1vJaLdnP8knqMjUtW?=
 =?us-ascii?Q?16rYV70BYkkr53OfQQreiprKTDActxitPDMc8lS7rXQZu0CodpGL2d2fB31t?=
 =?us-ascii?Q?ZsejjBa++vIZd8jdksflWQEG4fMAxx65ysSFRKb80k9v/hRSP/padbA5z33X?=
 =?us-ascii?Q?2IjV8TtiPrChUZ8MoTiVYx7eRvAmPQYfIn85TeDXQ91BQlgtKUWCTrFqvUGO?=
 =?us-ascii?Q?KC0M6nQjWRvHxBs/d+s1r/leXD6JMoNYF6klJ9pf6goeXFZyzDhbUkSaBuoo?=
 =?us-ascii?Q?xweNqRy26BkNfvbHjXH5n86AMGgEaikGuqtpzj0oNG33/UpaRUzRbSx82owI?=
 =?us-ascii?Q?13C0O2RqC1/p+sc28a0ZEXNQsAepsHqS9psw6JfuER+5emXtXbIdo+SSzVCl?=
 =?us-ascii?Q?QD1UgRXGV9xh0fmTboxUtpWcp7N/6PJXWRK7KYpRdi5oHbt7nUgjtpPUzmb6?=
 =?us-ascii?Q?5+VWuauHBU5wcZjOzmn1wPvqXvAXi6dNDL9EDNt2PTNhNoDi5D3qieVx+QxJ?=
 =?us-ascii?Q?zUKQhv3kf3vVAsNPY+9cy4KmrYaMeqnh5rtuvvxU8T0ryBf4qxx36QCC4iF5?=
 =?us-ascii?Q?u+KQH/ezj+vgLB1d8y/BxjSfIUW+9Wkz8jmwruyZ9xaMNlCktod9gRAQjboS?=
 =?us-ascii?Q?bgu/xRjvXzd1fbgUx3aHBYoDt9Rby+dj64DWjsfBldFiEQCjMqk9smcYbqa2?=
 =?us-ascii?Q?OEkEadc20CbqK8MwlIwyxWYbHjSpxvHqUhMDk4UdZhgs2vJH6z86PfX1nwzh?=
 =?us-ascii?Q?3ZNdOfXL0aXGaSbreTBSjIuYdppgmalZApmiY5CmWzD7EH+e9vE+4+efHjh4?=
 =?us-ascii?Q?EF2IhKfiV/F4Fuv7gM6kbHZiB2XAubuyjGEY29ZWqzwj0KjE6SR9Mo2q3q3f?=
 =?us-ascii?Q?L+C1SOVuAYWKo3dE+7QLKJak/kfY5GBSoaKEe6zZHccs8Ht7b57T5LV2OQUv?=
 =?us-ascii?Q?PWL/qy9Y8hGaAGTDcKJa86dXvFOVIkYxcMpYdYrBe3Skhl6Cqx+DQItJVVT/?=
 =?us-ascii?Q?ETItxcrgo+arE4ZmUhWlpuSjLeq5h5p2S+8VeYBbs0vO2yIqWUqy+ERV9SkO?=
 =?us-ascii?Q?uWGqs9vedMNDnwvgiTAzm1teGwt+Xcn0O06Wreo0P7CqhbHLCFQeKhNjoEgA?=
 =?us-ascii?Q?PaMzqf0Kaf9xntrYW8hRbxyNGR1/KHz/q92POL3eC1cKck5/KNSb3m8v8w8u?=
 =?us-ascii?Q?aDOeo6zzGnuEhnfEPOSFdN1ZUuZF330NTfL6jgzY67RVJSUwnWrVFvfAYKKL?=
 =?us-ascii?Q?KqCtEwyROXQ1Q2NKgJgcOcaog8aP0fwc9PQmB4Av6HHUhAUhxXUvX4XAwKzo?=
 =?us-ascii?Q?CSLagc4gUw=3D=3D?=
X-OriginatorOrg: citrix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 283a1765-2678-4da6-caa7-08df504ff1ad
X-MS-Exchange-CrossTenant-AuthSource: LVXPR03MB989161.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 08:40:40.0431
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 335836de-42ef-43a2-b145-348c2ee9ca5b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: lg4SfemCDLfvdxB0/g8lCpgDmYZvZToMBcoI0ld9l9RLEe4khyEkcO3/0Sx5LlWLHIOTpn1WplCs/DaSDTyWsw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA2PR03MB5754
X-purgate-ID: tlsNG-4011c0/1796200843-536D6CFC-EFD174CA/0/0
X-purgate-type: clean
X-purgate-size: 1474
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Chunjie Zhu <chunjie.zhu@citrix.com>

nvmx_n2_vmexit_handler() prints "L0 PIO <port>" whenever an L2 port I/O
exit is not intercepted by L1's I/O bitmap and is therefore handled by
L0.  This is an expected path, but when running Hyper-V on Xen it fires
so often during boot that it floods the console.

Use gdprintk() so the message is only emitted in debug builds, while
keeping the per-guest (rate-limited) aspect of the original
XENLOG_G_WARNING.

No functional change in release builds.

Signed-off-by: Chunjie Zhu <chunjie.zhu@citrix.com>
Reviewed-by: Teddy Astie <teddy.astie@vates.tech>
---
v1->v2:
 * Use gdprintk() rather than dprintk() to keep the per-guest aspect
   (Teddy)

 xen/arch/x86/hvm/vmx/vvmx.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/xen/arch/x86/hvm/vmx/vvmx.c b/xen/arch/x86/hvm/vmx/vvmx.c
index 29e48387a110..8d730d7be853 100644
--- a/xen/arch/x86/hvm/vmx/vvmx.c
+++ b/xen/arch/x86/hvm/vmx/vvmx.c
@@ -2541,7 +2541,7 @@ int nvmx_n2_vmexit_handler(struct cpu_user_regs *regs,
                     nvcpu->nv_vmexit_pending = 1;
             } while ( !nvcpu->nv_vmexit_pending );
             if ( !nvcpu->nv_vmexit_pending )
-                printk(XENLOG_G_WARNING "L0 PIO %04x\n", port);
+                gdprintk(XENLOG_WARNING, "L0 PIO %04x\n", port);
         }
         else if ( ctrl & CPU_BASED_UNCOND_IO_EXITING )
             nvcpu->nv_vmexit_pending = 1;
-- 
2.34.1


