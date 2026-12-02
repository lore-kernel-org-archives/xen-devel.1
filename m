Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93DCE606A31A
	for <xen-devel@archiver.kernel.org>; Wed,  2 Dec 2026 07:14:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=valinux.co.jp header.i=@valinux.co.jp header.a=rsa-sha256 header.s=selector1 header.b=DD7KIRdl
Received: from list by lists.xenproject.org with outflank-mailman.1509396.1702011 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYeXa-0001pf-Am; Wed, 02 Dec 2026 07:14:10 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1509396.1702011; Wed, 02 Dec 2026 07:14:10 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYeXa-0001pX-49; Wed, 02 Dec 2026 07:14:10 +0000
Received: by outflank-mailman (input) for mailman id 1509396;
 Wed, 02 Dec 2026 07:14:09 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <taka@valinux.co.jp>) id 1xYeXY-0001pR-HH
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 07:14:09 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xYeXX-00GZyl-MH
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 08:14:07 +0100
Received: from [10.42.69.11] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <taka@valinux.co.jp>)
 id 6b0fc538-e002-0a2a0a5209dd-0a2a450bd9a6-30
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 08:14:06 +0100
Received: from [52.101.125.118]
 (helo=TYVP286CU001.outbound.protection.outlook.com)
 by tlsNG-42698a.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <taka@valinux.co.jp>)
 id 6b0fc53a-b7e8-0a2a450b0019-34657d7677e0-3
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 08:14:04 +0100
Received: from OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM (2603:1096:604:458::18)
 by OSCP286MB5193.JPNP286.PROD.OUTLOOK.COM (2603:1096:604:354::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 07:14:00 +0000
Received: from OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 ([fe80::c8c9:25cd:8d13:96d6]) by OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 ([fe80::c8c9:25cd:8d13:96d6%4]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 07:13:59 +0000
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
 b=KKXsK5owVNzUpeAgJ7I2GKj9d0vCV4QlWMze/mZZwvlxSSKgQlWz0QhcNLxc/kMAB3gDEXmAjR1EcQRdoBkjVHjq2xhfp8JhEUn9ZG10CezeugwKTZ91yzUoVamAHG5sCLVNXHSuQ5mfCgVwO8q95OLzpqPT6X3CAPK/wjtcDtUCYrf0v8omKoCS6zoPt7wrO0Bxx21dPzAguNbHYeH1u5sYkFSu0gSiVM5PSQPaMh1X75dswabOitndOKU6Mwl1sb3U1JjzzgPUXwWwCrBkeNAdq42VdA7yMbQAA9uLTJSx7GmdxOcCabZ/zs86kNnRTq2+OohDw4EYe8GhPoQG2A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=aGo8tY9V106XU2ZajcESakZ3uj+KsDWNaJo5tl0svnI=;
 b=HA3dirv4XlZfw1WglV3BZCK6ZsRJ7kp5Rpx0TtFk/FfmV/KRyA+0dzD6W+XsahOF4jg1o5HWwlYh9HaW9kXv1tovRseFvbx5EzsR+X18b83Qi4MsC+jeVpTq2DNm7FaDZx5duPrhSkjQTDICYhQ8fitOS7x+sEDhvM21zIUT+0eun7WT+VHredFWzWGZkmqVr1gHBUwznBAi2qPLAS4av49cdg7HzfYXUpoERIb+1UMXYsHOmthqRcaPeTu+5jZtTZZhaFMgR8YiQW+HmEim0FTYnQJFaCnJSqociYS43DutRCDPyDTgHiVmwhAcQftYU5tCc35kdDEv0K0HdFdvWg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=valinux.co.jp; dmarc=pass action=none
 header.from=valinux.co.jp; dkim=pass header.d=valinux.co.jp; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=valinux.co.jp;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=aGo8tY9V106XU2ZajcESakZ3uj+KsDWNaJo5tl0svnI=;
 b=DD7KIRdlJE7hZxXhp6rCOvoZvXKYUIznMsWn9D12zJ7PKjtBZtq9dgKcSkAtaENshjg6ElRw12v97Qfqvrt+AbKyiqyZnwcIDL1MDie+D01qBuM6SBJ42pniwaW7ehLTZ+M6Hkvn63cmPlwH/8+SJeINSCl7Cl86BX4hkIRuNv8=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=valinux.co.jp;
From: Hirokazu Takahashi <taka@valinux.co.jp>
To: xen-devel@lists.xenproject.org
Cc: michal.orzel@amd.com,
	jbeulich@suse.com,
	Hirokazu Takahashi <taka@valinux.co.jp>,
	Stefano Stabellini <sstabellini@kernel.org>,
	Julien Grall <julien@xen.org>,
	Bertrand Marquis <bertrand.marquis@arm.com>,
	Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>
Subject: [PATCH] xen/acpi: Do not pass ACPI PPTT to Dom0
Date: Wed,  2 Dec 2026 16:13:34 +0900
Message-ID: <20261202071334.160204-1-taka@valinux.co.jp>
X-Mailer: git-send-email 2.43.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: TY4P286CA0044.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:405:36e::15) To OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:604:458::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: OS9P286MB7222:EE_|OSCP286MB5193:EE_
X-MS-Office365-Filtering-Correlation-Id: f949af3e-0cf2-4ee2-15d1-08df5043d5f5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|366016|23010399003|1800799024|10070799003|261009223027099003|18002099003|56012099006|10067099003|261021121427099003|261022075727099003|261102123227099003|261028144727099003|261022105027099003|261026121527099003|261026140227099003;
X-Microsoft-Antispam-Message-Info:
	0EkQsE9DIA/uixN0HFhubySPuQKRzGkfKWdWQ9eSm/3Q6ADS81XJQ+OvQ6auWMpSoZ6+PhKZltxB8OgPKbF3GzGQvTLWp9XMPyomfq4Ac+92aHJOieBUKtekbW4q4FtVO3wW5Xvuw8qbEyYPsXEoMvJRMsEjKAJezWC8o9Z/Ttf25S1aRaNipniGS4Ouq65xb7fbhG5EytDRLP+u1Z02TrCJIXGbSA4+TUYmKs0O5kXXXUMUUENI1AXyRu6hCNkOGXR0Hrque/6wV4/7Q1JmvymLxZMLSKg5R/lxo2SZgvn6UwQd/ezC9o8LPQg0NFe4Q1xFa0tow4EitU9byS6MAvNfsN0wTHmlRCBbojmyOeEAHcgEMO/TKC1+73Z7it7i1mSjeDLrJzoJUgrEnhfOKRBWIJmBAd6gsAAkHeDq+PCMiO6BUY8eFj5ThtVhBcFQRe5rQmQBGMaqA2pNTRhtR5iYo6jt3IZOgUz2CZ9vznHzabCYnlT81w1v9tBPBJGwVFmQ8c3m3JwJ6xNhwXmxewcYlJ9GvSwfVPfgUUTnaEYyQynWwVOnN4fLUSd2PTPql0n59s+KKw6l+AEtqnrXzlbcE0YUhu9aDFza9eVofkJxqB5qMeYcnRaRAefcsTN2r7vN2sGtbtGKNkhrKd6CXux+0/sLw+If9XZWSWO40JI=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(10070799003)(261009223027099003)(18002099003)(56012099006)(10067099003)(261021121427099003)(261022075727099003)(261102123227099003)(261028144727099003)(261022105027099003)(261026121527099003)(261026140227099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?NKKW19t8+l/p5FI+3dJbvVLZuLQBGAvsmqxhqj6+hdNp5f55psJdPK9BX91K?=
 =?us-ascii?Q?OoFxxG9q1i2VBlrgsJfOsjh3RNNqohoHK9ElPaL+OQgJboHqLj8sWR8u+UiO?=
 =?us-ascii?Q?RPt20mU24QJhla0kHCJefgEZsvt01FAqGGjcM1b5BPYb1mSmIwa98SFCv3Qe?=
 =?us-ascii?Q?JJnZk8jRbrhqe2iuVSvVkSCIEYpVJ2XbQ1LO/usVZHXd1rwIfzLQkzdjWWjR?=
 =?us-ascii?Q?dzMbqfFsqp9kmdiDBLUjSFAyFDosH0mAnmL68c5eNnz18rfPmPkYoht7Sp9s?=
 =?us-ascii?Q?SW1yS49bP5jVO958RqiX8E93uFjHngYw12rdcXeNRb53A52sXY/nPfB8a8Dy?=
 =?us-ascii?Q?/tFf0JKrfnljOAkKexaHfCI2Xd3QqMXOXiPQ1cJEldnrBnM6rO/ceVVumiQ5?=
 =?us-ascii?Q?aMIT7CPIsDIJSyztsf9f/f6T578T/15TYnnACPAUG07L1YArRYb6GT8M2qGI?=
 =?us-ascii?Q?Xve4UfEBRrAK2kzCctlH1zb1Hm+mTfdq1E64sJj/0X5Pndwk7SW5/SvxkH3p?=
 =?us-ascii?Q?Lr8aXwymRROnLCKzRTqkfBIP8vYTCCOe25Hx4RHcQiI1VP/LxMoSQxA4ABLt?=
 =?us-ascii?Q?g1sOEEjcd5nUWsdbksy0ghk8odut6D2VqDPkIpOe454m6OD4pBEogR+bvGuU?=
 =?us-ascii?Q?YNA3LfsDytsLyMKbvJgrFj+nede1qVr1tAbSbqvRe33pDSkkhwLpXyEgbUTk?=
 =?us-ascii?Q?OzLsY9SOxrdUeambsAx7bG4sc8gWTNq3u1yYPLjTn/bWk5l9N3Y1SNzHmOrP?=
 =?us-ascii?Q?BauGPg/cjcQfoLY/sSl9/TEgJ4vobU8+Jk7J5n+ahKb9OJkvTiLiEBvquBf4?=
 =?us-ascii?Q?sD9ANkKOJYafkkGPrGInssVStDdRQxOV7hlJzlPTi2nUXqwz+5W5XF9o9yg+?=
 =?us-ascii?Q?veUWeh759yRwg/qQET30J4//aF+5wyXPO9Pf6QWyp04xVdgmgsW8x7Dguuuy?=
 =?us-ascii?Q?oCYBy86f6c07tXRc3t9kQhdbfRjiOwsRWwpa/rDMU/2Mdt/gAwlSTCbBrPzP?=
 =?us-ascii?Q?SjABjK1emNOs4UMQWvOGfuvmABE5QICQtC8eU1Kna/Fd62BTOqIY9BNXgff3?=
 =?us-ascii?Q?ZkPX8aWldplEly2C62ubtJyURNZv3v135cWKukY2i8HnF8TlrbbMpga1c5mF?=
 =?us-ascii?Q?hbVS7dRgRnGG5peg7pqhijQRREgM6vwARqf1NsGAA4ijNX+LhKKhrBs+340M?=
 =?us-ascii?Q?ZdZnHhR+SIEky81w5HPpPwGabfBTOSGl5LHTDVDDJLc9wfstQ8szJGVVMC+t?=
 =?us-ascii?Q?K2Zy4wiwbxS4b0mULLakfp5LpJlPjXWLNfP2zQNcKFDFfRvwvSe+h118GtBc?=
 =?us-ascii?Q?1wmp6SALYqgsbqE6f+jNwOB9ed3um89KR7X4DDDvy3FHciQq1Zs6IR93mIbh?=
 =?us-ascii?Q?R5oc1ErMlng4HDCuG2VxT6WewDtTGbQubDHqvX7f7h7e6LE1XxPcvAinirWM?=
 =?us-ascii?Q?1o7skaH9cS87H5KfvrSndCdngQQUvDw9vKjnYUa1+o5dcSXaZGMey/+uXPEy?=
 =?us-ascii?Q?Z6Pkl5TBdJAW4X6JyhKvgam0kf9+HBDvF4RSXXkC0pypdwezr5y7nFFFwGXW?=
 =?us-ascii?Q?Y9gqF0SCyixmEqlyW7XPrqOFhxltLfuGsLvcq9fzNxQAUOaYvHv+/WR3h4W7?=
 =?us-ascii?Q?2D/PWvmsCYHKcF9nBmA/8huyhL/6rSWmfG9Nw+WJ/V9EkMOg5BaXN7hZnhNX?=
 =?us-ascii?Q?SNVn0nWfafjEcbpzb72y+DExtrhxtcW/cNDi2hWi3RRdK5evu/IsM+mVIjwo?=
 =?us-ascii?Q?Hj8Zx5GXCW3OmOu3LugLHn2Y9AbmtLf4z5c1QcEmAyXaAKsljwHNMnpHGj6S?=
X-MS-Exchange-AntiSpam-MessageData-1: 4nRGg6g9zJv6gA==
X-OriginatorOrg: valinux.co.jp
X-MS-Exchange-CrossTenant-Network-Message-Id: f949af3e-0cf2-4ee2-15d1-08df5043d5f5
X-MS-Exchange-CrossTenant-AuthSource: OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 07:13:59.3900
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 7a57bee8-f73d-4c5f-a4f7-d72c91c8c111
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: VbCNMn5MSvq0tokwMNcsLdPE/hnCFRGeN8ZAsQoTE7U6a50FWP/Q6bMGUguPrDHSLODxK3QcDcK3d17LwG2/jQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OSCP286MB5193
X-purgate-ID: tlsNG-42698a/1796195646-A82F49EA-6BA52CFE/0/0
X-purgate-type: clean
X-purgate-size: 2230
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The PPTT received by Xen shows the topology of the physical CPUs,
rather than the vCPUs used by Dom0. Leave topology-aware
scheduling to Xen.

Signed-off-by: Hirokazu Takahashi <taka@valinux.co.jp>
Reviewed-by: Michal Orzel <michal.orzel@amd.com>
---
 xen/arch/arm/acpi/domain_build.c | 31 +++++++++++++++++++++++++++++++
 1 file changed, 31 insertions(+)

diff --git a/xen/arch/arm/acpi/domain_build.c b/xen/arch/arm/acpi/domain_build.c
index db16f7fa94..5aa1733e7f 100644
--- a/xen/arch/arm/acpi/domain_build.c
+++ b/xen/arch/arm/acpi/domain_build.c
@@ -263,6 +263,34 @@ static void __init acpi_xsdt_modify_entry(u64 entry[],
     }
 }
 
+static bool __init acpi_xsdt_remove_entry(u64 entry[],
+                                          unsigned long *entry_count,
+                                          const char *signature)
+{
+    unsigned long i;
+    struct acpi_table_header *table;
+    u64 size = sizeof(*table);
+
+    for ( i = 0; i < *entry_count; i++ )
+    {
+        table = acpi_os_map_memory(entry[i], size);
+        if ( !table )
+            continue;
+
+        if ( ACPI_COMPARE_NAME(table->signature, signature) )
+        {
+            acpi_os_unmap_memory(table, size);
+            memmove(&entry[i], &entry[i + 1],
+                    (*entry_count - i - 1) * sizeof(u64));
+            (*entry_count)--;
+            return true;
+        }
+        acpi_os_unmap_memory(table, size);
+    }
+
+    return false;
+}
+
 static int __init acpi_create_xsdt(struct domain *d, struct membank tbl_add[])
 {
     struct acpi_table_header *table = NULL;
@@ -298,6 +326,9 @@ static int __init acpi_create_xsdt(struct domain *d, struct membank tbl_add[])
                            ACPI_SIG_FADT, tbl_add[TBL_FADT].start);
     acpi_xsdt_modify_entry(xsdt->table_offset_entry, entry_count,
                            ACPI_SIG_MADT, tbl_add[TBL_MADT].start);
+    if ( acpi_xsdt_remove_entry(xsdt->table_offset_entry, &entry_count,
+                                ACPI_SIG_PPTT) )
+        table_size -= sizeof(u64);
     xsdt->table_offset_entry[entry_count] = tbl_add[TBL_STAO].start;
 
     xsdt->header.length = table_size;
-- 
2.43.0


