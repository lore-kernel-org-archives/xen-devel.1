Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A057606A31A
	for <xen-devel@archiver.kernel.org>; Mon, 21 Dec 2026 11:16:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=ErFbbUWV
Received: from list by lists.xenproject.org with outflank-mailman.1543838.1719119 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfbMu-00062V-0l; Mon, 21 Dec 2026 11:15:52 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1543838.1719119; Mon, 21 Dec 2026 11:15:51 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfbMt-00062O-UC; Mon, 21 Dec 2026 11:15:51 +0000
Received: by outflank-mailman (input) for mailman id 1543838;
 Mon, 21 Dec 2026 11:15:50 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Roger.Pau@amd.com>) id 1xfbMr-00062I-Rp
 for xen-devel@lists.xenproject.org; Mon, 21 Dec 2026 11:15:50 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xfbMq-003JE8-Vz
 for xen-devel@lists.xenproject.org; Mon, 21 Dec 2026 12:15:49 +0100
Received: from [10.42.69.2] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Roger.Pau@amd.com>)
 id 6b290a5d-2eae-0a2a0a5409dd-0a2a4502c3a0-38
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 12:15:48 +0100
Received: from [40.107.201.67]
 (helo=CH4PR04CU002.outbound.protection.outlook.com)
 by tlsNG-720697.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Roger.Pau@amd.com>)
 id 6b290a63-4900-0a2a45020019-286bc94395f1-3
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 12:15:48 +0100
Received: from SAWPR12MB999315.namprd12.prod.outlook.com
 (2603:10b6:806:560::13) by MN0PR12MB5882.namprd12.prod.outlook.com
 (2603:10b6:208:37a::21) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.12; Mon, 21 Dec
 2026 11:15:44 +0000
Received: from SAWPR12MB999315.namprd12.prod.outlook.com
 ([fe80::5382:815f:5b37:73b9]) by SAWPR12MB999315.namprd12.prod.outlook.com
 ([fe80::5382:815f:5b37:73b9%6]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 11:15:44 +0000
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
 b=RjjEey0TyLGpJspgdLpzO3OmE851luhkNTBsQj+M66/EaAQldeQgi9VAlCpkhIOwgnHpfaE2fLabrv/gn7iZyD1pQx17kafcVRxVWPyhau+Rl8xXiEr/OkcU6ywW8kDvTrKGQdfHUfuRiSwcmVOzGgMc9TlA2P+A4g5Pftm+4lytGx8u4BhLpaJtb2Y7L3skBzZomTrW1yH9XoTvftjuG3nLBZSkuUoL6l8V2QJv1oKTa2FpbvVfZil772nDL3KX/5UJQz5ypubz2xGuPWpUMeUPgu2J/1cXpmwp+aWD2/gCJYOfMHtMCfhYN6fMXTXO34LDFZooCAG/fKSLTByQfA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=U1wcV1Pyf0ROItDkjPG3movBI/7REwhZjUQkcqJSXJI=;
 b=gb3BMyAuoO4OoKZ/WVUpvm30mnwOcoUpfBYobo/pQBhquY8Ml2felgp6fiTPmXZbHgmgU7pqD6A2kZx0L+9eMIqe3gvO/ebeY/eCztOGj+AflTb7IdP5TvJoqTgbmgd6/qqdAkc3abde29ReVR4gOUjrqVYEKYO3iSXpR44mzNNNHNtpNii/jGTcO++2HVpCfYACvBfRQgwIN21O/dNA/vdjGSmwMMzm/yUN4xTuEidAj1skTznoD9Thfm63ctgRqVjwMQ8SWVZhIVQNghPawIhlaZer+3QnvgW1Q7e+Gp03X2G4Zco1MUigVnSYtmrVeNEsYjxzQybc2zECjnuYTg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=U1wcV1Pyf0ROItDkjPG3movBI/7REwhZjUQkcqJSXJI=;
 b=ErFbbUWVcw9ELmyKs0aAslcsT08rqkTVjb+wMy18SWJtAC40Y2Vh1C3pTfJjnZbVAboxtWhcVD9Axvoopw05BDOscIveNzdOn3UOdxbuW1tBX13KCXV+71/3Recf4PImrU6VzhHl9ggJKqHVonTffWxpjscL8hXO/env3alHUkw=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Date: Mon, 21 Dec 2026 12:15:42 +0100
From: Roger Pau =?utf-8?B?TW9ubsOp?= <roger.pau@amd.com>
To: Jan Beulich <jbeulich@aol.com>
Cc: alejandro.garciavallejo@amd.com,
	Andrew Cooper <andrew.cooper3@citrix.com>,
	Anthony PERARD <anthony.perard@vates.tech>,
	Michal Orzel <michal.orzel@amd.com>, Julien Grall <julien@xen.org>,
	Stefano Stabellini <sstabellini@kernel.org>,
	xen-devel@lists.xenproject.org
Subject: Re: [PATCH v3 1/3] xen/rcu: introduce the concept of RCU epoch
Message-ID: <aykKXhjL5TLMCH6p@Mac.lan>
References: <cover.1797620983.git.roger.pau@amd.com>
 <f7a050b98cc52699b77d3c4a89fd7f8ecc85c4a6.1797620983.git.roger.pau@amd.com>
 <392db27e-c24f-4717-a1c1-f4593eaabfbf@aol.com>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <392db27e-c24f-4717-a1c1-f4593eaabfbf@aol.com>
X-ClientProxiedBy: MA3P292CA0005.ESPP292.PROD.OUTLOOK.COM
 (2603:10a6:250:2c::18) To SAWPR12MB999315.namprd12.prod.outlook.com
 (2603:10b6:806:560::13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SAWPR12MB999315:EE_|MN0PR12MB5882:EE_
X-MS-Office365-Filtering-Correlation-Id: b7eb8209-7b08-4169-c776-08df5f53c1aa
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|56012099006|4143699003|11063799006|18002099003|22082099003|261102123227099003|261028144727099003|261026140227099003|261021121427099003|261022105027099003|261022075727099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	hKbXxVLhajiVqHT/O7h8N8Jb8Za1ELwIgmkpdPRXGP7/2Hf7YOeaXaYWVTULMx/ckrkPTLVNk3i/jYoUz1r1RhVkiHZvh4vkGFPRAoDIjMvJq5bfXP1fxa0sWWXMLGBgiHfJ5wR+Z6EVhfMP+4eGnIUghk3BIrKtLO7GssOWz9H6MaFSCWk1GfqZ0HPsukT3vNNlXo6BjgIz5sjq/0wBcHijQjxsy48Y/r43nvMo/R6VCnBTEJ0ZYTeh1Nl1/RrHw0KRx82PpcUwxNlkKrOgDUJaPdAFu6WJG/eL7c4E3cYeEMZdCiHG221om3coCyzeoCu2MmaAQ98ssHegtBXjS+S6OxgAba97AjBowJWOOdcP3v2J3AFDECggKnRGEswD/yLJnNXcJXlUGtFTVojN8d5TypStCKZeBsPJXMS05WbdKoaxIh/VxENYMqegyl+X6qu9FkjDj1+tQxUWkRPUMALQ1lmPT9iD6WQo/Hph3HN0JVIv5rfu3jccnAi1SSNpXXK4GHdh4V8DTzDvLJPMSo0ZNYD3pXHljLTKwHqROounp2a7BsS32lYrI3ycd1E+sMqfesBmvl8JAEQ6pEzIMTmB4oIKLOh1aVaqsPTDm2NYZ0Ty92n2RtZ+97QjIEIRiQbvaB6YOow77j2BBnIUDoPRHu2dtS3CUK2UVoQDWXY=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SAWPR12MB999315.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(56012099006)(4143699003)(11063799006)(18002099003)(22082099003)(261102123227099003)(261028144727099003)(261026140227099003)(261021121427099003)(261022105027099003)(261022075727099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?TVdFZnYvS05ycTl5YzYvTVNYWkVXNmxDYllqbkliYTEySkRLY2lWOWhIMnNL?=
 =?utf-8?B?RUpSb3NFZE5nU1B5Q013Y2o1RSt2QTVwcEpRR2VRYTNVakMydW9MV1Qrd1BX?=
 =?utf-8?B?L0VXQmdzUGxHbTJPZ0JvUDBOeGVYUXJoZjNseXZPeGVoUE1aQXFMM0FRNnh6?=
 =?utf-8?B?RlFFcklXb0VRTWVNaDR5YlFyZWRzM3NtOWdYSU5YK3lZOERVY3MyUWxMMkU3?=
 =?utf-8?B?ckJHdG42MFBobHJodGd1b1oyWUF4S0hrUlFmYjdVNHAxQ09rYmN6b3FqblNh?=
 =?utf-8?B?SUFIbXI0MU9QQWcvM2JBNElCKzZZZnFPWVl4Q1lGMjZmOWNtNTZSR01uS2RQ?=
 =?utf-8?B?MHo5YkZESkVsYVlOVXFDcHNONGhGeEl5bWN0Y2tYVUp0YjVmcXl1Yyt3S3ZY?=
 =?utf-8?B?aVFLdFVIa0UwOUpuNGcydytOLy85Um5XWWUvNVFPVjBQd0FRUnRYYS91RlhL?=
 =?utf-8?B?c0g4Q1pXK2J6QmJocHFhU2FOVnhqR2YyY2ZxOU1DQ2pqWTZCeXRSQTZLcmNo?=
 =?utf-8?B?VzlIYi9FZ0VOK0tNWml2Unl2UzduNGlnOGRFMFJYMkpyaUV3ZkdKWjNJUnBz?=
 =?utf-8?B?eXppSUFOR0JnYTVsV2d1T0ZadWpZbjV2Ky8wSENwM05mZk43ejBBOTJiRUVm?=
 =?utf-8?B?YmxEc3ZJK1E0RnFDVExaOERFUWZ3aTJGSmY2RGoweDBTcXRtTUZlQTFvRGNq?=
 =?utf-8?B?WnlRZWIxVDFWWVdhbXNqVjFMWWdyaDJSaVc5VS9VYlNmNENOQ1BJcHlWR1NW?=
 =?utf-8?B?bllkV0ZWbGg0Wk11eUw5dkp6NjE0UXRZaWlmNFhMYXpWcnd2SHorZll0WnpK?=
 =?utf-8?B?ZnZuWXpTRytPWmRQMVpLTmIwRnkya0lqVXZ1SkpWNHNwQXM4eXY5WmVtU2VR?=
 =?utf-8?B?a0FQWE9CMm9pNi9CYUNHMHlxd0Z6MzkxcDh6UjlPL3Y0akllcCtkYkhuSGdX?=
 =?utf-8?B?NVF3eFZvUXB2VnpuaUVoQmx6akY3aUJoWjlVOXBwSW5HK2UwNHNqV25WNTE2?=
 =?utf-8?B?dzhCZUFPZGlzakdXNHVGOW5iVDJIeVpzQ0ttNHZaZG42UDNIRDRBM3UxcEF2?=
 =?utf-8?B?SGlERUgxUktKeG1JZWZwSy9HdFJIcnBjdGZhN2x2VlJJWnArVlhGME10QlNk?=
 =?utf-8?B?ZFVtQ3FTTmFnNmc5cko3eElCRGtSelpadGU3ZjF2eHZadll3Q20wN1lxMXBo?=
 =?utf-8?B?bCs1QVBqUFZ0OFFrOWFnbDJDZEFXMHFQWnJKaWcrVWV0ZHJOSUZSOGFHci9Q?=
 =?utf-8?B?dm5Mb2tna2NpaDVZR2hvMGJOTmJ0YmtveXM4VjV3d0ZDKzd6ZDJ1RllrZExW?=
 =?utf-8?B?dmJNalYycEJoOUt2Rm5IOGU5ZkJhSkZBWnBMbkFxMVkvY1VBdk1FZDVLM3N5?=
 =?utf-8?B?QUs1VFQrcjlpTzdVR1R2cWowZG1NdUd0WnRGVjJEdEZiK1Z3UWp4V1pYV2hn?=
 =?utf-8?B?eWZudlZzcVhPSlBmamZ5ZjNQMytDbFdKbDlwVEJKTkExRXJrVGx3QVNRR3hr?=
 =?utf-8?B?cmF3Rk9BYS95M3Bwa3NPWVRVaVlLcnBoMFM3Z0JscWw4RVBsekE2NWRXd1A2?=
 =?utf-8?B?SnIybG02Z2crdVpSRXBzeHkwbGFBRHFHcGpNWWVOc3hZYTY2bU9LQUh4MHIy?=
 =?utf-8?B?OXVPNlZYVXZGdW91ejkyUTJFVHcyb1g2cUoxdnVNL09rUWdZSGRoQ3ZwamRO?=
 =?utf-8?B?ZDhHSVRXclhYVHZCSzBLeklURCt3OWI5M1Rid084WWd0ZjhKWVNzYmJldTVu?=
 =?utf-8?B?d3lXTkQvdkU0K2RjT21rTzZqUDk0bXgzcFNmSW50WmMyTUxqTk8rTTBBOVdi?=
 =?utf-8?B?WjkzR3NCZCtjSGV1STVKNVU1bkc2S3FwSk1DK3lMekpKaWtHYkpDWTRZNGRN?=
 =?utf-8?B?WDIvWEl3U0NpdmpXRUs5bkk0dzZGcWIxbjh5bUhPemVET1lJRkQ3dm1VR2lw?=
 =?utf-8?B?TjJkdzgrWDNxNFpFWXJ4SktqVlRmOUxrVnVvemVyNGVtOG5nMFJQU2tyaEQ4?=
 =?utf-8?B?Mnp4Rzc0eVM3KzFTQjdrV05HRDVGN3p3dkcrL2VCT2tYaVpJY3VwZjZ6WG5o?=
 =?utf-8?B?K0I5aDQyUkNqdVVUQ1pQSUZmaERBZ081K0hyN0creTV3NDdaQVFxeTJneWkr?=
 =?utf-8?B?S2pmbkZwTXBJUldoT1ZEM2tocGxMSG9GQXR5NlNRbGpLSlc5aTR5ejJxNW1N?=
 =?utf-8?B?Q1M5Qlg0Y1hvbFgzYmowZHY0TW1seG14cWlrMHZhRkdMOFZQMjlCdDhQYlIy?=
 =?utf-8?B?RUFzVTVrWlBqem5ReHIvTnR0MUFmWjhqaUd2RWwxSWlIN2JXNFhZVjZzNkw2?=
 =?utf-8?Q?93K0xnD3s+QCO68nJ2?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b7eb8209-7b08-4169-c776-08df5f53c1aa
X-MS-Exchange-CrossTenant-AuthSource: SAWPR12MB999315.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 11:15:44.7643
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: N+gRdd+D1BLMc8xPV3qQwBOQHfUpaVv39EcpisA++ysLSllQlU7ZNSRlQsQM6hLyLfkHOfpvWLzHPAWYcPucvg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN0PR12MB5882
X-purgate-ID: tlsNG-720697/1797851748-F33936C6-0230DDCF/0/0
X-purgate-type: clean
X-purgate-size: 1906
X-Spam-Status: No, score=-7.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 21, 2026 at 11:28:46AM +0100, Jan Beulich wrote:
> On 18.12.2026 21:31, Roger Pau Monne wrote:
> > An RCU epoch signals the lifetime of RCU references.  Each CPU records the
> > epoch in force when it enters an RCU critical section.  When a callback is
> > queued the current epoch is stored in the callback and the global epoch is
> > then bumped, as a way to know when all CPUs have moved past a specific
> > epoch.  At that point there can be no remaining references to objects
> > fetched during the callback's epoch.
> > 
> > The compiler barrier is switched to a full memory barrier, as future uses
> > of rcu_lock_cnt must ensure the count is increased before taking a
> > reference to any RCU protected object.
> > 
> > Access rcu_lock_cnt, rcu_lock_epoch and rcu_epoch through ACCESS_ONCE()
> > to stop the compiler shattering the loads and stores.
> 
> Didn't we say several times though that such shattering is guaranteed to
> not happen with the compilers we use, even if this isn't clearly written
> down anywhere?

I think we do, but I couldn't find any reference.  I also recalled
that at some point we said ACCESS_ONCE() was assumed to provide such
non-shattered access guarantees.  I'm happy to switch to plain
accesses plus barriers for ordering when needed.  I just want to
avoid this becoming another discussion about ACCESS_ONCE() vs
{read,write}_atomic() vs plain accesses.

> (As long as the datum is no wider than a machine word and
> properly aligned, that is.) As I think I indicated earlier, especially
> ACCESS_ONCE() in read-modify-write operations look suspicious to me, at
> least at the first and second glance.

OK, let me switch to plain accesses then and note in the commit
message that supported compilers guarantee those to be non-shattered.
There's one barrier() needed then, to guarantee the ordering.

Thanks, Roger.

