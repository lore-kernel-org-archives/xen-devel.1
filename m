Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E978606A31A
	for <xen-devel@archiver.kernel.org>; Tue, 22 Dec 2026 22:48:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=V1c+kDEs
Received: from list by lists.xenproject.org with outflank-mailman.1545592.1720584 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xg8eC-00044u-Om; Tue, 22 Dec 2026 22:47:56 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1545592.1720584; Tue, 22 Dec 2026 22:47:56 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xg8eC-00044n-KZ; Tue, 22 Dec 2026 22:47:56 +0000
Received: by outflank-mailman (input) for mailman id 1545592;
 Tue, 22 Dec 2026 22:47:55 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Jason.Andryuk@amd.com>) id 1xg8eB-00044c-1u
 for xen-devel@lists.xenproject.org; Tue, 22 Dec 2026 22:47:55 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xg8eA-008eau-2s
 for xen-devel@lists.xenproject.org; Tue, 22 Dec 2026 23:47:54 +0100
Received: from [10.42.69.7] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Jason.Andryuk@amd.com>)
 id 6b2afe15-bab6-0a2a0a5309dd-0a2a4507c5b6-4
 for <xen-devel@lists.xenproject.org>; Tue, 22 Dec 2026 23:47:53 +0100
Received: from [40.93.194.33]
 (helo=SN4PR0501CU005.outbound.protection.outlook.com)
 by tlsNG-ef75cf.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Jason.Andryuk@amd.com>)
 id 6b2afe17-b4ea-0a2a45070019-285dc221cca7-3
 for <xen-devel@lists.xenproject.org>; Tue, 22 Dec 2026 23:47:53 +0100
Received: from PH7PR17CA0024.namprd17.prod.outlook.com (2603:10b6:510:324::21)
 by EA3PR12MB178636.namprd12.prod.outlook.com (2603:10b6:303:308::22)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Tue, 22 Dec
 2026 22:47:48 +0000
Received: from PH1PEPF00062F32.namprd03.prod.outlook.com
 (2603:10b6:510:324:cafe::9e) by PH7PR17CA0024.outlook.office365.com
 (2603:10b6:510:324::21) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.13 via Frontend Transport; Tue,
 22 Dec 2026 22:47:48 +0000
Received: from satlexmb10.amd.com (165.204.84.17) by
 PH1PEPF00062F32.mail.protection.outlook.com (10.167.243.139) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.13 via Frontend Transport; Tue, 22 Dec 2026 22:47:48 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 22 Dec
 2026 16:47:47 -0600
Received: from [192.168.19.2] (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Tue, 22 Dec 2026 16:47:46 -0600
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
 b=V9//Z+HPs5k3pSDLHJ/UWq3nihsUQd/2I8pjAxLWuQ0T4iO14btfaI3wIIUco1mWhuxjKOxU4Vpeq5SC82m0V7EQc13Ap2zBEa+j+AeXkGKyXMSGUo9pcNCyXAP3dHPfrq23t+tdytq3mtLqYtAeu/gJN73COZm7SGpfTgEbIFDTXtDrjsP4Sa6mNlroSB8d4lsMwgcU6tlYKpM4M26NzNYVqmeprw/oCapd7X2TUzG2QkV7kxFjNTJjisV2RhAHvXJepNJzobT3uCSxJbVCjqpWVLQYUmLNPH81gTMViq5keu39NAtObS+AZqX2RpTfLGFNVQhSrpYPRdbLK48ImA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=l4Fh56WYsRstq3f91W3ZFXxoIcaOC5U4ZnMsgDJFmtA=;
 b=awR2rYLrbgdSA015q6ZEVeVhM9Mvq8+xtozlFWGoPX/J9N5nAlV5cD0uTX2Mu5KlTvxWtADjBnNyDURHvetwqRrqbRKZ0kSqFCmoYlxlOjv9AKIwkawd5SVsx+r8Y+KMz0vtYO08i/kEhaXvzlUurw9Sez5LSm0tJPWMlSDVOZnORDZiftJJQpy+42TzqUjXxrjTbnlQPXGm3gTh+kmn6V2dpvWD2E9uI+JpL5QTDRc19vuQo7dOqcQyVHxrHz63w7M8xgHJib8utvUPn3B50fU5Jq0iQeSJOEZhjN6mtPDOfxs0KQouE2osUjHtH4ZXP2sXjGTDnNeQs2JkYe55pw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=vates.tech smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=l4Fh56WYsRstq3f91W3ZFXxoIcaOC5U4ZnMsgDJFmtA=;
 b=V1c+kDEsZLq7vhgR6x1aDdWGvxNzdKcM2rvR+a82B/0SqNl/vzfUzUvYrywbI1FA9C0kwjAneajkIIefgK8SJ/2x6x7yGINnGRPuh5zld7LWuauOVxOQrJ+sJwDouYreVijLXY3uDSPOpawXIOh6hNia3DCn+OUn9LaOqEFH20o=
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Message-ID: <dc50700b-0d4b-43d0-962b-02e6b36a6984@amd.com>
Date: Tue, 22 Dec 2026 16:48:01 -0500
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] tools/xl: Don't wait 1 second with "xl create -c"
To: Teddy Astie <teddy.astie@vates.tech>, <xen-devel@lists.xenproject.org>
CC: Anthony PERARD <anthony.perard@vates.tech>, Andrew Cooper
	<andrew.cooper3@citrix.com>
References: <1797593552.8631fc262581453bbf619ec5b2062170.1a288ecd81c000ddb7@vates.tech>
Content-Language: en-US
From: Jason Andryuk <jason.andryuk@amd.com>
In-Reply-To: <1797593552.8631fc262581453bbf619ec5b2062170.1a288ecd81c000ddb7@vates.tech>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 7bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH1PEPF00062F32:EE_|EA3PR12MB178636:EE_
X-MS-Office365-Filtering-Correlation-Id: a95bf1c1-cb55-4974-b10e-08df607d9a12
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|376014|82310400026|1800799024|36860700016|56012099006|261021121427099003|10067099003|261021123027099003|11063799006|261028144727099003|261022075727099003|261026140227099003|261022105027099003|261102123227099003|261026121527099003|5023799004|6133799003|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info:
	DBUZHVLMajvmYZIvrDLYV1eH/XJM4vW59Cf4wu+ycE+Rjr4LFD47nihxsq0fBDKdsjiSYTc45lYU7ecZp6eY0fTQ5xMKU2Ey9hDb+l2NRjAvcmK4IIO7xV5Zp8shCSJD5bBDJMYlfWmZFN4h5h9bjaMbyWRU7sx2wVdugRrwdQLhIjiYgKCGBxO7js5E6vhsoqkwoTc1i7K34sLQJJwB3v3Xrqkkjbj/3siDSX9e9vdme4Yj7aEl68477XtzIpMQuuJ+hqxzkG+vFNs+TvVofeumQLgxm14Tf63Fm4Vl+JhOlTgMvUFCmojtg+cvCsXW4qzZ14vrMHdCVKbRK3BR7ba2M1WHCwGI6tFeA2NH1vjSIOlO0R3jaZujNmROp39DXOyTs/g5p/fFAD34PJh+xFviaTU4Haf1kBTg1Qnl2n3Nt2h8qrp7g0Ig6nNR12uXlja8v5BmQoYtPYSfgWWJugNfneaXk3HorbUazRe4mHynz42TPqhQS+2N+2d20VYjUmdQXqrBhCG7N0BUdFL6eKPDklYXSHReI0WF18PRRWWHb/KrsryUFpm24YRzu4aYwmzl3//NScdNXFVyg5SYAeLaalAbDp3hnPYLptmWVVj6xAD2ZQu+5p+4EkEzfNmkVqNKIsnByZ6X5mVZklBpfHIqytg3bpdUHWtu69q+qnup7cezEbeJ2Wi0IdQI3P65Ks01+xytoG+m51PqaeHjgg==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb10.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(376014)(82310400026)(1800799024)(36860700016)(56012099006)(261021121427099003)(10067099003)(261021123027099003)(11063799006)(261028144727099003)(261022075727099003)(261026140227099003)(261022105027099003)(261102123227099003)(261026121527099003)(5023799004)(6133799003)(22082099003)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	sahYk65pS3uUUR6+/kqgsK0veAGb8VkxI76q1HAe1HJBho8cb5rSoi/nprAnttXqZeLCWq3Fid73Ju83SN0eUhiqju0VX2dudDVHXF/06bkgJvMDIf32+xBtKcLkShaq0Aff6RjymJb792DBhYaQweundafsOfHN5PSLHHJwGmnLxXYRyytU86HI1nPUfvFwplswBjy3IpS/J9Id9PWqXtrNoOYi+7WHFoF9A30iZ+08su3aIPMwu5NRqEYW/Mm8ite/Zav0nhqkeHAyb/Zee23tqsyRhkBbz40bctPZwhk91ZlT/rqP76vzTH6Hnzsfnj3bTjCJPEVUiJPBKqOALkggSA5Fc5AUZWhBjNoAe1i5U8ULt/RDP7tPEq/tyPdftHb7bzfA1Hp1wiULNMSvx/B8L3n1XRVYTabKSncsIGB0ZMagX6EU+TzMlJ4WHRq1
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 22:47:48.0876
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: a95bf1c1-cb55-4974-b10e-08df607d9a12
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	PH1PEPF00062F32.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: EA3PR12MB178636
X-purgate-ID: tlsNG-ef75cf/1797979673-A4AC8AE4-FB6274AE/0/0
X-purgate-type: clean
X-purgate-size: 837
X-Spam-Status: No, score=-13.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-18 06:31, Teddy Astie wrote:
> This sleep(1) was a hack meant to deal with cases when xenconsoled
> wasn't ready yet, however we're already using another mecanism to wait
> for the console to get ready since 373f99d2eaf
> ("tools/console: introduce --start-notify-fd option for console client").
> 
> Drop this sleep(1) to reduce the delay to get the console, this effectively
> makes guest started using `xl create -c` boot 1s faster (which can be very
> significant on systems capable of launching guests in <1s).
> 
> Fixes: 731df78226 ("libxl: libxl_{primary_,}console_exec now take notify_fd argument")
> Fixes: e01988a3a3 ("xl: do not continue in the child and exec xenconsole in the parent").
> Signed-off-by: Teddy Astie <teddy.astie@vates.tech>
> ---
Reviewed-by: Jason Andryuk <jason.andryuk@amd.com>

