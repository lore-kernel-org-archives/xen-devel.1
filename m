Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAF01606A31A
	for <xen-devel@archiver.kernel.org>; Wed, 23 Dec 2026 03:26:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=citrix.com header.i=@citrix.com header.a=rsa-sha256 header.s=selector1 header.b=P8725GLm
Received: from list by lists.xenproject.org with outflank-mailman.1546046.1721134 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgCzf-00051B-SF; Wed, 23 Dec 2026 03:26:23 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1546046.1721134; Wed, 23 Dec 2026 03:26:23 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgCzf-000514-PU; Wed, 23 Dec 2026 03:26:23 +0000
Received: by outflank-mailman (input) for mailman id 1546046;
 Wed, 23 Dec 2026 03:26:22 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <chunjie.zhu@citrix.com>) id 1xgCze-00050y-7p
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 03:26:22 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xgCzd-009QSV-3I
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 04:26:21 +0100
Received: from [10.42.69.1] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <chunjie.zhu@citrix.com>)
 id 6b2b3f42-8faa-0a2a0a5109dd-0a2a4501b618-18
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 04:26:21 +0100
Received: from [52.101.56.32]
 (helo=BN1PR04CU002.outbound.protection.outlook.com)
 by tlsNG-d62444.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <chunjie.zhu@citrix.com>)
 id 6b2b3f5b-5bcc-0a2a45010019-346538206cfb-3
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 04:26:20 +0100
Received: from LVXPR03MB989161.namprd03.prod.outlook.com
 (2603:10b6:408:37e::6) by SJ0PR03MB6374.namprd03.prod.outlook.com
 (2603:10b6:a03:390::7) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Wed, 23 Dec
 2026 03:26:17 +0000
Received: from LVXPR03MB989161.namprd03.prod.outlook.com
 ([fe80::f728:f8a9:4e0c:d902]) by LVXPR03MB989161.namprd03.prod.outlook.com
 ([fe80::f728:f8a9:4e0c:d902%6]) with mapi id 15.21.0731.011; Wed, 23 Dec 2026
 03:26:17 +0000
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
 b=FQ28NHkXnsqbZEDIOfnMjgAYijrmOuqt5M645ZEn16dQjZYPUEOku0XV7leizEd5MPKQXendl4p6hr3xFdWTXKhfN5PIqa9UMjUbVJqw2yeCtyFADC1q/PnbfZFGJ42N/rfdBeqWHS7E0jIoQz+pwExDZp7U2YWqKxficzgW5HOb1c25YfVHXe9lSAboEZWaBgiJHkOi3nLwkSPuOyV/BubMImUwUVEDRQRfnuHHglhG3/VIpsgCVffUA/MJHWv/mEis7tO5BF1RAJ7Y6CsKVr0fOG3qciv/YF/OT+FD5JBx5L5k9/acwevsNyQ9a91P/8FH8qayXjNTefb8Pp95pw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=H5DiAWC5kyea1M4a7plWE9kEvEYED+hyL0bB+lB0ZoU=;
 b=sYzrbWWxmK5v9kjLNlrEGo2oprUP3oTohU4kxaLkP4tLa5BNY2NP9swNskQOu10tr1s/ng7mwGPYjXbwUILrj8PfTEU4MhAQWtSPDnvLPH7tbB5EAYiO7E4BDd76hqmLhQsuGZZsf1q0tgDKKw92KjHEjmItCS9WH/+dMtF5Q+EZfZXdtPXg6e8Z2VctDbJ0SzqPE0h71TE9S5sipbAxWYPN3OJ7X369ko0OyDtLRoWBARh8AZB0grA9emVWYYn3oLzlL79b5+zd/w1lAhcq6qr1qwoV3eXXLDCYrdOTz23lmDg1eUC0R6Lud0SJs0hQ/ZQou/tMTpWKWssO8rEJrg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=citrix.com; dmarc=pass action=none header.from=citrix.com;
 dkim=pass header.d=citrix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=citrix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=H5DiAWC5kyea1M4a7plWE9kEvEYED+hyL0bB+lB0ZoU=;
 b=P8725GLmreU5t8bXyU3kXWRRwnq8mpNvn8NZ9yeIZUFB6UUrW6F+l0Z8KIfLaOJsTaL3NZsENRf9KcO+6dy3uq+c0qBRNfGggQiOuZJT1O299BCiWTRQLwkt785ApoHgj43wjL+Sxyd6T/+RmNdW1D/oVYl7GH0CVkyV4v6WNmw=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=citrix.com;
From: chunjie.zhu@citrix.com
To: Shawn Shao <shawnq1@163.com>
Cc: Chunjie Zhu <chunjie.zhu@citrix.com>,
	netdev@vger.kernel.org,
	Xuanqiang Luo <luoxuanqiang@kylinos.cn>,
	Wei Liu <wei.liu@kernel.org>,
	Paul Durrant <paul@xen.org>,
	xen-devel@lists.xenproject.org,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>
Subject: Re: [PATCH net v2 1/2] net: bound IPv6 checksum extension-header walks
Date: Wed, 23 Dec 2026 11:26:08 +0800
Message-Id: <20261223032608.121059-1-chunjie.zhu@citrix.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261222111553.216693-2-shawnq1@163.com>
References: <20261222111553.216693-1-shawnq1@163.com> <20261222111553.216693-2-shawnq1@163.com>
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain
X-ClientProxiedBy: MI3PEPF00008BFE.ITAP293.PROD.OUTLOOK.COM
 (2603:10a6:298:1::469) To LVXPR03MB989161.namprd03.prod.outlook.com
 (2603:10b6:408:37e::6)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LVXPR03MB989161:EE_|SJ0PR03MB6374:EE_
X-MS-Office365-Filtering-Correlation-Id: ef097263-cd7b-4bce-431c-08df60a4812e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|376014|7416014|366016|1800799024|10067099003|4143699003|261026121527099003|56012099006|11063799006|18002099003|22082099003;
X-Microsoft-Antispam-Message-Info:
	4REqstjsklcuhZRaIOiaX+t9WJ3mW/N3z93j7j8YvZg9fe26w0nfykUx8kDVQ2B9qnH2cE270G9mm2tXPO2lX5qOpx+y1290bchHj2hJn4i8yJ9KjBbztjvwPcS0074W44mOK1eK9qGriHEZXRw3TUaTUKYsFODoUAV7pRlgXnun7q8XeCm4kWjt35iaTSvYouUtPb3U8d3hPIklDYeEeiRCQ8CEFOY//q75I9LYlf1lrgoZsQ50skLzfckmA41wYrSmrfedm6QBoCu03vJgfGNv0BLN3tDEQ1eZAc1w7nfi28Iy7LAQiCuPaFIc09WeYIgk0hoqVKHznFZmqO9f4A5ijdTIjzV3w1NF6qtgKpl2JHO5XwL64wQaHslu3MJYumqfnzNngq6t40JoIoRu0jS4mmnm5vFiq56cY6QRkAD9nUrUWpOQwVIwnQ1WdWHed635hLA3c/810O3wdkX/cesdAtma/fpJXOcKe4gDLf5i9qA1BVBBcMXzaPZrwpSI85b4+a7j92mo2Cm73vdo0CBHRjr5jxpul+Ng7Z8rZCXr0S0GGTF0RipwIXoNcG/b3/BBxVY0BZ8ERjoCDyCJaNsatU8nzwBot6FIVSveIU2sVRiMp1v1onyBPbLtG966Xre0Z6HA+oVyB9wYdtO5gC9Aoh+293HNaedaB+cWn1w=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LVXPR03MB989161.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(376014)(7416014)(366016)(1800799024)(10067099003)(4143699003)(261026121527099003)(56012099006)(11063799006)(18002099003)(22082099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?SJEyjsSCEhvo+zPQe35qLLJT5ST5Rnf4d9UiHw7Z6Na6+bd41eiEs+GlBa4c?=
 =?us-ascii?Q?6N48fTlnjuCtq4f/jSFcDciVTkG+bF1Vxzq53agC+at/c+BzL9+gZiwwhRRc?=
 =?us-ascii?Q?fl7dNgpPJqAKp0TUSklaM0zlY8dAcZKa0dPAOZ3nC5TWU5AbDVrSAJafp9rF?=
 =?us-ascii?Q?bXNfb035BxweRZXq9XXzG6p+wAnaAX+8We6jG4FPZfHh9lq48yTtBqYxhtrm?=
 =?us-ascii?Q?ybGybJkpyyzKkzdmH2WD9XJqwqhhGieT3lL9C9mf4OjTtuRnUAIhEhxqgg1h?=
 =?us-ascii?Q?mzhGJPNKNKjtt4KzGIp1gwtez0r6bFdE77Yqb/Ih+8pami5Sz5xBlE0ulyrO?=
 =?us-ascii?Q?DMhQSPgEwQrIF5+78pokLytzBxlemhEot429QSnV3dCc/gWbpdBAF8CCQSWe?=
 =?us-ascii?Q?Lij8FlvUFbZsW+aHQkjMwSKRfNl/9396lmbD+pTsMRG97SXiDr5A+505RAPN?=
 =?us-ascii?Q?1TaovlzwcNpmM8J61Qt435wYV+VTKpecOgJXpkj6w+QOo/QrxfhotifcGf8K?=
 =?us-ascii?Q?zX1zfPD9P6V6EPoiSVxGd4Z7gaX7wdSaIyDh7cl6C7GgmrlugkSIkK7xT+kA?=
 =?us-ascii?Q?06mkjUk73zHh/QRr8XTFz2MNe9Jif2zzDwOu99+TISYyhBAj0tvgKQAAgt1O?=
 =?us-ascii?Q?8EKxUDjNTW62lbVdxJ/nAQY7DO6xa1RteL/TR1rP8HgQ4aaS/oCWLt/IBG3D?=
 =?us-ascii?Q?8St1H0BH7PDOaPb2c4D5AVNBMoIHIlOnipCBwqFR83v+Rk2jl6kN72hm5Pu/?=
 =?us-ascii?Q?/SON1NtgHjfg2KdmQyqnih8YTy6/msz9aJJIB7Y1T3GO/w61z/ntZNkz6lEc?=
 =?us-ascii?Q?tpQ1CXot/pcPhyP9c2o1Tce+dY4vGk41L/9Y8iJuNoladjCCipT+A6h7TLdS?=
 =?us-ascii?Q?4a4zVuqHXJS9t7JIdLfToVW6qG73uY6D5Zhr1prLmv99VRN2M35VqRDK6+Pi?=
 =?us-ascii?Q?Fp3lQN4c7n6xgcD1Ho6OcANJsgOoj9uE0BkdNYwwW9km5hjKaMGqBIcYyrzG?=
 =?us-ascii?Q?4dSb7s9pBoelBr81b8N4raN/gWmOF9HRIPs0QLB/RgSZrg9OVXLGvp+JDTM9?=
 =?us-ascii?Q?eK8RDT1BiHBZzxD9aCjZO+XrDuJzCOb+V29q6oon0uYso59KL32REnZQ91z1?=
 =?us-ascii?Q?cAS2LbTSbRA5K5CaFNEQRzP2RCMh3j8M+K+5wTbnOrGq+4RYjFdCxphcCshy?=
 =?us-ascii?Q?DsxV08FUY4gnh7qbRIj4KfjE8jT0WSEHC5HyiKUPAT9jB68vv1hM2tIOPKaA?=
 =?us-ascii?Q?BUEsdm5OBJsQcdTeLxDJ/rTqcFoAsLUGwksoAA9dvOwFyMQq+/xKrMjEn+WE?=
 =?us-ascii?Q?Nx6W60Ox+tu8P+g7zgLnuVr3YCwbh9V0WWs5oPqNxlDY3U0rXWsuuo4iRtlx?=
 =?us-ascii?Q?1+hx+Cn3/Myy2frhh+9+aP4KT7R3fq6JvSABHWD0n23GrulGP6T6NLzHTjfi?=
 =?us-ascii?Q?ZRrrVYL7oZ2zl4xtBrxMy0lVTS5OEzvRcOOyFGCNA7KR0GfThshWYyJbI1gB?=
 =?us-ascii?Q?p34zRa0Ps0Tv0sPzI8Jv1Y09XVkWEmS5gI91WA2oZC8p9//BkA6CxixwyLKJ?=
 =?us-ascii?Q?h6Pfw4oEZn9dv6Aza2wrrL7JTKR1EP++kYgpxXc8N89rceGGmFVgY3+ihUIg?=
 =?us-ascii?Q?cO7VpUeSCg9eiKY8+H5mf82j3GL9q5lLQ4IPH7/fQ17q/291/0cVeKfSpJPL?=
 =?us-ascii?Q?f2v6KnhXPZR+nFBPsRBYR5YNdo8xm6je4sV4Bl/0xEDz1Aa1KGKHtdReipQf?=
 =?us-ascii?Q?chpeZiDvcQ=3D=3D?=
X-OriginatorOrg: citrix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ef097263-cd7b-4bce-431c-08df60a4812e
X-MS-Exchange-CrossTenant-AuthSource: LVXPR03MB989161.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 03:26:17.0477
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 335836de-42ef-43a2-b145-348c2ee9ca5b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: GUWeBMcORoMegw6rgHYMTdqsW6Mwq1enBk3XoojJOfK0KRV6Bl0i88C+JnO/GMdjXVEdSJ2oIYVitDoBCCSJ2Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR03MB6374
X-purgate-ID: tlsNG-d62444/1797996381-4F94F5FD-D7D91A0B/0/0
X-purgate-type: clean
X-purgate-size: 563
X-Spam-Status: No, score=-15.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Chunjie Zhu <chunjie.zhu@citrix.com>=0D

On Tue, Dec 22, 2026 at 11:15:53AM +0000, Shawn Shao wrote:=0D
> @@ -6161,6 +6163,8 @@ static int skb_checksum_setup_ipv6(struct sk_buff *=
skb, bool recalculate)=0D
>  			done =3D true;=0D
>  			break;=0D
>  		}=0D
> +		if (done || unlikely(exthdr_cnt++ >=3D IP6_MAX_EXT_HDRS_CNT))=0D
> +			break;=0D
>  	}=0D
=0D
Nit: "done ||" is not needed. When done is true the while loop ends=0D
anyway, so=0D
=0D
	if (unlikely(exthdr_cnt++ >=3D IP6_MAX_EXT_HDRS_CNT))=0D
		break;=0D
=0D
is enough.=0D
=0D

