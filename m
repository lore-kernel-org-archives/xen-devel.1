Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CC06606A31D
	for <xen-devel@archiver.kernel.org>; Thu, 10 Dec 2026 16:13:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=citrix.com header.i=@citrix.com header.a=rsa-sha256 header.s=selector1 header.b=eUnMXmIL
Received: from list by lists.xenproject.org with outflank-mailman.1521853.1709383 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbglf-00043v-7H; Thu, 10 Dec 2026 16:13:15 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1521853.1709383; Thu, 10 Dec 2026 16:13:15 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbglf-00043o-4D; Thu, 10 Dec 2026 16:13:15 +0000
Received: by outflank-mailman (input) for mailman id 1521853;
 Thu, 10 Dec 2026 16:13:13 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <andrew.cooper@citrix.com>) id 1xbglc-000437-UO
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 16:13:13 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xbglb-003soh-Vq
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 17:13:11 +0100
Received: from [10.42.69.11] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <andrew.cooper@citrix.com>)
 id 6b1acf94-e002-0a2a0a5209dd-0a2a450b93b0-12
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 17:13:11 +0100
Received: from [52.101.48.1]
 (helo=MW6PR02CU001.outbound.protection.outlook.com)
 by tlsNG-42698a.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <andrew.cooper@citrix.com>)
 id 6b1acf95-b7e8-0a2a450b0019-346530016f5f-3
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 17:13:11 +0100
Received: from CH8PR03MB8275.namprd03.prod.outlook.com (2603:10b6:610:2b9::7)
 by LY0PR03MB558401.namprd03.prod.outlook.com (2603:10b6:404:229::24)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Thu, 10 Dec
 2026 16:13:07 +0000
Received: from CH8PR03MB8275.namprd03.prod.outlook.com
 ([fe80::a70d:dc32:bba8:ce37]) by CH8PR03MB8275.namprd03.prod.outlook.com
 ([fe80::a70d:dc32:bba8:ce37%4]) with mapi id 15.21.0688.013; Thu, 10 Dec 2026
 16:13:07 +0000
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
 b=t0HYGp5rC3M1FoHI1rvNGtkuRyh/pGL7MLp4BgaaQJ3yWtVJ3/Vcx3AJ7v9iySSxmfQOU3lXJY+PjMhCLnDlgz5h3tQp/CQsvb5uWwj7gcEx+rwBFdFbGUR3fsYr2iXe3d4t35tU1+iq/6TZ6+KLH3V2zGvh4YQILLU0zpftl78/sdRAbaGt53Tozp3TwYqv8dgRRavHTJQA9WoDriMeieIdLa9HFV1EXfiyMcKVCeQHFvVT5vE5M+J2niJTHmvI9wa9//cQ+9EC44ZilyY1k7/eWDvnGfIY6qalqk+tEczxHVxh7oxXGgfSDDJ8sH3A8M0y1ttP3do9ybvA5md/zw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=RIBBhXwOmBpjd0oESGnVNdXwUuumQRPltVptFmQgpgM=;
 b=jGJWpnG7tCveeuQTlX0TAL44GmDoTcPT7EZ9Z+Fg1Skv/uuB2C8yN0fmL4Oa+NBRiHGr1J6tYScHBb5zG3IMDcmIADnL5ghKh6yeMQvxrbZE1b8MxDUv6f9gq/jlVJBfYfUbcI/xYibj5Dw1GElH+TaH2CVsRFN3g+3ih0WKmbfR85uM1i95E3uJmuVHvDfB+Xsxqbpjs32KjHR5UfuIxt+snkIYajNEsoDW1jYqAfNqu0qDSgMamTEjR3ydH1HATOCPRj/Ju3aAeXB5W9J8hXBi6ONeT0S/QNShE57Wq6lQ6Oz1GIhGeEaUaZiObPO9s/WnUSsIkn/CkT1DwXu+eA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=citrix.com; dmarc=pass action=none header.from=citrix.com;
 dkim=pass header.d=citrix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=citrix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=RIBBhXwOmBpjd0oESGnVNdXwUuumQRPltVptFmQgpgM=;
 b=eUnMXmILPLxCkxsRXG/5rsAE/af6KPDDH4yP6pEJRKAnXfATkPAviAvsyglAYy0pojcOByo4Ebm3QwveSYY+kV26zNSPTSeHxE0d0uNlgC9weGiO6P9IgQxOcKyxKCsYPB779tMkUlru9fOetLplkL/i6g+/AxFVjKdG5gT2NDc=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=citrix.com;
Message-ID: <528573a9-cae8-47f9-8d10-bd81d0b520bd@citrix.com>
Date: Thu, 10 Dec 2026 16:13:03 +0000
User-Agent: Mozilla Thunderbird
Cc: Andrew Cooper <andrew.cooper3@citrix.com>,
 Teddy Astie <teddy.astie@vates.tech>, =?UTF-8?Q?Roger_Pau_Monn=C3=A9?=
 <roger.pau@amd.com>
Subject: Re: [PATCH] x86emul: add feature check to RDTSCP emulation
To: Jan Beulich <jbeulich@suse.com>,
 "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
References: <51badc64-cee5-49a7-b0dc-bccd06dee594@suse.com>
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
In-Reply-To: <51badc64-cee5-49a7-b0dc-bccd06dee594@suse.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: PA7P264CA0286.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:102:370::13) To CH8PR03MB8275.namprd03.prod.outlook.com
 (2603:10b6:610:2b9::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH8PR03MB8275:EE_|LY0PR03MB558401:EE_
X-MS-Office365-Filtering-Correlation-Id: cd81efb8-da55-4a9e-10a9-08df56d87a58
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|23010399003|366016|11063799006|22082099003|18002099003|3023799007|10067099003|56012099006|261022075727099003|261021121427099003|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	4DeGjGOa8AFVIzAInFJIpQFWuzChf3d7IgnW9JKruYc8NDSjBfmHTHlJVOpfwR3FKPsLg1hVExFzxBkTnHwDBg9UI9l0ikoUtudyYzZhZvZQgKOWd3Mt7W/LTmPyfUbhTL5b8dmWD14AiW/O60D02d6asYnxqPXC49VsaURCExM/9bxlwQARrzG6Ob/yl7wFilWnw9LVDbwAKJeoFfqhP0HUYeiSryx9dn4j1ygVBHqfTZ0B8/JrmPJ+wzquMn+4cbJsP4UDIOdpqdeJuihIiawe4i+y9bytl0YKOx0NtFU2Wgn2uWrTUCoyGq7XrDiwCb8L41ApQpTMEr6fB7jfuURK6SVtJvWO7o7GWWGOjQLQ9trZFu7QE01PyQ1hgmb/MiW0JQHzjPRYFRChzkfgd4/bubicPzQmYbV0NUXLdVjlYDHR/16rJZugyMO1IwObT5vNVkWhIXF/dZ6OXeTrm4ROus3GPqPxQ6cM3XDHZmHp8CXwtwDTThfV3Uhn93fm6lwk13PJI1y8z/T1FdSAqrrw9kD4vKH2gUnK5/1RTj4VV82y6Z5RMsxvBCAtmeOjJ7aA3ie5LbhBrYD03rJqMK12mm16d9/rDnYvxuGCzheKK1lz6Q5hYkOqGW38RlobtrnC37OjZ4ih5StQ89UJ1jvjyy3ltO+NjRpbZlKZ5wE=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH8PR03MB8275.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(23010399003)(366016)(11063799006)(22082099003)(18002099003)(3023799007)(10067099003)(56012099006)(261022075727099003)(261021121427099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?UW9IdEFuVkhkZWtNTGFmMFhyR2pSZ1NiY1ZHb0FTd09MWVhSVWdWYjVSOGhK?=
 =?utf-8?B?S0FkRGZBMXJCYXdta0RsRjc5bG02WDU1dXA3K2FOZUZRTWZIaWF5YU5JbHBn?=
 =?utf-8?B?ZTh1ZW1sMndGMGVBR3Q5SGJyYTRvM1BsWDUyVDB1TjNHd1o0WHlydW02dnRi?=
 =?utf-8?B?ckVGUS9hWjZLVDdPd21XUzd2ZW5ncWFad3llUHozM3lpM2hWNE5UZHNvZjFm?=
 =?utf-8?B?Rm9aWkY3a0tOV05JNVAyVFdiQWdzQjJYdGNFNkVvd1Q2bTc4MEREOUU1cVI0?=
 =?utf-8?B?Zk9SeERZQnpvVFJmNEh5OS96MFdKWDhsM0ZnM09CNTM3cUlWQWVoWk1VZjRN?=
 =?utf-8?B?S1dlSFZOeldEek5leSt3QngzLzFRemVkNGcxekZlb2wyM0R3RzFpQ0xJZlR4?=
 =?utf-8?B?ZkZiaDNCMDErUXNMcnBMSnhVbTErOUxLWnloRUc3L2lzdFBKRmp4Q1FEcEtn?=
 =?utf-8?B?cmFjZGZ5YlgzVnIrbkwvaEZMMUlIV013VzFvWWpSR2dJYjJpcmZZQUdUZ2N5?=
 =?utf-8?B?SUtwRXRwZG1EQlhHUkoxL1FxbWdiaG1hZFduNmRPcloyL0I3cURTejFtOXpj?=
 =?utf-8?B?a1oxRFF5bzFNbE53TWpVU0VPWVFYTGZtUksyQ0RNdXd1eVd2RWhJQVhFOXE3?=
 =?utf-8?B?KzdzSmdZczhIakMzRnFCN0NIT1RTcnFLeUwvMWw1MGYxVVoyRnBjVXhqZVdM?=
 =?utf-8?B?UVBBeGg5blNNV3dzczBuSHdneGQyNkp5cXRqMjkwejhyUk9BK2wrUGdpVTdN?=
 =?utf-8?B?a3lLZVlqdGVQZXBHSExTQ3U1cnplTjJTR0daQWVhUFE5dGVHditVUFdZRXAx?=
 =?utf-8?B?eldrQlM5MGJVS1N5ZkxTVm5hc0o3QjZCMk56V3ErUjlQK1FrSmFwZVVvM1ZY?=
 =?utf-8?B?RUZEb3BGclp2bGtndUJodTFJY2E2VjQrdExiWWZ0eVF6ZG91N1hKcnVrOUVs?=
 =?utf-8?B?RFovcnYwWE1xMU9JTWNJNFZEbEdWbUc4R2ZiYURuSFFmcVNhNHpTS3IrcGVI?=
 =?utf-8?B?SjZsSEdPSmwrNVUvK0RnbVN5NmcrNzZHM0F3K2tQY3hRVjZGTVJ5SVptd2s2?=
 =?utf-8?B?b1ExUTlEM0lyUUo4dHUzQkVPeGw5cXRJaGJQR2EwcHlhdlhTeFAyaDkxVk5I?=
 =?utf-8?B?T25TU0VQNEJoeHIydENvZFlMNnNDTlNrNy8rMXRyK0hsSlNSSmhhREF4TEV0?=
 =?utf-8?B?SWRlL2JVdVlaMFl4UVJDSWxzYXkvWnlHWVFQalpDaTVPYVdVVHQ2ajhEdWIw?=
 =?utf-8?B?ZDllaEI2RXk4Q3NtU3NWa1drYk5OTjkvMmhIRG9Zd0Z3L1IwLytyOFVkMVdm?=
 =?utf-8?B?VXQzN1YxZjNNVWlMZkNwc25BbUUvRHBwZnNoQnVsTWROVS9IVmxQT1NwWG9Q?=
 =?utf-8?B?enF1WmF3Z2NEYTl4UytaUTlZOC96RDQ4SFdWRDFvQkp5T0Z2eXRBaDVJa0Jn?=
 =?utf-8?B?TW1BYkNiOElMdjhuay9GRlR1eU1yT2JIKzVRSFgyS0RMd0ZTa0I2ZFZaTFBD?=
 =?utf-8?B?NW9QdUhTYzQydXRuQmNydnFhQzRqbkhqcVJHUS9tSjRZa2NqSVhIaGEwcU0r?=
 =?utf-8?B?UFJ3TVJYMFVSRG95b2dXNzJwM2RKQmJmOGZCMlRNS29HT1NydGF0dEExS0pZ?=
 =?utf-8?B?d1JZb3grVC80TmRQdCsxdC85Nk9MM2tHV0FTWEpYbUJONjQyVzhZZno2WVNQ?=
 =?utf-8?B?SWd6QWlFUWVIUXdwRjdCVytQZ1V4MTZKdzBxNHJmZUNiVXZnNytyaXY5UWJG?=
 =?utf-8?B?VUpYRHcyR3V0M1JYZytNNW5mV21oZUdVb0JxY1ZyYTdweURrZGgxOVRhdlpp?=
 =?utf-8?B?NlF5MmVjenpBQ1pqbEIxTjR1OXFISDdlQTdBQmhTUkl6a0tHK0F5eVpoTVB2?=
 =?utf-8?B?RzZkYXhROFpNOTlMcW9IYmdUY2Z5WlpYOVJLMGZMTldCUHQ4eVpuWWZNUnNX?=
 =?utf-8?B?eVR0QWUyV3J3STNSUjREZ3pESE03dUY1SnZQUUFjMjhwQ3Evak5GZlR2QUZr?=
 =?utf-8?B?dlF5bTRLUjBDUEoyeG1DOERmaVNiUXdhUEhGRlRwVC8vczRKTDNoeDFOa2F6?=
 =?utf-8?B?Sjl4d2g5NWpqYVFtUURpd080SHlBQ1NFMnRkalBkb1hTaytXZE1hOGdpMXF2?=
 =?utf-8?B?NitsbEpvYUFBOXl5bG9sem5RRDFzMllHazE5Ni9FM2YzcVlGT2hSYkhwbmE4?=
 =?utf-8?B?K3Q4Qm9mRmJ5WUhoVGRJOExtcGNxUDlyVTFDZ3kwbVd5YSsrcE42cXhsaXBs?=
 =?utf-8?B?cHdRcWw3cjg0bnNqTG9XeWROdjdvb0FEeHk3SmxQeVZGZ1prSHhOb0xZdy9J?=
 =?utf-8?B?MjcwemxwSm9Lc0IvYW1HK2NKU3ZxRW45aEtvQ3l2TElxTnFRSlFldz09?=
X-OriginatorOrg: citrix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: cd81efb8-da55-4a9e-10a9-08df56d87a58
X-MS-Exchange-CrossTenant-AuthSource: CH8PR03MB8275.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 16:13:07.6229
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 335836de-42ef-43a2-b145-348c2ee9ca5b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: aR8gdzAtMksn9y9QR4SZe6F/WsTlhAcFvf9h9P3RmvIkJrtlkTwAc5gITH91kx6U57xujU5/XopXgHoFrZC4X2PTOMlzFZwphjE5+wKeh1g=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LY0PR03MB558401
X-purgate-ID: tlsNG-42698a/1796919191-182F49EA-61D95F79/0/0
X-purgate-type: clean
X-purgate-size: 268
X-Spam-Status: No, score=-13.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 10/12/2026 1:59 pm, Jan Beulich wrote:
> Fixes: ea817bcbf516 ("x86_emulate: Emulate RDTSCP instruction")
> Reported-by: Roger Pau Monné <roger.pau@amd.com>
> Signed-off-by: Jan Beulich <jbeulich@suse.com>

Acked-by: Andrew Cooper <andrew.cooper3@citrix.com>

