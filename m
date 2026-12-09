Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D39E606A320
	for <xen-devel@archiver.kernel.org>; Wed,  9 Dec 2026 04:11:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=citrix.com header.i=@citrix.com header.a=rsa-sha256 header.s=selector1 header.b=IYS206BZ
Received: from list by lists.xenproject.org with outflank-mailman.1518876.1707452 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xb91Z-0003h5-L9; Wed, 09 Dec 2026 04:11:25 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1518876.1707452; Wed, 09 Dec 2026 04:11:25 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xb91Z-0003gy-Ic; Wed, 09 Dec 2026 04:11:25 +0000
Received: by outflank-mailman (input) for mailman id 1518876;
 Wed, 09 Dec 2026 04:11:24 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <chunjie.zhu@citrix.com>) id 1xb91Y-0003gZ-EK
 for xen-devel@lists.xenproject.org; Wed, 09 Dec 2026 04:11:24 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xb91X-00FPnm-RX
 for xen-devel@lists.xenproject.org; Wed, 09 Dec 2026 05:11:23 +0100
Received: from [10.42.69.7] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <chunjie.zhu@citrix.com>)
 id 6b18d4d6-2eae-0a2a0a5409dd-0a2a4507cc74-22
 for <xen-devel@lists.xenproject.org>; Wed, 09 Dec 2026 05:11:23 +0100
Received: from [52.101.201.33]
 (helo=PH7PR06CU001.outbound.protection.outlook.com)
 by tlsNG-ef75cf.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <chunjie.zhu@citrix.com>)
 id 6b18d4e9-b4ea-0a2a45070019-3465c921477e-3
 for <xen-devel@lists.xenproject.org>; Wed, 09 Dec 2026 05:11:23 +0100
Received: from LVXPR03MB989161.namprd03.prod.outlook.com
 (2603:10b6:408:37e::6) by CO1PR03MB5827.namprd03.prod.outlook.com
 (2603:10b6:303:9a::7) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 9 Dec 2026
 04:11:19 +0000
Received: from LVXPR03MB989161.namprd03.prod.outlook.com
 ([fe80::f728:f8a9:4e0c:d902]) by LVXPR03MB989161.namprd03.prod.outlook.com
 ([fe80::f728:f8a9:4e0c:d902%6]) with mapi id 15.21.0709.005; Wed, 9 Dec 2026
 04:11:19 +0000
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
 b=s8jbxQAxs0mts98YU8tLntA+xv+/+mybQGLehKuIcrp0X2sHzHttBbyy28Zn2cT6lsGnNVfWUxEFmaV2p88jSHSZ7rIE3g9ADsqYc4f8xGPz7Qiv5LVUWGfrSiV1UZSMcuZCdBjIl7qFi/SS4ab3B8PQBT1b4NWrhwmnnZQK9iizVMNHMTbNd0TE4JW2VsUDfnPSxR6LvbWvDqrCzf+nFy5qdU5W+BiSam8F5lxhWmV+BgR0SFtRX7cXxakF71IPqwvLWwpBWNmyj0OVHt8eFbHY/nWUuKQyTzydFvKwsoUvihjGSeoQdVRqiBjQOQpOco/xY8pzbt5RKwWqVtpvrw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=UhZyxtLC18m/ch1ZxZ/YZD3s9hTEFzKtwmtYZX//NN4=;
 b=CErfrc8CfyXZywE233y291QEHBSXwy462q4Igw1YMVvU/nlsbLEygfgOdr1PsfzdKjFywxPJi39xwva3G9bLTyfgQwul1cfU8DmvhGmNXCQfBawNhl5FZubERxHwXSr6E8scg/VefVojI7G+i3E8Ch1J//LUns6SmmFW6MRxxv/qk4yX0PNF/BZHG1Gh4NTn9+CtYd238hFUaerJfCadEY6rDD6dTYROsChBdjn9MAQrg4QD/fqcHtFehfM/N+buG4DViqnkX8Wuho4IYxe8GxwYNBu/w2a+rQ8QU9Wwr27c1lqCW/P7Z8XRuHZhT19zElR6pOOVkY7YjoT9iy0TvQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=citrix.com; dmarc=pass action=none header.from=citrix.com;
 dkim=pass header.d=citrix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=citrix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=UhZyxtLC18m/ch1ZxZ/YZD3s9hTEFzKtwmtYZX//NN4=;
 b=IYS206BZCpwpDYqFSmWGPn/6j3fuNMiWOWP4aVFpxaAku1hH8lQD1Y8Oz361fjiMcGMkM7DHP8v0sdwE5qjkjMn6Ua8KFYnD7YvuKS4Mp1vEwwzhjRWskyoI4EWJFPdga9PFBj/b6AOhhqy+Ci/yHsjv3FC8zF5pdOIafQxcaTU=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=citrix.com;
From: chunjie.zhu@citrix.com
To: changlei.li@citrix.com
Cc: andrew.cooper@citrix.com,
	anthony.perard@vates.tech,
	chunjie.zhu@citrix.com,
	community.manager@xenproject.org,
	lin.liu01@citrix.com,
	oleksii.kurochko@gmail.com,
	ross.lagerwall@citrix.com,
	stephen.cheng@citrix.com,
	xen-devel@lists.xenproject.org
Subject: Re: [XEN PATCH] tools/xenconsoled: add --syslog option
Date: Wed,  9 Dec 2026 12:11:10 +0800
Message-Id: <20261209041110.412202-1-chunjie.zhu@citrix.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <LV4PPF5EFB6ADBAEA4F47210A52854A387C80422@LV4PPF5EFB6ADBA.namprd03.prod.outlook.com>
References: <LV4PPF5EFB6ADBAEA4F47210A52854A387C80422@LV4PPF5EFB6ADBA.namprd03.prod.outlook.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: MI2P293CA0007.ITAP293.PROD.OUTLOOK.COM
 (2603:10a6:290:45::7) To LVXPR03MB989161.namprd03.prod.outlook.com
 (2603:10b6:408:37e::6)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LVXPR03MB989161:EE_|CO1PR03MB5827:EE_
X-MS-Office365-Filtering-Correlation-Id: c62dd385-b71c-45be-2f8d-08df55aa7a10
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|10067099003|261022105027099003|261102123227099003|261026140227099003|261021121427099003|261026121527099003|261028144727099003|22082099003|18002099003|56012099006|11063799006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info:
	TgulrFa/7qnpiFlQ8tgXAJV4mkhHNULLa4H9Ud5HOYAdSKEyy5iKCSy3dlETL7RxmqTuJnmv66yWhenGO0SOX4VMams3nXUMoO7FbjBLA/ZhtD0bMqdLZ0QfWDgOAC/Y8ixGMR2rMJBcAaruYkhtVBCy6/ijxvZvUHYF7AZmCcCmWrgn4IZ+Yr2Ii0nCz1Lyrf0yw7qM7nlHuxnpec7i+9m7fHURYKh3n4bEi9cYd0P6hm46yfy554SPMCP+iDPY4UsZ8GxtjGpdquULN1ZAQVLQafCtuzVKp/h730KhLh9HwcwFgInhh9x1pq51U87A8P93SUJLGDrJ+PoW+DVHXCaOX/ceWNtZ9Y6rm/rrFy8N+8avNyKI9wcBd12FgK4QHZ3+sFOkOE7W5QtyKxMdvoQMYby62TtrOoTW6kceOLZObJg98MzFYVBqnCIpdYKpyYTWhsfDf5WNMLLLal+qHETXTJV0p2RlQbLcKSrdzzVCyCU4Ye9LKJvCJu6ITWEkz4JA1N7R0MsrJOwzMsDbe4liREGj7usz+nGe8YM6PvfMPBlX0Hyls1RKR24kXIgWdTnAIM44rkuhwJzj5tqKjDfKbV5p2mb4Pyv+CpDI42dO37pvsP9pdLk9Im+99wRs7rS11H5eyy3YkSmkQjwnupadA0cbh2EM8sUprNN9KHo=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LVXPR03MB989161.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(10067099003)(261022105027099003)(261102123227099003)(261026140227099003)(261021121427099003)(261026121527099003)(261028144727099003)(22082099003)(18002099003)(56012099006)(11063799006)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?bt+kaFRDEr+oxN0NuF5N4FzA56KhCquGdBmRyvPj7PPuU47WMjM/HIobVhzT?=
 =?us-ascii?Q?+JfHe3L0qbMC5Pz4NoN6fglAW0xz1IwgSuewLL8u1tl1A1UjHXGqPrS/zuzA?=
 =?us-ascii?Q?xqrQaR3P/wve4geFRhKe193nhcIuPmUuNSeZJJuAfYdTn9VeulprYn6yI7PP?=
 =?us-ascii?Q?L1FJpUU2pLyJ5vCnl//vx+DUjOYJHFz8NeLbJcP6VrtoO7uU8U+CocTOA9Wu?=
 =?us-ascii?Q?FqRWRZ6U9xeQzBoDu28nQ/uSua2i5a20rgxX/BTx+UhPCOidU5nFAOg4FcJ2?=
 =?us-ascii?Q?oV0HyDimcQ/jJZe7Xj3YQ6dYeFu0YYI9sgxRDz5vFS4BFyHqbklE2VCO0rFN?=
 =?us-ascii?Q?XUtOAx52SWGRJkfe5O5VDHFUZMwJJVKpmWHzVvLeM//IxdiDUWjDHTCEKvp4?=
 =?us-ascii?Q?vw2l39Ogn2saH36VGAQ81YIAcJM2NLf7OYKPL5pNuK1U0guNNErJVE7cjnw7?=
 =?us-ascii?Q?IXOPnvE6S2IzFRKa/TBBvZPnt960o1gXSzVf08TGXXP1o+s+BKgdDe+0b7iu?=
 =?us-ascii?Q?rdnJnwa+zY5DX8FexIxPIfcv9FtsTsyoIhrIYdk/psGp70lC/VKbX3QM/EoE?=
 =?us-ascii?Q?/2bG8dcowNsHFwoVIwkqLDNWz8IglHnrLbG3cHo6PQ0hMvZe4gDY3mcfb4WV?=
 =?us-ascii?Q?6K3BWD9Hg+TesOjwUW6ry3Ls4bnsmRU/oe/EMxTSGmf+5y4qd9j1ejXWENoZ?=
 =?us-ascii?Q?IB7dvyPbwc4ogTWjlpjuMgYwPm7xnrsAu6FD7A1bUU4ZMIq9T7YNvabBq+OY?=
 =?us-ascii?Q?rcORbR0s8bf/jrkhlBmzje+gyNQaCidunPOaneCO7iYDQl5EnBz6QNv2Bxmc?=
 =?us-ascii?Q?5A5I9uiYt4EYqOyfxqsvwdsLRpek7V/+U5bPNgxLCy6pB84bHbU0iungo7Na?=
 =?us-ascii?Q?h2e4cz6RMb9r5Ct7vI8BwEFlCsnD2EyjTVqkVuLvJ/mbT6BllNbwKMV0yKTT?=
 =?us-ascii?Q?VOz/7bRwjsqB1lwxQSm0ThuaiA88W+W8MzxiSrVLQX3+wWHTFtD/3FsFrtkT?=
 =?us-ascii?Q?5nN86wBn1FO2jZWxiiOxNhX3rwfPXyE55T0vf17WZQh6/W8k9/5xIR+CZhK+?=
 =?us-ascii?Q?UVCexmeL9/6NLEn7iFYbemWKS4E9EO4ZSUtFovJvXzeh2soYFvbWj6zqpvW5?=
 =?us-ascii?Q?a+ZaCvrMd/mV2Q3A6veLaHEI66KQwE/DZa2FUilydCkUvOBgwLMKGHiQn5GE?=
 =?us-ascii?Q?Av5FDgEZJDcis7V53ilDgXUm5KNGctrJjMMtnmK813QqQ6o4bmN8t9gfh2l/?=
 =?us-ascii?Q?SHVDMLLQqmraz6NwxDOGD1jTm81JUMz6VCLxlFETO+yXVocVZOnrES3gffpN?=
 =?us-ascii?Q?i9/O6xT1hcGrFaiV3DeAStVJGlyKgbIZaV1jehQ2pa+twcxC0PEaD/ltyjPv?=
 =?us-ascii?Q?do6gCDDp9fmoOaaX/0PMPCnel1vuolLw2tHGKTe/0E3CMpfk6CSCeVS6oFiF?=
 =?us-ascii?Q?08fcORdmQUTQPt1TpDjVpVjMa7d05nhd2ucan0GxCcTtD8GdZqyuPnPa+b5A?=
 =?us-ascii?Q?dTC/+OPbAKVNW2GLpXNYODoMle2FiXGwA7sCiVMpFfljziSBIh2OVL0yBFrh?=
 =?us-ascii?Q?i8KoKabe2z0IXa3EeBOVXSiR2U5ms3phQbvQtjyC2trZNTBq/+VCMY+QQisQ?=
 =?us-ascii?Q?OGM/GZpQXjC8cCZGA7IsKm/hS9YV9U8+hL4olNbAoCgbMH4EepvP1w0lbz7g?=
 =?us-ascii?Q?DsZYPtYb+3eQwnFSrni0wCl/NejNcSdNbnMBezMdg11BTWvzRBzXkZ7iONZZ?=
 =?us-ascii?Q?altRlP/XTA=3D=3D?=
X-OriginatorOrg: citrix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c62dd385-b71c-45be-2f8d-08df55aa7a10
X-MS-Exchange-CrossTenant-AuthSource: LVXPR03MB989161.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 04:11:19.4682
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 335836de-42ef-43a2-b145-348c2ee9ca5b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 8nrssou20K+e1ym+TCp0SvdHm7t5tu6tena2b/Ewq41r9231eCZNPheGCXLteGxwJ58DoIRsMLd6Z+tFwAEE7w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CO1PR03MB5827
X-purgate-ID: tlsNG-ef75cf/1796789483-36AD8AE4-300AD0F9/0/0
X-purgate-type: clean
X-purgate-size: 1510
X-Spam-Status: No, score=-9.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Chunjie Zhu <chunjie.zhu@citrix.com>

> +       syslog(LOG_INFO, "%.*s", (int)line->len, line->data);

1. The data comes from the guest and may contain NUL bytes.  With
   "%.*s" the message is cut at the first NUL, so a guest printing
   "a\0b\n" gives only "a" in syslog, while the log file keeps all of
   it.  Avoiding the cut here does not fully help either, because
   different syslog servers treat a NUL in a message differently
   (truncate it, drop it, or escape it), so what ends up in the logs
   would depend on the server.  Please replace NUL (and ideally other
   control characters, as --replace-escape does for ESC) with a
   printable character before calling syslog(), so that the result is
   the same everywhere, and say so in the commit message.

> +       if (!line->len)
> +               return;

2. Empty lines are dropped, so blank lines in the console output show
   up in the log file but not in syslog.  That may well be what you
   want, but the commit message does not mention it.

> +       line = calloc(1, sizeof(*line));
> +       if (line == NULL) {
> +               dolog(LOG_ERR, "Memory allocation failed");
> +               exit(ENOMEM);
> +       }

3. Stopping the whole daemon because the optional syslog buffer could
   not be allocated seems too harsh.  Returning NULL (no syslog for
   this console) would be safer.  If there is no system-level watchdog
   to wake it up and restart it, there will be a risk of log loss.


