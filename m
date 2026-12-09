Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CC03606A686
	for <xen-devel@archiver.kernel.org>; Wed,  9 Dec 2026 05:59:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=citrix.com header.i=@citrix.com header.a=rsa-sha256 header.s=selector1 header.b=VhzEfmkq
Received: from list by lists.xenproject.org with outflank-mailman.1518943.1707479 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbAhO-0000jV-Bh; Wed, 09 Dec 2026 05:58:42 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1518943.1707479; Wed, 09 Dec 2026 05:58:42 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbAhO-0000jO-92; Wed, 09 Dec 2026 05:58:42 +0000
Received: by outflank-mailman (input) for mailman id 1518943;
 Wed, 09 Dec 2026 05:58:41 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Changlei.Li@citrix.com>) id 1xbAhN-0000jI-1U
 for xen-devel@lists.xenproject.org; Wed, 09 Dec 2026 05:58:41 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xbAhL-00FbXd-Pq
 for xen-devel@lists.xenproject.org; Wed, 09 Dec 2026 06:58:39 +0100
Received: from [10.42.69.3] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Changlei.Li@citrix.com>)
 id 6b18eddb-e002-0a2a0a5209dd-0a2a4503b968-36
 for <xen-devel@lists.xenproject.org>; Wed, 09 Dec 2026 06:58:39 +0100
Received: from [40.107.209.16]
 (helo=PH8PR06CU001.outbound.protection.outlook.com)
 by tlsNG-33051d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Changlei.Li@citrix.com>)
 id 6b18ee0e-fae8-0a2a45030019-286bd1108a63-3
 for <xen-devel@lists.xenproject.org>; Wed, 09 Dec 2026 06:58:39 +0100
Received: from EA8PPF610E1C9D5.namprd03.prod.outlook.com
 (2603:10b6:30f:fff5::84e) by SJ0PR03MB998616.namprd03.prod.outlook.com
 (2603:10b6:a03:404::20) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 9 Dec 2026
 05:58:35 +0000
Received: from EA8PPF610E1C9D5.namprd03.prod.outlook.com
 ([fe80::aa6f:b0ba:8f43:223a]) by EA8PPF610E1C9D5.namprd03.prod.outlook.com
 ([fe80::aa6f:b0ba:8f43:223a%4]) with mapi id 15.21.0688.009; Wed, 9 Dec 2026
 05:58:35 +0000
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
 b=l6dNeStIlIhUZPxl9pXInUg4FG1CL/6c/SGwIEHRdeXwOF5pNf3mQN4SGWlBjtZZaMN1X/6z1gr7PEvgk1spBhMsKWea2IjaMMpKNNso1e/QJQV/jcLfbdbCotOaAc0i4sDR2xksNY+lwzMDJqMrLXMHe/+k5KUvGw9VpEGKshGdfmgTvow2/EDh3QpUWVZONXTV/GnLhhchSnH8Gvg/7tngBWfON81n84bD7vEHGZjT/dAlr8at/zBISf7Oe+I1BCNU2lwPp+mdxo1sCvVImz6C4A6O9D3wyaqHJr0WQ+GHBFXPRnE/JFBjyHf2HZGa/F1/eJpgMCvoHCE2NeDVGQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=MSlNdxeP5egQ8WJMO1S97xPbZitFZ5X1weBDZgauZzI=;
 b=jbZ2iShRCAWTTU/nbJMQ19/wIomMeF4D4qyT0uI6ofgrY2TKzGbQfeaeNz4aDc7h7oj7GZ9nTFWElyYeBcqtalKMLnpyxD3EYz6BiqHKaHnth88Zrk4kpOlziVqe/tLK+35n6oS8AKvTXiJ1zFm8AT4IgWRRO7MpYvfae3G8CyKVYXCsvwnduiXNOBRKzvbB4Y+MA9l4fSHAYCInTrrpi50WWsqthSfjUOmOvybDfjb5YyeoOD+cx06eMOJk7nbhoaGROJodvwz24YTQGlnE4qktX0EGi74ClWb4hlGM0NZxss3+M8l5lVO7WDWBmKAgHKxjoHOFJFA6Xmmu9/jO4A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=citrix.com; dmarc=pass action=none header.from=citrix.com;
 dkim=pass header.d=citrix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=citrix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=MSlNdxeP5egQ8WJMO1S97xPbZitFZ5X1weBDZgauZzI=;
 b=VhzEfmkqg66QLD2KOOhRSe3E6zpePQVr/H4b4obEmfixe+5Vh+/cVx5YkztXAAlBVQFJFxGOWGPnLJoFOm3r7pRZybBSIkY2eW0IGHCzdkvICr06FEI93kXguVaGjrRnzzN7wNzssaEXgPwguRNd3mKwQMzWJ9dECZxQDwdAfYU=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=citrix.com;
From: Changlei Li <changlei.li@citrix.com>
To: chunjie.zhu@citrix.com,
	xen-devel@lists.xenproject.org
Cc: anthony.perard@vates.tech,
	andrew.cooper3@citrix.com,
	ross.lagerwall@citrix.com,
	oleksii.kurochko@gmail.com,
	community.manager@xenproject.org,
	stephen.cheng@citrix.com,
	lin.liu01@citrix.com
Subject: Re: [XEN PATCH] tools/xenconsoled: add --syslog option
Date: Wed,  9 Dec 2026 13:57:39 +0800
Message-ID: <20261209055739.176762-1-changlei.li@citrix.com>
X-Mailer: git-send-email 2.52.0
In-Reply-To: <20261209041110.412202-1-chunjie.zhu@citrix.com>
References: <20261209041110.412202-1-chunjie.zhu@citrix.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: MI1PEPF000015DA.ITAP293.PROD.OUTLOOK.COM
 (2603:10a6:298:1::613) To EA8PPF610E1C9D5.namprd03.prod.outlook.com
 (2603:10b6:30f:fff5::84e)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: EA8PPF610E1C9D5:EE_|SJ0PR03MB998616:EE_
X-MS-Office365-Filtering-Correlation-Id: 8efb40de-2869-4b0e-4b78-08df55b9761f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|18002099003|22082099003|10067099003|261021121427099003|261026140227099003|261022105027099003|261026121527099003|261102123227099003|261028144727099003|11063799006|56012099006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info:
	HshVwu39zSEVB14tYvN+J0Ss87CazORN6CzfhkVPHLxefm0DWRHlvVDQBriBXCC9I9o7HTbaPHOK8+ThvbcgSYWclHKik8BeSmH6Qf8gUqp4exkoEgifPL+pzAUXKGMEd2Y1kko6KPCDNh/hivfZ5zr9Q/tYxPKY3q3kZvHMnXbC1+7h8betbkKLINP5oSj1C797Rwn+xeM3W5Hu9nMLWhg3N+KbkmFXbGqkuO/crq6xgNNzkJuWyd5jbMTnkBLw4aBRPAGtiwt9JeYgAnoqxHDL1bi7eK/OGHTiNPa5t0Zq3k2sXF1jjLiTvHKDVfP/ROGmYPJh1Vhi5eOiD5W5WFqaQZj1LDBh1bBf/Yed6b40IjXXzJoPDXpxLiUYEBc7zU1Ib1QJEYglGIhnh7YS4hwQaEfkXsEdeLf6SilBThewMo0o3uEm1yuuZY4UXZCNi21OrZM5zEmz8TC4VYtRl56UjNFjXE2vV4kGgBNGey7oRbNhrKlvLCL/T6A1sZA4aL8KGP2PgHRYHSrLUBsGpL7ddDeUuBREuoRwwohEdOs7qNp94DPrI+RNQFBB/cPNXuDOMNaQVeGTnsxTpkPQ753jOGxVgYT9mKgQDJNUqZezK8k7RxVMae1t5RMoLZtEtEc9XjhmUT8Qe6/P+wq7MJbkghSmCRorlylnaXvlRtA=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:EA8PPF610E1C9D5.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(18002099003)(22082099003)(10067099003)(261021121427099003)(261026140227099003)(261022105027099003)(261026121527099003)(261102123227099003)(261028144727099003)(11063799006)(56012099006)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?h3hZsI4TpHtkTdxyGXwmfeVNM9KGbOzy2fWP5LKh6KsXAfLzoBjZmleB6Gdn?=
 =?us-ascii?Q?JGVR7atSSZA13sRJByvLQ8kRbLgipiAYO6Cl6nCO/qlI6nQP4bPIVnzSQeMk?=
 =?us-ascii?Q?L5mAqEzU0VmDI7serCi9dHKVVpGJjQt7T+VtQJw/uEiwECJ9QH5E78z0Z8q1?=
 =?us-ascii?Q?8Znat2Y2obb0oMXLYbeKllgZhft+JryO4bpxeIxjzuBp6tQ+6xOz57aSQeXV?=
 =?us-ascii?Q?R0/qag+yAsvm+fgxTxugOveDiBS6sRktdAHZ/w2oA7a21Dg/6IyEp2QXp2MS?=
 =?us-ascii?Q?vFNP1H03x9G2YDwaLlReK678sMwR4K6LteMFWZgq+5BQEXYQqKwLDXHz+o/M?=
 =?us-ascii?Q?G4w7hcQ1xlndUAK/7839jgSRc9R+ShJl6FEvEx7miPQP9/fPUusW0TDiXzi3?=
 =?us-ascii?Q?P/76ta25kZBt7+mYLCRdDNi1Mekg62bK3ZZR101FrtWnJH0VG2S4G++Uiz54?=
 =?us-ascii?Q?yPR8RsbJYDWRW3vpz5AP/pf3BABuvKSsdI01N/9H0YieGJ/ucZjV1nd+WbNL?=
 =?us-ascii?Q?K63vJN7mZxQOk5DQrhOlwZJEZYqocUfnQM8KlTGSwmL6GAtWyzRAPnAGwpez?=
 =?us-ascii?Q?pnjUhfE9fPXKwQikbSAFTEw3PrOwqhgg2iitzzYynWGSTuFf19eanO5y/RUZ?=
 =?us-ascii?Q?ZIpWUmdpf+6Qy1TNbfwOx/wIAHslFi+thiQdqK07Q9Wnm3ikmJsQrW41Zlsm?=
 =?us-ascii?Q?t2aPEZytH2NrMcPZhTuA7NNWYlDqj09uAnJX6Jp0eNUbGzR4xj30VkXKomEE?=
 =?us-ascii?Q?/z7WGiimO7VlaadDljsFb+NJ0Xu9cJw6gEav6QV4EngVQoeQ4x+gZNynUAOr?=
 =?us-ascii?Q?z9WZtzv3t/xZpCUpBPsqYwrBwsfrdXCw++cLDfX6SPjmjZKY/Jp8u0upDhD2?=
 =?us-ascii?Q?QF9+8mb0HQTH85k5/PyBF0VT8ex1BIXS3R6WU72TaWyvpBaesqQ1VZxDBFCe?=
 =?us-ascii?Q?QN3oNCSJutcyRKU15fpYPYaar9Mk29nm5i7cl8pkxQevOih/Qovqa9wBk/91?=
 =?us-ascii?Q?utVOK2jfAlcoJ5Yh2Htho4J0NpeMbjsMBLtjyXfgO2Xw6ReODFLruCFE66Ym?=
 =?us-ascii?Q?xIiRJyeU4i+6v4mw8EGXgIb4Zus/UpJ34JQbPd3owRKo89LKPIQtAYybBFrl?=
 =?us-ascii?Q?Gop9/ccMLlJU/auq6Ym12bM6X4vC3KWjZzna92WPrK9WdcdNrTEXGl/fCQaU?=
 =?us-ascii?Q?WFc61fKmFOzCX4JLMl2VAd80ACsKPl/wn2hQzPt4QN2wDjt4iqe86dV+zIux?=
 =?us-ascii?Q?jGyjDsTeZMjiuCdC38vjVWx5b7eZSDn3f8ZgKp28lc559ZJf/ohdESNg+NIT?=
 =?us-ascii?Q?D85xV1kFzoX++jAzcpRpTWNTzV/MRgsN0b3Ogm+edZFcPfQCy2DNnw1gfb0r?=
 =?us-ascii?Q?MG1XxrIs/zkEt9VdszC9X89KSJTPXG5qw2mgPLYDSkk2NZlSXzv8vGOlC+R4?=
 =?us-ascii?Q?x3UizF3mvgiZvA1h7rAStm7LIF52lTvQMT/8Ew/uhxHzAMPeyud+PtaZOJ//?=
 =?us-ascii?Q?hxY6xXt2EMGEAG6IRwRdL5xaNnZzUOGPYnNIfi90fKosAlU2N5wdFKemiFgx?=
 =?us-ascii?Q?ZGps2x86F/YRBfvt7nQ1JqeQIQGCU2oInVFEnrJXodAFwJ2QRixPsebMVBZx?=
 =?us-ascii?Q?86P0NL9+kF0VNwLoSly/NKlbX85xFk+Zwpd+GAZaH/j735EeBN+AJVOPHO33?=
 =?us-ascii?Q?xIVzu3GH0L9kBaBRn9iI1z7RmD/b9tYCb26RMVTvNUVRpvv+95I/AUpbu+8p?=
 =?us-ascii?Q?k/39p0mYHg=3D=3D?=
X-OriginatorOrg: citrix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8efb40de-2869-4b0e-4b78-08df55b9761f
X-MS-Exchange-CrossTenant-AuthSource: EA8PPF610E1C9D5.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 05:58:35.1467
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 335836de-42ef-43a2-b145-348c2ee9ca5b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: kde1n7OWNrIhobffVF126gBGeKRUiYIF4Ob4vCIH1nPq39mjGZ+upr7kEX+rN/rgmSIoB+4WVncyMldiV4oSNQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR03MB998616
X-purgate-ID: tlsNG-33051d/1796795919-6DED24E9-00B6FC6F/0/0
X-purgate-type: clean
X-purgate-size: 2307
X-Spam-Status: No, score=-9.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Chunjie,

On Wed, Dec 09, 2026 at 12:11:10PM +0800, Chunjie Zhu wrote:
> > +       syslog(LOG_INFO, "%.*s", (int)line->len, line->data);
>
> 1. The data comes from the guest and may contain NUL bytes.  With
>    "%.*s" the message is cut at the first NUL, so a guest printing
>    "a\0b\n" gives only "a" in syslog, while the log file keeps all of
>    it.  Avoiding the cut here does not fully help either, because
>    different syslog servers treat a NUL in a message differently
>    (truncate it, drop it, or escape it), so what ends up in the logs
>    would depend on the server.  Please replace NUL (and ideally other
>    control characters, as --replace-escape does for ESC) with a
>    printable character before calling syslog(), so that the result is
>    the same everywhere, and say so in the commit message.

Agreed for NUL. v2 will always replace NUL with '.' before calling
syslog(), and the commit message will say so.

I would keep the other control characters unchanged, as --log does
when it writes the log file. How to show them is a choice of the
syslog daemon, for example rsyslog escapes them by default.
--replace-escape still covers ESC.

> > +       if (!line->len)
> > +               return;
>
> 2. Empty lines are dropped, so blank lines in the console output show
>    up in the log file but not in syslog.  That may well be what you
>    want, but the commit message does not mention it.

Yes, this is intended. In syslog each line is a separate record, so a
blank line does not separate anything and the record would have no
text. v2 will mention it in the commit message.

> > +       line = calloc(1, sizeof(*line));
> > +       if (line == NULL) {
> > +               dolog(LOG_ERR, "Memory allocation failed");
> > +               exit(ENOMEM);
> > +       }
>
> 3. Stopping the whole daemon because the optional syslog buffer could
>    not be allocated seems too harsh.  Returning NULL (no syslog for
>    this console) would be safer.  If there is no system-level watchdog
>    to wake it up and restart it, there will be a risk of log loss.

Agreed. v2 will log the error and return NULL. The console is then
not sent to syslog, the same as when the guest name cannot be read.

Thanks for the review,
Changlei

