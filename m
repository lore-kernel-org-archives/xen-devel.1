Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0314A606A322
	for <xen-devel@archiver.kernel.org>; Fri,  4 Dec 2026 02:56:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=citrix.com header.i=@citrix.com header.a=rsa-sha256 header.s=selector1 header.b=G7Cg+otH
Received: from list by lists.xenproject.org with outflank-mailman.1513567.1705140 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZJTC-00014J-Us; Fri, 04 Dec 2026 02:56:22 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1513567.1705140; Fri, 04 Dec 2026 02:56:22 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZJTC-00014A-QP; Fri, 04 Dec 2026 02:56:22 +0000
Received: by outflank-mailman (input) for mailman id 1513567;
 Fri, 04 Dec 2026 02:56:21 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <stephen.cheng@citrix.com>) id 1xZJTB-00013x-2j
 for xen-devel@lists.xenproject.org; Fri, 04 Dec 2026 02:56:21 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xZJTA-005QfF-Fx
 for xen-devel@lists.xenproject.org; Fri, 04 Dec 2026 03:56:20 +0100
Received: from [10.42.69.1] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <stephen.cheng@citrix.com>)
 id 6b122bad-e002-0a2a0a5209dd-0a2a4501d7ac-46
 for <xen-devel@lists.xenproject.org>; Fri, 04 Dec 2026 03:56:20 +0100
Received: from [52.101.201.37]
 (helo=PH7PR06CU001.outbound.protection.outlook.com)
 by tlsNG-d62444.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <stephen.cheng@citrix.com>)
 id 6b122bd2-5bcc-0a2a45010019-3465c9255393-3
 for <xen-devel@lists.xenproject.org>; Fri, 04 Dec 2026 03:56:20 +0100
Received: from CO1PR03MB7889.namprd03.prod.outlook.com (2603:10b6:303:275::14)
 by BY1PR03MB7900.namprd03.prod.outlook.com (2603:10b6:a03:5b6::13)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Fri, 4 Dec
 2026 02:56:16 +0000
Received: from CO1PR03MB7889.namprd03.prod.outlook.com
 ([fe80::2d02:5605:87a2:6767]) by CO1PR03MB7889.namprd03.prod.outlook.com
 ([fe80::2d02:5605:87a2:6767%4]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 02:56:16 +0000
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
 b=Fu8JmxHsIwHPMSVF/blF9WlSa6MR8p6bVSOkk+feKIYKglUh6AmIzdIayyIxEbRTt42c1G0wn4juZ/loXI34aPHrwCXUzZvvkFBYV4uk24s8+7bpJIrWTmGL3754zuy8tZaDA0VUn1jNubnw/Um0r2OdrMVoFyGofb/goFTpd44qOKkkK1qx15bFIavhqERzkNdmaJLcmeVrtnait8sHg3f8e+7/TRuVjxZ6HOmpViSK9vHhwtWlunFw+DzN20JyuRaCjyK0Usmkldyn74dY9jJvJlSjSPFj6ZcOlKz5GrPvIQmp+t/t2Xof6x4aC2Cc3VXhrcKP4WN0usH3+sdb8A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=0SWUbtAX++nOTlrViX+ezWh/MLnEkqtC/8f5yiw9gQk=;
 b=owKz1o7tIC4lO+lmDuucnctQUfdeNq9wankVGgZWn59HnHZb2BD0SetotTIRTKvSRjKDtIuEuq+Pvf/O++3N/m5+u3YTUIuvHth3gmpFRWyLOFrj0KTVPR3geZvrxyW5lkJRuNrzxnFJKYxruj/YzZSYqi1enbGLcRKxIW5AIhbH38QS/51wVYtgZwzxCz8hehR1r+kcv4RiUzM+/h0oNgBpeE0JyHoqfmMHgu77m0Qqd4cdls3O5JTfI8UhciD59js3p1IbD+4+pPncfgNSTQ9pi4sabex7wTdjATR/ohhdrKXhxVPVgHGz4JS9bMGlaMKwyENhUOeLfMydZPBiJA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=citrix.com; dmarc=pass action=none header.from=citrix.com;
 dkim=pass header.d=citrix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=citrix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=0SWUbtAX++nOTlrViX+ezWh/MLnEkqtC/8f5yiw9gQk=;
 b=G7Cg+otHT4vxIcnj13GK4ZfkcFtbDrNq5Yo8w3qK3s+fX3CXwSevhUlZFhu4hLlCqeZIJ7+020ZbSAyLAnXSyHcJ5B1vO6kvEXpY4AKuXG+7TCqrPwDWmei2iRDCEvhd6W15+L87XqfG91Dja4ORA2TVR0Ba+XdujHteDIvQSVU=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=citrix.com;
From: Stephen Cheng <stephen.cheng@citrix.com>
To: jbeulich@suse.com
Cc: andrew.cooper3@citrix.com,
	anthony.perard@vates.tech,
	julien@xen.org,
	michal.orzel@amd.com,
	roger@xenproject.org,
	sstabellini@kernel.org,
	xen-devel@lists.xenproject.org,
	Stephen Cheng <stephen.cheng@citrix.com>
Subject: Re: [PATCH v2] xmalloc: correct _xrealloc() for large or changing alignment
Date: Fri,  4 Dec 2026 10:55:55 +0800
Message-ID: <20261204025555.436959-1-stephen.cheng@citrix.com>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <b1ea2805-fffa-42f2-914a-abfcbd748c9d@suse.com>
References: <b1ea2805-fffa-42f2-914a-abfcbd748c9d@suse.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: JN3P275CA0070.ZAFP275.PROD.OUTLOOK.COM (2603:1086:0:cb::12)
 To CO1PR03MB7889.namprd03.prod.outlook.com (2603:10b6:303:275::14)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR03MB7889:EE_|BY1PR03MB7900:EE_
X-MS-Office365-Filtering-Correlation-Id: b7dab3f2-6c22-43ca-af06-08df51b229f3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|376014|366016|23010399003|22082099003|18002099003|10067099003|11063799006|56012099006|261026121527099003;
X-Microsoft-Antispam-Message-Info:
	Akob9ZTn2Ik8NRVQeqCl/QschlDZ5xeroije4i4JZmSH3B1RmyA8nMYVWyvPq895gyF12Xg92CglL8N0OIVRceb1+Tu9y8hY5cor5MSkJBZmSaxvxf7dlwms8wg/22Qxj9JGGif6U8iICas70FUW8Px9IE2u02h+T49jN1H5ZXHCshQR+A2EJ8xZcQLC4ZsOipDMoZ/hfLF+IUjg7KQpHhnYDz8IC/NszkYFutyoTIcDFrFpKgtz0lMkPIdfDR1ILbrqer1hzvyETcsl+GZGLv/qtS9Zuyq7snYoi05Qw3py/Y86KzKkfTtFWqfPp3PPii1pGO6LI7Lij8VK2ovx7Hepl3lq9KBaZVT3LHAHVBwpILGdaRVOscfEoQKD6leMkRy+ls4GkJnMBTVG3BpxgaBTNPoMvaBZ8g73rUmR3Za4YGkhK9dWM/H9+QiDh+lXRCDT6HJJjhJiG9skBGe7TjfP1K6dMiXyODGM1+7p8d8fToHiHMl3Mr1JrIN9/NrV/eYdC3x15pZS86catDqMFFzlpi7l1uPqn8qNS0fWKZQSMNTPbVTqSkEMEYmm50z3T6gfwvKGkLfG2ne7MDedqRoeeKNFn8G2mzk7sDpg0ezCprA7Z2dSCPvS7dnuc0al4rti4tbKUCrHGdW7P30LsXvysgevYn0ixccLF6KXXTc=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CO1PR03MB7889.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(366016)(23010399003)(22082099003)(18002099003)(10067099003)(11063799006)(56012099006)(261026121527099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?VGNNOXhGMjh3YXlvMXprU3hKdXMwWHZ4UVlxZmtZMk44VkUwZ0VIdklyYU5M?=
 =?utf-8?B?V1FUaHNBak9lanVWTndLQXNQL2MvUGlBTUovdU1WUVorYUgvQUdvUGxpQThQ?=
 =?utf-8?B?MEszbUdpazgyNmFLd1hvL0NBOHlOcmNWWUh4akx6dHlXNFVUZ0tGNVp4YVRt?=
 =?utf-8?B?RVhRWmVvSE5wTkkvS3cwTU1aSXF6aVZkZjFyN04yR3lkVGFmVU9lZzlraXlW?=
 =?utf-8?B?ZEZoYlJmM2xEVnJhMTd0dWR1cWVOcmZETE1LMmk3aFZ0MnB1R0tVakE1Y1c5?=
 =?utf-8?B?T0VNSlc5TEVDTnVNdnZoRnREb1NaUG9sSkFyMmdTV0x6bkxBRmNkanNuNktk?=
 =?utf-8?B?aEQzWUtiMGpyTWJOUjFGRUczbEtDSnhJbjJYTTZFQmg5MDlVUEFxTHZoWEJT?=
 =?utf-8?B?VmxqazdaMVRFcWpsMkhiWFE2bUJ0bTc2TEQwd2ovVVFMTmxoQXVQeWpCaW1Z?=
 =?utf-8?B?V3cvcU9YbVNmRVYyd2JVWW1kY01hdmNXTE1DRWFpNnlnaitCQmtzUVZWUWhU?=
 =?utf-8?B?MUhKUjltRFBIaU5qdUN1cVlTd3dENWFPR3hsdzZPeE1PaTZWQWFubEhGZm10?=
 =?utf-8?B?YzRLUVBQSzVDWmlsUWYwK2dUb29FV2xnT3U2ZzFRcHdjZWQ2UTJya1AvV1lC?=
 =?utf-8?B?Z0V6d28xYklQbnROU0dTLzQvdGVmMHlpdlNpSUdxbWlPRXM3RDMrTFl2VlFp?=
 =?utf-8?B?NFh1ditKOGZSYjNNYVR6RXRQQXlFQmlEdU92ZVYxaFNyL3p0bTJqWmxsT1Zj?=
 =?utf-8?B?OXZ6ekdjVWJvNkZmSGxGcVN5Q2hPNExvM2VIMGdERXJsblRyV1ZiT3kwVS9W?=
 =?utf-8?B?cE1vN05MTkRuVGV0TnhRcExWZkc5T2xSRk5hcXo0d1NWcEZMK1M5b0NjazE4?=
 =?utf-8?B?Sk1KSnF5S0VoZldrOUt2QVkvb05SeTdCU2lIOHVCYU9QbytlM1ovSnRZK3NF?=
 =?utf-8?B?UTNFc3NEWnFKTGQwNkRCQVRtUFNSV3NEWWtEQnhocG5heGNVMy8rQUJIbUpJ?=
 =?utf-8?B?aU0rRmx5WlkxbFU4L2hJTEpZWVIrT28zK1ZMRVhsMTQvekxUUnFwZDlLeHBy?=
 =?utf-8?B?VitHcHVsQllnRVRnc0xmOXdoOWdYYjFkK2J2T0x3YU9LdTJZZHRxZ3J1UEdt?=
 =?utf-8?B?YnFjTGF4ZWlBNURuNGs5RnljK2d3N3Z6SEluUnRudDRpN2VBL3h0ZGpxRWpt?=
 =?utf-8?B?S1RyTVZRekh1bjM2ZVpRbERzK1RkT3N2Tm5NNCttb3g4UDFMVXhhQU1iV0NS?=
 =?utf-8?B?UWdXbWhlS2ZtS29pcXZNRk5QZko4NEhJVHoxdzBkTnU1RHJMeTY3ZWZ0TEFp?=
 =?utf-8?B?cTlrZWlua1RLVUFPNnVsZklsWjR0N0p2SWtIVC9QYVo3MVhoeG14VDU0U2Nr?=
 =?utf-8?B?UytWYk5lSnExN1RpZ2wvNyswRDNuOTZoV1MraC9EdnArZHFrYmhJSUVsdVRG?=
 =?utf-8?B?Vjl5WlI4Sk1VUjJ1UG5ac3FtR0RBOGI2K3F4Ung3anFEdWc2UGp5ckdPVDJZ?=
 =?utf-8?B?c2x5VmY0NjU4bTZjVkVkNjFEOCtvc0ErVEtUMXdCb1JmWGhUQjBYQzk1b1Z2?=
 =?utf-8?B?M0g0amdVbURqUkkwSk51Vll4eXRnTXg5Mi9Cc1pVYXRZOU5ibG9GRkFISnBS?=
 =?utf-8?B?TzBLU2c4QjU2TnhmdTdyemtoVzYwRGJWME1TRzhqRjlkdE1ERXYwQ1BET0cr?=
 =?utf-8?B?V3k4U3l0VHc1QmdHdkhFb25BSnFtaXNHNWlKay93ZlNDSHBlaDc2NnhhNUtR?=
 =?utf-8?B?MUU1dE9Ya2ZVL2dsQ2xWQjV5eE1sSVAyc1hOOUR2bUdPaTEzUVdIRXUzVm9l?=
 =?utf-8?B?VHBLbk50ZUJDS0RVdG5wbW5TMTNacjNZZmpCTFlBQ1JQUUZ2Z2JFWFZTSzRR?=
 =?utf-8?B?TVVqNi9kbk11M1l5TW14RGgxN1A4cXd4MzNWMEs1T1RvYkFIVFdGTEFGcDhr?=
 =?utf-8?B?cjN1YnhYSFprUGhtY0tZT0FoZ3pSVzlHVThYM29VT3FVdVZEL0dwOUo3Y1g3?=
 =?utf-8?B?R1lndUxsVmp6U3dmL0EwaXM1YTVnNU5mWENZY1Z2SmZzaGFQWm9udVhlcE5M?=
 =?utf-8?B?Y3NXNG9jUlRNS1BIU1NFcDY3L0J0bDJWb2wxSVpoRlNOZUhlWmNDN1JudkEw?=
 =?utf-8?B?S1VGMFp1VWtoWTNOK21IMG9aNGIvWkxlQmpMRFBWOHozOGxMb3Y4Q3NwUjA0?=
 =?utf-8?B?eVpZR2dnZElLUXNHZHg3UDZvRTdnY0pWWEl4eVY5ZDBLdlRGd0FHUWh3YlVo?=
 =?utf-8?B?cFY0am85UHJjVER5UnFPeTM5Vi9OWEtwcXFCSzFPWnlsQzYvbHJHRlh3QW42?=
 =?utf-8?B?dnY0S2xnMlptTE1KMHVNYWg3TmcvSUFpVWJ4TzdlTlE0Y0pidFROZz09?=
X-OriginatorOrg: citrix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b7dab3f2-6c22-43ca-af06-08df51b229f3
X-MS-Exchange-CrossTenant-AuthSource: CO1PR03MB7889.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 02:56:16.1648
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 335836de-42ef-43a2-b145-348c2ee9ca5b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: WQQJ409pRDi7Y4muBx8fEYGO1ABeToUjuDVL+Hm76NVsnD8Oaj+5Md5R3ZEX2f1yKt5T0uJrGIs6BDixh+TXCvUTOZ2lKp/d3wYPI/vPmcU=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BY1PR03MB7900
X-purgate-ID: tlsNG-d62444/1796352980-BE2D45FD-E024E474/0/0
X-purgate-type: clean
X-purgate-size: 582
X-Spam-Status: No, score=-14.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 03/12/2026 13:18, Jan Beulich wrote:
> +            if ( p != ptr )
> +                ptr = memmove(p, ptr, min(curr_size - (p - p0), size));

Should this be min(curr_size - (ptr - p0), size), i.e. use the old
padding, like the "curr_size -= ptr - p" below? With the new padding,
when the pointer moves down and size is larger than the old data,
memmove() reads past the end of the block. That is harmless in practice.

With or without that change:
Reviewed-by: Stephen Cheng <stephen.cheng@citrix.com>
Tested-by: Stephen Cheng <stephen.cheng@citrix.com>

Stephen

