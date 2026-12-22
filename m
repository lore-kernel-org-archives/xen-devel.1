Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E897606A31A
	for <xen-devel@archiver.kernel.org>; Tue, 22 Dec 2026 08:33:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=CCw95MNg
Received: from list by lists.xenproject.org with outflank-mailman.1544857.1719989 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfvIo-0002ml-EO; Tue, 22 Dec 2026 08:32:58 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1544857.1719989; Tue, 22 Dec 2026 08:32:58 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfvIo-0002me-BJ; Tue, 22 Dec 2026 08:32:58 +0000
Received: by outflank-mailman (input) for mailman id 1544857;
 Tue, 22 Dec 2026 08:32:57 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Roger.Pau@amd.com>) id 1xfvIm-0002mY-TF
 for xen-devel@lists.xenproject.org; Tue, 22 Dec 2026 08:32:57 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xfvIm-005os1-9Y
 for xen-devel@lists.xenproject.org; Tue, 22 Dec 2026 09:32:56 +0100
Received: from [10.42.69.5] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Roger.Pau@amd.com>)
 id 6b2a35b0-e002-0a2a0a5209dd-0a2a45059b80-32
 for <xen-devel@lists.xenproject.org>; Tue, 22 Dec 2026 09:32:55 +0100
Received: from [40.107.209.30]
 (helo=PH8PR06CU001.outbound.protection.outlook.com)
 by tlsNG-c201ff.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Roger.Pau@amd.com>)
 id 6b2a35b6-4cb1-0a2a45050019-286bd11e757b-3
 for <xen-devel@lists.xenproject.org>; Tue, 22 Dec 2026 09:32:55 +0100
Received: from SAWPR12MB999315.namprd12.prod.outlook.com
 (2603:10b6:806:560::13) by DS2PR12MB127457.namprd12.prod.outlook.com
 (2603:10b6:8:4df::10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.12; Tue, 22 Dec
 2026 08:32:52 +0000
Received: from SAWPR12MB999315.namprd12.prod.outlook.com
 ([fe80::5382:815f:5b37:73b9]) by SAWPR12MB999315.namprd12.prod.outlook.com
 ([fe80::5382:815f:5b37:73b9%6]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 08:32:52 +0000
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
 b=kBHVhcjqKJwVwnMV6WKUAt19Axage2ScHqO0nR/tPWflClps8Impkmgbv97xnHlX9+mX0Ec0Ouy9hfLbaWtCmcPbpMA1yZBv6qj5dLv6PdxSkenlEWk7/O+2KMwokvlTx8tXMjPvP/3oKbgihwhLByAzkyYBBN4i8fitnIFC2kryunpzcSEOxN2sBEJm0frxyCRo6mCpkJBBChGaQLaR80sQwFumeCg+P8fnzI90XwiJuIDgKW83fa2cP2lWucit1dkvQrbhRquJbHL+8IxiS3wrVbTCqNpn1vK++5IV/UZmFKTFHOICKbtaOwOU5Y87ttbrIkDK3/kkAVOvMLF/zw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ZWN80pUnzx2IinxnvVoNzhYfQ3j5v0AZAqLFx5zhlPE=;
 b=H7hWCbI5PL9kjdDoDGwpWOPSUGNJgYoLjsYwpDIPsB9fjs+ZjDYAaxUbvvZJ+AqZfjW3ML6CrNoNJ8dOURjx3f9kbcFCUpmH8BiWBzaf6CeuKKT8CeqGIxBVyYZlj73YEXyLhi+VMnb/sbLM0EdydBfG0+oO5vTxV8q04jv2RO4cYVe8h2Ymq2074UHyAF1EpvTqMSyhCogeEn3jKi4rB/0WpWPP88BhC/D2nz6afPrdWwG7x/FD+8uhD1w/s/d1iNoZjFbPICamhRx2HaYdqA2jTK/TKFOF7oMObW0ZujC7TZKFkh116cGw06pvJ03RnXpd6kNcSYMQSOpaF5ekPw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ZWN80pUnzx2IinxnvVoNzhYfQ3j5v0AZAqLFx5zhlPE=;
 b=CCw95MNgi9/WPsGLzq9q/HZzVGH25Og3QRKVF4H6fVBeusW+AMC6v6pnbUc3QjvK9qhAxxBVfXnQehx/BpbLLbf0WB2YB22y5X+t5JB0ibi0v17bEgw/S500WAlu95+2O708lQ2VjMzWjfV0LmVusoQAkWqB5+u+N4ipjwdR0nc=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Date: Tue, 22 Dec 2026 09:32:49 +0100
From: Roger Pau =?utf-8?B?TW9ubsOp?= <roger.pau@amd.com>
To: Stefano Stabellini <sstabellini@kernel.org>
Cc: xen-devel@lists.xenproject.org, alejandro.garciavallejo@amd.com,
	Andrew Cooper <andrew.cooper3@citrix.com>,
	Anthony PERARD <anthony.perard@vates.tech>,
	Michal Orzel <michal.orzel@amd.com>,
	Jan Beulich <jan@xenproject.org>, Julien Grall <julien@xen.org>
Subject: Re: [PATCH v4 1/4] xen/rcu: introduce the concept of RCU epoch
Message-ID: <ayo1sYUxYtCKn8V6@Mac.lan>
References: <cover.1797859711.git.roger.pau@amd.com>
 <e0440e04bfd09b6935d1c1553c061a7d5be1c059.1797859711.git.roger.pau@amd.com>
 <2ece1758-e6f1-7d12-2a4c-ee57e64181bb@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <2ece1758-e6f1-7d12-2a4c-ee57e64181bb@kernel.org>
X-ClientProxiedBy: MR1PEPF0000EF52.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:508:1::758) To SAWPR12MB999315.namprd12.prod.outlook.com
 (2603:10b6:806:560::13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SAWPR12MB999315:EE_|DS2PR12MB127457:EE_
X-MS-Office365-Filtering-Correlation-Id: 4651cdd0-5b98-4b96-988a-08df60062b3f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|376014|366016|11063799006|4143699003|56012099006|22082099003|18002099003|10067099003|261022075727099003|261021121427099003|261009223027099003|261022105027099003|261026140227099003|261026121527099003|261028144727099003|261102123227099003|261021123027099003;
X-Microsoft-Antispam-Message-Info:
	9zurletaHAC+kG9w+0teKfPiSHv3j2Msih6J7ml1QMBSehXvl4sQU9ApEvnZmxelPg1JO8p0VNXZG+7Ip3aTXlz1pyQyN9wjOfXulRG6e+Dgpv1bqQn/wRDmHq8nxI68qxzev0A81B5j4nt4Xt2CZAaLfk0f2oa4KToZlsqng+Ov836pi+8/bzyazrBV2oEj1Brr2WsBlWaZ/HBBQsYnayWpAYrlDwKFck5nUnLOvd49A0JjQz8sY0Sf9QxncVTNBBEFwXJS1S68t9j/N7W5MmylJs34+DD/zID0pf+LKom2xOf9bdArVL2eMsp5HypS9UnWZdepAUyynTYmFEO6PBjyy8ScltLiD2CEn3ncMfTEOgQFFBpqx07UMxhyNNQLZ9vcqIClwTzmjvsswnNHDgznRfjaBB3XpI/2qny2HlaOiJOdfIMhcyS9w8S3/FDacLxn0oqgf/7m7SjeodVMHTqtZ3yX1QiesYjgDOXcFzYmUUNcYFAJVipI7JrbO92L8nYOo57SDjKwGkyQG8icGuhp5+Ua8zdO6rNNbeTw+n4+3/181RsMqidMm4+kZ0Gg9jEkckEXDRmq9JTp0/ipB8D/rNG3JIPthQGQh7NdscMBJb2CiiunfmN2tK9Ga2YTffWVgWi70aWF1fF98gtuQVYutE4KUEoFXvulTJVleKE=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SAWPR12MB999315.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(376014)(366016)(11063799006)(4143699003)(56012099006)(22082099003)(18002099003)(10067099003)(261022075727099003)(261021121427099003)(261009223027099003)(261022105027099003)(261026140227099003)(261026121527099003)(261028144727099003)(261102123227099003)(261021123027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?NXpWUG85L1E3T1B2NU5TZFdwUXIyd1lqTW5zVEU1MlBUZ2RPWUIxTlQ3djFs?=
 =?utf-8?B?WVo0eU8vRlNqT3o5SStyMEpSejZaVnQvZ3dLbGxBS2J5UFo3Y0NiV3YwOVk4?=
 =?utf-8?B?QWdYVVFHSWVCVjlwZm83TnhYUW92a1Q5VEpadC96ZWNoU3FKOEV6YlBxWWYx?=
 =?utf-8?B?L0xQQ0F0cXlIbExCcURUd2VWZmRjQW9XTTBoVk5SeG8raEFhTkFtNEhQZ1A4?=
 =?utf-8?B?V09nRHQ1cXBNVmpyK2htZDB5Q01aSGxod0VvQWhwU2xTUVZvNnFOZmRkd0RH?=
 =?utf-8?B?a0xyL1dESVBWOUtCMGZzT2UzcmxCSDhnREZGTFZicXR1UEFrWDZzY3lFcnlv?=
 =?utf-8?B?NDgrdGlEdndyOXVnYXZPR0dYbTJYRW9tWFNnMExodHQ5MEhMbzFTRlh0SndM?=
 =?utf-8?B?Z1NJbHdXY0tncER2WTB3QzNBbWdDdG1QSnNsbzUrV1BmVFJicGV4RVVNVFRS?=
 =?utf-8?B?VWowNnRnbkZQQm5HdlZ3YXU5cFNnVWptSUY0UUFwbmR0djc5c0JyZFVQZGtx?=
 =?utf-8?B?bjdtVjRwdVIzcUJ0cWxxdVkwMmlzbmJ2MW5NYmRYTzAvK2U3aFhxWXZVYnlk?=
 =?utf-8?B?SmJNd0FrSGZOZ2xRNDAwWEE2d1JQRm1rTFU1SXZIMFViaVhycHhsTFc3Njk5?=
 =?utf-8?B?NWFoVm13Y0dqSVJUQ2FqWityTkVGbERzcmYzRlNyank0SHJhMGZHUDhSQUE0?=
 =?utf-8?B?UGpLL3VBQnRlYkU2aTFmcWdlWjlvbE1ScjBkYmtycGZSZ3VNUnNVMTZXckxM?=
 =?utf-8?B?Z3IwOGU5YVE0N2dUQVJLTCtEVWdjVWhaQzZTY0d3dktvcUZHUDBGWlZaWjF4?=
 =?utf-8?B?ZzhkbEFINGRmNEoxUWtpOG1JUHRDRFFoMDBLYXVpZlJubWYxSE1ZYnJqaU9r?=
 =?utf-8?B?d1c2VTBVSGwxeFB5Qkw4bzhOcC9qWU5pMHVpc2U3MEVHY1V5UXlES0NVOElx?=
 =?utf-8?B?UG9kSHNjZTdLQVhYcFNVRmlianl0a3hBdWU1M21xVloyN1lGTUpjVnMyRm9u?=
 =?utf-8?B?N2lCenIvWFdSOEg5RmF5UHo5dUY2US8rODRSdlozYzUyWStpZnpGaERzNHVi?=
 =?utf-8?B?WTFDNTdrY0J3RHM3d2lDcHNQRHhib3VTTnFlSDdsbUdGZUxOZkYzNllia2Zm?=
 =?utf-8?B?N2orVmxUL29odENKbEU0aFhLVXZMYkFqdnJuM2FDYzZZOTR0d1llKzJRRjNr?=
 =?utf-8?B?RzlCODlLaEFqZUYxNURVYmo0MjBQcTZrMytEQmR6ODkvcXNXY0QrNHV5eXhX?=
 =?utf-8?B?UWZJbnhOTlFvNEhvYUQ1SXo1c1ZOR2poay96cnhJd2YvaWp0RzZJZEdjSWdI?=
 =?utf-8?B?ZGMrRm96d1NZaDVLUkljVmxCSVRJQThscDZ0cEVmcDhJZ1JibGppdHVyQkFD?=
 =?utf-8?B?WWRYVFVjVWk1a2JTZDI3bmtsMmw2aUt2Y1VzbGp6U3ZVaytjejhJNEpYaW1C?=
 =?utf-8?B?d1JQUFhSdFNkUW9kMWUvb3d1WjYyRkVZY2VzNUJVak9nK2JFMmovL2ppaGtX?=
 =?utf-8?B?L1hmV3ZmNngxUGhHNkwzYURySWczRUF3QUlqa05mYjJJYXZhNnZFUzF5bXBl?=
 =?utf-8?B?VVFjTVEyNDJiYTJHbnNpa0NiS2Uxblk4QTUzazMzYmREdElPMm9oazJLK0lE?=
 =?utf-8?B?MVQ0V0l6V29kUXArdG1DOTBXV2ZjUnlybGdqa0tjK2g4VnMvbWlCUXFwQ2h5?=
 =?utf-8?B?Vms0VFVFd0NTS1pVK3JIc28xWFV2Mktyc1JKNHdIOW92ek1ScDl4ck5kVngx?=
 =?utf-8?B?NERHNWpJZU0vL05LUFhsMmd5UFRmQUpTVkRhM1FZQk1kakN4TVgzWURkNlFI?=
 =?utf-8?B?am14K3czdyttaGowK2FCVXhCZFM2d3p4R0RXVXVLaTdIYkprUWtsVzc1Vk5x?=
 =?utf-8?B?REc2bTl0cXFqUVpEL0pXVFBGTGVTb2dWOVl3Yyt1RmlEaFBtMG03NmN1Rlk2?=
 =?utf-8?B?OW9ISDdCYmIvSUFPUGR1OWhjQUp5UC8vVTlOeUZMZVRlOWUwR1Rsd1huUzNX?=
 =?utf-8?B?eXN0a1NvSmNMM2xXY3J3RjdoNG52N3BKdWlQMm1Iejk2K3VvUEJxUlloT2hO?=
 =?utf-8?B?R3ZWSEZBUkdJVHVmRjE5MzFBcktnNktBWXJWeUVJcGNqS3g1R0VHZWJwbzB5?=
 =?utf-8?B?NHQwR3VLMXB0UnJ5a0Mxbzg1OUgrdHBmdmU4TnNkS09LcUg5NUkxbFBxZGli?=
 =?utf-8?B?bGR4UHdrOGpZMFdFVmx3Zk5YQ3czem5tQnhMbUN2Y3FISFNIeXF4RGh4blJJ?=
 =?utf-8?B?OGNpcVZOWktUM1pPbTAxTEFtSGNmOFlOUXBqNisxVDdUQmRRaGVMcmgxQndQ?=
 =?utf-8?B?UG9XbUJNRlJFTGR2eFVBUFBQY2c4ZW5qSnpUZVh5NS9WT3JBMU5Zdz09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4651cdd0-5b98-4b96-988a-08df60062b3f
X-MS-Exchange-CrossTenant-AuthSource: SAWPR12MB999315.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 08:32:52.2433
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: eD5OTau3DJQ29iphoFSL2hE4cUDBzYETeA0yVOkXxQP69VKkgwaSpCiGKbzR494hH2X1tJF6xOR5h2NIsU1f8A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS2PR12MB127457
X-purgate-ID: tlsNG-c201ff/1797928375-F78BE2A1-9E2338D6/0/0
X-purgate-type: clean
X-purgate-size: 4936
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 21, 2026 at 06:57:01PM -0800, Stefano Stabellini wrote:
> On Mon, 21 Dec 2026, Roger Pau Monne wrote:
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
> > rcu_lock_cnt, rcu_lock_epoch and rcu_epoch are going to have remote
> > consumers, so each access must be a single, non-torn memory operation.
> > No special accessors are used for that: all supported compilers guarantee
> > that aligned accesses no wider than a machine word are not shattered.
> > 
> > The epoch must be stored ahead of increasing the count, so that an
> > interrupt which takes the RCU lock never finds the count raised together
> > with the epoch of an earlier critical section.  Use a compiler barrier to
> > keep the two in that order.  The ordering as seen by other CPUs is covered
> > by the memory barriers.
> > 
> > Signed-off-by: Roger Pau Monné <roger.pau@amd.com>
> > Reviewed-by: Stefano Stabellini <sstabellini@kernel.org>
> > ---
> > Can possibly be folded into the next patch, as it's lacking context on its
> > own to understand the need to introduce the logic.
> > ---
> > Changes since v3:
> >  - Store the epoch ahead of increasing rcu_lock_cnt, so an interrupt
> >    taking the RCU lock never runs with a stale epoch.
> >  - Drop the usage of ACCESS_ONCE().
> > 
> > Changes since v2:
> >  - Rename the rcu_head field from added to epoch.
> >  - Remove stray newline in rcu_quiesce_enable().
> > 
> > Changes since v1:
> >  - Do the setting of head->added in the interrupt disabled section.
> >  - Unconditionally do a memory barrier when enter/exit RCU critical
> >    regions.  Attempting to do selectively is too complex.
> > 
> >  xen/common/rcupdate.c      |  6 ++++++
> >  xen/include/xen/rcupdate.h | 17 +++++++++++++++--
> >  2 files changed, 21 insertions(+), 2 deletions(-)
> > 
> > diff --git a/xen/common/rcupdate.c b/xen/common/rcupdate.c
> > index c1b6b2ae768b..ebd6df756c87 100644
> > --- a/xen/common/rcupdate.c
> > +++ b/xen/common/rcupdate.c
> > @@ -49,6 +49,11 @@
> >  #include <asm/atomic.h>
> >  
> >  DEFINE_PER_CPU(unsigned int, rcu_lock_cnt);
> > +/* Store epoch when CPU entered the RCU critical section. */
> > +DEFINE_PER_CPU(unsigned int, rcu_lock_epoch);
> > +
> > +/* Current RCU epoch, bumped every time a new callback is queued. */
> > +unsigned int rcu_epoch;
> >  
> >  /* Global control variables for rcupdate callback mechanism. */
> >  static struct rcu_ctrlblk {
> > @@ -283,6 +288,7 @@ void call_rcu(struct rcu_head *head,
> >      head->func = func;
> >      head->next = NULL;
> >      local_irq_save(flags);
> > +    head->epoch = arch_fetch_and_add(&rcu_epoch, 1);
> >      rdp = &this_cpu(rcu_data);
> >      *rdp->nxttail = head;
> >      rdp->nxttail = &head->next;
> > diff --git a/xen/include/xen/rcupdate.h b/xen/include/xen/rcupdate.h
> > index c57f628107cf..44873c948e17 100644
> > --- a/xen/include/xen/rcupdate.h
> > +++ b/xen/include/xen/rcupdate.h
> > @@ -40,17 +40,29 @@
> >  #define __rcu
> >  
> >  DECLARE_PER_CPU(unsigned int, rcu_lock_cnt);
> > +DECLARE_PER_CPU(unsigned int, rcu_lock_epoch);
> > +
> > +extern unsigned int rcu_epoch;
> >  
> >  static inline void rcu_quiesce_disable(void)
> >  {
> > +    unsigned int cpu = smp_processor_id();
> > +
> >      preempt_disable();
> > -    this_cpu(rcu_lock_cnt)++;
> > +    /*
> > +     * Store the epoch ahead of increasing the count: an interrupt taking the
> > +     * RCU lock must not find the count raised and a stale epoch.
> > +     */
> > +    if ( !per_cpu(rcu_lock_cnt, cpu) )
> > +        per_cpu(rcu_lock_epoch, cpu) = rcu_epoch;
> >      barrier();
> 
> barrier() only orders these stores for the local CPU. On Arm, a remote
> CPU (the scan in patch 2) can see the new count with the old epoch.
> Once rcu_epoch wraps, that old epoch can look newer than a callback's,
> so the callback might run too early.

I don't think it's strictly needed for correctness, if a remote CPU
sees the new count ahead of the epoch it means the smp_mb() has not
completed, and hence there's no reference taken to an RCU protected
object.

> Please use smp_wmb() here. With that, please keep my Reviewed-by.

I will add the smp_wmb() however, it aliases barrier() on x86, and it
avoids having to reason about it.

Thanks, Roger.

