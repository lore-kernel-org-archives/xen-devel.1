Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83552606A31A
	for <xen-devel@archiver.kernel.org>; Fri, 11 Dec 2026 13:48:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=GAo8IUTk
Received: from list by lists.xenproject.org with outflank-mailman.1523947.1710471 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xc0ys-00033a-Om; Fri, 11 Dec 2026 13:48:14 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1523947.1710471; Fri, 11 Dec 2026 13:48:14 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xc0ys-00033T-Ki; Fri, 11 Dec 2026 13:48:14 +0000
Received: by outflank-mailman (input) for mailman id 1523947;
 Fri, 11 Dec 2026 13:48:14 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Roger.Pau@amd.com>) id 1xc0yr-00032j-U6
 for xen-devel@lists.xenproject.org; Fri, 11 Dec 2026 13:48:14 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xc0yr-004p1H-Al
 for xen-devel@lists.xenproject.org; Fri, 11 Dec 2026 14:48:13 +0100
Received: from [10.42.69.1] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Roger.Pau@amd.com>)
 id 6b1bff16-e002-0a2a0a5209dd-0a2a4501c65c-18
 for <xen-devel@lists.xenproject.org>; Fri, 11 Dec 2026 14:48:13 +0100
Received: from [40.107.200.6]
 (helo=CH5PR02CU005.outbound.protection.outlook.com)
 by tlsNG-d62444.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Roger.Pau@amd.com>)
 id 6b1bff1a-5bcc-0a2a45010019-286bc8060d21-3
 for <xen-devel@lists.xenproject.org>; Fri, 11 Dec 2026 14:48:12 +0100
Received: from SAWPR12MB999315.namprd12.prod.outlook.com
 (2603:10b6:806:560::13) by PH8PR12MB7302.namprd12.prod.outlook.com
 (2603:10b6:510:221::12) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Fri, 11 Dec
 2026 13:48:03 +0000
Received: from SAWPR12MB999315.namprd12.prod.outlook.com
 ([fe80::5382:815f:5b37:73b9]) by SAWPR12MB999315.namprd12.prod.outlook.com
 ([fe80::5382:815f:5b37:73b9%6]) with mapi id 15.21.0688.011; Fri, 11 Dec 2026
 13:48:03 +0000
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
 b=tOfk6dMXN6tzY/YgPBbE2ikZI+acAODV4teYSvvl6MHl8AEImhincLyUkr+rLC3BLPEcT1bxbn8NGYH3cyLqNAmhcaTLhPC2PW/55eA7Ipn07/22cwaZNsEOk8LYlw2IwH2p4r18rYQN/kDCo5Bw7WGazLdRCbQvMgLqAMF0cgmrKy2/Qwr8QHQm8SvBS5yvC1gaEOVuRoVQusRZxlhvMA/w5juMfBBBip7biCl4M8tsiFgYp3nsLFpH6ZFLp8L2u05KCbaI+iQ2z61yl215cmnEMh8qlFpeb4QBu6O166MJ/hoNkLqTGw8SoQEpJ33Pir6prbG52BJcXyRSk17jAQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=wi2OnD7rCaW5SUc+cqFiZvxAySkD4qKnTJDzbvskc3g=;
 b=Zy7uT/jcfFbJ8dnz4ssbiEhvRaVCsjwen4lDy2p75b2PdEyJJRCkrQJRgTvBnRyx83o93HTb6WVJsQJ/d72OlGNLrSLbpXtX6bIeGJENY491FRYxL/HzvsfIFL8+oocIJuGx/4adMsOPj2bD0TAjckYT9KyI+sOtPkoZguoFEieXDJ2ZcWgDGJWFo6EOj1AfNfNctj0D73vC/WwWkV8yNVzuOjPIBpqibfqGo5uWUKrfujH1fZ1yfHJPc9/oe4e3t8WLRi4bl+g5RlhtPjJM+/3V5M0CniV2kIJoFsEI0ZY9xYg8b4K8ZygkzJ5JGkrICjRv4AT56/wTY1hYZHYAow==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=wi2OnD7rCaW5SUc+cqFiZvxAySkD4qKnTJDzbvskc3g=;
 b=GAo8IUTknSCSSFlXq/mDBw27ewgzADJ0JY8elJHv5+KAa3a1ix4VvgrQogZkWZjluHQ6lOecmj/hcAo6N4FbkVUHeBD8yIQG0zuBGDBG0zad8VTUaqPPuqc7vGyLXTEM30ugoD3aYwu1lj0KwMFAjws8G7Y9V6bDsGqAesLvLv8=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
From: Roger Pau Monne <roger.pau@amd.com>
To: xen-devel@lists.xenproject.org
Cc: Roger Pau Monne <roger.pau@amd.com>,
	Andrew Cooper <andrew.cooper3@citrix.com>,
	Anthony PERARD <anthony.perard@vates.tech>,
	Michal Orzel <michal.orzel@amd.com>,
	Jan Beulich <jbeulich@suse.com>,
	Julien Grall <julien@xen.org>,
	Stefano Stabellini <sstabellini@kernel.org>
Subject: [PATCH 3/6] tools/fuzz: add a harness for vPCI
Date: Fri, 11 Dec 2026 14:47:29 +0100
Message-ID: <20261211134732.68134-4-roger.pau@amd.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261211134732.68134-1-roger.pau@amd.com>
References: <20261211134732.68134-1-roger.pau@amd.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: CPH1EPF00000549.DNKP307.PROD.OUTLOOK.COM
 (2603:10a6:388::647) To SAWPR12MB999315.namprd12.prod.outlook.com
 (2603:10b6:806:560::13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SAWPR12MB999315:EE_|PH8PR12MB7302:EE_
X-MS-Office365-Filtering-Correlation-Id: 0fddd6ce-21a8-4b48-1278-08df578d60df
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|11063799006|56012099006|5023799004|6133799003|3023799007|18002099003|22082099003|10067099003|260925021311599003|260925021911599003|260925022911599003|261026140227099003|261026121527099003|261009223027099003|261021121427099003|261022113327099003|261022075727099003|261022105027099003|261028144727099003|261021123027099003|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	TSJceNBSBI+9qqS81jfQvI/d01azl/oMqHSvu3+hMn5fEGQkrpL1jkYQjvXFVAjS/XM+VKzjrdywqqZH6KiOtdmREQ2ndCikMuBNYQjOizpuHqgxVAdEztU/WrDUvq/3/0Rj2ImWD0vxjqrb3KfafZOejDRlSH6wUG/CnGoKV6bFPGCrwdAG5mSfrmEL0io9SITlSDk9sM9yFENg6JWwG01GSzgpGubAj0wwvg8GVzRQvhXC62fqI1+8lW5AOvP2PE1SW5weFCkiN6lb4lgZvYuhImtAxe6VY1Tv6WfMu69r+U+MQ7MeufSAmIS+F6jMQaGxmp7EJcqYrPDDDKQ9ZCkjXFIj5PXvcRrH+0GrI8B+fLFAKQwVjtgjUC9dZ0Y9g4P5Oq2MjWnnaZbAoQVTiDqOpo3ZnB9wEeNwHPuUhLt8DkjJUcPO59To4fy/Cg6Ec1jRagIdwiXt8oOhc9ij+X+b6eBixjWcwjliqyEtY/uR/5+ZMWVnjLEKOoOPMxsFg6JzTgk3gb0xfy2rjFGYYRXTWW8WeD+9uzickCLyIhULKaI5bwiVZ1Cqn5uPrc5UXPGWfi6KWU10OQt1jC3fUhtMOrGu7hxlIv6HKq+luBGNh0FV/bGGcQamhky3SlmHvUK3pnWpq5TM2T485RiWd6vWpAuJzA6XNY49hpAxF6E=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SAWPR12MB999315.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(11063799006)(56012099006)(5023799004)(6133799003)(3023799007)(18002099003)(22082099003)(10067099003)(260925021311599003)(260925021911599003)(260925022911599003)(261026140227099003)(261026121527099003)(261009223027099003)(261021121427099003)(261022113327099003)(261022075727099003)(261022105027099003)(261028144727099003)(261021123027099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?bllybE9yUDV5cE1hUmFLUWZPTmw1THJKZGNxdmtjeStGekt1S0VIWFhTZ3Vh?=
 =?utf-8?B?bUhRc0NBb1ZYZHV3dGQrbWNLZ0Z2L05jQVJlUitLdGI4RmRIUVEwMEpwSXdz?=
 =?utf-8?B?WjN2c0hzT1BrdC9BQlVXUnZkYkJpOXVsdFROSnV5ZHV1NWNOUkF5ekYwZzQv?=
 =?utf-8?B?Zi9vOGovQTlwckVZM2NWbUNBdEMrM2xGSm1QYVVLc1Y3VGdORzdad0lDRSt3?=
 =?utf-8?B?YlcraExLbEppTnE2dDY0RjJxaTczdWllY1pPM2s1ZmthUDQ5cllwUDVvK0ZE?=
 =?utf-8?B?KzhOR2NIQjZIVmtpUS9OU2JDa2xCVisyYzAvV3RHSGl4QzBOamFJeUgyY2k2?=
 =?utf-8?B?eGZmWW52aFVyc0ZoTGNCekM3RC9jaklmbnRCczZhTzJYMjFhV0tldXdPb0Nl?=
 =?utf-8?B?VUg3eXpyRWY3MUdNVkxWS28rcDczT1ZuckJLT3hZVTBHZVJPTHRqRVJBd3FX?=
 =?utf-8?B?ZXRFKzJ3TVp0T2FsMlk5ZzV0MXAwdk82bUlROTc0R0w5VWxGWmJ0Qk9aeWFl?=
 =?utf-8?B?TitMQWpCRnJkZ2NLc2NQY1Q3UkdYWW5McHBneEFqNnc0YVQ2bkRYbTc0c3dJ?=
 =?utf-8?B?RFJQUkdsM1RYRkhPT2IzU2xFdHVmd2Y1YkFJbkRPTG43RVoxTTZQenNvekNs?=
 =?utf-8?B?TDRmNVhISWh3MEo3blJNWC8vUnpCdFEwVEFpNjBXV0cxREZCTHNMT3hpTVps?=
 =?utf-8?B?WmZycTc0WHZmV2VZWEJMY3JlQTJ2OVdESkhXSjREWmtIdWgrSmJaVGt2ejB1?=
 =?utf-8?B?QTc0ZGdPdm1HZExweVc2UWVRMUMwNEIwMWhCSjFPUW9CTDE1LzFFMHdiVUd6?=
 =?utf-8?B?Q29YYkJKbk4rYWtRR3o1azlsL3VGQy8rWlE5MlVRaVhnM09sWGRDandVeGt2?=
 =?utf-8?B?RjBlblJzL1N6WUdZYldNckdOZnNmbzR6aEhXZHZQQmgxbkMrR3FIclVodHBr?=
 =?utf-8?B?OGROWTk0YmhzeGNIdW9KbFFXb25hVlZwaTNQS0gweWNtNUFnV0ZUemlSdmJL?=
 =?utf-8?B?bkQybTRjSHpRd0R0Q1B3VllOeFN4VzNsVFZSTktvSUJaQzVUclY4czBkUUg2?=
 =?utf-8?B?UkRQMGhHSWFRaUdwQXFmS3BzUlh6T2g1Rm1tYVluT3k2Y0R6eGp1RlZOWWR6?=
 =?utf-8?B?R21XWEFoMWlubTN4b0djWk5Edk1IU29wKzNpVE8vSkx5V3M1UmJOMUhLK0tG?=
 =?utf-8?B?NkFKdjB0cFUwODIvWlJKNnBiYkczYWYxN2dZZHdQYjQ4Y2cvUlpPWW03WTYx?=
 =?utf-8?B?V2lTLzl5Z1BSbk5wWEkxZ2lIVURTNXpnbWRJYkpEZERnR0h1amttcDZ1Y29U?=
 =?utf-8?B?cy82TlZoV1lzS0dQdkxXd2FuMFcvZFd6a2FSQTMveDV2UmRmS0NqOW5rc0Rr?=
 =?utf-8?B?YStUaXFaZWFaTUtER1hnYmVhbnBaZVF4T2RYWGxKV1h5dGY4cko1aXMvOWNS?=
 =?utf-8?B?dk5xWjJmOG5LL2hMK2NoZG84QVdsNmJBZ2I0b0NPRGhzRkxCM0l3Z0huUkFn?=
 =?utf-8?B?QTBjelZndW10bkFBMzh5TDF3MlV1OFdwdXh4RVhJM3JDZmN0N0NPRjB0eU5Y?=
 =?utf-8?B?MDFHdVhYaUZ4cUl3b3dWK3NadFNJRmJIa0VPa0ZmUE5WS1dYcStIaXd3Zm5J?=
 =?utf-8?B?L2pDaC9wRmRXbnRhUDJoNWhLMGJDWnF5c1BXOGVYTzhNcVN5UXNvUldkTU45?=
 =?utf-8?B?dDlxNVc3TDdDRWxCTEY1ZDFOZ2VBVGtLeG1jSGh2N09LL243dXNpLzRZQXNz?=
 =?utf-8?B?MVh1bHNydlhIL1hPV1BSbitGUlNHeWR6bklueHNZUUdhaFpOMXo3ZENRWkZ4?=
 =?utf-8?B?SERrL3g4ZUNLMWZodmJwOXN0dUhrNkxreFo4d3QrZXpCeFJVY0hrTkdEVVUr?=
 =?utf-8?B?ZDh1Qmt5RFNiQjNuK3QwV3FSYjd6Q3FGNkRoSHZGY3dwellGRktOR21yR3JV?=
 =?utf-8?B?c2RpU3FkeHpTZ2NneXJYN3oxSDBKTWU3TkhjK2NXVjdUNjRqS01POXRaZjNY?=
 =?utf-8?B?MG5nY0l0TW9tUDA0RUtVQXNpUXRRMjA1TlhWb1FiaGFONGUyTGVFYXdqY09y?=
 =?utf-8?B?UlR3NCszNUpJQVEyNVFRU1hWa0poL1hybm5hc2xWZjhqaENjT2oyZVhMdVIw?=
 =?utf-8?B?L2ovRVp6Wks5QWhIZnhYMGFFSlFrYWxJR1VHOHpGMUtmWXFQRitNMEJUYklO?=
 =?utf-8?B?eGtLNWRheVIzbE5zTjJwbU1scWdWRjdCcWNOcTVmRHkxU3NCcnRWNjZGYUJp?=
 =?utf-8?B?UEViVnFDTGZvZ1lvK1preGdsL1BxMWRKVkI3TjJGV3F6dkwycjV6TThZU3pm?=
 =?utf-8?Q?H52r4QsXtvZDdvhezj?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0fddd6ce-21a8-4b48-1278-08df578d60df
X-MS-Exchange-CrossTenant-AuthSource: SAWPR12MB999315.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 13:48:03.8267
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: /9j3XUfTODZQLT6mTsyg8T8NWZ4R/QkPUs8PQBZdFkRLHOuDIJ6KHFsf7OUA300QIq1xWvwCwcqhr31EmU9pbg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR12MB7302
X-purgate-ID: tlsNG-d62444/1796996893-BC4E75FD-42CEF645/0/0
X-purgate-type: clean
X-purgate-size: 18067
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A guest's access to the configuration space of a device is split by
vpci_read() and vpci_write() between the registers that the access
touches and the hardware.  The offset, the size and the written value of
the access are the guest's.  tools/tests/vpci tests this with a fixed set
of registers and accesses.

Add a fuzzing harness that takes from its input which registers to add
and remove, and which accesses to make.  A model of the registers gives
the value that each read must return, the value that each write handler
must get (with the read-only, write-1-to-clear and reserved bits of the
register taken into account), and which handlers an access must call, in
ascending order and once each.  The harness also checks which registers
vpci_add_register_mask() refuses and what vpci_remove_registers()
removes.

The harness is built on emul.h of the unit test, in which the hardware
reads as all ones and ignores writes.  It is built a second time with
-DALLOCATION_FAILURE, for a fuzzing driver that makes allocations fail.

Signed-off-by: Roger Pau Monné <roger.pau@amd.com>
---
 MAINTAINERS                   |   1 +
 tools/fuzz/Makefile           |   1 +
 tools/fuzz/vpci/.gitignore    |   5 +
 tools/fuzz/vpci/Makefile      |  50 ++++
 tools/fuzz/vpci/vpci-fuzzer.c | 430 ++++++++++++++++++++++++++++++++++
 5 files changed, 487 insertions(+)
 create mode 100644 tools/fuzz/vpci/.gitignore
 create mode 100644 tools/fuzz/vpci/Makefile
 create mode 100644 tools/fuzz/vpci/vpci-fuzzer.c

diff --git a/MAINTAINERS b/MAINTAINERS
index 1def82242c..7ba67f871c 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -612,6 +612,7 @@ VPCI
 M:	Roger Pau Monné <roger.pau@amd.com>
 R:	Stewart Hildebrand <stewart.hildebrand@amd.com>
 S:	Supported
+F:	tools/fuzz/vpci/
 F:	tools/tests/vpci/
 F:	xen/drivers/vpci/
 F:	xen/include/xen/vpci.h
diff --git a/tools/fuzz/Makefile b/tools/fuzz/Makefile
index ed960fc310..3b1148a874 100644
--- a/tools/fuzz/Makefile
+++ b/tools/fuzz/Makefile
@@ -4,6 +4,7 @@ include $(XEN_ROOT)/tools/Rules.mk
 SUBDIRS-y :=
 SUBDIRS-y += libelf
 SUBDIRS-y += rangeset
+SUBDIRS-y += vpci
 SUBDIRS-y += x86_instruction_emulator
 
 SUBDIRS-$(CONFIG_X86_64) += cpu-policy
diff --git a/tools/fuzz/vpci/.gitignore b/tools/fuzz/vpci/.gitignore
new file mode 100644
index 0000000000..df8d75a85a
--- /dev/null
+++ b/tools/fuzz/vpci/.gitignore
@@ -0,0 +1,5 @@
+/libfuzzer-harness
+/list.h
+/private.h
+/vpci.c
+/vpci.h
diff --git a/tools/fuzz/vpci/Makefile b/tools/fuzz/vpci/Makefile
new file mode 100644
index 0000000000..d28f2ef344
--- /dev/null
+++ b/tools/fuzz/vpci/Makefile
@@ -0,0 +1,50 @@
+XEN_ROOT = $(CURDIR)/../../..
+include $(XEN_ROOT)/tools/Rules.mk
+
+# The harness is built on the environment of the vPCI unit test.
+UNIT_TEST := $(XEN_ROOT)/tools/tests/vpci
+
+OBJS := vpci.o vpci-fuzzer.o vpci-fuzzer-allocfail.o
+
+.PHONY: all
+all: $(OBJS)
+
+.PHONY: clean
+clean:
+	$(RM) -- *.o $(DEPS_RM) libfuzzer-harness list.h private.h vpci.h vpci.c
+
+.PHONY: distclean
+distclean: clean
+	$(RM) -- *~
+
+.PHONY: install
+install: all
+
+.PHONY: uninstall
+
+vpci.c: $(XEN_ROOT)/xen/drivers/vpci/vpci.c
+	sed -e '/#include/d' <$< >$@
+
+private.h: %.h: $(XEN_ROOT)/xen/drivers/vpci/%.h
+	sed -e '/#include/d' <$< >$@
+
+list.h vpci.h: %.h: $(XEN_ROOT)/xen/include/xen/%.h
+	sed -e '/#include/d' <$< >$@
+
+CFLAGS += $(APPEND_CFLAGS)
+CFLAGS += $(CFLAGS_xeninclude)
+CFLAGS += -iquote $(UNIT_TEST) -iquote $(CURDIR)
+
+$(OBJS): list.h private.h vpci.h
+
+# As the unit test, vpci.c gets its environment from emul.h.
+vpci.o: CFLAGS += -include emul.h
+
+# The same harness for a fuzzing driver that makes allocations fail.
+vpci-fuzzer-allocfail.o: vpci-fuzzer.c
+	$(CC) $(CPPFLAGS) $(CFLAGS) -DALLOCATION_FAILURE -c -o $@ $<
+
+libfuzzer-harness: vpci-fuzzer.o vpci.o
+	$(CC) $(CFLAGS) $(LIB_FUZZING_ENGINE) -fsanitize=fuzzer $^ -o $@
+
+-include $(DEPS_INCLUDE)
diff --git a/tools/fuzz/vpci/vpci-fuzzer.c b/tools/fuzz/vpci/vpci-fuzzer.c
new file mode 100644
index 0000000000..449ad03db2
--- /dev/null
+++ b/tools/fuzz/vpci/vpci-fuzzer.c
@@ -0,0 +1,430 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+/*
+ * Fuzzing harness for the register dispatch of vPCI (xen/drivers/vpci/vpci.c),
+ * against a model.
+ *
+ * vPCI emulates the configuration space of a PCI device.  The code that
+ * handles a part of it (the header, MSI, MSI-X, ...) registers the registers
+ * it emulates, each with an offset, a size of 1, 2 or 4 bytes, a read and a
+ * write handler and four bit masks.  A guest access of 1, 2 or 4 bytes at any
+ * offset is then split between the registers it touches and the hardware
+ * (vpci_read() and vpci_write(), which the I/O handlers of each architecture
+ * call once they have checked that the access is 1, 2 or 4 bytes long and
+ * lies in the configuration space).  The offset, the size and the written
+ * data of an access are the guest's; the set of registers is Xen's.
+ *
+ * The input is a small program: each group of eight bytes adds a register,
+ * removes the registers of a range, or reads or writes the configuration
+ * space.  The model keeps the registers and their values.  Built on the
+ * header of the unit test (tools/tests/vpci/emul.h), in which the hardware
+ * reads as all ones and ignores writes.
+ *
+ * Built a second time with -DALLOCATION_FAILURE, for a fuzzing driver that
+ * makes allocations fail: there the allocation of a register can fail.
+ *
+ * Copyright (C) 2026 Advanced Micro Devices, Inc.
+ */
+#include <string.h>
+
+#include "emul.h"
+
+int LLVMFuzzerTestOneInput(const uint8_t *data, size_t size);
+
+#define MAX_REGS   32
+#define MAX_CALLS  256
+#define CFG_SIZE   PCI_CFG_SPACE_EXP_SIZE
+
+struct reg {
+    bool used, has_read, has_write;
+    unsigned int offset, size;
+    uint32_t val;
+    uint32_t ro, rw1c, rsvdp, rsvdz;
+    /* What the handlers saw during the access that is being checked. */
+    unsigned int reads, writes;
+    uint32_t written;
+};
+
+static struct reg regs[MAX_REGS];
+
+/* The device, the domain and the vCPU that emul.h asks its user to define. */
+static struct vpci vpci;
+static struct domain dom;
+const struct pci_dev test_pdev = { .vpci = &vpci };
+static const struct vcpu vcpu = { .domain = &dom };
+const struct vcpu *current = &vcpu;
+
+/* The offset of the register that an access visited last, or -1. */
+static int last_offset;
+
+static uint32_t size_mask(unsigned int size)
+{
+    return 0xffffffffU >> (32 - 8 * size);
+}
+
+static void visit(const struct reg *r, unsigned int reg)
+{
+    /*
+     * A handler is called for its own register, and an access visits the
+     * registers it touches in ascending order, each one once.
+     */
+    if ( reg != r->offset || (int)reg < last_offset )
+        abort();
+    last_offset = reg;
+}
+
+static uint32_t cf_check read_handler(const struct pci_dev *pdev,
+                                      unsigned int reg, void *data)
+{
+    struct reg *r = data;
+
+    visit(r, reg);
+    r->reads++;
+
+    return r->val;
+}
+
+static void cf_check write_handler(const struct pci_dev *pdev,
+                                   unsigned int reg, uint32_t val, void *data)
+{
+    struct reg *r = data;
+
+    visit(r, reg);
+    r->writes++;
+    r->written = val;
+}
+
+/* The register that holds the byte at offset, or NULL. */
+static struct reg *reg_at(unsigned int offset)
+{
+    unsigned int i;
+
+    for ( i = 0; i < MAX_REGS; i++ )
+        if ( regs[i].used && offset >= regs[i].offset &&
+             offset < regs[i].offset + regs[i].size )
+            return &regs[i];
+
+    return NULL;
+}
+
+/*
+ * What a guest reads from a register: the value of its read handler (all
+ * ones without one), with the reserved bits as zero.
+ */
+static uint32_t read_value(const struct reg *r)
+{
+    return (r->has_read ? r->val : ~0U) & ~(r->rsvdp | r->rsvdz);
+}
+
+static void start_access(void)
+{
+    unsigned int i;
+
+    for ( i = 0; i < MAX_REGS; i++ )
+        regs[i].reads = regs[i].writes = 0;
+    last_offset = -1;
+}
+
+static void do_read(unsigned int offset, unsigned int len)
+{
+    const pci_sbdf_t sbdf = {};
+    uint32_t got, want = 0;
+    unsigned int i;
+
+    /* The caller of vpci_read() refuses an access past the end. */
+    if ( offset + len > CFG_SIZE )
+        return;
+
+    start_access();
+    got = vpci_read(sbdf, offset, len);
+
+    for ( i = 0; i < len; i++ )
+    {
+        const struct reg *r = reg_at(offset + i);
+        uint32_t byte = r ? read_value(r) >> (8 * (offset + i - r->offset))
+                          : 0xff;
+
+        want |= (byte & 0xff) << (8 * i);
+    }
+
+    /*
+     * Each byte that is read comes from the register that holds it, at its
+     * place in that register, and from the hardware (all ones here) where no
+     * register is.
+     */
+    if ( got != want )
+        abort();
+
+    for ( i = 0; i < MAX_REGS; i++ )
+    {
+        const struct reg *r = &regs[i];
+        bool touched = r->used && r->offset < offset + len &&
+                       offset < r->offset + r->size;
+
+        /*
+         * A read calls the read handler of each register it touches once,
+         * and no other handler.
+         */
+        if ( r->reads != (touched && r->has_read) || r->writes )
+            abort();
+    }
+}
+
+static void do_write(unsigned int offset, unsigned int len, uint32_t data)
+{
+    const pci_sbdf_t sbdf = {};
+    unsigned int i;
+
+    /* The caller of vpci_write() refuses an access past the end. */
+    if ( offset + len > CFG_SIZE )
+        return;
+
+    start_access();
+    vpci_write(sbdf, offset, len, data);
+
+    for ( i = 0; i < MAX_REGS; i++ )
+    {
+        struct reg *r = &regs[i];
+        bool touched = r->used && r->offset < offset + len &&
+                       offset < r->offset + r->size;
+        uint32_t cur, want, preserved;
+        unsigned int b;
+
+        if ( !touched )
+        {
+            /*
+             * A write calls no handler of a register it does not touch.
+             */
+            if ( r->reads || r->writes )
+                abort();
+            continue;
+        }
+
+        /*
+         * The value that the write handler gets.  The bytes of the register
+         * that the access does not cover keep what the register reads as,
+         * but with the write-1-to-clear bits as zero, so that they are not
+         * cleared.  The covered bytes come from the guest.  Then the
+         * read-only and the reserved-and-preserved bits get the current
+         * value, and the reserved-and-zero bits are zero.
+         */
+        cur = (r->has_read ? r->val : ~0U) & ~r->rw1c;
+        want = cur;
+        for ( b = 0; b < r->size; b++ )
+        {
+            unsigned int at = r->offset + b;
+
+            if ( at >= offset && at < offset + len )
+            {
+                want &= ~(0xffU << (8 * b));
+                want |= ((data >> (8 * (at - offset))) & 0xff) << (8 * b);
+            }
+        }
+        preserved = r->ro | r->rsvdp;
+        want &= ~(preserved | r->rsvdz);
+        want |= cur & preserved;
+        want &= size_mask(r->size);
+
+        /*
+         * A write calls the write handler of each register it touches once,
+         * with that value, and reads the register at most once.
+         */
+        if ( r->reads > r->has_read ||
+             r->writes != r->has_write ||
+             (r->has_write && r->written != want) )
+            abort();
+
+        if ( r->has_write )
+            r->val = want;
+    }
+}
+
+/* Read each byte from start to end back, one at a time. */
+static void read_back(unsigned int start, unsigned int end)
+{
+    unsigned int at;
+
+    for ( at = start; at < end && at < CFG_SIZE; at++ )
+        do_read(at, 1);
+}
+
+/* The sizes of a register that is added: valid and invalid ones. */
+static const unsigned int sizes[8] = { 1, 2, 4, 1, 2, 4, 3, 8 };
+
+/* The four masks of a register, valid and invalid sets alike. */
+static const uint32_t masks[8][4] = {
+    /* ro,        rw1c,       rsvdp,      rsvdz */
+    { 0,          0,          0,          0          },
+    { 0x000000f0, 0,          0,          0          },
+    { 0,          0x0000000f, 0,          0          },
+    { 0,          0,          0x0000ff00, 0          },
+    { 0,          0,          0,          0x00ff0000 },
+    { 0x0000000f, 0x000000f0, 0x00000f00, 0x0000f000 },
+    { 0x000000ff, 0x0000000f, 0,          0          },
+    { 0,          0,          0x000000f0, 0x000000f0 },
+};
+
+static void do_add(unsigned int offset, uint8_t how, uint32_t val)
+{
+    struct reg r = {
+        .used = true,
+        .has_read = how & 0x08,
+        .has_write = how & 0x10,
+        .offset = offset,
+        .size = sizes[how & 7],
+        .ro = masks[how >> 5][0],
+        .rw1c = masks[how >> 5][1],
+        .rsvdp = masks[how >> 5][2],
+        .rsvdz = masks[how >> 5][3],
+    };
+    uint32_t all = r.ro | r.rw1c | r.rsvdp | r.rsvdz;
+    bool valid, overlap = false;
+    unsigned int i, slot = MAX_REGS;
+    int rc, want;
+
+    for ( i = 0; i < MAX_REGS; i++ )
+    {
+        if ( !regs[i].used )
+            slot = i;
+        else if ( r.offset < regs[i].offset + regs[i].size &&
+                  regs[i].offset < r.offset + r.size )
+            overlap = true;
+    }
+    if ( slot == MAX_REGS )
+        return;
+
+    /*
+     * A register has a size of 1, 2 or 4 bytes, lies in the configuration
+     * space at a multiple of its size, has a handler, and has masks which
+     * share no bit and have no bit outside the register.
+     */
+    valid = (r.size == 1 || r.size == 2 || r.size == 4) &&
+            r.offset < CFG_SIZE && !(r.offset % r.size) &&
+            (r.has_read || r.has_write) &&
+            (r.ro & r.rw1c) == 0 && (r.ro & r.rsvdp) == 0 &&
+            (r.ro & r.rsvdz) == 0 && (r.rw1c & r.rsvdp) == 0 &&
+            (r.rw1c & r.rsvdz) == 0 && (r.rsvdp & r.rsvdz) == 0 &&
+            (r.size == 4 || !(all >> (8 * r.size)));
+    if ( valid )
+        r.val = val & size_mask(r.size);
+
+    want = !valid ? -EINVAL : overlap ? -EEXIST : 0;
+    rc = vpci_add_register_mask(&vpci, r.has_read ? read_handler : NULL,
+                                r.has_write ? write_handler : NULL,
+                                r.offset, r.size, &regs[slot], r.ro, r.rw1c,
+                                r.rsvdp, r.rsvdz);
+#ifdef ALLOCATION_FAILURE
+    /* Expected with -DALLOCATION_FAILURE only: no memory for it. */
+    if ( valid && rc == -ENOMEM )
+        want = -ENOMEM;
+#endif
+
+    /*
+     * An invalid register is refused with -EINVAL, one that shares a byte
+     * with a register that is there with -EEXIST, and each other one is
+     * added.
+     */
+    if ( rc != want )
+        abort();
+
+    if ( rc == 0 )
+        regs[slot] = r;
+
+    /* A refused register changes nothing: the bytes read as before. */
+    if ( r.offset < CFG_SIZE )
+        read_back(r.offset, r.offset + 4);
+}
+
+static void do_remove(unsigned int start, unsigned int size)
+{
+    unsigned int end = start + size, at = 0, i;
+    int want = 0, rc;
+
+    /*
+     * Each register that lies inside the range is removed, in ascending
+     * order, up to the first one that is only partly inside: that one stops
+     * the call with -ERANGE.
+     */
+    for ( ; ; )
+    {
+        struct reg *next = NULL;
+
+        for ( i = 0; i < MAX_REGS; i++ )
+            if ( regs[i].used && regs[i].offset >= at &&
+                 (!next || regs[i].offset < next->offset) )
+                next = &regs[i];
+        if ( !next || next->offset >= end )
+            break;
+        at = next->offset + next->size;
+        if ( at <= start )
+            continue;
+        if ( next->offset < start || at > end )
+        {
+            want = -ERANGE;
+            break;
+        }
+        next->used = false;
+    }
+
+    rc = vpci_remove_registers(&vpci, start, size);
+
+    if ( rc != want )
+        abort();
+
+    /*
+     * The removed registers are gone and the others are still there: the
+     * bytes around the range read as the model says.
+     */
+    read_back(start < 4 ? 0 : start - 4, end + 4);
+}
+
+int LLVMFuzzerTestOneInput(const uint8_t *data, size_t size)
+{
+    unsigned int calls;
+
+    INIT_LIST_HEAD(&vpci.handlers);
+    spin_lock_init(&vpci.lock);
+    memset(regs, 0, sizeof(regs));
+
+    for ( calls = 0; size >= 8 && calls < MAX_CALLS;
+          calls++, data += 8, size -= 8 )
+    {
+        /* A few offsets past the end of the configuration space, too. */
+        unsigned int offset = (data[1] | (data[2] << 8)) % (CFG_SIZE + 8);
+        uint32_t val = data[4] | (data[5] << 8) | (data[6] << 16) |
+                       ((uint32_t)data[7] << 24);
+
+        switch ( data[0] % 4 )
+        {
+        case 0:
+            do_add(offset, data[3], val);
+            break;
+
+        case 1:
+            do_remove(offset, data[3]);
+            break;
+
+        case 2:
+            do_read(offset, 1u << (data[3] % 3));
+            break;
+
+        case 3:
+            do_write(offset, 1u << (data[3] % 3), val);
+            break;
+        }
+    }
+
+    if ( vpci_remove_registers(&vpci, 0, CFG_SIZE) )
+        /* not a property: the range holds every register in full */
+        abort();
+
+    return 0;
+}
+
+/*
+ * Local variables:
+ * mode: C
+ * c-file-style: "BSD"
+ * c-basic-offset: 4
+ * indent-tabs-mode: nil
+ * End:
+ */
-- 
2.47.3


