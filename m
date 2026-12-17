Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BD38606A31D
	for <xen-devel@archiver.kernel.org>; Thu, 17 Dec 2026 08:03:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=valinux.co.jp header.i=@valinux.co.jp header.a=rsa-sha256 header.s=selector1 header.b=RK5oNPYG
Received: from list by lists.xenproject.org with outflank-mailman.1536463.1716572 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xe6Ro-0006O6-KY; Thu, 17 Dec 2026 08:02:44 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1536463.1716572; Thu, 17 Dec 2026 08:02:44 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xe6Ro-0006Nz-Hk; Thu, 17 Dec 2026 08:02:44 +0000
Received: by outflank-mailman (input) for mailman id 1536463;
 Thu, 17 Dec 2026 08:02:43 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <takakura@valinux.co.jp>) id 1xe6Rm-0006Nr-3q
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 08:02:43 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xe6Rk-00CvxC-VC
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 09:02:40 +0100
Received: from [10.42.69.2] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <takakura@valinux.co.jp>)
 id 6b239718-8faa-0a2a0a5109dd-0a2a4502b34a-34
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 09:02:39 +0100
Received: from [40.107.74.95]
 (helo=OS0P286CU010.outbound.protection.outlook.com)
 by tlsNG-720697.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <takakura@valinux.co.jp>)
 id 6b23971d-4900-0a2a45020019-286b4a5f4857-3
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 09:02:39 +0100
Received: from TY5P286MB319683.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:403:511::19) by TY5P286MB847083.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:403:511::5) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Thu, 17 Dec
 2026 08:02:35 +0000
Received: from TY5P286MB319683.JPNP286.PROD.OUTLOOK.COM
 ([fe80::5f8d:a6bf:3b84:5a82]) by TY5P286MB319683.JPNP286.PROD.OUTLOOK.COM
 ([fe80::5f8d:a6bf:3b84:5a82%6]) with mapi id 15.21.0731.005; Thu, 17 Dec 2026
 08:02:35 +0000
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=selector1 header.d=valinux.co.jp header.i="@valinux.co.jp" header.h="From:Date:Subject:Message-Id:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck"
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=s940lDIwW6wWUlp2CJ/2W4JpX8yNro10k/a8lTEv2U4BzkQlYTp/a5FHxABr32H4G9tTEx4KPLixOKK35A0g0oWQSADYnMfUnLtTIyOfGFBn/ItCeSc4JPoYTW29s/ROQLQul0TSI0DFlM2ItXUb0xybu5Wv5ub/xlaMqavKGrhHNuQTTO37Yaxmn/D4iHDFkydX7b50v/FPJXyM7Dom/R9vX1hWnWvw5VBpuJhUhFBEbKxXSJDhhkECsQW7Pf2zB+U5BMFM1UGyhzHsHwHqgMmT59w39F79OVhl2l0J5AvO0DfpEPrc7XvxmQ7pLqbtY1mY4Bnq4bDdLNrb8fPu2w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=46CqSyhKXiuwL0B9pC9/+Ym7YpDoc5302bP28AxBcMw=;
 b=As9Lf14C+kEf7Esc4QTHWUMVDUspoPGwoLzE2O7suU0qcqPYWqMWVDRVus+OK2MyWsvRp8EIyW3cFK5oQPEJ+Ap1aQO5NJZovm8SOV/7X8A7w7cF7inqgMWBoyYYoxV+fQSgjD4jSA3pZD0Eyq/k4iB2FRojG5s6rBPw2CgL+tzLHw0DJpYkoBptsOXPVD+Tl4xpRPYBevuk6sKXQCPJbyXg9yO51cMcc9dIOjzX5LtibIcvpKYWsuAblSY4oexz0cPSXOJ9eN8DsxdmL4BxWw2g84rPNnZzVPlEgf5IZJ+PTCrJnwVqV10KPFbgJFOYG0SBnpRq8sw+/6TQZfbnYA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=valinux.co.jp; dmarc=pass action=none
 header.from=valinux.co.jp; dkim=pass header.d=valinux.co.jp; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=valinux.co.jp;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=46CqSyhKXiuwL0B9pC9/+Ym7YpDoc5302bP28AxBcMw=;
 b=RK5oNPYGuR8e7J5+Ot+0T8XRRuRMUj9DecaLfprlyJ+VODkA4aeXvbMfFJDtU0pS+Hc5xQ+t+fE93y+hsHBM8syEPb6JCHGIJ0L4p6anUbXCPwGWytxocXNtwbJ8+e/7GER2JhEJb8W0xq6p12QygBNXBrGoAM8ZJ4XKzNLnx3M=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=valinux.co.jp;
From: Ryo Takakura <takakura@valinux.co.jp>
To: sstabellini@kernel.org
Cc: andrew.cooper3@citrix.com,
	anthony.perard@vates.tech,
	bernhard.kaindl@citrix.com,
	jbeulich@suse.com,
	julien@xen.org,
	michal.orzel@amd.com,
	roger@xenproject.org,
	ross.lagerwall@citrix.com,
	takakura@valinux.co.jp,
	xen-devel@lists.xenproject.org
Subject: Re: [RFC v2 1/5] xen: livepatch: enable attaching callbacks
Date: Thu, 17 Dec 2026 17:02:26 +0900
Message-Id: <20261217080226.39261-1-takakura@valinux.co.jp>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <05b24caa-3c04-1c4f-95a8-310d90ef0d12@kernel.org>
References: <05b24caa-3c04-1c4f-95a8-310d90ef0d12@kernel.org>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: OS3P286CA0084.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:604:1f6::8) To TY5P286MB319683.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:403:511::19)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: TY5P286MB319683:EE_|TY5P286MB847083:EE_
X-MS-Office365-Filtering-Correlation-Id: 455505ea-c9f9-45a4-7e99-08df5c141c01
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|7416014|18002099003|22082099003|10067099003|261028144727099003|261022075727099003|261021123027099003|261102123227099003|261009223027099003|261026140227099003|261022105027099003|261021121427099003|261026121527099003|56012099006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info:
	JNeLX6OClszmka3T6MdzOwpBJQ4mvBUa5zLbLZ9PqxvH5qLDV8c7crn2qNcDnV0uV3BDtkNtGw9PIY2y2XWC0gcCuT7td/UocB2e3BS5VpKrhGx7HwAQdhprz7Q5C+ScLveYMQSHspsL63dYNYOpgVNKXFKOSbq8DfoljSaztxGH6Ths2dXnDiqxI7P4kI7b/fWkcSY1wO0+3bGzQ7NDwKRMvO3hWdS5Sd1anHDRdF4hcj2n+x13BAZa8H/epaE2TQBRGEkjWVKclrKHj1PsWGQ9wgT7t9NaIScnLs5ZGXRCiBHsQpkAj6z+/XEce8lkbqm5pyS+lMU/UFHy+DQ7ZUHD9inDtNCcvqZxGFE57KkK41JjOoJNJ/shmkRxo4bMruqfbWq8fOYOF0d5ld2Cx3VFS/ruCpJTLDb0YTaiPlvIPEM4HNrqZbEuVTVLfOYqod99izMcQUJyVfK/TWQgpVAJgvGeIPn1lnJaOCt6PogSEKyxst2xjF3dg9xDOQoI9ubJDOwsFB4/Zqib6tO2/Ht27xiLzjDsi+gA9prAhUO5NeFpdcffpSds6tfxtDbDScpOWkwWCZ6nSMj/S0SxczttdWPQvksV87PBDKvrSDIeWlSZ8FCq4lF5C5eH1rzL
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:TY5P286MB319683.JPNP286.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(7416014)(18002099003)(22082099003)(10067099003)(261028144727099003)(261022075727099003)(261021123027099003)(261102123227099003)(261009223027099003)(261026140227099003)(261022105027099003)(261021121427099003)(261026121527099003)(56012099006)(6133799003)(3023799007);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?YQ2rflMa+E0GLRmkIH0x1suiiIfgsU+xHnql+EqQav32UI3Yz89Qvz/E1c6F?=
 =?us-ascii?Q?FRGEn2Q7M0AqmhtQovN9Wccdh6h3FGDobCzjlNBLoQBT+F3wsTxTlRECEjMf?=
 =?us-ascii?Q?6XIab84I3x/LSgtNSIE0MC+xDqdaPxhlJI9gDheggaaWAQ/Nt0HNcT36VK+/?=
 =?us-ascii?Q?hkXqWWGFdMLVJoeVgRFbX9UUsu14xlJQOxZek2Cb8OZAqkoJ7g+ioT1rP0Kp?=
 =?us-ascii?Q?jcFf9nYsJgo055+ckWBRRTJR76+gpOvwqJjcTMQUybOBlZDPmPNp9iQ9nvvE?=
 =?us-ascii?Q?x/kr65qM0bx1JiiAZrsaKQHgXPq6db9hB/i4bYBIs8W2zBWK3C6OXfzawfpZ?=
 =?us-ascii?Q?r5ZOVyjURtNgd5jElFz4oYG0r4S8XvvBAcU1lXO+53WgGhXJhjx0i1ojXKHE?=
 =?us-ascii?Q?x/WSQziXTGHEAWGsAY6nbhppsyik2VmAfGtikpbLRWMW/Iffht/pCyiwXNd+?=
 =?us-ascii?Q?mzY1HSRxNT0Z9BVEl7Mg5V7vyhfrqCZqn2NGsGDhMHPZSUw81Zg6/Ha75VJ7?=
 =?us-ascii?Q?XActPFcbbg4yioeHr7nTliABcswInNAJQdMhnRvPVbjH80CEm+Pqbklm5tvD?=
 =?us-ascii?Q?5vzc4unCqFbJaUD7SzH2KiGV8HPD0n0m6C4ocn5kacWMYzd/P5C9mB7vOdTA?=
 =?us-ascii?Q?7ctBM8IgDMboGqm1Mx3txBDT2d0JGzFmdssFcWLCCUvOmWG8FuMdOzg1qmog?=
 =?us-ascii?Q?N0xzZFlx+DWHi5KA/Xy7L760vCmXRXxBR4jhrH3LnpINHX9lf6zGArLN3xBj?=
 =?us-ascii?Q?WpFmbn76EHJIpQpDtfsv3xQNVkYKEa/qp93YA9iC+DBNN4VzdEC6sGn04Yah?=
 =?us-ascii?Q?N71fYpWy8mJhrvLn+UvROVAp85LA2H3KqPzO4TBfpcpJmejji2XkTtwB/9Bf?=
 =?us-ascii?Q?w0uu+NipZdBaK2r3brdnWlqCcMBas+/+uwIHSlgl614W53a32kH835ojDRl/?=
 =?us-ascii?Q?YupEUzU75XqnIwFiZZL39KtG0KETwY0QhBNFFshN2qeyNxrKyjXZEFp3K/Lf?=
 =?us-ascii?Q?RKnlMlrCGGYXxLqNmUmk5OHn7ecmxACy8DqkPZFbPFpzn6TAbhfbb5u8OiRM?=
 =?us-ascii?Q?C4KcAwSgn4V4fnL3ZnZEVFR4+xmmCj7UU9cmFCMefxCS95L5tdnSvg6YM8hV?=
 =?us-ascii?Q?3xMSArBNJSj/XzqirY7trDSew9nrjGFNusVIiLQMkCXBJFd95za0apRaxw6T?=
 =?us-ascii?Q?59+IfmO/h4pSqlhtdDgMko1y9gvdxY5U/zz8lArKWkBGGHRmNRC9weXdVjoc?=
 =?us-ascii?Q?4G1PTLr5b/Q/o6tFxse3UUzJGhoTtx2Kvy1EPaXvFAMrdid+x8ZrofXeyi/N?=
 =?us-ascii?Q?EJVmDz33VMytlLGyBa2fM2LCV8902MU+RmvN1Ub+Qib5d4qZBf51i3QIkE+O?=
 =?us-ascii?Q?CVYOZMbLike0lV79FeV3d0JfI1AoTN1jFurxQ4yGM1eAWzBNSjI8R7C6DqgB?=
 =?us-ascii?Q?H+2Jzcx2f6Cv2d2iKoWD7cyIVNfP2bp5+uj538aaO+uji8NbxnvhaQyq8X7X?=
 =?us-ascii?Q?fcR9f27kckNeMEUQi6rS0lxfjCeYBu2eF3Qo1riOfpZ5XPILRIDs+7qDpbS5?=
 =?us-ascii?Q?TJDFp2HXiaoBuKkCFhZ8xGg80sB7hH9v2L4b1RkR0mn9aoTab/bOZgTM/rtB?=
 =?us-ascii?Q?iW8PI4eqGwlRiIRXOH3efljmT1fMprVPSFzb8JuTQwkN+InFiZyDrmUrEztW?=
 =?us-ascii?Q?ovPR2zjDuT7Crrfyw8DFkrVn8KbfMiEHDE6jkQxtqNRAT0J4VsncMa6LAaT5?=
 =?us-ascii?Q?bsLFGWdBXw=3D=3D?=
X-OriginatorOrg: valinux.co.jp
X-MS-Exchange-CrossTenant-Network-Message-Id: 455505ea-c9f9-45a4-7e99-08df5c141c01
X-MS-Exchange-CrossTenant-AuthSource: TY5P286MB319683.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 08:02:35.0014
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 7a57bee8-f73d-4c5f-a4f7-d72c91c8c111
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: LhRDnQ8ZmQOSpqWrt6SLi9Yx//Vm8vAxmAGXoGEp7+4oUoh5MBvCeRx1Y7klXoxQGCTRc3xr8wee3ZtnMPETBQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TY5P286MB847083
X-purgate-ID: tlsNG-720697/1797494559-F05846C6-58E700DF/0/0
X-purgate-type: clean
X-purgate-size: 8198
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Stefano,
Thank you for your feedback!

On, Wed, 16 Dec 2026, Stefano Stabellini wrote:
>On Wed, 16 Dec 2026, Ryo Takakura wrote:
>> Linux ftrace allows registering callbacks which is useful
>> for debugging and tracing events. On Linux, it is done by
>> reserving NOPs at function entry at compile time which
>> can later be patched with a branch instruction to a trampoline.
>> 
>> This patch introduces similar callback feature adopting
>> linux-like approach of reserving NOPs at function entry.
>> When user requests the feature, the reserved NOPs will be
>> livepatched with a branch instruction to livepatch_trace_caller,
>> which serves as a trampoline for saving the general purpose
>> registers and passing arguments to the callbacks.
>> 
>> Callbacks receive two arguments:
>> 
>>   ip: Address of the traced function
>>   parent_ip: Address where the traced function was called
>> 
>> The feature can be selected by PATCHABLE_FUNCTION_ENTRY.
>> And user can use the feature by specifying the section name
>> for struct livepatch_func as .livepatch.traces. The rest of
>> the procedure is the same as for regular livepatch.
>> 
>> Signed-off-by: Ryo Takakura <takakura@valinux.co.jp>
>> ---
>>  xen/Kconfig                         |  11 ++
>>  xen/common/Kconfig                  |  14 +++
>>  xen/common/livepatch.c              | 168 +++++++++++++++++++++++++++-
>>  xen/include/xen/livepatch.h         |  15 +++
>>  xen/include/xen/livepatch_payload.h |   7 +-
>>  5 files changed, 209 insertions(+), 6 deletions(-)
>> 
>> diff --git a/xen/Kconfig b/xen/Kconfig
>> index fe5f1179f4..5190f7e92d 100644
>> --- a/xen/Kconfig
>> +++ b/xen/Kconfig
>> @@ -56,6 +56,17 @@ config CC_HAS_MCDC
>>  	# GCC >= 14, or Clang >= 18
>>  	def_bool $(cc-option,-fcondition-coverage) || $(cc-option,-fprofile-instr-generate -fcoverage-mapping -fcoverage-mcdc)
>>  
>> +# Compiler supports -fpatchable-function-entry.
>> +config CC_HAS_PATCHABLE_FUNCTION_ENTRY
>> +	def_bool $(cc-option,-fpatchable-function-entry=0,0)
>> +
>> +# Fixed in GCC 11. Clang works properly since its introduction in 10.
>> +# https://gcc.gnu.org/bugzilla/show_bug.cgi?id=93492
>> +config GCC_PATCHABLE_FUNCTION_ENTRY_BROKEN
>> +	bool
>> +	depends on CC_IS_GCC
>> +	default y if GCC_VERSION < 110000
>> +
>>  # Set code alignment.
>>  #
>>  # Allow setting on a boolean basis, and then convert such selection to an
>> diff --git a/xen/common/Kconfig b/xen/common/Kconfig
>> index b203a4f12a..759f14431d 100644
>> --- a/xen/common/Kconfig
>> +++ b/xen/common/Kconfig
>> @@ -611,6 +611,20 @@ config TRACEBUFFER
>>  	  to be collected at run time for debugging or performance analysis.
>>  	  Memory and execution overhead when not active is minimal.
>>  
>> +config HAS_PATCHABLE_FUNCTION_ENTRY
>> +	bool
>> +
>> +config PATCHABLE_FUNCTION_ENTRY
>> +	bool "Livepatch function callbacks"
>> +	depends on HAS_PATCHABLE_FUNCTION_ENTRY && CC_HAS_PATCHABLE_FUNCTION_ENTRY
>> +	depends on !GCC_PATCHABLE_FUNCTION_ENTRY_BROKEN
>> +	depends on LIVEPATCH
>> +	help
>> +	  Reserve space at function entries so that livepatch can attach
>> +	  callbacks using uploaded .livepatch.traces payloads.
>> +
>> +	  This support is also used by the HypFS livepatch tracer.
>> +
>>  config LLC_COLORING
>>  	bool "Last Level Cache (LLC) coloring" if EXPERT
>>  	depends on HAS_LLC_COLORING
>> diff --git a/xen/common/livepatch.c b/xen/common/livepatch.c
>> index 38d0cf8635..c5718225ab 100644
>> --- a/xen/common/livepatch.c
>> +++ b/xen/common/livepatch.c
>> @@ -7,6 +7,7 @@
>>  #include <xen/elf.h>
>>  #include <xen/err.h>
>>  #include <xen/guest_access.h>
>> +#include <xen/kernel.h>
>>  #include <xen/keyhandler.h>
>>  #include <xen/lib.h>
>>  #include <xen/list.h>
>> @@ -198,6 +199,76 @@ static const char *cf_check livepatch_symbols_lookup(
>>      return n;
>>  }
>>  
>> +#ifdef CONFIG_PATCHABLE_FUNCTION_ENTRY
>> +/* Avoid recursive tracing. */
>> +static DEFINE_PER_CPU(bool, livepatch_trace_recursing);
>> +
>> +void __attribute__((patchable_function_entry(0, 0)))
>> +livepatch_trace_dispatcher(unsigned long ip, unsigned long parent_ip)
>> +{
>> +    const struct payload *data;
>> +    unsigned int i;
>> +    const struct livepatch_func *f;
>> +
>> +    if ( this_cpu(livepatch_trace_recursing) )
>> +        return;
>> +
>> +    this_cpu(livepatch_trace_recursing) = true;
>> +
>> +    rcu_read_lock(&rcu_payload_lock);
>> +
>> +    list_for_each_entry_rcu ( data, &payload_list, list )
>> +    {
>> +        if ( data->state != LIVEPATCH_STATE_APPLIED || !data->is_trace )
>> +            continue;
>> +
>> +        for ( i = 0; i < data->nfuncs; ++i )
>> +        {
>> +            f = &data->funcs[i];
>> +
>> +            if ( arch_livepatch_trace_entry((unsigned long)f->old_addr) != ip )
>> +                continue;
>> +
>> +            ASSERT(f->new_addr);
>> +            ((livepatch_trace_func_t)(unsigned long)f->new_addr)((unsigned long)f->old_addr, parent_ip);
>> +
>> +            goto out;
>> +        }
>> +    }
>> +
>> +out:
>> +    rcu_read_unlock(&rcu_payload_lock);
>> +
>> +    this_cpu(livepatch_trace_recursing) = false;
>> +}
>> +
>> +/* Table of functions whose entries have been reserved for tracing. */
>> +extern const unsigned long __start_patchable_function_entries[];
>> +extern const unsigned long __stop_patchable_function_entries[];
>> +
>> +bool __attribute__((patchable_function_entry(0, 0)))
>> +livepatch_is_patchable_trace_entry(unsigned long addr)
>> +{
>> +    const unsigned long *p;
>> +    unsigned long site;
>> +
>> +    /* The table contains init functions. Reject them. */
>> +    if ( !is_active_kernel_text(addr) )
>> +        return false;
>> +
>> +    site = arch_livepatch_trace_entry(addr);
>> +
>> +    for ( p = __start_patchable_function_entries;
>> +          p < __stop_patchable_function_entries; p++ )
>> +    {
>> +        if ( *p == site )
>> +            return true;
>> +    }
>> +
>> +    return false;
>> +}
>> +#endif /* CONFIG_PATCHABLE_FUNCTION_ENTRY */
>> +
>>  /* Lookup function's old address if not already resolved. */
>>  static int resolve_old_address(struct livepatch_func *f,
>>                                 const struct livepatch_elf *elf)
>> @@ -546,6 +617,9 @@ static int check_patching_sections(const struct livepatch_elf *elf)
>>  {
>>      unsigned int i;
>>      static const char *const names[] = { ELF_LIVEPATCH_FUNC,
>> +#ifdef CONFIG_PATCHABLE_FUNCTION_ENTRY
>> +                                         ELF_LIVEPATCH_TRACES,
>> +#endif
>>                                           ELF_LIVEPATCH_LOAD_HOOKS,
>>                                           ELF_LIVEPATCH_UNLOAD_HOOKS,
>>                                           ELF_LIVEPATCH_PREAPPLY_HOOK,
>> @@ -691,7 +765,14 @@ static int prepare_payload(struct payload *payload,
>>      struct virtual_region *region;
>>      int rc;
>>  
>> -    sec = livepatch_elf_sec_by_name(elf, ELF_LIVEPATCH_FUNC);
>> +#ifdef CONFIG_PATCHABLE_FUNCTION_ENTRY
>> +    sec = livepatch_elf_sec_by_name(elf, ELF_LIVEPATCH_TRACES);
>> +    payload->is_trace = !!sec;
>> +
>> +    if ( !sec )
>> +#endif
>> +        sec = livepatch_elf_sec_by_name(elf, ELF_LIVEPATCH_FUNC);
>
>If a payload has both .livepatch.traces and .livepatch.funcs, the
>.livepatch.funcs entries are silently ignored. check_patching_sections()
>accepts both, so the payload uploads and reports APPLIED, but the
>function replacements were never installed. With
>CONFIG_PATCHABLE_FUNCTION_ENTRY=n it's the reverse: .livepatch.traces
>is silently dropped.
>
>Please reject both cases at upload, e.g.:
>
>    if ( sec && livepatch_elf_sec_by_name(elf, ELF_LIVEPATCH_FUNC) )
>    {
>        printk(XENLOG_ERR LIVEPATCH "%s: %s and %s are mutually exclusive\n",
>               elf->name, ELF_LIVEPATCH_FUNC, ELF_LIVEPATCH_TRACES);
>        return -EINVAL;
>    }
>        
>and -EOPNOTSUPP for .livepatch.traces when the option is off.

I see.
I'll make sure to do so in the next version.

Thanks,
Ryo Takakura

