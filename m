Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76ADC606A325
	for <xen-devel@archiver.kernel.org>; Wed,  2 Dec 2026 14:49:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=citrix.com header.i=@citrix.com header.a=rsa-sha256 header.s=selector1 header.b=B2rRXuc7
Received: from list by lists.xenproject.org with outflank-mailman.1510636.1703334 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYldn-0006aZ-Au; Wed, 02 Dec 2026 14:49:03 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1510636.1703334; Wed, 02 Dec 2026 14:49:03 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYldn-0006aS-85; Wed, 02 Dec 2026 14:49:03 +0000
Received: by outflank-mailman (input) for mailman id 1510636;
 Wed, 02 Dec 2026 14:49:02 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <andrew.cooper@citrix.com>) id 1xYldl-0006aJ-M6
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 14:49:01 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xYldk-00D2aq-VC
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 15:49:00 +0100
Received: from [10.42.69.10] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <andrew.cooper@citrix.com>)
 id 6b102fc8-e002-0a2a0a5209dd-0a2a450ae1ce-42
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 15:49:00 +0100
Received: from [40.93.196.38]
 (helo=SA9PR02CU001.outbound.protection.outlook.com)
 by tlsNG-4011c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <andrew.cooper@citrix.com>)
 id 6b102fdb-f2d2-0a2a450a0019-285dc42678ef-3
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 15:49:00 +0100
Received: from CH8PR03MB8275.namprd03.prod.outlook.com (2603:10b6:610:2b9::7)
 by BN8PR03MB5075.namprd03.prod.outlook.com (2603:10b6:408:df::13)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 14:48:57 +0000
Received: from CH8PR03MB8275.namprd03.prod.outlook.com
 ([fe80::a70d:dc32:bba8:ce37]) by CH8PR03MB8275.namprd03.prod.outlook.com
 ([fe80::a70d:dc32:bba8:ce37%4]) with mapi id 15.21.0688.010; Wed, 2 Dec 2026
 14:48:56 +0000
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
 b=GGKy+NXcMIlktXd08VoH/n2UTKjQ0Qcwui0W1mMmEGEgOeLYNr4plw4rQEBD85wPuypEe1aw58vM6ueOuPkTWnmeru/sr+zYkR44o4kGx3ljhRKW81X1cguYRll5bdyJNK26Sx5BhverIZUhCYdgbp4D/p3e5APG3/outtJNNcWeaN/pDzuGyjfnYF2Jr1PfJgkNS4bRiBa/mJXDlIAMBCgqBBQF4yIb1idM/QAjYBxl9q5l2XYyzm7EDUltsnjo1ipZMxppeTT5xjg/Otr6732gh4+rdYLjUvdWFa2tEv5Nb74rXPnffJO3aaZ0MtoZY3ENVuEfqRwbTX1GgWD7Vw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=mzr4CuJn7lNoo0Djy0VU4vhI72e1QRKuIqsdi+tpsnA=;
 b=OoQhOpR8j3EAXchVDlkUPHBOM3FUvUriVIGveHUB4Y3iSPWhW573P+Gsfy2fHWdbc+RDqiaabJmL4vodZ9RdSWGdPBR5ywmI9WxSwZIO1f/+Gj84Z2NQ88D0CTlF4b0jUxn1Z7RTK2D9FBrPervW194SouiQ/DUdFMJng4l4XJPcIIX6lBra2KvrW9A+BF03I3doDUNsieKR/0jQTQikXIHbWnEjVpjdpAdVFtBSxxFxrIiBn1mTgjWbvF5MFOIw080vKkoJ0mcp2ryn3kY7eju/UOpHOQDC8VyxAzHLIJBoFf6r2lQt8Nh9YqjkbPn+C6bcXNofBZiE/qQ6ywufKw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=citrix.com; dmarc=pass action=none header.from=citrix.com;
 dkim=pass header.d=citrix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=citrix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=mzr4CuJn7lNoo0Djy0VU4vhI72e1QRKuIqsdi+tpsnA=;
 b=B2rRXuc7Z2VKPYQ83uvnYTjYI2UhpmdH8jVyYVoMWVhNaSNz5KGdMIPN3JrCEECrnRLf+jPGi2DYutG67nkr3sPHbkN2jHhO0DlKNju8cAyFOqKvwGd/agq3DN2xrzgzc/qSQcKitbTKlKy2tSDJ4zjJPTB69FF30usgHplUrDY=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=citrix.com;
Message-ID: <985a917c-00fd-4d7a-904c-708e170bd528@citrix.com>
Date: Wed, 2 Dec 2026 14:48:52 +0000
User-Agent: Mozilla Thunderbird
Cc: Andrew Cooper <andrew.cooper3@citrix.com>, Julien Grall <julien@xen.org>,
 Stefano Stabellini <sstabellini@kernel.org>,
 Anthony PERARD <anthony.perard@vates.tech>,
 Michal Orzel <michal.orzel@amd.com>, =?UTF-8?Q?Roger_Pau_Monn=C3=A9?=
 <roger@xenproject.org>
Subject: Re: [PATCH 1/2] brk: short-circuit secondary calls to brk_cease()
To: Jan Beulich <jbeulich@suse.com>,
 "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
References: <90f9ce82-3477-4882-b1f2-550f27e4e3d7@suse.com>
 <db8fc45d-9d62-4421-a7b1-d23508867d2e@suse.com>
Content-Language: en-GB
From: Andrew Cooper <andrew.cooper3@citrix.com>
Autocrypt: addr=andrew.cooper3@citrix.com; keydata=
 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
 6+ahAA==
In-Reply-To: <db8fc45d-9d62-4421-a7b1-d23508867d2e@suse.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: LO4P265CA0086.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:600:2bd::19) To CH8PR03MB8275.namprd03.prod.outlook.com
 (2603:10b6:610:2b9::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH8PR03MB8275:EE_|BN8PR03MB5075:EE_
X-MS-Office365-Filtering-Correlation-Id: 40b1943a-166c-414f-4a03-08df508363f8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|376014|23010399003|10067099003|56012099006|22082099003|18002099003|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info:
	ZjumBv0jyMJqafIfF4DfucJYR3I8WfpfZalPrn4qANQ4TFCisUEKWw3Y44YonsBuBi18llukIGJBv1wBHv4xVYIetSFM2cTj1nQLsUzyBYSdAQycxSq5MJ4FxAd6y1Auv4FpMIHhjvI0mydlOQId0l4LEBl49OVHgJ9JNZYR0tbhaCYgDFCAJfbYjcgWTTV5tPUnSDkwcuODi0o4sEOVnKNwVk3tJ8snB0ZHOk/ofc1YHoFkVbjerzY7fpPtDOcG5/3klx53bhHxKWho5r9hS2Kd3sivEcOj+8+06gyv4BlaM4+/0XffTdVAXgveBgD4MiJdwT5F+jcHGIVeSnrer+qRWoEJ77hReKazJirt3H0/CiVCyO72d4lBXFYN3ISoaoHkJWjg/5A50t5eWaWMgy/ERl5yTfEC8p/pwY2bF6UZp7l6MdHbt+aH3HBOuvXHFsr7hBMtm6AkSFQXXBifL8nDIpQ6EiaBEJWYAjKBc81IX8USYwV8sp50z2bmUlHZZauH/AAmhTz0k3ypi51bxaciSjdsKXCL4oSZg/I3mCjW0V7r4VzwipIWMq9m7G1EahxiLSrW5GA4zzaVlw6yw0wIkGXZ2ECKxdmbJJor9kinB7tKW6oORIsJ08evQDXLp6YRPuQdu1ZgKYvY3MbvjDCrmlxw7kVjbD25RUIDiXg=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH8PR03MB8275.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(10067099003)(56012099006)(22082099003)(18002099003)(4143699003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?WTFHSmNDU3cwa3lPOGk2MFd2Wjg0cldZTGNBN09VRU5JWDY2dFlDNVdiOG1z?=
 =?utf-8?B?clNHeWJNR3NnTzl1VFFtcEZrM0JDYjkyR0lpZ3R2Y1A0d0VtVkxINWdPNFMz?=
 =?utf-8?B?UFRsMVRqVitGSmwxaFU2WHpabmhYeVdtcWd2NS9UUi9GWS9kR0lndFVrbTFk?=
 =?utf-8?B?L2lVVlhjSmdFRjNGa3V5eXFobFJ2aEo0Ky80QTNDWm56WFJiRUtJQ2hWVkFZ?=
 =?utf-8?B?a3lZZllnU2VJNjRubi9NRkZ5TzBGVFZqRkU1TTNneWtURmdJTTVBbERGOTdn?=
 =?utf-8?B?dC8xQWF3a0ROdkRnanpLa29ZczQ1TEdCUGRjcnBDWGVoL2xGQzhjUks2YWR2?=
 =?utf-8?B?ZmxJSVVQZGx4b1ByV2NZMFRoRzZiaUViaENWcHJXdDR5ZkpYZkV2NGFjUUhu?=
 =?utf-8?B?b00yNk43QXd5WXVpdlgza1ExUUVrcGpqZTdCUmxGNjZiRnEvSTJ6VlJrUFdC?=
 =?utf-8?B?TkdxTDcwTXRGbTJMY0QyQ29WNXFxclRNSy9JUFNWZFVEWWpIYVh3S0g0MWVY?=
 =?utf-8?B?OTF3WEpOc2xkOEZNWThzeEVqYno1Z2EzMEpGNkEyVU4yMXFLQm5zZit6OWc5?=
 =?utf-8?B?VmVKc0ZQVW5oN3FiNEFVbDBlNHdyS3JCYzE2Q05aVHk0KzNmODlEaVhqU3JY?=
 =?utf-8?B?dEhleVJLOTdnN1RSVkdpUVVNQzYyNmZ2aUxHdDRmMzYrRkw5TlRraklpelNk?=
 =?utf-8?B?UTNXVU5Ubm1xVlY1MEtSV1AvQlpsTUx4cHBHWkMvNjRIMWdxT0dmUEMzOVM3?=
 =?utf-8?B?djk2ZUhPMnJKYkNmbHpXSGs0WEgwUmNNTFBNSVR3R3JPeCtROXNSZWtPNitS?=
 =?utf-8?B?bTVHVTBtV0lLNXI1SHk4S29FVkZ1dVFqeUt0QXpLR1J3ckJiNUlaQW5MWXVj?=
 =?utf-8?B?ajFsakUrNkJqN2tNeWNnZnZqejlkUGxxcGhTT0thTDBvYkhERkp2N0ZPOXJl?=
 =?utf-8?B?RlhJU3Zkb1JETnpvOW1PT2QvOFF6ZkVxSnhLWVlLLzN0bXk2SnhDZFhJa3c5?=
 =?utf-8?B?aEpVdWRSOGdDN3ZRMThoUDhtUjdtZ01zcSs0YkVuNmZINjF2M1hIOTR1R3Rs?=
 =?utf-8?B?UERHeGZhMklSQ0FhUVB0TG1scExtQk1uNVV3Yyt3WmhaQis4YzdQWThXcUpt?=
 =?utf-8?B?cmZMaklPY0R5T1Y3dUcyQm1VdTdFQ3ArUGJiNnR4enpURmV6OXRZaTl0NHVl?=
 =?utf-8?B?YStWQ2czbitTNG1DNGhKdHJMaFJuZllTZHMxRlpHSlE2RUlBZHF5NTNjdWlp?=
 =?utf-8?B?VzRDOHdEUU0xN0swaFNiNnBwZnI4U3BYb2FITnM4Q0w1VGhBVHZISFdMQ3RU?=
 =?utf-8?B?R0NrY2wxYjRtSlFCZFhjWjh4c3F3R21EcUZGZGxZZXVCWjRFbC9sZkZ6d3Bo?=
 =?utf-8?B?Z0lEVWhCVG1QVzljTGhEVmZoL2NKTzlMV1FBZElSaFpSN2FON2dqcURRaHhm?=
 =?utf-8?B?ZUxqd1UxdVpSNFB6TEtFek9GT2w1cWdmSk1ZSlhZT2ZxaHk1VjcwbWd3Nkwv?=
 =?utf-8?B?K0lCSkRYT2plZlVYakI1QWd1MDh2dXJxOHhhMU9HR2ZNcitOOXhVSHF0VkRG?=
 =?utf-8?B?NnhrSG43clJMRExNT2NsaGlidFVQTEFscnY4SXdMNVhCQmtha0hncVNhMlZF?=
 =?utf-8?B?Q1kwUDRUZTFXZEFZanFHb09nbmpCZCtEcHMvVnBWOTczVGl3UFhZTHlLY0Fr?=
 =?utf-8?B?MHQ3QlluNWtZTEsrSUo1Ynk0amVqU1JIc3R5ZXFEQ3hSTU5UNThKejFtZHZo?=
 =?utf-8?B?anV5MWxVaXlESCtLY3UxZTFycWl3Q3NpWDZIRmwwdWtFYXF6S0pnb2EyR2lK?=
 =?utf-8?B?bUpMYVZLLzJJU2hFVitSNVZseEtFeElqZFRvWmdFYXRqMVo1cVk2dnFqVDJX?=
 =?utf-8?B?V3ROMHU3SGtvZmJmVUg2Z1pmM3VEdHZFZ0IxWlN6bFRRR2o1N096RENKcXhh?=
 =?utf-8?B?SWRORC9wcUFXR2RHQTlUQjUyL0dGNi9UTGh4eHNRTldFdlMwdVFLL1g3THlY?=
 =?utf-8?B?N0xqRUFDanBVS0NkZW1mTmxBSmhxYTlzRmJsRlFnOVpEY2hNN21WK2gwRmRt?=
 =?utf-8?B?S3lNd2tsQnFnNnliWGJJd09DNFFQdGk2eXkwdWZ3Q1JoSWdmeTVXOW5vZmNj?=
 =?utf-8?B?SlNVdlhBR0tkd3c3R2xMaGJ3dFVaVkNuZVoyZ2p4bXhzaVRXWWVKcHNCV1dr?=
 =?utf-8?B?eHYrQVM2QWI0Z0FaVXJNZDkyeDJneFZGakxwdjVmalBTUjFoM01ybHhPd3N2?=
 =?utf-8?B?K0dCREtwOVN0VlM2RC83ZkFReGNNZWRDUzFOUnJWc0pma2ZNd2VuaFliWVZx?=
 =?utf-8?B?Wlp1NXEyMlg5dGh0NEtJa0N0M1hKQWIxYUo0MEFhc2JRVkpHWXRvdE9nbXho?=
 =?utf-8?Q?9HbewBQe2gAlFeDs=3D?=
X-OriginatorOrg: citrix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 40b1943a-166c-414f-4a03-08df508363f8
X-MS-Exchange-CrossTenant-AuthSource: CH8PR03MB8275.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 14:48:56.0000
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 335836de-42ef-43a2-b145-348c2ee9ca5b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: afIseuMT0ZENNqlBcLk3ZCYsJZODlCSsf6LrdE/Z1bd2q0ea/6aN2cER7NvaIT958bXSjZFkTmgpg75egOtgFXhtLcB+p4sdSS1XSJk64xo=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN8PR03MB5075
X-purgate-ID: tlsNG-4011c0/1796222940-595C3CFC-5F33ED8F/0/0
X-purgate-type: clean
X-purgate-size: 302
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 02/12/2026 2:31 pm, Jan Beulich wrote:
> See the code comment being added.
>
> Fixes: 18b2e1fc6e ("x86/EFI: replace ebmalloc()")
> Reported-by: Andrew Cooper <andrew.cooper3@citrix.com>
> Signed-off-by: Jan Beulich <jbeulich@suse.com>

Reviewed-by: Andrew Cooper <andrew.cooper3@citrix.com>

