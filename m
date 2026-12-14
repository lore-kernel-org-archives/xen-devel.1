Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4794606A31D
	for <xen-devel@archiver.kernel.org>; Mon, 14 Dec 2026 17:00:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=citrix.com header.i=@citrix.com header.a=rsa-sha256 header.s=selector1 header.b=SYDN2cby
Received: from list by lists.xenproject.org with outflank-mailman.1530377.1713047 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xd9Ps-00070H-O6; Mon, 14 Dec 2026 17:00:48 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1530377.1713047; Mon, 14 Dec 2026 17:00:48 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xd9Ps-00070A-Kv; Mon, 14 Dec 2026 17:00:48 +0000
Received: by outflank-mailman (input) for mailman id 1530377;
 Mon, 14 Dec 2026 17:00:46 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <andrew.cooper@citrix.com>) id 1xd9Pq-0006zS-L9
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 17:00:46 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xd9Pq-00G9Le-1c
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 18:00:46 +0100
Received: from [10.42.69.6] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <andrew.cooper@citrix.com>)
 id 6b2020ba-bab6-0a2a0a5309dd-0a2a4506dec2-10
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 18:00:45 +0100
Received: from [40.93.196.4]
 (helo=SA9PR02CU001.outbound.protection.outlook.com)
 by tlsNG-16d1c6.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <andrew.cooper@citrix.com>)
 id 6b2020bc-195a-0a2a45060019-285dc4046e1a-3
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 18:00:45 +0100
Received: from CH8PR03MB8275.namprd03.prod.outlook.com (2603:10b6:610:2b9::7)
 by CH4PR03MB7651.namprd03.prod.outlook.com (2603:10b6:610:244::17)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Mon, 14 Dec
 2026 17:00:33 +0000
Received: from CH8PR03MB8275.namprd03.prod.outlook.com
 ([fe80::a70d:dc32:bba8:ce37]) by CH8PR03MB8275.namprd03.prod.outlook.com
 ([fe80::a70d:dc32:bba8:ce37%4]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 17:00:25 +0000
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
 b=WsmrsOOG5WhSAhmmgJDAt5UECFfkChptK+U2/OLuZTZehvB4J4UplFueikIvcbK1q4ZcnLXXAtRpysix6xDUBwsTJ0uXhKeCk4DxgoYj3TRH/dHwdTFPceGBEJYAEBxYPCbQMfbbwGrXhQkQEa2zGUWxrpisImwPu7RcKYh4pkQbWuUXK34vzdX0A/FzE3q9nLbvSJ9+Yv2Z/TklTsECkRBQvlsKVBxyGOdBQfCdSKQmFB2QE5YVJhAUj0d2lO1im5ibLc80XSqhYVHdeYYUVb6tmHxpE3hc2ciCPdi3ChL4kCbxLExoBQANfSZVDl1AHEKif4sU7En+lMklyZ/H3g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=LQcZm3GvvGJzdvtcaX5p0ch7fJBT3UERIgT/3DgOA94=;
 b=KhijH5fRS8lkHWx3rkU/6sjWO/D+BEXe7L8tDSF0G3h8MbDOHPfE5iXjqlDa2UGEUDM4MBDXB3ER7CcWZYfNDtVgZbSWGslK+oyAbVHip6oiu0x8z1iJVhgdjjIZDBz6kAkOXcQDrGIincdIXmfIukabwG3izsjuu8xy+ZyFg3jJSjyd/dNx7w/YvJ3puLqLi2pLJYZUZGvx9xYJxznD6jwNFN+sm02S4+sppDTYtU1jqbR2apS8VhN2emZjGoZ3mU2AWexYjOOqqn3+xRFGAf6kpBPgtPXMfJpgLjKySBMUihJ8FUkyg+V/A3DWE99QuoN4VfWIZt/YTWA7wUjIjQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=citrix.com; dmarc=pass action=none header.from=citrix.com;
 dkim=pass header.d=citrix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=citrix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=LQcZm3GvvGJzdvtcaX5p0ch7fJBT3UERIgT/3DgOA94=;
 b=SYDN2cbyGiZqdf083FAETyHISIby0M9a0jKAMZNYnjnnKzx2aUG2leIm3g/UuGpRNQbtwZ4+wC/eXdo/OF2YU8peqSKPRZpCngdisDgv0ZdsYQX747bdAammtccRk1QPJQnNHFMNhIbtWDg3dMkZ4mziSkW+rN6T3f5iUm25ntA=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=citrix.com;
Message-ID: <d12bd1e1-2916-40df-b6e8-96d8e4bfa7a2@citrix.com>
Date: Mon, 14 Dec 2026 17:00:21 +0000
User-Agent: Mozilla Thunderbird
Cc: Andrew Cooper <andrew.cooper3@citrix.com>,
 Baptiste Le Duc <baptiste.le-duc@vates.tech>
Subject: Re: [PATCH] RISCV/extable: Correct swap_ex() section
To: Oleksii Kurochko <oleksii.kurochko@gmail.com>,
 Xen-devel <xen-devel@lists.xenproject.org>
References: <20261214164709.1487135-1-andrew.cooper3@citrix.com>
 <6222f26a-fb1d-4209-9029-7187ae6bbf09@gmail.com>
Content-Language: en-GB
From: Andrew Cooper <andrew.cooper3@citrix.com>
Autocrypt: addr=andrew.cooper3@citrix.com; keydata=
 xsFNBFLhNn8BEADVhE+Hb8i0GV6mihnnr/uiQQdPF8kUoFzCOPXkf7jQ5sLYeJa0cQi6Penp
 VtiFYznTairnVsN5J+ujSTIb+OlMSJUWV4opS7WVNnxHbFTPYZVQ3erv7NKc2iVizCRZ2Kxn
 srM1oPXWRic8BIAdYOKOloF2300SL/bIpeD+x7h3w9B/qez7nOin5NzkxgFoaUeIal12pXSR
 Q354FKFoy6Vh96gc4VRqte3jw8mPuJQpfws+Pb+swvSf/i1q1+1I4jsRQQh2m6OTADHIqg2E
 ofTYAEh7R5HfPx0EXoEDMdRjOeKn8+vvkAwhviWXTHlG3R1QkbE5M/oywnZ83udJmi+lxjJ5
 YhQ5IzomvJ16H0Bq+TLyVLO/VRksp1VR9HxCzItLNCS8PdpYYz5TC204ViycobYU65WMpzWe
 LFAGn8jSS25XIpqv0Y9k87dLbctKKA14Ifw2kq5OIVu2FuX+3i446JOa2vpCI9GcjCzi3oHV
 e00bzYiHMIl0FICrNJU0Kjho8pdo0m2uxkn6SYEpogAy9pnatUlO+erL4LqFUO7GXSdBRbw5
 gNt25XTLdSFuZtMxkY3tq8MFss5QnjhehCVPEpE6y9ZjI4XB8ad1G4oBHVGK5LMsvg22PfMJ
 ISWFSHoF/B5+lHkCKWkFxZ0gZn33ju5n6/FOdEx4B8cMJt+cWwARAQABzSlBbmRyZXcgQ29v
 cGVyIDxhbmRyZXcuY29vcGVyM0BjaXRyaXguY29tPsLBegQTAQgAJAIbAwULCQgHAwUVCgkI
 CwUWAgMBAAIeAQIXgAUCWKD95wIZAQAKCRBlw/kGpdefoHbdD/9AIoR3k6fKl+RFiFpyAhvO
 59ttDFI7nIAnlYngev2XUR3acFElJATHSDO0ju+hqWqAb8kVijXLops0gOfqt3VPZq9cuHlh
 IMDquatGLzAadfFx2eQYIYT+FYuMoPZy/aTUazmJIDVxP7L383grjIkn+7tAv+qeDfE+txL4
 SAm1UHNvmdfgL2/lcmL3xRh7sub3nJilM93RWX1Pe5LBSDXO45uzCGEdst6uSlzYR/MEr+5Z
 JQQ32JV64zwvf/aKaagSQSQMYNX9JFgfZ3TKWC1KJQbX5ssoX/5hNLqxMcZV3TN7kU8I3kjK
 mPec9+1nECOjjJSO/h4P0sBZyIUGfguwzhEeGf4sMCuSEM4xjCnwiBwftR17sr0spYcOpqET
 ZGcAmyYcNjy6CYadNCnfR40vhhWuCfNCBzWnUW0lFoo12wb0YnzoOLjvfD6OL3JjIUJNOmJy
 RCsJ5IA/Iz33RhSVRmROu+TztwuThClw63g7+hoyewv7BemKyuU6FTVhjjW+XUWmS/FzknSi
 dAG+insr0746cTPpSkGl3KAXeWDGJzve7/SBBfyznWCMGaf8E2P1oOdIZRxHgWj0zNr1+ooF
 /PzgLPiCI4OMUttTlEKChgbUTQ+5o0P080JojqfXwbPAyumbaYcQNiH1/xYbJdOFSiBv9rpt
 TQTBLzDKXok86M7BTQRS4TZ/ARAAkgqudHsp+hd82UVkvgnlqZjzz2vyrYfz7bkPtXaGb9H4
 Rfo7mQsEQavEBdWWjbga6eMnDqtu+FC+qeTGYebToxEyp2lKDSoAsvt8w82tIlP/EbmRbDVn
 7bhjBlfRcFjVYw8uVDPptT0TV47vpoCVkTwcyb6OltJrvg/QzV9f07DJswuda1JH3/qvYu0p
 vjPnYvCq4NsqY2XSdAJ02HrdYPFtNyPEntu1n1KK+gJrstjtw7KsZ4ygXYrsm/oCBiVW/OgU
 g/XIlGErkrxe4vQvJyVwg6YH653YTX5hLLUEL1NS4TCo47RP+wi6y+TnuAL36UtK/uFyEuPy
 wwrDVcC4cIFhYSfsO0BumEI65yu7a8aHbGfq2lW251UcoU48Z27ZUUZd2Dr6O/n8poQHbaTd
 6bJJSjzGGHZVbRP9UQ3lkmkmc0+XCHmj5WhwNNYjgbbmML7y0fsJT5RgvefAIFfHBg7fTY/i
 kBEimoUsTEQz+N4hbKwo1hULfVxDJStE4sbPhjbsPCrlXf6W9CxSyQ0qmZ2bXsLQYRj2xqd1
 bpA+1o1j2N4/au1R/uSiUFjewJdT/LX1EklKDcQwpk06Af/N7VZtSfEJeRV04unbsKVXWZAk
 uAJyDDKN99ziC0Wz5kcPyVD1HNf8bgaqGDzrv3TfYjwqayRFcMf7xJaL9xXedMcAEQEAAcLB
 XwQYAQgACQUCUuE2fwIbDAAKCRBlw/kGpdefoG4XEACD1Qf/er8EA7g23HMxYWd3FXHThrVQ
 HgiGdk5Yh632vjOm9L4sd/GCEACVQKjsu98e8o3ysitFlznEns5EAAXEbITrgKWXDDUWGYxd
 pnjj2u+GkVdsOAGk0kxczX6s+VRBhpbBI2PWnOsRJgU2n10PZ3mZD4Xu9kU2IXYmuW+e5KCA
 vTArRUdCrAtIa1k01sPipPPw6dfxx2e5asy21YOytzxuWFfJTGnVxZZSCyLUO83sh6OZhJkk
 b9rxL9wPmpN/t2IPaEKoAc0FTQZS36wAMOXkBh24PQ9gaLJvfPKpNzGD8XWR5HHF0NLIJhgg
 4ZlEXQ2fVp3XrtocHqhu4UZR4koCijgB8sB7Tb0GCpwK+C4UePdFLfhKyRdSXuvY3AHJd4CP
 4JzW0Bzq/WXY3XMOzUTYApGQpnUpdOmuQSfpV9MQO+/jo7r6yPbxT7CwRS5dcQPzUiuHLK9i
 nvjREdh84qycnx0/6dDroYhp0DFv4udxuAvt1h4wGwTPRQZerSm4xaYegEFusyhbZrI0U9tJ
 B8WrhBLXDiYlyJT6zOV2yZFuW47VrLsjYnHwn27hmxTC/7tvG3euCklmkn9Sl9IAKFu29RSo
 d5bD8kMSCYsTqtTfT6W4A3qHGvIDta3ptLYpIAOD2sY3GYq2nf3Bbzx81wZK14JdDDHUX2Rs
 6+ahAA==
In-Reply-To: <6222f26a-fb1d-4209-9029-7187ae6bbf09@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: LO2P265CA0487.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:600:13a::12) To CH8PR03MB8275.namprd03.prod.outlook.com
 (2603:10b6:610:2b9::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH8PR03MB8275:EE_|CH4PR03MB7651:EE_
X-MS-Office365-Filtering-Correlation-Id: 26c4a0fd-fd24-49ec-a4bd-08df5a03bf48
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|366016|23010399003|1800799024|56012099006|11063799006|4143699003|18002099003|22082099003|261028144727099003|261026121527099003|261026140227099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	l3mNyYPLq9uvZOWq4ymdRlaZme8vocXZxciGXn+hXLfrBh7F34IDJFvPSIeqRNJRK8xFKpax7X0YMfCM5BqjK1rIj41Sz2Uie8t+y8cGVetAvAi7uIK7GHKQOoJDWx3YntbOlT4NvFa+T1n+c9yaKGmw/yfGXOgVVsrX/W6GUELgntrgQXX6RGEC0d6yHtHzRaeHFH+bgzpi7W2WYyHXrtQBc7toz/wfqA8YohlJJ6uTewWfffNcNfINApLUiJHZ8U8LeIvKezOe81T/2Yb6VOqGG6u22wY919d91JoHDY7zVbgwSkv4Ntj/JHHhY7tmW0oUXrQGUCKOusYq3euZqvECa/YBqGbVQWcAaoo5ogK+6SUq7eRSpC655gymLeWTU1rtusJpA+xTnmqu3n/0dDmgbuUbLUTHiJ+vEtwwPKEwTNE5A+DQ71mK71Y5LV05Z99XPKiXYxqBrk8czF0rzkwgbHCK3T/Ga2RRaPaKBlOX4p2iKZAUb9qf6MnDg4RHtBRs4IGwMOrH6fCBPZFQpdwkLaB1d0VEYBE4ws2frZsp19wMF7gEtL36MJaOIdA0JyQ5HO1oZmorZ5lTuV7Mn1062LnGnVV5vGAm7dXU0ALGj3jVRckmpns7sU6mDbtoOElSWpnw2fmfbcJRyyV1sXfr6KXJrIGh0H/QEafpfmI=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH8PR03MB8275.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(56012099006)(11063799006)(4143699003)(18002099003)(22082099003)(261028144727099003)(261026121527099003)(261026140227099003)(261022105027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?SDV5c2lraUFrc3pGMnpLUDRIMndRZ2lQSDQzaHR2dGR4UUlOMzl5enlMcXpk?=
 =?utf-8?B?MFpIZ0F1NmRJUW9OR3dMUi9oYlpkUjgrYkxCSTZTa1FlTjRaOW84RGZtbGVk?=
 =?utf-8?B?eU1zUldNK1E3QWtETWhLZWd0MWY4a2kyWXhQVW82UU0rY3VNeDB0VlZZTUxO?=
 =?utf-8?B?aGxESlozMXJ3cGhwYXIzNXFUTm03bUNqOStXL0d0Yy9XVzFqbFpFYVNGRTlE?=
 =?utf-8?B?d0NPRFlVckpjVzVtNytwTnA3UXR3cWY2NUtOVXBFK2NBdnpyR0xlNU9VR1Q2?=
 =?utf-8?B?SkRTUFBMaDFES3ZaQlk1R0ZiY28xZWFGZUxIc3lmSmhvQXJNY0p1MHRIN0Zx?=
 =?utf-8?B?NmhFNnNLMStpMWpDNW1RelVqbnhaNy9hT1VLYTFkaWJ4cVJDVDVSelJyWWRB?=
 =?utf-8?B?aVVzWmlZdVMvVDYxZXBLemlXRFEzQkdnS1BSaTRtb2RNVTJVTlR0YlB5Sk4z?=
 =?utf-8?B?SjUyUDBHRDZDOHJiYzhKQXJCVUlxOFBjN1RQUU5LTytSZ20xTUdJUjI5MW95?=
 =?utf-8?B?YThRUG83TUJmeldKTEFQeFQ0QnhOM1FFanpIbXdZVFFIZjE3Q3RDRUdNbmJt?=
 =?utf-8?B?cmFUWkVHcml3bWJhVjQ3ZmFEbGc2bHZtYlhmU2dGLzRFYmRTaTFIL0ovcmo0?=
 =?utf-8?B?Q3RqcnBZaHNSWStDQzVKMlRyaEpiVFZOMDBIeTJWcHBNT0VRYjVyNWZJSmZQ?=
 =?utf-8?B?NzcwUEU3WkM4ZHdHQm8zOXEwdStYNXJoL0lVanVWMnBMSnkvNGI3TGhMbXhS?=
 =?utf-8?B?MzNkSStjMXU5L1JPUUNrc2ZzS3h1Z2dCaDhNaWpIdHF0czkyTldhVFpKeWJR?=
 =?utf-8?B?Z1kvd2hYVXhLanRRRE1qSWhtd09oMHBPaDh5L0xhakh0eEhvZ3poSWgvbFJ3?=
 =?utf-8?B?dnRMendUb3JLQVZkWWQrWVNPTlhjRmFoTVY4dnFveDdFNExJeDRrcjZFWkdD?=
 =?utf-8?B?Wmx3K051MjlYbEt3RmpJZFU0VkY3NlZyTUlDWGF0L0cyRjk2YlNWOEFIbGEr?=
 =?utf-8?B?S1NZclJ2ZjVvN2JCdWdIY1BRQzgyZEpIMHRYWGZWa0g5TmJDMHI2UUE5Qksw?=
 =?utf-8?B?eVVHUmpEREJWRmc0Y1g3elRTYkFiVnp6K2UrRk9GbzJjUHhTYVRDS0xCaERu?=
 =?utf-8?B?TURvb2pLL1EzcTd6VUpHN3A3bHJqck9OMmZYYjMvZmMvbjIxWEFkS013cHZj?=
 =?utf-8?B?VXRiQzN0QUtBNHNhY04ycytMcFh4R0pVREZvbTFKMUtHeU1ZcFczWWVubEk4?=
 =?utf-8?B?K3JTNGdiNFY1czg4RGdXZVB4TlhRSGpWczVvMlZ0MTFWc3huS3Fyb1hlZW1J?=
 =?utf-8?B?VkdCWjlwNkllamMrcURtclB1aTVYaTBGS0NOclRLUGd5YWU0RXVBaVFkNVNJ?=
 =?utf-8?B?eDlSZkxuaDFhbUlaV3JZUDR0OVJxRVYra0RhbXBkUjhQNmgzRUl4ZUJuRVlv?=
 =?utf-8?B?ZW4zS2E3Ym5zVU4zQ29pWUhWZ2Z4Nk9qZkU4bEFyaHR5ZXBKa01lSXNrNHEw?=
 =?utf-8?B?SEkzZjFtRjZNY0JsMmp3UDNJS1Q5VEkrRXZITElRZE9DOHRqNzJ1a3UvbkJE?=
 =?utf-8?B?a1RQYUxpeUlJbEg5T09SZ1VVQlR2RzJqMC94djlZVFlzUzM4RUhVSlowTmQv?=
 =?utf-8?B?dFoySmhxTlYrb3pwdnlMeXJFSE0xT0NOVUJJZXBjeUxIZkRIdHJsVW9LNDlx?=
 =?utf-8?B?QnltMzd4Y0p0b1Qrb01DUFhsUFpnVG9wZUJTS2JHZnZvREp6alB0ZkdTbnFR?=
 =?utf-8?B?UlBkd3Q3R0hLWVhGcHZzM0g5YzNrOW1Gd0dIS3BXdE1yM3BsbGZVWGJSbVdH?=
 =?utf-8?B?dEw0M0xSaTlCZVRYaXFORDhIdTJpTFNHTk91bHFUN2lZK3doTVZYeU5qeStG?=
 =?utf-8?B?NURBNDJCdGZQWENFeFpRL2tjSkF3SmFia01od1Ivby9KbU5DZ285cWJoVUdY?=
 =?utf-8?B?ak5neG1Kbzg1RGRJUjhDRE1scnNqS2UvWXg1bUdlczR0LzRiK09GbWJHRk9Y?=
 =?utf-8?B?VFlWQTAydXZ2SVFnaDl1VTVLVkFOVCsvSmpEZXhxZzBLN2Q0YnpaTEFsUWN5?=
 =?utf-8?B?aEVzWjlub1QyRHBlRC9tVkphNS81Nk9rQ0NuYWo5NnN1eXErcEl0SzBOcXVQ?=
 =?utf-8?B?elNGaVRzR0VOU1EwYTlWR0pKT3RWbGNnVkZ2Q1p6UW1HNHFzbjRYc3VndkVj?=
 =?utf-8?B?bkVBSkg1aVJKZW1CZk00TlNBNlZ2TlJmdk91eGxtQkdWQWNlUmZaZ1BJdVRF?=
 =?utf-8?B?aXh2eHRUSHlJU0NkSTFIUTY4Q1J0a3pjbkYzT1lMYldsNms5b2p2cDJZa3lJ?=
 =?utf-8?B?dnFobnpCOGNKcDF4biszY01IS2RSN2IvMlpzckxEZ2hzd042bzhqQT09?=
X-OriginatorOrg: citrix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 26c4a0fd-fd24-49ec-a4bd-08df5a03bf48
X-MS-Exchange-CrossTenant-AuthSource: CH8PR03MB8275.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 17:00:25.1419
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 335836de-42ef-43a2-b145-348c2ee9ca5b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: fW/hl1dpfEYIzcSiTtTUycCOJdCvl+XMjQuN5V5vLPb0h8+VPGpGpr7F6K7beisK7JtyyKaZB4WS05rn3Cckc8xDZQL4yEdJiGh+P0QAyew=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH4PR03MB7651
X-purgate-ID: tlsNG-16d1c6/1797267645-F7CCD77B-6D69CAF7/0/0
X-purgate-type: clean
X-purgate-size: 606
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 14/12/2026 4:58 pm, Oleksii Kurochko wrote:
>
>
> On 12/14/26 5:47 PM, Andrew Cooper wrote:
>> swap_ex()'s single user, sort_exception_table(), is init_or_livepatch.
>>
>> Signed-off-by: Andrew Cooper <andrew.cooper3@citrix.com>
>> ---
>> CC: Oleksii Kurochko <oleksii.kurochko@gmail.com>
>
> Generally, looks good to me so:
>
> Reviewed-by: Oleksii Kurochko <oleksii.kurochko@gmail.com>
>
> The one small question: don't we need here Amends: or Fixes:
> a651dabf873d ("xen/riscv: add exception table support") ?

Yeah, fixes.  I forgot to add it in.  I'll fix on commit.

~Andrew

