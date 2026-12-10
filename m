Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2C5A606A31A
	for <xen-devel@archiver.kernel.org>; Thu, 10 Dec 2026 01:47:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=citrix.com header.i=@citrix.com header.a=rsa-sha256 header.s=selector1 header.b=T2GZlDZQ
Received: from list by lists.xenproject.org with outflank-mailman.1520626.1708314 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbTFD-0007VJ-PS; Thu, 10 Dec 2026 01:46:51 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1520626.1708314; Thu, 10 Dec 2026 01:46:51 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbTFD-0007VC-Ma; Thu, 10 Dec 2026 01:46:51 +0000
Received: by outflank-mailman (input) for mailman id 1520626;
 Thu, 10 Dec 2026 01:46:50 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Changlei.Li@citrix.com>) id 1xbTFC-0007V6-I0
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 01:46:50 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xbTFB-001l7G-V2
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 02:46:49 +0100
Received: from [10.42.69.6] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Changlei.Li@citrix.com>)
 id 6b1a044f-e002-0a2a0a5209dd-0a2a4506a306-18
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 02:46:49 +0100
Received: from [40.107.208.24]
 (helo=PH0PR06CU001.outbound.protection.outlook.com)
 by tlsNG-16d1c6.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Changlei.Li@citrix.com>)
 id 6b1a0488-195a-0a2a45060019-286bd018657b-3
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 02:46:49 +0100
Received: from LV4PPF5EFB6ADBA.namprd03.prod.outlook.com
 (2603:10b6:40f:fc02::20d) by SJ0PR03MB6675.namprd03.prod.outlook.com
 (2603:10b6:a03:38d::15) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Thu, 10 Dec
 2026 01:46:44 +0000
Received: from LV4PPF5EFB6ADBA.namprd03.prod.outlook.com
 ([fe80::2dbf:2a07:162a:e87]) by LV4PPF5EFB6ADBA.namprd03.prod.outlook.com
 ([fe80::2dbf:2a07:162a:e87%8]) with mapi id 15.21.0709.009; Thu, 10 Dec 2026
 01:46:44 +0000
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
 b=GQkEzR17UDCayNix6XrarbyVLXbHHF1WyL+Hy6jUr22yLlsrjIlPkB0iOHy7H6N0EndIu9FhV1vYX73WPguDmNAazyz6mkw8nHkTcW7S3C5BVZ387r52Hvx1PXgbT9MguLNrFpRSdgijnBVdEb4QvQx70IVtuZjs4GqDUh4YE1/+Wdm6H7dmikM6+rQBXXdqP2tEwKlSyXdq+XP/nQ5ZMzs+gSuKJeyV+skgImaljJ9b3t4ZFSORZvNgxhamV1kW7P2BFrrmGj8mnw2WF8R4P5c42ctntx49WuA4BJwxKeliFahc0K1Ixd882Z8DIVinPdHnxvMJ1CKkAUh+3qzhPw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=GRBUDErzeM2R/zhAwa74CkkfxaG/qve2Wp6T/jD9FPo=;
 b=H1+RpnGXFhoMIzSwa4Ri3yH06EkUNOSqm84TqA5lWfQx4J/1+3AX4y/2+fMblwFMW191JHti00KzQL0LaawdVI8DG77VD2xpt0WD3SOqL82JmbCosBNzLTn/C35u5yE8XYD+k13GmxxrEogD0QOkIy1xjpp7TgpbABwn/AsBKemsDTkQUYcMU8Lb83W1iWeUs/E8+JTfOEvMbaUkcoLqHqvgsiwvfxVHaPtFWK6xRwZWArjsASO6adR9yIzdOJOJpuTAra4gC0WdX2ONb4n9Oa/oX2jEN+eC/AehvEm/8oJQi0kPzkmLTSwgk9ZK4yda5qMZpDWWBcoAubeXJS4tcQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=citrix.com; dmarc=pass action=none header.from=citrix.com;
 dkim=pass header.d=citrix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=citrix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=GRBUDErzeM2R/zhAwa74CkkfxaG/qve2Wp6T/jD9FPo=;
 b=T2GZlDZQPh/1yiJrp0hrKbxeTWTTxb0hffVUDRBVBeWGfwGKAncuYJ23QrBhsit2WpuaiE2k6YyErlDtsDwIY6mBKh5xlfwLnnn/5ybVijAzSilveS1KwRGaiNqhTphWUqr8qfBMIRvoTpGZY7S0YZqopTCTPGr0hYHcKGSk8JA=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=citrix.com;
From: Changlei Li <changlei.li@citrix.com>
To: stephen.cheng@citrix.com
Cc: xen-devel@lists.xenproject.org,
	anthony.perard@vates.tech,
	andrew.cooper3@citrix.com,
	ross.lagerwall@citrix.com,
	oleksii.kurochko@gmail.com,
	community.manager@xenproject.org,
	chunjie.zhu@citrix.com,
	lin.liu01@citrix.com
Subject: Re: [XEN PATCH] tools/xenconsoled: add --syslog option
Date: Thu, 10 Dec 2026 09:46:26 +0800
Message-ID: <20261210014626.17302-1-changlei.li@citrix.com>
X-Mailer: git-send-email 2.52.0
In-Reply-To: <20261209104654.19065-1-stephen.cheng@citrix.com>
References: <20261209104654.19065-1-stephen.cheng@citrix.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI3PR03CA0003.apcprd03.prod.outlook.com
 (2603:1096:4:297::13) To LV4PPF5EFB6ADBA.namprd03.prod.outlook.com
 (2603:10b6:40f:fc02::20d)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV4PPF5EFB6ADBA:EE_|SJ0PR03MB6675:EE_
X-MS-Office365-Filtering-Correlation-Id: 34ac3b9c-22ad-4f3b-c6bf-08df565f71fd
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|11063799006|18002099003|22082099003|10067099003|56012099006|261028144727099003|261022075727099003|261102123227099003|261021121427099003|261022105027099003|261026121527099003|261026140227099003;
X-Microsoft-Antispam-Message-Info:
	O5U05GYddOSCMoXtoxVFCyx6rqgaEIaKTtBTH6EbsMXYMgz3buWVBEqBZXRr+KjCvFxQ3X19V7weJFDxGKcfvMIV1uvppapk8GuTVqmybhO3ZTZALoseHkc8qlbySujJtfryQHNrg/gPwn9DEmBaoEe6qYTHSFOYVIXaduJte0ufBi/8JHPEqfgdgrvKzu5TwC1TOoGFzg946kKr41ctm3UZDzVKDS0tDvvtMvzdktJ0XlrkRWV8twjdMvrnVKJYt46lSWoY9wxWOhOHwoZDHRk0/iUbklmBAIg/a7y5d5qsVwYBc6XnTg8eTjRoHgCHd8jUavI1hwtA5xzh3SHdW2uZfISjqsuGjRIiZcK/F+qMBYpU4LQmyOKWHEXAbC/dapwRFgZcHv9ZvddYcrYwxwrRBoyKob5NFOqy9EvTXESrVcspNpHt7kUKZNbOqaUzD44W278fo/Bh+aJYfNFLC/1DLrnZSi44nPDmTub1JrOE6fPN+FnUI31Fy7BgSNZ7adX8ukJWIO7WGiuvogZaqTX+70q62X7OIhS9nu7GjCKpi4OPWHml5/exJxaZvjBXK1s3U8H+DWh7oLIGHwBdP3N0z3kBkt2c4sabA3H/8Agm/no8qe0TMPjGUC9Hj9nSyE7fwVIHRpnxBKdxKs3oXzWiN4+hsc9Ix5u3k1toxls=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV4PPF5EFB6ADBA.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(11063799006)(18002099003)(22082099003)(10067099003)(56012099006)(261028144727099003)(261022075727099003)(261102123227099003)(261021121427099003)(261022105027099003)(261026121527099003)(261026140227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?rn7gcTI/wNMVQJ8YLRvR/DfWAlc9UY5eJ+ZooDtQrLS2HAcX3yCWdPvrLcZE?=
 =?us-ascii?Q?oUDR63PTeOBB721c3R3OvTZoPsDqepmAhXohAdZo2NeR9D+uvUNuRFSyrKw5?=
 =?us-ascii?Q?wkuw+KaaVaPtSsLpCNcnGcP83e+7ZjNmt36STQxRrY8ERGD/abQuOsJ5Wq1v?=
 =?us-ascii?Q?gnRHp0f/ybypAhcGSzG9REzxg+iyZXpsIY24Z3H3wQRjHEM9ReutbLCIrwnP?=
 =?us-ascii?Q?T8AhKDeqk3jm/cxFDruZBn/0SYNVOBESrlnFr2//v7kvTeUmh/1L8yl98Etv?=
 =?us-ascii?Q?IE0sMHkrNIUpUt0De9HZNhROuwN8SGaQxYXp2mFVHIsoB43ISkCvTa5mwC0V?=
 =?us-ascii?Q?3kdkirkPW94nLyqLplvnPgDuKvTooSG0dXS5DejQ9cwaKCbur60XX2Uf8LlS?=
 =?us-ascii?Q?/7mAq9qxWLuwM54omplO2RiP+m+2LtRpAInY7AY2PfHlEQsfwkltweYn4KxV?=
 =?us-ascii?Q?7hbv5YKMqRnG0h9Aq5Nx0lWTdBXItgePSij5KgfXJB+U2CwutMKntsZQPE3h?=
 =?us-ascii?Q?WCtJ3YFUgWtcJTy3qg0sv/APANV9S2V5dWbwnyx8iUhZQlH+MYrkIXLbptoX?=
 =?us-ascii?Q?Z9u2ChAdeCfwpA7BijmYzNJ2s0E+Ap/l12CTZmPuamS+EefB0Uks9kvdhb1V?=
 =?us-ascii?Q?HzI+RclBotNFnblrmAuaCDNfmN62dKNPpzAiYYbnidAsLad6i7aiJhvpoi4q?=
 =?us-ascii?Q?LaS8dxcqc166b/6nvkwkdpUAtGtZfCzIHnZi8JvxpNPhMJ61wLc8RrMDrfRR?=
 =?us-ascii?Q?LAomGFKgFqMOUcGuJ2COcXEDeo0zBWnyITutjsfd2yTqmCzq0FpOFFVGA+cp?=
 =?us-ascii?Q?rOzNdTaRNEnAZCG2wAgPxXo+a37o4RUnR+UwBqWikWXM2A74kLqbqD+t6VFI?=
 =?us-ascii?Q?iH5lMPG4amya8k9fjUsRSHGJCprDzEGShQTX9HEVjXDiESgY6lXgmJ4+kW/j?=
 =?us-ascii?Q?s3Wzgm51RtxTPyAHF0WEp/pusgpCS9ZFNo25biTbyEoxlElbW8LsR2vSUfBq?=
 =?us-ascii?Q?1fHEwPaGBgdPW0yFdaRxOKDH6UCsd0V/gs/9ce4mNX1tBw6d7NUiwl2JeKYm?=
 =?us-ascii?Q?zRN+5TuGWP9EeV9msrwKoOyoPll7FrfmaGoXF1287L4ZUkCGDrv/P/kSgdDd?=
 =?us-ascii?Q?j59YnKOPPiEmny0ztmvVS1FvUpytyCg3VcgcAzlUib+BXy4XrBUzfmfisQ6N?=
 =?us-ascii?Q?cfgtwtjfATMLu+6PHTe6S+D0HhzDMWm25Vl4mifQYXY/+DwrLpjTzja5P6xZ?=
 =?us-ascii?Q?LMrEQ6nycCKH4y7MwYWDNkzxCH3W3O7N/h396PA20LCY8i+u0e8VIj7DnC3Q?=
 =?us-ascii?Q?rAKSobzshO4TK5pR0RYgNkIHC3EEZGT7pnpG5ZQCEkMsxbfrnO6qZat6TQTU?=
 =?us-ascii?Q?TAFmupBvVUStbb0M91KWrZgVoKvH3pspJVBVMHqRzoZPfwRBMTejF29goWdO?=
 =?us-ascii?Q?7/pUruxrcB1Ex5hK0nqB1HEKnTJy+xWNxWXZz6v74ll5erJom1R3GoeQEEVw?=
 =?us-ascii?Q?01e97M60KV4u2Hnhg9ghV5S/yN0+989ndjcuSI4M3HU4Bod90bA2dXZMSte2?=
 =?us-ascii?Q?gDQnmNHNCJhFoMSBYuCgfwUM7VkmcokriW8g9jRVgXx1vyHhnvBU3R3zfsKy?=
 =?us-ascii?Q?JAISdCOYoNSzT06nfN+0ZRcNiJhGWqGpHU5P0mJlpVGEaKAnza7dIgNwCnLQ?=
 =?us-ascii?Q?bwrXMCNFW9cu/wE4HFGyacXZlb6qERlDL6heWPrq/l8flp+LM+X4btNl+raL?=
 =?us-ascii?Q?WYghrU5eTQ=3D=3D?=
X-OriginatorOrg: citrix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 34ac3b9c-22ad-4f3b-c6bf-08df565f71fd
X-MS-Exchange-CrossTenant-AuthSource: LV4PPF5EFB6ADBA.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 01:46:44.5353
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 335836de-42ef-43a2-b145-348c2ee9ca5b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: jNpzZgTu7aiFYpsUzMTH0he/8sp5H4mDaSJCJZFsMDJMViH/OieNHDxPcq0jr46/vpg1+HOl1FVwSdal7TowxQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR03MB6675
X-purgate-ID: tlsNG-16d1c6/1796867209-FEC7777B-F5D4C554/0/0
X-purgate-type: clean
X-purgate-size: 1281
X-Spam-Status: No, score=-9.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Stephen,

On Wed, Dec 09, 2026 at 06:46:54PM +0800, Stephen Cheng wrote:
> Correct me if I'm wrong, but from reading the code, xenconsoled is not
> fully single-threaded: libxenstore starts a reader thread when
> xs_watch() is called. On a running host I also see two threads:
>
>   # ls /proc/$(pidof xenconsoled)/task | wc -l
>   2
>
> The switch is still safe, as that thread does not log and all syslog()
> calls come from the main loop. Maybe say this instead, for example:
>
>   Only the main thread calls syslog(), so no other message can be
>   logged in between.
>
> Otherwise someone may later add logging in another thread and think
> it is fine because of this sentence.
>
> > +	/*
> > +	 * Own tag, no flags and own mask, restored afterwards; safe as we are
> > +	 * single-threaded. No LOG_CONS/LOG_PERROR: the line must not loop
> > +	 * back into the console ring or be duplicated on stderr.
> > +	 */
>
> Same here, maybe "safe as only the main thread logs".

You are right, thanks. I missed the libxenstore reader thread, so the
sentence and the comment are wrong. v2 will say "Only the main thread
calls syslog()" in the commit message and "safe as only the main
thread logs" in the comment.

Thanks for the review,
Changlei

