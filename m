Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF267606A31D
	for <xen-devel@archiver.kernel.org>; Fri, 11 Dec 2026 13:48:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=QyqxbRMp
Received: from list by lists.xenproject.org with outflank-mailman.1523956.1710497 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xc0z3-000401-Jo; Fri, 11 Dec 2026 13:48:25 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1523956.1710497; Fri, 11 Dec 2026 13:48:25 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xc0z3-0003ze-Gh; Fri, 11 Dec 2026 13:48:25 +0000
Received: by outflank-mailman (input) for mailman id 1523956;
 Fri, 11 Dec 2026 13:48:24 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Roger.Pau@amd.com>) id 1xc0z1-0003ux-KZ
 for xen-devel@lists.xenproject.org; Fri, 11 Dec 2026 13:48:23 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xc0z1-004p1H-14
 for xen-devel@lists.xenproject.org; Fri, 11 Dec 2026 14:48:23 +0100
Received: from [10.42.69.1] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Roger.Pau@amd.com>)
 id 6b1bff16-e002-0a2a0a5209dd-0a2a4501c65c-44
 for <xen-devel@lists.xenproject.org>; Fri, 11 Dec 2026 14:48:22 +0100
Received: from [40.107.200.26]
 (helo=CH5PR02CU005.outbound.protection.outlook.com)
 by tlsNG-d62444.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Roger.Pau@amd.com>)
 id 6b1bff23-5bcc-0a2a45010019-286bc81ab259-3
 for <xen-devel@lists.xenproject.org>; Fri, 11 Dec 2026 14:48:22 +0100
Received: from SAWPR12MB999315.namprd12.prod.outlook.com
 (2603:10b6:806:560::13) by PH8PR12MB7302.namprd12.prod.outlook.com
 (2603:10b6:510:221::12) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Fri, 11 Dec
 2026 13:48:16 +0000
Received: from SAWPR12MB999315.namprd12.prod.outlook.com
 ([fe80::5382:815f:5b37:73b9]) by SAWPR12MB999315.namprd12.prod.outlook.com
 ([fe80::5382:815f:5b37:73b9%6]) with mapi id 15.21.0688.011; Fri, 11 Dec 2026
 13:48:16 +0000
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
 b=puszrC9M7nJh5mYK8br08PIYAjD/vtuBhyn1EJ4vmJSwzUiWltU1qjs1QIV3MyRL2Xfeg7jQDTRSoGnsal/jQdR3FfJxIEK4aHV5qr+QFrladM6iRm2htlBia2voH+eoFMFIsDXd5mhYvr/P4aLxuAyw1+NQTT/qy0E3fJ2DbDXMfaCseMQevRUERVaIU6DyronWUHCQ9PwDPuU6Lmqv9tURQSMdOCc/vJlZajt0qdrZITOSpbFeVPelKl717mNJG67mqTUMYxVWeJDaLrCCEPr1oLxLnCX14d47Jg/Ag2MEgYU/L/Q8I/YwswjtxnkEEEyVcqxpGvbiCLQR8tUzCw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=OgsFbnNwstJaZU/P2EPoMkdti21GHnCf/n0/639vsbk=;
 b=V1IpVklxKCWOkNGYott56OeVxdOuwLBmXFbVTRkp0oJGfjklb1XGQci71HJ5dHemTS0ccLQYELuLp0Rkt0sP2IHMXDLpRZk3EM1M92hCZ+zQsHFeK+iSPMbF1FXHiJxYuAYO7/pgIpvfuHl20CP9Mhw+GhwWM7pDWwJVSVwgSiP58b4eZzlgDx9upU6wT1NiTA/XfeSuNL6CLORGl5i+Rtj2hpGGDdRb/aPO/5CA3pyx7mQT4x81Pl3Dg8IAcXyIaVZ0VWbts7DgOhD2H+dzPwTOHNtEsEmhtVIjkeIFpin+0SbPL7JbnH+EuRo0GA980FPOHzO9L2+HsHNGE4d9Rw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=OgsFbnNwstJaZU/P2EPoMkdti21GHnCf/n0/639vsbk=;
 b=QyqxbRMpHb/3LRF4AEQyHyV2YjWqttxhIJBfzhm8CWXYZfMnCUpjSMsEmKmWnF0niYSv3zANms/dJHgzOies3qyrdv+r+xDbXpdETHmye6tj2GWu68OngrBgZvQw2KzwLBOxbp9phaq7CiMgwTj6BjNHZS83q5bMog6HuTAYaqY=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
From: Roger Pau Monne <roger.pau@amd.com>
To: xen-devel@lists.xenproject.org
Cc: Roger Pau Monne <roger.pau@amd.com>,
	Anthony PERARD <anthony.perard@vates.tech>
Subject: [PATCH RFC 6/6] tools/fuzz: add the build files for OSS Verify
Date: Fri, 11 Dec 2026 14:47:32 +0100
Message-ID: <20261211134732.68134-7-roger.pau@amd.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261211134732.68134-1-roger.pau@amd.com>
References: <20261211134732.68134-1-roger.pau@amd.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: CPCP307CA0012.DNKP307.PROD.OUTLOOK.COM (2603:10a6:380::13)
 To SAWPR12MB999315.namprd12.prod.outlook.com (2603:10b6:806:560::13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SAWPR12MB999315:EE_|PH8PR12MB7302:EE_
X-MS-Office365-Filtering-Correlation-Id: 9ec6b10b-dbcf-461f-d5c8-08df578d6841
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|11063799006|56012099006|5023799004|6133799003|3023799007|13003099007|18002099003|22082099003|10067099003|260925021311599003|260925021911599003|260925022911599003|261026140227099003|261026121527099003|261009223027099003|261021121427099003|261022113327099003|261022115727099003|261022075727099003|261022105027099003|261028144727099003|261021123027099003|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	RJOBF2dejESUdo/nGYq8yo3W7zsEN/oY25zO0i1nFC0irngFG+GK/C0KUDVp0h6qv4Y+gvAuBTFjASWLYeL0RVFYkVadL0Dfa9p7wG1qIXqxa7pof/dGCl0Bbqy/1HA6XNGSPcdqloRQdbMYTGEZiafvVIuHe4GxMIPHHAUgGNX0gQaJUefSyFeWnrHsXAm2fUAGUXkWcPwtKKeA1Bo0ngmcl0EMNarRMTBVTstieF+AvW0sI6twdZNk6LqNuOepBl3PAgSf8W20sXfZxArO4nY5M0SalvaNDrr3DHvXssSAQPWtzUUp6TQayt2lqSTS6lxvK3y4STzmCRpIukuiY+y9Kkk4z6xxFqiQGmyJObviyomcJCK8HbdWgbp2go/eix/AXU0qSIRf8yS4MveEFHqd/Vl7Viqpq6sDKFJm56Tr5WQ7BlXWBi5U8rhb+WOihrwQAd1cSj79JM6y1TVcbskN2Ukj49W3gAWAs8Cvs1mh3YpEeDxd/Xy8ltxq8evm+LKI22Wl5vPICEPHDBo8YK/epY3YcY6/akwZRUUvutmRsP6DYyIx7NrO9oJDsUVKAry58heByHJvV1SaUQU2fDcFQFCLgjr8+lb/n7zsdd35dx2RQ7xQJCam+S75i/BSdNNL8kuBLQN5AXu87XNcLf0LPWc9LNVexi/V7x3g9uU=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SAWPR12MB999315.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(11063799006)(56012099006)(5023799004)(6133799003)(3023799007)(13003099007)(18002099003)(22082099003)(10067099003)(260925021311599003)(260925021911599003)(260925022911599003)(261026140227099003)(261026121527099003)(261009223027099003)(261021121427099003)(261022113327099003)(261022115727099003)(261022075727099003)(261022105027099003)(261028144727099003)(261021123027099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?WHN4cWVyMndjdnJOV2haRVpnV2FTdGJFYkxiNFhMMkVDS0RGTGw0WFY0Rzk4?=
 =?utf-8?B?aHZSSkZSZ3Fib1AzekRTNzAvbzNsVXdaVkhwUXhGVzRXQVZYSE1abDB6VjdZ?=
 =?utf-8?B?OHBjcllWaUlBZEFaSVB3NnMzbVhVZjg4bnM2MldDWTZ0aWJCY21nK3p1azFW?=
 =?utf-8?B?TFlmN2ZmekVLdDhCR0EraHlpclJSaEtGQ0Jmek9KUnlxMndlUG9zMk5BRElY?=
 =?utf-8?B?VjZJSWplR3dtaHB5NFRsc2cxRGltYjUvM21wSCtEKy9RZy9sR0pBd2hUQzVl?=
 =?utf-8?B?Q3hacW5JZmFkOURnZ3V3eEdkc2NCc2dHSGtTZ2ZXK1lsaER6T3hFdlJ6aHJy?=
 =?utf-8?B?NkFhV0tsVG5RR3hvYjJXQzZWenNDTTMzby9BT2dNQWYzbm5SS3htdEhndWxL?=
 =?utf-8?B?RjR3ZUJqVkk1ekQ1dHZ2V3NXT1ZzbmNERjlGTHdnV3VhbXR1eEt5a1BTU2hq?=
 =?utf-8?B?cVorZUI4bmowS1FwdVo4ckt4VnQ4Y2tZNndXN2ZoYUhpOWhWeDVQYUVzeGlv?=
 =?utf-8?B?M3poNDhuSmd0bUZaVEJjTWR2emNlMGdvRTFEcFFrWmkyRXV6S01nNHlUK1dq?=
 =?utf-8?B?QnpVQjNkb2Radi9vem53a2NiYUJOMzd3N3VDWE5CamtZdjB1ZE1GSEw4UUhr?=
 =?utf-8?B?U1k4dXNRSzNsYlN1d1BPNDZ6WXFORlcxYjlrNDR4ODhhbHNKRTV0K0doS1Vi?=
 =?utf-8?B?eVpBRWw5MFUzUWpRT1ZzS0ZpbUczUG9RcnpJcGJvMmdNK2VDVFN3YldWa2Na?=
 =?utf-8?B?QWplZFRodkM3ZmRpNU9yVVBoVjVCQXhDTXdPMXZ2VUpXeTRIVnZSdzBMRkVD?=
 =?utf-8?B?bmswT0RWdnU4Ykh5a1BORXlpcktzcGNZQnNTZXdPVzJkZFkrQWx4a3hNdmFi?=
 =?utf-8?B?akNaUnFnV3dhaU1Ra1pBL2lXS2VnalZQTFBnZklueHh4MnJKRVU4T3NHaDF4?=
 =?utf-8?B?QmpkcVZmN2R4SHR4cXc4Vm5HQm1EOEFGUVp4eUxWdklVOW1IOUhIb3MwN0Q4?=
 =?utf-8?B?NVFQZkFDc1BIL3NMOWhRbXU5TDRwSWwxSnQ5Ly9RczFOTGw1T1RRMU5zR2pv?=
 =?utf-8?B?eVNYbVR3SHA1WHdETmMzRTBTanUvOEk4NzA0MEMzRDlVSEcrbnltSUg3UU4v?=
 =?utf-8?B?UCs3eE5UWjQxaTNqM0QybU9XZ2NaRmlIRVZHY2VQM0R1aDVFcGxYT2o4Mys5?=
 =?utf-8?B?dHFSSUxUOHNwSmgxbjI5bjEvbG82RHQ1WGU4ZjV4RkQ2ZjNvRXVqZ3AvcWFF?=
 =?utf-8?B?cVNZTW81d21OWmg5eFM1NXRTZHBvUGFqMU1LMGdWMG93OWRpT3luM2pBbzdq?=
 =?utf-8?B?cXBRMW9jRFIxNlYvSHlCc2VvN0lvcXVwbElhUXo0dnhtdU9JZStLSG9uZVJF?=
 =?utf-8?B?Ulgzb0JZTmVjREFuNnZzR0tOeGNNT3ZGcEhuaEdMUG1GbUdmY3UzckkrSXcy?=
 =?utf-8?B?YXdCQ2RTOWdIc1FiL3M1MXM4UEFqbExiUTZ6dlF2TnExQmM2RmdtQ0ovUWFO?=
 =?utf-8?B?OW5XQ3F6RzJKRldNbk9RS0tvQ3prdXhFeW9yNjdHM2Q3UFdrUFhYYUNUaVdw?=
 =?utf-8?B?VlR3bjJaZGtONUdoRE44OWlhOTJnM0pSZDQ4MjBNR1RNNDdZY1V6b21Oc1hm?=
 =?utf-8?B?QU5UYmh2UFZEY3VRWjNMMWw0QUxJTjlQWE02RDdEeERucHRDRWZmeGs5MndK?=
 =?utf-8?B?a2RwTDlrV09GRk8wRkdPSS9wakNGbTJTMjRaY1h4cUtULzVkVmdpOHcvUWU5?=
 =?utf-8?B?TENGTzRhYlU4U2wvbmRKaWgrZXRTUjlQSklEZWZtV2Z1UWlIVW1xUWhPUnda?=
 =?utf-8?B?N1JkZ0lpeUQyMXFqTVJXRUV2QnM2VXo2b085RjNSemFWdUdjU0tWZ0ZIWGwv?=
 =?utf-8?B?SVpBU0VwcDJtalYvNGxGMGo3MkRSLzhqL2dGRFFxZ0h4WllKZi9xY2UweVhx?=
 =?utf-8?B?M3ZKRTFSbGhENVBRSGlJT3J3bTBtcnJnY01lK1RUSUN5WjFkR3kxVjVjMjk0?=
 =?utf-8?B?YXd4dkxDS1QxU0VRNTlrMmU5R3VBYm5CNTlEeERlOUpSYklkR25IUWpET1Nx?=
 =?utf-8?B?QjFRYXQydUQ4Zy9LbkQ2OWlMQXhZc0VBSmExeG54cjdEMmZxaTlyZVh1eVVa?=
 =?utf-8?B?QnZJNlcxTFc2MWtpcGIreFVtNnNIUEZjZEE3RGNKTlBtMFVSSzN1ckFJME1L?=
 =?utf-8?B?KzZpa2ZZNUM2VmRQWVNhR2JJbUlyRWhxaG12SzhxL3dNcTlSS093cU8zampw?=
 =?utf-8?B?ZE9wL20rNldRN0xwckJDSFhGd1NXU2R5bHQ0Z1RXeHVyS2Z4KzY2blRqanFQ?=
 =?utf-8?Q?WeT90OHjCclz+vr10z?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9ec6b10b-dbcf-461f-d5c8-08df578d6841
X-MS-Exchange-CrossTenant-AuthSource: SAWPR12MB999315.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 13:48:16.1761
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: B9yf8SIPa4KrXz+YtY9/heRBUQ7X6KcUS9Me40kraqpYwMKw8QW+loUKLgBu8LJT91vFLf89pu+gTbSd3lkJCg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR12MB7302
X-purgate-ID: tlsNG-d62444/1796996902-4D1535FD-6786A10E/0/0
X-purgate-type: clean
X-purgate-size: 55567
X-Spam-Status: No, score=-24.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

OSS Verify (https://github.com/theorem-labs/oss-verify) proves
statements about the fuzzing harnesses of a project, such as that no
input makes a harness crash or fail one of its checks, and reports what
it finds in private.  It builds each harness as a static riscv64 program
with a builder of its own.

A project is enrolled by a directory in that repository, which can name
a Dockerfile in the project's own tree.  Keep Xen's build files next to
the harnesses, so that a change to the code under test, to a harness and
to how it is built can go in together:

 - oss-verify/Dockerfile copies the tree into the builder;

 - oss-verify/build.sh builds the harnesses for rangesets, vPCI, PDX
   compression and the x86 instruction decoder.  The builder cannot run
   configure, so the script compiles the files itself, as the Makefile
   of each harness does;

 - oss-verify/mutants has one patch for each check of a harness.  Each
   puts a bug into Xen that the check must catch, which shows that the
   check can fail.  OSS Verify applies them one at a time to a copy of
   the tree.

A patch in mutants is tied to the line that it changes: a change to
that line, or to one next to it, leaves the patch behind.  To notice,
add a Makefile to oss-verify, which the build of tools/fuzz enters.  It
checks with "git apply --check" that each patch applies, from the top of
the tree as OSS Verify does.  GIT_CEILING_DIRECTORIES is set to the
directory above the tree: in a tree that is below another repository,
git would otherwise take the paths of a patch to be outside the current
directory, and skip the patch without an error.  Where there is no git
the check is skipped, so that git does not become a requirement of the
tools build.

README.oss-verify says more, and what a harness has to do.

Signed-off-by: Roger Pau Monné <roger.pau@amd.com>
---
 tools/fuzz/Makefile                           |   1 +
 tools/fuzz/README.oss-verify                  |  87 +++++++++++++
 tools/fuzz/oss-verify/Dockerfile              |  16 +++
 tools/fuzz/oss-verify/Makefile                |  40 ++++++
 tools/fuzz/oss-verify/build.sh                | 116 ++++++++++++++++++
 tools/fuzz/oss-verify/mutants/pdx-01.patch    |  17 +++
 tools/fuzz/oss-verify/mutants/pdx-02.patch    |  15 +++
 tools/fuzz/oss-verify/mutants/pdx-03.patch    |  16 +++
 tools/fuzz/oss-verify/mutants/pdx-04.patch    |  16 +++
 tools/fuzz/oss-verify/mutants/pdx-05.patch    |  17 +++
 tools/fuzz/oss-verify/mutants/pdx-06.patch    |  17 +++
 tools/fuzz/oss-verify/mutants/pdx-07.patch    |  13 ++
 tools/fuzz/oss-verify/mutants/pdx-08.patch    |  18 +++
 tools/fuzz/oss-verify/mutants/pdx-09.patch    |  14 +++
 tools/fuzz/oss-verify/mutants/pdx-10.patch    |  17 +++
 tools/fuzz/oss-verify/mutants/pdx-11.patch    |  16 +++
 tools/fuzz/oss-verify/mutants/pdx-12.patch    |  18 +++
 tools/fuzz/oss-verify/mutants/pdx-13.patch    |  17 +++
 tools/fuzz/oss-verify/mutants/pdx-14.patch    |  17 +++
 tools/fuzz/oss-verify/mutants/pdx-15.patch    |  17 +++
 .../fuzz/oss-verify/mutants/rangeset-01.patch |  16 +++
 .../fuzz/oss-verify/mutants/rangeset-02.patch |  15 +++
 .../fuzz/oss-verify/mutants/rangeset-03.patch |  16 +++
 .../fuzz/oss-verify/mutants/rangeset-04.patch |  17 +++
 .../fuzz/oss-verify/mutants/rangeset-05.patch |  14 +++
 .../fuzz/oss-verify/mutants/rangeset-06.patch |  16 +++
 .../fuzz/oss-verify/mutants/rangeset-07.patch |  14 +++
 .../fuzz/oss-verify/mutants/rangeset-08.patch |  17 +++
 .../fuzz/oss-verify/mutants/rangeset-09.patch |  15 +++
 .../fuzz/oss-verify/mutants/rangeset-10.patch |  16 +++
 .../fuzz/oss-verify/mutants/rangeset-11.patch |  16 +++
 .../fuzz/oss-verify/mutants/rangeset-12.patch |  16 +++
 .../fuzz/oss-verify/mutants/rangeset-13.patch |  16 +++
 tools/fuzz/oss-verify/mutants/vpci-01.patch   |  15 +++
 tools/fuzz/oss-verify/mutants/vpci-02.patch   |  18 +++
 tools/fuzz/oss-verify/mutants/vpci-03.patch   |  15 +++
 tools/fuzz/oss-verify/mutants/vpci-04.patch   |  17 +++
 tools/fuzz/oss-verify/mutants/vpci-05.patch   |  17 +++
 tools/fuzz/oss-verify/mutants/vpci-06.patch   |  18 +++
 tools/fuzz/oss-verify/mutants/vpci-07.patch   |  15 +++
 .../oss-verify/mutants/x86-decode-01.patch    |  18 +++
 .../oss-verify/mutants/x86-decode-02.patch    |  17 +++
 .../oss-verify/mutants/x86-decode-03.patch    |  16 +++
 43 files changed, 875 insertions(+)
 create mode 100644 tools/fuzz/README.oss-verify
 create mode 100644 tools/fuzz/oss-verify/Dockerfile
 create mode 100644 tools/fuzz/oss-verify/Makefile
 create mode 100755 tools/fuzz/oss-verify/build.sh
 create mode 100644 tools/fuzz/oss-verify/mutants/pdx-01.patch
 create mode 100644 tools/fuzz/oss-verify/mutants/pdx-02.patch
 create mode 100644 tools/fuzz/oss-verify/mutants/pdx-03.patch
 create mode 100644 tools/fuzz/oss-verify/mutants/pdx-04.patch
 create mode 100644 tools/fuzz/oss-verify/mutants/pdx-05.patch
 create mode 100644 tools/fuzz/oss-verify/mutants/pdx-06.patch
 create mode 100644 tools/fuzz/oss-verify/mutants/pdx-07.patch
 create mode 100644 tools/fuzz/oss-verify/mutants/pdx-08.patch
 create mode 100644 tools/fuzz/oss-verify/mutants/pdx-09.patch
 create mode 100644 tools/fuzz/oss-verify/mutants/pdx-10.patch
 create mode 100644 tools/fuzz/oss-verify/mutants/pdx-11.patch
 create mode 100644 tools/fuzz/oss-verify/mutants/pdx-12.patch
 create mode 100644 tools/fuzz/oss-verify/mutants/pdx-13.patch
 create mode 100644 tools/fuzz/oss-verify/mutants/pdx-14.patch
 create mode 100644 tools/fuzz/oss-verify/mutants/pdx-15.patch
 create mode 100644 tools/fuzz/oss-verify/mutants/rangeset-01.patch
 create mode 100644 tools/fuzz/oss-verify/mutants/rangeset-02.patch
 create mode 100644 tools/fuzz/oss-verify/mutants/rangeset-03.patch
 create mode 100644 tools/fuzz/oss-verify/mutants/rangeset-04.patch
 create mode 100644 tools/fuzz/oss-verify/mutants/rangeset-05.patch
 create mode 100644 tools/fuzz/oss-verify/mutants/rangeset-06.patch
 create mode 100644 tools/fuzz/oss-verify/mutants/rangeset-07.patch
 create mode 100644 tools/fuzz/oss-verify/mutants/rangeset-08.patch
 create mode 100644 tools/fuzz/oss-verify/mutants/rangeset-09.patch
 create mode 100644 tools/fuzz/oss-verify/mutants/rangeset-10.patch
 create mode 100644 tools/fuzz/oss-verify/mutants/rangeset-11.patch
 create mode 100644 tools/fuzz/oss-verify/mutants/rangeset-12.patch
 create mode 100644 tools/fuzz/oss-verify/mutants/rangeset-13.patch
 create mode 100644 tools/fuzz/oss-verify/mutants/vpci-01.patch
 create mode 100644 tools/fuzz/oss-verify/mutants/vpci-02.patch
 create mode 100644 tools/fuzz/oss-verify/mutants/vpci-03.patch
 create mode 100644 tools/fuzz/oss-verify/mutants/vpci-04.patch
 create mode 100644 tools/fuzz/oss-verify/mutants/vpci-05.patch
 create mode 100644 tools/fuzz/oss-verify/mutants/vpci-06.patch
 create mode 100644 tools/fuzz/oss-verify/mutants/vpci-07.patch
 create mode 100644 tools/fuzz/oss-verify/mutants/x86-decode-01.patch
 create mode 100644 tools/fuzz/oss-verify/mutants/x86-decode-02.patch
 create mode 100644 tools/fuzz/oss-verify/mutants/x86-decode-03.patch

diff --git a/tools/fuzz/Makefile b/tools/fuzz/Makefile
index 7253ad7402..0330acdfa9 100644
--- a/tools/fuzz/Makefile
+++ b/tools/fuzz/Makefile
@@ -3,6 +3,7 @@ include $(XEN_ROOT)/tools/Rules.mk
 
 SUBDIRS-y :=
 SUBDIRS-y += libelf
+SUBDIRS-y += oss-verify
 SUBDIRS-y += pdx
 SUBDIRS-y += rangeset
 SUBDIRS-y += vpci
diff --git a/tools/fuzz/README.oss-verify b/tools/fuzz/README.oss-verify
new file mode 100644
index 0000000000..89587ad2cb
--- /dev/null
+++ b/tools/fuzz/README.oss-verify
@@ -0,0 +1,87 @@
+# OVERVIEW
+
+OSS Verify (https://github.com/theorem-labs/oss-verify) proves statements
+about the fuzzing harnesses of a project: for example, that no input makes
+a harness crash, hang or fail a sanitizer check.  It builds each harness as
+a static riscv64 Linux program, with a driver of its own in the place of
+libFuzzer, and reports what it finds to the project in private.
+
+Xen's enrollment is the directory projects/xen of that repository.  It
+holds a project.yaml, which names this tree and tools/fuzz/oss-verify as
+the place of the build files, the report preferences of the project, and
+a few example inputs (a seed corpus) for each harness.
+
+# WHAT IS HERE
+
+oss-verify/Dockerfile and oss-verify/build.sh are what OSS Verify builds
+with.  Its builder cannot run configure, so build.sh does not use the
+Makefiles of tools/fuzz: it compiles the files of each harness itself, in
+the way the Makefile of that harness does.  A change to such a Makefile,
+or a new harness, needs the same change in build.sh.
+
+The harnesses that build.sh builds:
+
+  rangeset/                 rangesets (xen/common/rangeset.c)
+  vpci/                     the register dispatch of vPCI
+  pdx/                      PDX compression, once for each scheme
+  x86_instruction_decoder/  the decoder of the x86 emulator
+
+The first three use the environment of the unit test of the same name in
+tools/tests.  None of them needs an x86 host.  The harness of the x86
+emulator itself (x86_instruction_emulator/) runs instructions on the host,
+and libelf does not build for riscv64, so those two are not built.
+
+oss-verify/mutants holds one small patch for each check that a harness
+makes.  Each patch puts a bug into Xen which that check must catch on one
+of the example inputs: it shows that the check can fail.  OSS Verify
+applies each patch in turn to a copy of the tree; none is ever applied to
+what it proves statements about.
+
+A change to a line that a patch changes, or to a line next to it, can leave
+the patch behind.  The build of tools/fuzz therefore checks that each patch
+applies (oss-verify/Makefile), with "git apply" as OSS Verify does; where
+there is no git, it skips the check.  To make a patch again, make its
+one-line change in the tree by hand, and put the output of "git diff" in the
+place of the old diff, below the lines that name the check and the input.
+That the input still catches the bug is not checked here: the example inputs
+are in the OSS Verify repository, whose "oss-verify check --checks" runs
+them.
+
+# WRITING A HARNESS
+
+A harness defines LLVMFuzzerTestOneInput(), as for libFuzzer.  OSS Verify
+asks for more than "does not crash":
+
+ * What must hold is written as a check that calls abort(), with a comment
+   that says what is checked and why it holds.  Do not use assert(): a
+   build with NDEBUG drops it.
+ * The expected value comes from the input and the documented behaviour,
+   not from the code under test.
+ * An abort() that is not such a check, for example after a failed
+   allocation of the harness itself, has "not a property: <reason>" in
+   its comment.
+ * An input that Xen refuses is no failure: the harness returns 0.
+ * Each count, size and loop that comes from the input has a bound, and a
+   run depends on nothing but the input: no clock, no random number, no
+   environment, no file, and nothing written to standard output or error.
+ * The example inputs reach each check, and each check has a patch in
+   oss-verify/mutants.
+
+rangeset/ and vpci/ are also built with -DALLOCATION_FAILURE, for a driver
+that makes chosen allocations fail: there a call that allocates may fail
+with -ENOMEM, and must then leave everything as it was.
+
+# TRYING IT
+
+Each harness directory has a libfuzzer-harness target, which needs clang:
+
+    make -C tools/fuzz/rangeset clang=y libfuzzer-harness \
+        APPEND_CFLAGS=-fsanitize=fuzzer-no-link,address,undefined
+
+build.sh also runs outside OSS Verify's builder, from the top of the tree:
+
+    mkdir -p /tmp/work /tmp/out
+    CC=clang CFLAGS="-O1 -g -fsanitize=fuzzer-no-link,address" AR=ar \
+    WORK=/tmp/work OUT=/tmp/out LIB_FUZZING_ENGINE=-fsanitize=fuzzer \
+    LIB_ALLOCATION_FAILURE_ENGINE=-fsanitize=fuzzer \
+        tools/fuzz/oss-verify/build.sh
diff --git a/tools/fuzz/oss-verify/Dockerfile b/tools/fuzz/oss-verify/Dockerfile
new file mode 100644
index 0000000000..7e90a71a0b
--- /dev/null
+++ b/tools/fuzz/oss-verify/Dockerfile
@@ -0,0 +1,16 @@
+# SPDX-License-Identifier: GPL-2.0-only
+#
+# The image in which OSS Verify (https://github.com/theorem-labs/oss-verify)
+# builds Xen's fuzzing harnesses.  See tools/fuzz/README.oss-verify.
+#
+# The build context is the Xen tree at the commit that is built, and
+# oss-verify check passes BASE_BUILDER, REPO and COMMIT.
+ARG BASE_BUILDER=oss-verify-base-builder
+FROM ${BASE_BUILDER}
+ARG REPO
+ARG COMMIT
+COPY . $SRC/xen
+COPY tools/fuzz/oss-verify/build.sh $SRC/
+
+# build.sh runs here.
+WORKDIR $SRC/xen
diff --git a/tools/fuzz/oss-verify/Makefile b/tools/fuzz/oss-verify/Makefile
new file mode 100644
index 0000000000..a3a86a97bf
--- /dev/null
+++ b/tools/fuzz/oss-verify/Makefile
@@ -0,0 +1,40 @@
+XEN_ROOT = $(CURDIR)/../../..
+include $(XEN_ROOT)/tools/Rules.mk
+
+MUTANTS := $(sort $(wildcard mutants/*.patch))
+
+.PHONY: all
+all: check-mutants
+
+# Check that each patch in mutants/ still applies to the tree, as OSS Verify
+# applies it: with "git apply", from the top of the tree.  The ceiling keeps
+# git from a repository above the tree, in which it would skip the patch.
+.PHONY: check-mutants
+check-mutants:
+	@if ! command -v $(GIT) >/dev/null 2>&1; then \
+	    echo "No $(GIT): not checking the patches in mutants/"; \
+	    exit 0; \
+	fi; \
+	rc=0; \
+	for p in $(MUTANTS); do \
+	    ( cd $(XEN_ROOT) && \
+	      GIT_CEILING_DIRECTORIES=$(abspath $(XEN_ROOT)/..) \
+	      $(GIT) apply --check $(CURDIR)/$$p ) || { \
+	        echo "tools/fuzz/oss-verify/$$p does not apply," \
+	             "see tools/fuzz/README.oss-verify" >&2; \
+	        rc=1; \
+	    }; \
+	done; \
+	exit $$rc
+
+.PHONY: clean
+clean:
+
+.PHONY: distclean
+distclean: clean
+
+.PHONY: install
+install: all
+
+.PHONY: uninstall
+uninstall:
diff --git a/tools/fuzz/oss-verify/build.sh b/tools/fuzz/oss-verify/build.sh
new file mode 100755
index 0000000000..16534d5d58
--- /dev/null
+++ b/tools/fuzz/oss-verify/build.sh
@@ -0,0 +1,116 @@
+#!/bin/bash -eu
+# SPDX-License-Identifier: GPL-2.0-only
+#
+# Builds Xen's fuzzing harnesses for OSS Verify, into $OUT.  See
+# tools/fuzz/README.oss-verify.
+#
+# OSS Verify's builder runs this script at the top of the Xen tree, once for
+# each of its builds (plain and with sanitizers).  It sets $CC, $CFLAGS and
+# $AR, the directories $WORK and $OUT, and what a harness is linked with:
+# $LIB_FUZZING_ENGINE, or $LIB_ALLOCATION_FAILURE_ENGINE for a harness in
+# which allocations fail.
+#
+# The builder makes static riscv64 programs and cannot run configure, so the
+# Makefiles of tools/fuzz are of no use to it.  This script compiles the same
+# files as they do, in the same way.
+
+X=$PWD
+FUZZ=$X/tools/fuzz
+TESTS=$X/tools/tests
+
+# The headers that code shared between the hypervisor and the tools includes
+# in a tools build, as "make -C tools/include" lays them out on an x86 host:
+# <xen/...> is the public interface, <xen/asm/...> the x86 definitions and
+# <xen-tools/...> the tools' own macros.
+I=$WORK/include
+rm -rf "$I"
+mkdir -p "$I/xen/lib/x86"
+ln -s "$X"/xen/include/public/*.h "$I/xen/"
+for d in "$X"/xen/include/public/*/; do
+    ln -s "${d%/}" "$I/xen/"
+done
+ln -s "$X/xen/arch/x86/include/asm" "$I/xen/asm"
+ln -s "$X/xen/include/xen/lib/x86/cpu-policy.h" "$I/xen/lib/x86/"
+ln -s "$X/tools/include/xen-tools" "$I/xen-tools"
+python3 "$X/xen/tools/gen-cpuid.py" \
+    -i "$X/xen/include/public/arch-x86/cpufeatureset.h" \
+    -o "$I/xen/lib/x86/cpuid-autogen.h"
+
+TOOLS="-D__XEN_TOOLS__ -I$I"
+
+# Rangesets, as tools/fuzz/rangeset/Makefile builds them.
+D=$WORK/rangeset
+mkdir -p "$D"
+sed -e '/#include/d' "$X/xen/include/xen/list.h" > "$D/list.h"
+sed -e '/#include/d' "$X/xen/include/xen/rangeset.h" > "$D/rangeset.h"
+sed -e '/#include/d' -e '1s/^/#include "harness.h"/' \
+    "$X/xen/common/rangeset.c" > "$D/rangeset.c"
+RANGESET="$TOOLS -iquote $TESTS/rangeset -iquote $D"
+$CC $CFLAGS $RANGESET -c "$D/rangeset.c" -o "$D/rangeset.o"
+$AR rcs "$D/librangeset.a" "$D/rangeset.o"
+
+$CC $CFLAGS $RANGESET -c "$FUZZ/rangeset/rangeset-fuzzer.c" \
+    -o "$D/rangeset-fuzzer.o"
+$CC $CFLAGS "$D/rangeset-fuzzer.o" -o "$OUT/rangeset_fuzzer" \
+    $LIB_FUZZING_ENGINE "$D/librangeset.a"
+
+$CC $CFLAGS $RANGESET -DALLOCATION_FAILURE \
+    -c "$FUZZ/rangeset/rangeset-fuzzer.c" -o "$D/rangeset-fuzzer-allocfail.o"
+$CC $CFLAGS "$D/rangeset-fuzzer-allocfail.o" \
+    -o "$OUT/rangeset_fuzzer_allocation_failure" \
+    $LIB_ALLOCATION_FAILURE_ENGINE "$D/librangeset.a"
+
+# vPCI, as tools/fuzz/vpci/Makefile builds it.
+D=$WORK/vpci
+mkdir -p "$D"
+sed -e '/#include/d' "$X/xen/drivers/vpci/vpci.c" > "$D/vpci.c"
+sed -e '/#include/d' "$X/xen/drivers/vpci/private.h" > "$D/private.h"
+sed -e '/#include/d' "$X/xen/include/xen/list.h" > "$D/list.h"
+sed -e '/#include/d' "$X/xen/include/xen/vpci.h" > "$D/vpci.h"
+VPCI="$TOOLS -iquote $TESTS/vpci -iquote $D"
+$CC $CFLAGS $VPCI -include emul.h -c "$D/vpci.c" -o "$D/vpci.o"
+$AR rcs "$D/libvpci.a" "$D/vpci.o"
+
+$CC $CFLAGS $VPCI -c "$FUZZ/vpci/vpci-fuzzer.c" -o "$D/vpci-fuzzer.o"
+$CC $CFLAGS "$D/vpci-fuzzer.o" -o "$OUT/vpci_fuzzer" \
+    $LIB_FUZZING_ENGINE "$D/libvpci.a"
+
+$CC $CFLAGS $VPCI -DALLOCATION_FAILURE -c "$FUZZ/vpci/vpci-fuzzer.c" \
+    -o "$D/vpci-fuzzer-allocfail.o"
+$CC $CFLAGS "$D/vpci-fuzzer-allocfail.o" \
+    -o "$OUT/vpci_fuzzer_allocation_failure" \
+    $LIB_ALLOCATION_FAILURE_ENGINE "$D/libvpci.a"
+
+# PDX compression, as tools/fuzz/pdx/Makefile builds it: the harness includes
+# pdx.c, and there is one program for each compression scheme.
+D=$WORK/pdx
+mkdir -p "$D"
+sed -e '/^#[[:space:]]*include/d' "$X/xen/include/xen/pdx.h" > "$D/pdx.h"
+PDX="$TOOLS -iquote $TESTS/pdx -iquote $D"
+for scheme in mask offset; do
+    config=CONFIG_PDX_$(echo $scheme | tr a-z A-Z)_COMPRESSION
+    $CC $CFLAGS $PDX -D$config -c "$FUZZ/pdx/pdx-fuzzer.c" \
+        -o "$D/pdx-$scheme-fuzzer.o"
+    $CC $CFLAGS "$D/pdx-$scheme-fuzzer.o" -o "$OUT/pdx_${scheme}_fuzzer" \
+        $LIB_FUZZING_ENGINE
+done
+
+# The x86 instruction decoder, as tools/fuzz/x86_instruction_decoder/Makefile
+# builds it on an x86 host.  Two things stand in for that host here:
+#  - __x86_64__ selects the x86-64 register layout of the public headers and
+#    the 64-bit paths of the decoder;
+#  - asm() expands to nothing, because cpu-policy.h defines two inline
+#    helpers that execute CPUID, which the decoder does not call.
+D=$WORK/x86_instruction_decoder
+mkdir -p "$D"
+X86EMUL="$TOOLS -D__x86_64__ -Dasm(...)=((void)0) -iquote $X/xen/arch/x86"
+X86EMUL="$X86EMUL -iquote $FUZZ/x86_instruction_decoder"
+for f in decode util; do
+    $CC $CFLAGS $X86EMUL -c "$X/xen/arch/x86/x86_emulate/$f.c" -o "$D/$f.o"
+done
+$AR rcs "$D/libx86decode.a" "$D/decode.o" "$D/util.o"
+
+$CC $CFLAGS $X86EMUL -c "$FUZZ/x86_instruction_decoder/fuzz-decode.c" \
+    -o "$D/fuzz-decode.o"
+$CC $CFLAGS "$D/fuzz-decode.o" -o "$OUT/x86_decode_fuzzer" \
+    $LIB_FUZZING_ENGINE "$D/libx86decode.a"
diff --git a/tools/fuzz/oss-verify/mutants/pdx-01.patch b/tools/fuzz/oss-verify/mutants/pdx-01.patch
new file mode 100644
index 0000000000..a0045e4b9d
--- /dev/null
+++ b/tools/fuzz/oss-verify/mutants/pdx-01.patch
@@ -0,0 +1,17 @@
+Breaks a check of tools/fuzz/pdx/pdx-fuzzer.c:
+  When compression is set up, each region that was registered can use
+  it.
+Caught by the seed input "two-regions" of pdx_mask_fuzzer.
+
+diff --git a/xen/common/pdx.c b/xen/common/pdx.c
+index 23655ef3bd..74dcebdf98 100644
+--- a/xen/common/pdx.c
++++ b/xen/common/pdx.c
+@@ -289,6 +289,6 @@ bool __init pfn_pdx_compression_setup(paddr_t base)
+     pfn_pdx_hole_shift  = hole_shift;
+     pfn_pdx_bottom_mask = (1UL << bottom_shift) - 1;
+     ma_va_bottom_mask   = (PAGE_SIZE << bottom_shift) - 1;
+-    pfn_hole_mask       = ((1UL << hole_shift) - 1) << bottom_shift;
++    pfn_hole_mask       = ((1UL << hole_shift) - 1) << (bottom_shift + 1);
+     pfn_top_mask        = ~(pfn_pdx_bottom_mask | pfn_hole_mask);
+     ma_top_mask         = pfn_top_mask << PAGE_SHIFT;
diff --git a/tools/fuzz/oss-verify/mutants/pdx-02.patch b/tools/fuzz/oss-verify/mutants/pdx-02.patch
new file mode 100644
index 0000000000..e775b4b600
--- /dev/null
+++ b/tools/fuzz/oss-verify/mutants/pdx-02.patch
@@ -0,0 +1,15 @@
+Breaks a check of tools/fuzz/pdx/pdx-fuzzer.c:
+  When compression is set up, each region that was registered can use
+  it.
+Caught by the seed input "power-of-two-regions" of pdx_offset_fuzzer.
+
+diff --git a/xen/common/pdx.c b/xen/common/pdx.c
+index 23655ef3bd..dc1df2a068 100644
+--- a/xen/common/pdx.c
++++ b/xen/common/pdx.c
+@@ -497,4 +497,4 @@ bool __init pfn_pdx_compression_setup(paddr_t base)
+-    pdx_region_size = mask + 1;
++    pdx_region_size = mask;
+
+     printk(XENLOG_INFO
+            "PFN compression using lookup table shift %u and region size %#lx\n",
diff --git a/tools/fuzz/oss-verify/mutants/pdx-03.patch b/tools/fuzz/oss-verify/mutants/pdx-03.patch
new file mode 100644
index 0000000000..6d61ab7930
--- /dev/null
+++ b/tools/fuzz/oss-verify/mutants/pdx-03.patch
@@ -0,0 +1,16 @@
+Breaks a check of tools/fuzz/pdx/pdx-fuzzer.c:
+  Without compression a PDX is the page frame number.
+Caught by the seed input "one-region" of pdx_mask_fuzzer.
+
+diff --git a/xen/common/pdx.c b/xen/common/pdx.c
+index 23655ef3bd..d26ea94ccc 100644
+--- a/xen/common/pdx.c
++++ b/xen/common/pdx.c
+@@ -299,6 +299,6 @@ bool __init pfn_pdx_compression_setup(paddr_t base)
+ void __init pfn_pdx_compression_reset(void)
+ {
+-    pfn_pdx_bottom_mask = ~0UL;
++    pfn_pdx_bottom_mask = ~1UL;
+     ma_va_bottom_mask = ~0UL;
+     pfn_top_mask = 0;
+     ma_top_mask = 0;
diff --git a/tools/fuzz/oss-verify/mutants/pdx-04.patch b/tools/fuzz/oss-verify/mutants/pdx-04.patch
new file mode 100644
index 0000000000..b77d63ea7e
--- /dev/null
+++ b/tools/fuzz/oss-verify/mutants/pdx-04.patch
@@ -0,0 +1,16 @@
+Breaks a check of tools/fuzz/pdx/pdx-fuzzer.c:
+  Without compression a PDX is the page frame number.
+Caught by the seed input "one-region" of pdx_offset_fuzzer.
+
+diff --git a/xen/common/pdx.c b/xen/common/pdx.c
+index 23655ef3bd..f61ddef022 100644
+--- a/xen/common/pdx.c
++++ b/xen/common/pdx.c
+@@ -520,6 +520,6 @@ bool __init pfn_pdx_compression_setup(paddr_t base)
+ void __init pfn_pdx_compression_reset(void)
+ {
+-    memset(pfn_pdx_lookup, 0, sizeof(pfn_pdx_lookup));
++    memset(pfn_pdx_lookup, 1, sizeof(pfn_pdx_lookup));
+     memset(pdx_pfn_lookup, 0, sizeof(pfn_pdx_lookup));
+     memset(pfn_bases, 0, sizeof(pfn_bases));
+     pfn_index_shift = 0;
diff --git a/tools/fuzz/oss-verify/mutants/pdx-05.patch b/tools/fuzz/oss-verify/mutants/pdx-05.patch
new file mode 100644
index 0000000000..16c68ce5bf
--- /dev/null
+++ b/tools/fuzz/oss-verify/mutants/pdx-05.patch
@@ -0,0 +1,17 @@
+Breaks a check of tools/fuzz/pdx/pdx-fuzzer.c:
+  A region of RAM stays in one piece: its page frames are as far from
+  its first one in the frame table as they are in memory.
+Caught by the seed input "two-regions" of pdx_mask_fuzzer.
+
+diff --git a/xen/include/xen/pdx.h b/xen/include/xen/pdx.h
+index 856fc3e8a0..46e78fd8de 100644
+--- a/xen/include/xen/pdx.h
++++ b/xen/include/xen/pdx.h
+@@ -156,6 +156,6 @@ extern unsigned long pfn_top_mask, ma_top_mask;
+  */
+ static inline unsigned long pfn_to_pdx_xlate(unsigned long pfn)
+ {
+-    return (pfn & pfn_pdx_bottom_mask) |
++    return (pfn & (pfn_pdx_bottom_mask >> 1)) |
+            ((pfn & pfn_top_mask) >> pfn_pdx_hole_shift);
+ }
diff --git a/tools/fuzz/oss-verify/mutants/pdx-06.patch b/tools/fuzz/oss-verify/mutants/pdx-06.patch
new file mode 100644
index 0000000000..6de3190193
--- /dev/null
+++ b/tools/fuzz/oss-verify/mutants/pdx-06.patch
@@ -0,0 +1,17 @@
+Breaks a check of tools/fuzz/pdx/pdx-fuzzer.c:
+  Compression only takes holes out: no page frame moves up.
+Caught by the seed input "two-regions" of pdx_mask_fuzzer.
+
+diff --git a/xen/include/xen/pdx.h b/xen/include/xen/pdx.h
+index 856fc3e8a0..8f58d56e47 100644
+--- a/xen/include/xen/pdx.h
++++ b/xen/include/xen/pdx.h
+@@ -157,7 +157,7 @@ extern unsigned long pfn_top_mask, ma_top_mask;
+ static inline unsigned long pfn_to_pdx_xlate(unsigned long pfn)
+ {
+     return (pfn & pfn_pdx_bottom_mask) |
+-           ((pfn & pfn_top_mask) >> pfn_pdx_hole_shift);
++           ((pfn & pfn_top_mask) << pfn_pdx_hole_shift);
+ }
+
+ /**
diff --git a/tools/fuzz/oss-verify/mutants/pdx-07.patch b/tools/fuzz/oss-verify/mutants/pdx-07.patch
new file mode 100644
index 0000000000..bf5efa3ef1
--- /dev/null
+++ b/tools/fuzz/oss-verify/mutants/pdx-07.patch
@@ -0,0 +1,13 @@
+Breaks a check of tools/fuzz/pdx/pdx-fuzzer.c:
+  Compression only takes holes out: no page frame moves up.
+Caught by the seed input "two-regions" of pdx_offset_fuzzer.
+
+diff --git a/xen/common/pdx.c b/xen/common/pdx.c
+index 23655ef3bd..d0b20f52d8 100644
+--- a/xen/common/pdx.c
++++ b/xen/common/pdx.c
+@@ -507,3 +507,3 @@ bool __init pfn_pdx_compression_setup(paddr_t base)
+-        pfn_pdx_lookup[idx] = ranges[i].base_pfn - (mask + 1) * i;
++        pfn_pdx_lookup[idx] = ranges[i].base_pfn + (mask + 1) * i;
+         pdx_pfn_lookup[i] = pfn_pdx_lookup[idx];
+         pfn_bases[idx] = ranges[i].base_pfn;
diff --git a/tools/fuzz/oss-verify/mutants/pdx-08.patch b/tools/fuzz/oss-verify/mutants/pdx-08.patch
new file mode 100644
index 0000000000..85379f97d1
--- /dev/null
+++ b/tools/fuzz/oss-verify/mutants/pdx-08.patch
@@ -0,0 +1,18 @@
+Breaks a check of tools/fuzz/pdx/pdx-fuzzer.c:
+  Two page frames of RAM never get the same PDX, and the PDXes are in
+  the order of the page frames.
+Caught by the seed input "two-regions" of pdx_mask_fuzzer.
+
+diff --git a/xen/common/pdx.c b/xen/common/pdx.c
+index 23655ef3bd..f7959a400a 100644
+--- a/xen/common/pdx.c
++++ b/xen/common/pdx.c
+@@ -290,7 +290,7 @@ bool __init pfn_pdx_compression_setup(paddr_t base)
+     pfn_pdx_bottom_mask = (1UL << bottom_shift) - 1;
+     ma_va_bottom_mask   = (PAGE_SIZE << bottom_shift) - 1;
+     pfn_hole_mask       = ((1UL << hole_shift) - 1) << bottom_shift;
+-    pfn_top_mask        = ~(pfn_pdx_bottom_mask | pfn_hole_mask);
++    pfn_top_mask        = 0;
+     ma_top_mask         = pfn_top_mask << PAGE_SHIFT;
+
+     return true;
diff --git a/tools/fuzz/oss-verify/mutants/pdx-09.patch b/tools/fuzz/oss-verify/mutants/pdx-09.patch
new file mode 100644
index 0000000000..8ee7865934
--- /dev/null
+++ b/tools/fuzz/oss-verify/mutants/pdx-09.patch
@@ -0,0 +1,14 @@
+Breaks a check of tools/fuzz/pdx/pdx-fuzzer.c:
+  Two page frames of RAM never get the same PDX, and the PDXes are in
+  the order of the page frames.
+Caught by the seed input "two-regions" of pdx_offset_fuzzer.
+
+diff --git a/xen/common/pdx.c b/xen/common/pdx.c
+index 23655ef3bd..b7ce62dca8 100644
+--- a/xen/common/pdx.c
++++ b/xen/common/pdx.c
+@@ -507,3 +507,3 @@ bool __init pfn_pdx_compression_setup(paddr_t base)
+-        pfn_pdx_lookup[idx] = ranges[i].base_pfn - (mask + 1) * i;
++        pfn_pdx_lookup[idx] = ranges[i].base_pfn;
+         pdx_pfn_lookup[i] = pfn_pdx_lookup[idx];
+         pfn_bases[idx] = ranges[i].base_pfn;
diff --git a/tools/fuzz/oss-verify/mutants/pdx-10.patch b/tools/fuzz/oss-verify/mutants/pdx-10.patch
new file mode 100644
index 0000000000..6e99de9d9b
--- /dev/null
+++ b/tools/fuzz/oss-verify/mutants/pdx-10.patch
@@ -0,0 +1,17 @@
+Breaks a check of tools/fuzz/pdx/pdx-fuzzer.c:
+  The translation of a page frame of RAM can be undone.
+Caught by the seed input "two-regions" of pdx_mask_fuzzer.
+
+diff --git a/xen/include/xen/pdx.h b/xen/include/xen/pdx.h
+index 856fc3e8a0..04a8785011 100644
+--- a/xen/include/xen/pdx.h
++++ b/xen/include/xen/pdx.h
+@@ -169,7 +169,7 @@ static inline unsigned long pfn_to_pdx_xlate(unsigned long pfn)
+ static inline unsigned long pdx_to_pfn_xlate(unsigned long pdx)
+ {
+     return (pdx & pfn_pdx_bottom_mask) |
+-           ((pdx << pfn_pdx_hole_shift) & pfn_top_mask);
++           ((pdx << (pfn_pdx_hole_shift + 1)) & pfn_top_mask);
+ }
+
+ /**
diff --git a/tools/fuzz/oss-verify/mutants/pdx-11.patch b/tools/fuzz/oss-verify/mutants/pdx-11.patch
new file mode 100644
index 0000000000..63c07e6f8c
--- /dev/null
+++ b/tools/fuzz/oss-verify/mutants/pdx-11.patch
@@ -0,0 +1,16 @@
+Breaks a check of tools/fuzz/pdx/pdx-fuzzer.c:
+  The translation of a page frame of RAM can be undone.
+Caught by the seed input "one-region" of pdx_offset_fuzzer.
+
+diff --git a/xen/include/xen/pdx.h b/xen/include/xen/pdx.h
+index 856fc3e8a0..8d8fa86a2a 100644
+--- a/xen/include/xen/pdx.h
++++ b/xen/include/xen/pdx.h
+@@ -229,6 +229,6 @@ static inline unsigned long pfn_to_pdx_xlate(unsigned long pfn)
+ static inline unsigned long pdx_to_pfn_xlate(unsigned long pdx)
+ {
+-    return pdx + pdx_pfn_lookup[PDX_TBL_IDX(pdx)];
++    return pdx + pdx_pfn_lookup[PDX_TBL_IDX(pdx)] + 1;
+ }
+
+ static inline unsigned long maddr_to_directmapoff_xlate(paddr_t ma)
diff --git a/tools/fuzz/oss-verify/mutants/pdx-12.patch b/tools/fuzz/oss-verify/mutants/pdx-12.patch
new file mode 100644
index 0000000000..6001814c45
--- /dev/null
+++ b/tools/fuzz/oss-verify/mutants/pdx-12.patch
@@ -0,0 +1,18 @@
+Breaks a check of tools/fuzz/pdx/pdx-fuzzer.c:
+  The direct map uses the same compression as the frame table: an
+  address is at its offset in the page of its PDX.
+Caught by the seed input "two-regions" of pdx_mask_fuzzer.
+
+diff --git a/xen/include/xen/pdx.h b/xen/include/xen/pdx.h
+index 856fc3e8a0..eef8a6e1a1 100644
+--- a/xen/include/xen/pdx.h
++++ b/xen/include/xen/pdx.h
+@@ -182,7 +182,7 @@ static inline unsigned long pdx_to_pfn_xlate(unsigned long pdx)
+ static inline unsigned long maddr_to_directmapoff_xlate(paddr_t ma)
+ {
+     return (((ma & ma_top_mask) >> pfn_pdx_hole_shift) |
+-            (ma & ma_va_bottom_mask));
++            (ma & pfn_pdx_bottom_mask));
+ }
+
+ /**
diff --git a/tools/fuzz/oss-verify/mutants/pdx-13.patch b/tools/fuzz/oss-verify/mutants/pdx-13.patch
new file mode 100644
index 0000000000..57dd1fa430
--- /dev/null
+++ b/tools/fuzz/oss-verify/mutants/pdx-13.patch
@@ -0,0 +1,17 @@
+Breaks a check of tools/fuzz/pdx/pdx-fuzzer.c:
+  The direct map uses the same compression as the frame table: an
+  address is at its offset in the page of its PDX.
+Caught by the seed input "two-regions" of pdx_offset_fuzzer.
+
+diff --git a/xen/include/xen/pdx.h b/xen/include/xen/pdx.h
+index 856fc3e8a0..c3f226693c 100644
+--- a/xen/include/xen/pdx.h
++++ b/xen/include/xen/pdx.h
+@@ -234,6 +234,6 @@ static inline unsigned long pdx_to_pfn_xlate(unsigned long pdx)
+ static inline unsigned long maddr_to_directmapoff_xlate(paddr_t ma)
+ {
+-    return ma - ((paddr_t)pfn_pdx_lookup[MADDR_TBL_IDX(ma)] << PAGE_SHIFT);
++    return ma - ((paddr_t)pfn_pdx_lookup[MADDR_TBL_IDX(ma)] << (PAGE_SHIFT - 1));
+ }
+
+ static inline paddr_t directmapoff_to_maddr_xlate(unsigned long offset)
diff --git a/tools/fuzz/oss-verify/mutants/pdx-14.patch b/tools/fuzz/oss-verify/mutants/pdx-14.patch
new file mode 100644
index 0000000000..9337cc8586
--- /dev/null
+++ b/tools/fuzz/oss-verify/mutants/pdx-14.patch
@@ -0,0 +1,17 @@
+Breaks a check of tools/fuzz/pdx/pdx-fuzzer.c:
+  An offset in the direct map translates back to its address.
+Caught by the seed input "two-regions" of pdx_mask_fuzzer.
+
+diff --git a/xen/include/xen/pdx.h b/xen/include/xen/pdx.h
+index 856fc3e8a0..98c0e44585 100644
+--- a/xen/include/xen/pdx.h
++++ b/xen/include/xen/pdx.h
+@@ -194,7 +194,7 @@ static inline unsigned long maddr_to_directmapoff_xlate(paddr_t ma)
+ static inline paddr_t directmapoff_to_maddr_xlate(unsigned long offset)
+ {
+     return ((((paddr_t)offset << pfn_pdx_hole_shift) & ma_top_mask) |
+-            (offset & ma_va_bottom_mask));
++            (offset & pfn_pdx_bottom_mask));
+ }
+
+ #elif defined(CONFIG_PDX_OFFSET_COMPRESSION) /* CONFIG_PDX_MASK_COMPRESSION */
diff --git a/tools/fuzz/oss-verify/mutants/pdx-15.patch b/tools/fuzz/oss-verify/mutants/pdx-15.patch
new file mode 100644
index 0000000000..5d9b1c887a
--- /dev/null
+++ b/tools/fuzz/oss-verify/mutants/pdx-15.patch
@@ -0,0 +1,17 @@
+Breaks a check of tools/fuzz/pdx/pdx-fuzzer.c:
+  An offset in the direct map translates back to its address.
+Caught by the seed input "two-regions" of pdx_offset_fuzzer.
+
+diff --git a/xen/include/xen/pdx.h b/xen/include/xen/pdx.h
+index 856fc3e8a0..1363f5942f 100644
+--- a/xen/include/xen/pdx.h
++++ b/xen/include/xen/pdx.h
+@@ -239,7 +239,7 @@ static inline unsigned long maddr_to_directmapoff_xlate(paddr_t ma)
+ static inline paddr_t directmapoff_to_maddr_xlate(unsigned long offset)
+ {
+     return offset + ((paddr_t)pdx_pfn_lookup[DMAPOFF_TBL_IDX(offset)] <<
+-                     PAGE_SHIFT);
++                     (PAGE_SHIFT - 1));
+ }
+
+ #endif /* CONFIG_PDX_OFFSET_COMPRESSION */
diff --git a/tools/fuzz/oss-verify/mutants/rangeset-01.patch b/tools/fuzz/oss-verify/mutants/rangeset-01.patch
new file mode 100644
index 0000000000..b981e8e72c
--- /dev/null
+++ b/tools/fuzz/oss-verify/mutants/rangeset-01.patch
@@ -0,0 +1,16 @@
+Breaks a check of tools/fuzz/rangeset/rangeset-fuzzer.c:
+  A report gives exactly the ranges of the set inside the window, lowest
+  first, with their true bounds.
+Caught by the seed input "report-window" of rangeset_fuzzer.
+
+diff --git a/xen/common/rangeset.c b/xen/common/rangeset.c
+index 2c0c1bfc08..48ebba8d09 100644
+--- a/xen/common/rangeset.c
++++ b/xen/common/rangeset.c
+@@ -300,5 +300,5 @@ int rangeset_report_ranges(
+     for ( x = first_range(r); x && (x->s <= e) && !rc; x = next_range(r, x) )
+         if ( x->e >= s )
+-            rc = cb(max(x->s, s), min(x->e, e), ctxt);
++            rc = cb(x->s, min(x->e, e), ctxt);
+
+     read_unlock(&r->lock);
diff --git a/tools/fuzz/oss-verify/mutants/rangeset-02.patch b/tools/fuzz/oss-verify/mutants/rangeset-02.patch
new file mode 100644
index 0000000000..e43c0f01fb
--- /dev/null
+++ b/tools/fuzz/oss-verify/mutants/rangeset-02.patch
@@ -0,0 +1,15 @@
+Breaks a check of tools/fuzz/rangeset/rangeset-fuzzer.c:
+  A report gives no range that the set does not have.
+Caught by the seed input "report-window" of rangeset_fuzzer.
+
+diff --git a/xen/common/rangeset.c b/xen/common/rangeset.c
+index 2c0c1bfc08..f0d34d7e96 100644
+--- a/xen/common/rangeset.c
++++ b/xen/common/rangeset.c
+@@ -300,5 +300,5 @@ int rangeset_report_ranges(
+     for ( x = first_range(r); x && (x->s <= e) && !rc; x = next_range(r, x) )
+-        if ( x->e >= s )
++        if ( 1 )
+             rc = cb(max(x->s, s), min(x->e, e), ctxt);
+
+     read_unlock(&r->lock);
diff --git a/tools/fuzz/oss-verify/mutants/rangeset-03.patch b/tools/fuzz/oss-verify/mutants/rangeset-03.patch
new file mode 100644
index 0000000000..f27ac58601
--- /dev/null
+++ b/tools/fuzz/oss-verify/mutants/rangeset-03.patch
@@ -0,0 +1,16 @@
+Breaks a check of tools/fuzz/rangeset/rangeset-fuzzer.c:
+  The set holds exactly the numbers that the calls so far put in it.
+Caught by the seed input "remove-split" of rangeset_fuzzer.
+
+diff --git a/xen/common/rangeset.c b/xen/common/rangeset.c
+index 2c0c1bfc08..683d560afb 100644
+--- a/xen/common/rangeset.c
++++ b/xen/common/rangeset.c
+@@ -210,6 +210,6 @@ int rangeset_remove_range(
+             y->s = e + 1;
+             y->e = x->e;
+-            x->e = s - 1;
++            x->e = s;
+
+             insert_range(r, x, y);
+         }
diff --git a/tools/fuzz/oss-verify/mutants/rangeset-04.patch b/tools/fuzz/oss-verify/mutants/rangeset-04.patch
new file mode 100644
index 0000000000..625d3d8e67
--- /dev/null
+++ b/tools/fuzz/oss-verify/mutants/rangeset-04.patch
@@ -0,0 +1,17 @@
+Breaks a check of tools/fuzz/rangeset/rangeset-fuzzer.c:
+  A set is empty exactly when it has no member.
+Caught by the seed input "add-across" of rangeset_fuzzer.
+
+diff --git a/xen/common/rangeset.c b/xen/common/rangeset.c
+index 2c0c1bfc08..9fd41adced 100644
+--- a/xen/common/rangeset.c
++++ b/xen/common/rangeset.c
+@@ -431,7 +431,7 @@ bool rangeset_contains_singleton(
+ bool rangeset_is_empty(
+     const struct rangeset *r)
+ {
+-    return ((r == NULL) || list_empty(&r->range_list));
++    return ((r == NULL) || !list_empty(&r->range_list));
+ }
+
+ struct rangeset *rangeset_new(
diff --git a/tools/fuzz/oss-verify/mutants/rangeset-05.patch b/tools/fuzz/oss-verify/mutants/rangeset-05.patch
new file mode 100644
index 0000000000..b1d96d751f
--- /dev/null
+++ b/tools/fuzz/oss-verify/mutants/rangeset-05.patch
@@ -0,0 +1,14 @@
+Breaks a check of tools/fuzz/rangeset/rangeset-fuzzer.c:
+  A call that needs a range the limit does not leave must fail.
+Caught by the seed input "limit-add" of rangeset_fuzzer.
+
+diff --git a/xen/common/rangeset.c b/xen/common/rangeset.c
+index 2c0c1bfc08..d003e05593 100644
+--- a/xen/common/rangeset.c
++++ b/xen/common/rangeset.c
+@@ -101,4 +101,4 @@ static struct range *alloc_range(
+-    if ( r->nr_ranges == 0 )
++    if ( r->nr_ranges == -2 )
+         return NULL;
+
+     x = xmalloc(struct range);
diff --git a/tools/fuzz/oss-verify/mutants/rangeset-06.patch b/tools/fuzz/oss-verify/mutants/rangeset-06.patch
new file mode 100644
index 0000000000..2c2ebe4c3f
--- /dev/null
+++ b/tools/fuzz/oss-verify/mutants/rangeset-06.patch
@@ -0,0 +1,16 @@
+Breaks a check of tools/fuzz/rangeset/rangeset-fuzzer.c:
+  The only error is -ENOMEM, and only for a call that needs a new range.
+Caught by the seed input "limit-add" of rangeset_fuzzer.
+
+diff --git a/xen/common/rangeset.c b/xen/common/rangeset.c
+index 2c0c1bfc08..b19b86bb4f 100644
+--- a/xen/common/rangeset.c
++++ b/xen/common/rangeset.c
+@@ -132,6 +132,6 @@ int rangeset_add_range(
+             x = alloc_range(r);
+             if ( x == NULL )
+             {
+-                rc = -ENOMEM;
++                rc = -EINVAL;
+                 goto out;
+             }
diff --git a/tools/fuzz/oss-verify/mutants/rangeset-07.patch b/tools/fuzz/oss-verify/mutants/rangeset-07.patch
new file mode 100644
index 0000000000..dba0d89898
--- /dev/null
+++ b/tools/fuzz/oss-verify/mutants/rangeset-07.patch
@@ -0,0 +1,14 @@
+Breaks a check of tools/fuzz/rangeset/rangeset-fuzzer.c:
+  No allocation is refused here, so the limit is the only cause.
+Caught by the seed input "add-across" of rangeset_fuzzer.
+
+diff --git a/xen/common/rangeset.c b/xen/common/rangeset.c
+index 2c0c1bfc08..d003e05593 100644
+--- a/xen/common/rangeset.c
++++ b/xen/common/rangeset.c
+@@ -101,4 +101,4 @@ static struct range *alloc_range(
+-    if ( r->nr_ranges == 0 )
++    if ( r->nr_ranges == -2 )
+         return NULL;
+
+     x = xmalloc(struct range);
diff --git a/tools/fuzz/oss-verify/mutants/rangeset-08.patch b/tools/fuzz/oss-verify/mutants/rangeset-08.patch
new file mode 100644
index 0000000000..573be95a34
--- /dev/null
+++ b/tools/fuzz/oss-verify/mutants/rangeset-08.patch
@@ -0,0 +1,17 @@
+Breaks a check of tools/fuzz/rangeset/rangeset-fuzzer.c:
+  The call ends at the step that the limit stops, with -ENOMEM and set k
+  as it was before that step.  With no limit in the way it succeeds, and
+  set k holds each member of both sets (merge), or none of set j
+  (subtract).
+Caught by the seed input "limit-merge" of rangeset_fuzzer.
+
+diff --git a/xen/common/rangeset.c b/xen/common/rangeset.c
+index 2c0c1bfc08..187edb30a4 100644
+--- a/xen/common/rangeset.c
++++ b/xen/common/rangeset.c
+@@ -393,4 +393,4 @@ static int cf_check merge(unsigned long s, unsigned long e, void *data)
+-    return rangeset_add_range(r, s, e);
++    (void)rangeset_add_range(r, s, e); return 0;
+ }
+
+ int rangeset_merge(struct rangeset *r1, struct rangeset *r2)
diff --git a/tools/fuzz/oss-verify/mutants/rangeset-09.patch b/tools/fuzz/oss-verify/mutants/rangeset-09.patch
new file mode 100644
index 0000000000..81971b4609
--- /dev/null
+++ b/tools/fuzz/oss-verify/mutants/rangeset-09.patch
@@ -0,0 +1,15 @@
+Breaks a check of tools/fuzz/rangeset/rangeset-fuzzer.c:
+  The callback is not called again once it returned a value other than
+  zero, which it does when it has taken all the numbers it wants.
+Caught by the seed input "consume" of rangeset_fuzzer.
+
+diff --git a/xen/common/rangeset.c b/xen/common/rangeset.c
+index 2c0c1bfc08..af0d8cdf80 100644
+--- a/xen/common/rangeset.c
++++ b/xen/common/rangeset.c
+@@ -381,4 +381,4 @@ int rangeset_consume_ranges(struct rangeset *r,
+-        if ( rc )
++        if ( !rc )
+             break;
+     }
+     write_unlock(&r->lock);
diff --git a/tools/fuzz/oss-verify/mutants/rangeset-10.patch b/tools/fuzz/oss-verify/mutants/rangeset-10.patch
new file mode 100644
index 0000000000..dffad47373
--- /dev/null
+++ b/tools/fuzz/oss-verify/mutants/rangeset-10.patch
@@ -0,0 +1,16 @@
+Breaks a check of tools/fuzz/rangeset/rangeset-fuzzer.c:
+  Each call gets the lowest range that is left in the set.
+Caught by the seed input "consume" of rangeset_fuzzer.
+
+diff --git a/xen/common/rangeset.c b/xen/common/rangeset.c
+index 2c0c1bfc08..059ced3c8c 100644
+--- a/xen/common/rangeset.c
++++ b/xen/common/rangeset.c
+@@ -369,6 +369,6 @@ int rangeset_consume_ranges(struct rangeset *r,
+     while ( !rangeset_is_empty(r) )
+     {
+         unsigned long consumed = 0;
+-        struct range *x = first_range(r);
++        struct range *x = next_range(r, first_range(r)) ?: first_range(r);
+
+         rc = cb(x->s, x->e, ctxt, &consumed);
diff --git a/tools/fuzz/oss-verify/mutants/rangeset-11.patch b/tools/fuzz/oss-verify/mutants/rangeset-11.patch
new file mode 100644
index 0000000000..ee38b42c33
--- /dev/null
+++ b/tools/fuzz/oss-verify/mutants/rangeset-11.patch
@@ -0,0 +1,16 @@
+Breaks a check of tools/fuzz/rangeset/rangeset-fuzzer.c:
+  A range is contained when each of its numbers is a member.
+Caught by the seed input "queries" of rangeset_fuzzer.
+
+diff --git a/xen/common/rangeset.c b/xen/common/rangeset.c
+index 2c0c1bfc08..95ca267bdf 100644
+--- a/xen/common/rangeset.c
++++ b/xen/common/rangeset.c
+@@ -264,6 +264,6 @@ bool rangeset_contains_range(
+     read_lock(&r->lock);
+     x = find_range(r, s);
+-    contains = (x && (x->e >= e));
++    contains = (x && (x->e >= s));
+     read_unlock(&r->lock);
+
+     return contains;
diff --git a/tools/fuzz/oss-verify/mutants/rangeset-12.patch b/tools/fuzz/oss-verify/mutants/rangeset-12.patch
new file mode 100644
index 0000000000..9108909f02
--- /dev/null
+++ b/tools/fuzz/oss-verify/mutants/rangeset-12.patch
@@ -0,0 +1,16 @@
+Breaks a check of tools/fuzz/rangeset/rangeset-fuzzer.c:
+  A range overlaps when one or more of its numbers is a member.
+Caught by the seed input "queries" of rangeset_fuzzer.
+
+diff --git a/xen/common/rangeset.c b/xen/common/rangeset.c
+index 2c0c1bfc08..ffb8a754a3 100644
+--- a/xen/common/rangeset.c
++++ b/xen/common/rangeset.c
+@@ -283,6 +283,6 @@ bool rangeset_overlaps_range(
+     read_lock(&r->lock);
+     x = find_range(r, e);
+-    overlaps = (x && (s <= x->e));
++    overlaps = (x && (e <= x->e));
+     read_unlock(&r->lock);
+
+     return overlaps;
diff --git a/tools/fuzz/oss-verify/mutants/rangeset-13.patch b/tools/fuzz/oss-verify/mutants/rangeset-13.patch
new file mode 100644
index 0000000000..f45e91d41d
--- /dev/null
+++ b/tools/fuzz/oss-verify/mutants/rangeset-13.patch
@@ -0,0 +1,16 @@
+Breaks a check of tools/fuzz/rangeset/rangeset-fuzzer.c:
+  The call returns what the callback returned last, or 0 when the set
+  was empty.  That it took exactly the numbers that the callback said it
+  took is checked against the model after it.
+Caught by the seed input "consume" of rangeset_fuzzer.
+
+diff --git a/xen/common/rangeset.c b/xen/common/rangeset.c
+index 2c0c1bfc08..eadd505be7 100644
+--- a/xen/common/rangeset.c
++++ b/xen/common/rangeset.c
+@@ -386,4 +386,4 @@ int rangeset_consume_ranges(struct rangeset *r,
+-    return rc;
++    return 0;
+ }
+
+ static int cf_check merge(unsigned long s, unsigned long e, void *data)
diff --git a/tools/fuzz/oss-verify/mutants/vpci-01.patch b/tools/fuzz/oss-verify/mutants/vpci-01.patch
new file mode 100644
index 0000000000..1c9e65689a
--- /dev/null
+++ b/tools/fuzz/oss-verify/mutants/vpci-01.patch
@@ -0,0 +1,15 @@
+Breaks a check of tools/fuzz/vpci/vpci-fuzzer.c:
+  A handler is called for its own register, and an access visits the
+  registers it touches in ascending order, each one once.
+Caught by the seed input "read-inside" of vpci_fuzzer.
+
+diff --git a/xen/drivers/vpci/vpci.c b/xen/drivers/vpci/vpci.c
+index 9e2c27e3a3..cd8c95281a 100644
+--- a/xen/drivers/vpci/vpci.c
++++ b/xen/drivers/vpci/vpci.c
+@@ -538,4 +538,4 @@ uint32_t vpci_read(pci_sbdf_t sbdf, unsigned int reg, unsigned int size)
+-        val = r->read(pdev, r->offset, r->private);
++        val = r->read(pdev, emu.offset, r->private);
+         val &= ~(r->rsvdp_mask | r->rsvdz_mask);
+
+         /* Check if the read is in the middle of a register. */
diff --git a/tools/fuzz/oss-verify/mutants/vpci-02.patch b/tools/fuzz/oss-verify/mutants/vpci-02.patch
new file mode 100644
index 0000000000..0b2e5ea4c7
--- /dev/null
+++ b/tools/fuzz/oss-verify/mutants/vpci-02.patch
@@ -0,0 +1,18 @@
+Breaks a check of tools/fuzz/vpci/vpci-fuzzer.c:
+  Each byte that is read comes from the register that holds it, at its
+  place in that register, and from the hardware (all ones here) where no
+  register is.
+Caught by the seed input "read-inside" of vpci_fuzzer.
+
+diff --git a/xen/drivers/vpci/vpci.c b/xen/drivers/vpci/vpci.c
+index 9e2c27e3a3..12e63cb297 100644
+--- a/xen/drivers/vpci/vpci.c
++++ b/xen/drivers/vpci/vpci.c
+@@ -541,6 +541,6 @@ uint32_t vpci_read(pci_sbdf_t sbdf, unsigned int reg, unsigned int size)
+         /* Check if the read is in the middle of a register. */
+         if ( r->offset < emu.offset )
+-            val >>= (emu.offset - r->offset) * 8;
++            val >>= (emu.offset - r->offset) * 4;
+
+         /* Find the intersection size between the two sets. */
+         read_size = min(emu.offset + emu.size, r->offset + r->size) -
diff --git a/tools/fuzz/oss-verify/mutants/vpci-03.patch b/tools/fuzz/oss-verify/mutants/vpci-03.patch
new file mode 100644
index 0000000000..5f0fc44957
--- /dev/null
+++ b/tools/fuzz/oss-verify/mutants/vpci-03.patch
@@ -0,0 +1,15 @@
+Breaks a check of tools/fuzz/vpci/vpci-fuzzer.c:
+  A read calls the read handler of each register it touches once, and no
+  other handler.
+Caught by the seed input "read-inside" of vpci_fuzzer.
+
+diff --git a/xen/drivers/vpci/vpci.c b/xen/drivers/vpci/vpci.c
+index 9e2c27e3a3..1f336bdac9 100644
+--- a/xen/drivers/vpci/vpci.c
++++ b/xen/drivers/vpci/vpci.c
+@@ -538,4 +538,4 @@ uint32_t vpci_read(pci_sbdf_t sbdf, unsigned int reg, unsigned int size)
+-        val = r->read(pdev, r->offset, r->private);
++        val = r->read(pdev, r->offset, r->private) | r->read(pdev, r->offset, r->private);
+         val &= ~(r->rsvdp_mask | r->rsvdz_mask);
+
+         /* Check if the read is in the middle of a register. */
diff --git a/tools/fuzz/oss-verify/mutants/vpci-04.patch b/tools/fuzz/oss-verify/mutants/vpci-04.patch
new file mode 100644
index 0000000000..33e00cc36d
--- /dev/null
+++ b/tools/fuzz/oss-verify/mutants/vpci-04.patch
@@ -0,0 +1,17 @@
+Breaks a check of tools/fuzz/vpci/vpci-fuzzer.c:
+  A write calls no handler of a register it does not touch.
+Caught by the seed input "write-across" of vpci_fuzzer.
+
+diff --git a/xen/drivers/vpci/vpci.c b/xen/drivers/vpci/vpci.c
+index 9e2c27e3a3..0d01246e28 100644
+--- a/xen/drivers/vpci/vpci.c
++++ b/xen/drivers/vpci/vpci.c
+@@ -203,7 +203,7 @@ static int vpci_register_cmp(const struct vpci_register *r1,
+ {
+     /* Return 0 if registers overlap. */
+     if ( r1->offset < r2->offset + r2->size &&
+-         r2->offset < r1->offset + r1->size )
++         r2->offset <= r1->offset + r1->size )
+         return 0;
+     if ( r1->offset < r2->offset )
+         return -1;
diff --git a/tools/fuzz/oss-verify/mutants/vpci-05.patch b/tools/fuzz/oss-verify/mutants/vpci-05.patch
new file mode 100644
index 0000000000..a8ce24625e
--- /dev/null
+++ b/tools/fuzz/oss-verify/mutants/vpci-05.patch
@@ -0,0 +1,17 @@
+Breaks a check of tools/fuzz/vpci/vpci-fuzzer.c:
+  A write calls the write handler of each register it touches once, with
+  that value, and reads the register at most once.
+Caught by the seed input "masks" of vpci_fuzzer.
+
+diff --git a/xen/drivers/vpci/vpci.c b/xen/drivers/vpci/vpci.c
+index 9e2c27e3a3..003c61b9dd 100644
+--- a/xen/drivers/vpci/vpci.c
++++ b/xen/drivers/vpci/vpci.c
+@@ -582,6 +582,6 @@ static void vpci_write_helper(const struct pci_dev *pdev,
+     if ( (size != r->size) || preserved_mask )
+     {
+         curval = r->read(pdev, r->offset, r->private);
+-        curval &= ~r->rw1c_mask;
++        curval &= r->rw1c_mask;
+         data = merge_result(curval, data, size, offset);
+     }
diff --git a/tools/fuzz/oss-verify/mutants/vpci-06.patch b/tools/fuzz/oss-verify/mutants/vpci-06.patch
new file mode 100644
index 0000000000..85a2e0209e
--- /dev/null
+++ b/tools/fuzz/oss-verify/mutants/vpci-06.patch
@@ -0,0 +1,18 @@
+Breaks a check of tools/fuzz/vpci/vpci-fuzzer.c:
+  An invalid register is refused with -EINVAL, one that shares a byte
+  with a register that is there with -EEXIST, and each other one is
+  added.
+Caught by the seed input "add-invalid" of vpci_fuzzer.
+
+diff --git a/xen/drivers/vpci/vpci.c b/xen/drivers/vpci/vpci.c
+index 9e2c27e3a3..5bcd5c3349 100644
+--- a/xen/drivers/vpci/vpci.c
++++ b/xen/drivers/vpci/vpci.c
+@@ -274,6 +274,6 @@ int vpci_add_register_mask(struct vpci *vpci, vpci_read_t *read_handler,
+     /* Some sanity checks. */
+     if ( (size != 1 && size != 2 && size != 4) ||
+-         offset >= PCI_CFG_SPACE_EXP_SIZE || (offset & (size - 1)) ||
++         offset >= PCI_CFG_SPACE_EXP_SIZE ||
+          (!read_handler && !write_handler) || (ro_mask & rw1c_mask) ||
+          (ro_mask & rsvdp_mask) || (ro_mask & rsvdz_mask) ||
+          (rw1c_mask & rsvdp_mask) || (rw1c_mask & rsvdz_mask) ||
diff --git a/tools/fuzz/oss-verify/mutants/vpci-07.patch b/tools/fuzz/oss-verify/mutants/vpci-07.patch
new file mode 100644
index 0000000000..05bada35e1
--- /dev/null
+++ b/tools/fuzz/oss-verify/mutants/vpci-07.patch
@@ -0,0 +1,15 @@
+Breaks a check of tools/fuzz/vpci/vpci-fuzzer.c:
+
+Caught by the seed input "remove-partial" of vpci_fuzzer.
+
+diff --git a/xen/drivers/vpci/vpci.c b/xen/drivers/vpci/vpci.c
+index 9e2c27e3a3..329ba0b9a6 100644
+--- a/xen/drivers/vpci/vpci.c
++++ b/xen/drivers/vpci/vpci.c
+@@ -351,5 +351,5 @@ int vpci_remove_registers(struct vpci *vpci, unsigned int start,
+         /* Return error if registers overlap but not inside. */
+-        if ( rm->offset + rm->size > start && rm->offset < end )
++        if ( rm->offset + rm->size > end && rm->offset < end )
+         {
+             spin_unlock(&vpci->lock);
+             return -ERANGE;
diff --git a/tools/fuzz/oss-verify/mutants/x86-decode-01.patch b/tools/fuzz/oss-verify/mutants/x86-decode-01.patch
new file mode 100644
index 0000000000..ccd4800ec6
--- /dev/null
+++ b/tools/fuzz/oss-verify/mutants/x86-decode-01.patch
@@ -0,0 +1,18 @@
+Breaks a check of tools/fuzz/x86_instruction_decoder/fuzz-decode.c:
+  The decoder fetches the instruction front to back: each fetch starts
+  at the byte after the one that the fetch before it ended with.
+Caught by the seed input "mov-imm32" of x86_decode_fuzzer.
+
+diff --git a/xen/arch/x86/x86_emulate/decode.c b/xen/arch/x86/x86_emulate/decode.c
+index dd51c04c9e..e127c0c67b 100644
+--- a/xen/arch/x86/x86_emulate/decode.c
++++ b/xen/arch/x86/x86_emulate/decode.c
+@@ -614,7 +614,7 @@ static unsigned int decode_disp8scale(enum disp8scale scale,
+ /* Fetch next part of the instruction being emulated. */
+ #define insn_fetch_bytes(_size) ({                                    \
+    unsigned long _x = 0, _ip = s->ip;                                 \
+-   s->ip += (_size); /* real hardware doesn't truncate */             \
++   s->ip += (_size) + 1; /* real hardware doesn't truncate */             \
+    generate_exception_if((uint8_t)(s->ip -                            \
+                                    ctxt->regs->r(ip)) > MAX_INST_LEN, \
+                          X86_EXC_GP, 0);                              \
diff --git a/tools/fuzz/oss-verify/mutants/x86-decode-02.patch b/tools/fuzz/oss-verify/mutants/x86-decode-02.patch
new file mode 100644
index 0000000000..d099d9f052
--- /dev/null
+++ b/tools/fuzz/oss-verify/mutants/x86-decode-02.patch
@@ -0,0 +1,17 @@
+Breaks a check of tools/fuzz/x86_instruction_decoder/fuzz-decode.c:
+  A decoded instruction is 1 to 15 bytes long.
+Caught by the seed input "prefixes-16" of x86_decode_fuzzer.
+
+diff --git a/xen/arch/x86/x86_emulate/decode.c b/xen/arch/x86/x86_emulate/decode.c
+index dd51c04c9e..9c7b6e3e06 100644
+--- a/xen/arch/x86/x86_emulate/decode.c
++++ b/xen/arch/x86/x86_emulate/decode.c
+@@ -616,7 +616,7 @@ static unsigned int decode_disp8scale(enum disp8scale scale,
+    unsigned long _x = 0, _ip = s->ip;                                 \
+    s->ip += (_size); /* real hardware doesn't truncate */             \
+    generate_exception_if((uint8_t)(s->ip -                            \
+-                                   ctxt->regs->r(ip)) > MAX_INST_LEN, \
++                                   ctxt->regs->r(ip)) > MAX_INST_LEN + 1, \
+                          X86_EXC_GP, 0);                              \
+    rc = ops->insn_fetch(_ip, &_x, _size, ctxt);                       \
+    if ( rc ) goto done;                                               \
diff --git a/tools/fuzz/oss-verify/mutants/x86-decode-03.patch b/tools/fuzz/oss-verify/mutants/x86-decode-03.patch
new file mode 100644
index 0000000000..fe33422157
--- /dev/null
+++ b/tools/fuzz/oss-verify/mutants/x86-decode-03.patch
@@ -0,0 +1,16 @@
+Breaks a check of tools/fuzz/x86_instruction_decoder/fuzz-decode.c:
+  Its length is the number of bytes that the decoder fetched: no byte
+  that was read is left out of the length, and none that was not read is
+  counted.
+Caught by the seed input "mov-imm32" of x86_decode_fuzzer.
+
+diff --git a/xen/arch/x86/x86_emulate/util.c b/xen/arch/x86/x86_emulate/util.c
+index 62913adf21..af2db2d02c 100644
+--- a/xen/arch/x86/x86_emulate/util.c
++++ b/xen/arch/x86/x86_emulate/util.c
+@@ -48,4 +48,4 @@ unsigned int x86_insn_length(const struct x86_emulate_state *s,
+-    return s->ip - ctxt->regs->r(ip);
++    return s->ip - ctxt->regs->r(ip) + 1;
+ }
+
+ /*
-- 
2.47.3


