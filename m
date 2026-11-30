Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB38F606A31C
	for <xen-devel@archiver.kernel.org>; Mon, 30 Nov 2026 14:22:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=citrix.com header.i=@citrix.com header.a=rsa-sha256 header.s=selector1 header.b=hm+l5InJ
Received: from list by lists.xenproject.org with outflank-mailman.1507685.1700719 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xY2Gg-0004dv-6X; Mon, 30 Nov 2026 14:22:10 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1507685.1700719; Mon, 30 Nov 2026 14:22:10 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xY2Gg-0004dn-3C; Mon, 30 Nov 2026 14:22:10 +0000
Received: by outflank-mailman (input) for mailman id 1507685;
 Mon, 30 Nov 2026 14:22:08 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <andrew.cooper@citrix.com>) id 1xY2Ge-0004dh-H7
 for xen-devel@lists.xenproject.org; Mon, 30 Nov 2026 14:22:08 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xY2Gd-005q4A-TL
 for xen-devel@lists.xenproject.org; Mon, 30 Nov 2026 15:22:07 +0100
Received: from [10.42.69.11] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <andrew.cooper@citrix.com>)
 id 6b0d868f-bab6-0a2a0a5309dd-0a2a450bc60a-0
 for <xen-devel@lists.xenproject.org>; Mon, 30 Nov 2026 15:22:07 +0100
Received: from [52.101.85.42]
 (helo=BYAPR05CU005.outbound.protection.outlook.com)
 by tlsNG-42698a.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <andrew.cooper@citrix.com>)
 id 6b0d868d-b7e8-0a2a450b0019-3465552a05f9-3
 for <xen-devel@lists.xenproject.org>; Mon, 30 Nov 2026 15:22:07 +0100
Received: from CH8PR03MB8275.namprd03.prod.outlook.com (2603:10b6:610:2b9::7)
 by CH5PR03MB7981.namprd03.prod.outlook.com (2603:10b6:610:20f::22)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 14:22:01 +0000
Received: from CH8PR03MB8275.namprd03.prod.outlook.com
 ([fe80::a70d:dc32:bba8:ce37]) by CH8PR03MB8275.namprd03.prod.outlook.com
 ([fe80::a70d:dc32:bba8:ce37%4]) with mapi id 15.21.0662.012; Mon, 30 Nov 2026
 14:22:01 +0000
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
 b=BsxxCZZx/JTKHUl7z0neuFFIh+QSt0HVecvvhDEIKrpg5wDEK5k5jMzS2z5La6j10uBrzGXyfIbq0p4/ic5yV1YWGxHRyOTQoLtuUrVSh6MFc628wMSgR2SokguOg6XvsDQdGY8Z1NJ5RqFnvC/o77eCnkc928/q0bKDqBHIk5kSngKNGX0WPyB5XRiMGEUNw4GiwrK1UcuEenkyCsDUAu08YW9lEcOopHoCjEOUertPpkivSiWzC249WiqK6vpusANKubcIYwmfNApJJtJIhbVud8PDm/XGuUa+JbRVT4SDkV2Nd2H8D2cyQIQF7ol6UX9Zox5XHha5CGsO8RHmeQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=H71Z2vLwpGutGgbHSa8gf2AJ13yMzfGm5HZXmUHTY5E=;
 b=bnQRVy4URDNi4yu4ujxG7YtKDxWVWFVGJwrF/VzbZh8qdku0+KeHGxVrixQ9feWxGaGIBfOCaMm35QlaZv3awqNh8GEumg44SG8y5ee7F/D5S6nci4mnJYqF18a3bkitItmmFym/d619xTVXog2KAvi2gnwTANrwZpdgFBSi0zl4a/z0DG3wopU8jHRnU8D/8kJCQ5Hi7SGKUzd8P4QFqGbUdgtq1EJtF2w8UFzW4REi/F/Zu2RKHlIcV5Sz3JkFGXBX3wUoh1jmLAVbOWP/lhVxAt/xVfv5Tq4ezERFxBRL6S0THx5OuFbRGIWbB5gnAOVNTVhRXGv9kGzvbiNOZA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=citrix.com; dmarc=pass action=none header.from=citrix.com;
 dkim=pass header.d=citrix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=citrix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=H71Z2vLwpGutGgbHSa8gf2AJ13yMzfGm5HZXmUHTY5E=;
 b=hm+l5InJyD0spha9yotlDuU+3ETWnNGl2jgoS9NOfp7u67VhtSmHPi0LEl+CFteS1UKmPAVDgQ/BKcZunWXnAvWs2ZZfmt/C/rU2yvpX5qZDEKmLiF8tdVDrUKEbZr/vQ2RbI+W/9bX7mEREdCD6QH+F9mxrRhnIP9lt70LYZPw=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=citrix.com;
Message-ID: <a061f9c5-8eea-4380-a79d-3549fd4303ae@citrix.com>
Date: Mon, 30 Nov 2026 14:21:57 +0000
User-Agent: Mozilla Thunderbird
Cc: Andrew Cooper <andrew.cooper3@citrix.com>,
 Daniel Smith <dpsmith@apertussolutions.com>,
 Teddy Astie <teddy.astie@vates.tech>, =?UTF-8?Q?Roger_Pau_Monn=C3=A9?=
 <roger@xenproject.org>
Subject: Re: [PATCH v2 08/14] XSM: pass just SBDF to xsm_{,un}map_domain_irq()
To: Jan Beulich <jbeulich@suse.com>,
 "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
References: <ef09b072-c935-459e-bf8b-81c96ff9cc46@suse.com>
 <f72a1f61-b258-4f7d-b61a-6ba04cb11207@suse.com>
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
In-Reply-To: <f72a1f61-b258-4f7d-b61a-6ba04cb11207@suse.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: PR3P189CA0030.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:102:52::35) To CH8PR03MB8275.namprd03.prod.outlook.com
 (2603:10b6:610:2b9::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH8PR03MB8275:EE_|CH5PR03MB7981:EE_
X-MS-Office365-Filtering-Correlation-Id: 590e5def-bb93-4a6f-2ec4-08df4eed4c98
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|366016|23010399003|11063799006|4143699003|22082099003|18002099003|10067099003|56012099006|261028144727099003|261026140227099003|261026121527099003|261022105027099003;
X-Microsoft-Antispam-Message-Info:
	K3fE8Jb2YVU6b1SxWOQyf9WgDSngJgx2zeY6TJ8vIcr6Xz8I8YtY44szM6SY+ONZOuvUNA/Tn3hkhcK5bo+6cPiKsUYn3OlYi73VlUR/MiBdth4qILcxu2xiPg6AxW1qvx7SMdexAKFgZ1j8tjdNN4csnGVbSvbDs++cYu1Yfqa9XjB+Yd56AlDzuYV3SE+L1AUKrPJZTMd/2ztC3+cIubpo8xv5xeAD//MkGSut+SqMD7G5GsCpU/NP6kBJbPymqBrCtsS07sBSQcUOsqqeYRGedSXWzThLfO3YdAUifRuz7Q5cxuHpG8/pCK0vY2BeZ+KM06ldgXzziyuqEt7aiDctWC3FPu9JqiLGbQBC3jagSUvVaBG1Aiinliy7UUonl1SznGtDPOXhZVFatAtH1w87YcUC4hgoez469dMBJcxaYUNt7RUleJpkKBG4Mi6u3woWAUeFAWBsMQmQ/+HK0gtnwHLa31Ukl5/6NSkjlTXXonO5FALLnsEJ+OzOFd73jV91wSb8m/atcyO48jnj6Nrrd5sWq4VJcI2YIOHPL60GXOTk9X3wEzR6Wv2I2N6CjhV1Z3GWJXbmBjOjJSem0m2qYoPVBMubeXxU8uzIjU0tYIKOG/nFKFXxMt0PbWQwXsEPdQ9bGpJJbwJq/EXr2fwP+q/Q+lwGL2FDjA4pi/w=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH8PR03MB8275.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(11063799006)(4143699003)(22082099003)(18002099003)(10067099003)(56012099006)(261028144727099003)(261026140227099003)(261026121527099003)(261022105027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?NmF6cXFiUjJOQlJ4NjhvZWxuV05RZzB5VzJHNG85NkFvd0lrWHpkVjF3OVBH?=
 =?utf-8?B?cU5qV0ZabUVZaWZ3TzZLTGVOUnRFTlZ6U3gzVFdzUDFpQk5YdXQ2K2p2a21a?=
 =?utf-8?B?cy9Mc2MvVFVMclNWeXVyTjQ2aStTWFRwcXhHcmptcDdIbjhraWQyYTdKVE1z?=
 =?utf-8?B?U21PSTVESDFVcnNwTlhnNUpZRmJaMUhWbGNDMlpCeEpBMC9aMERkZllJdi9X?=
 =?utf-8?B?OXV6MmtzelhvQUdqbFo3UlRIc2V4MG94YmprWWt2K1pNU1FsUnpUdWNuYVdi?=
 =?utf-8?B?VmdibElmMmc1TzZJSzd1YnFSdkNnV1pwM1RIc3BDZWxCZE9Rc2VpTHdiOVBM?=
 =?utf-8?B?K09mZXRET1ByRHY5M1pTUGlCU3ROZzVDOFUzYndDUDZ4ZnRlVlJzU2s1VlB2?=
 =?utf-8?B?ZFVKRTNnVklGcUZ5Njh0YnhjRG81RTJoN1lzNDVyQUZPdzNBbFpnemFYYzVs?=
 =?utf-8?B?alpzeWcxRGI4Ni81Z2lIdnVBTUR0enpFQlZMSHMwRHo0aEo5cDNSSmhDT3lY?=
 =?utf-8?B?Wm8zRk5RK2tsbGlyenZMSmxFOXQyR3BybUtpU0ZtUjhJa0NlVFh1dFQ4WlRk?=
 =?utf-8?B?ajdtdmRBWTNPQ2lIUHh4K0JDcGJtQTlKSGNaSE40UDV6MDRtVU9ZTXUwR0xO?=
 =?utf-8?B?Z2l1UXdVRWJnREFNdW83WldvMGQwNWYxUVN4UjdFZFo5d1l4NlRhek5uZXdE?=
 =?utf-8?B?UXJGcThTaGhHS1BZYlNuVVA1Q212Rzg5NnJQYkd2Y2l6UUZKSEJzVEhPRDdC?=
 =?utf-8?B?OFNwc0NOMUtDNHRxeC95QzFQMTVUeUVkcm1ZTWtrKzNJYWU5TEw5Z0k0bzlI?=
 =?utf-8?B?L2FWZjlhTlJ3N3NCOWpMSUtPdEdOOTFHRFJleDRBWmFOWnlnVG9uc050VnU0?=
 =?utf-8?B?ZEU1cWNWYTIwSE5KOGx2Z1c4cHRkcjJYWExDZE5iaVhnbVIwUWtoS2FTWTZn?=
 =?utf-8?B?cEJtN3duSE96dG44WVpQSkZhTEU0bXVHdGlPQUJYSFMvOC82WlJ5bU1UUkEx?=
 =?utf-8?B?NDF2bHlRNEcweGk3Y1RHZlhuT3NBSWZxS3dNM1RRWlEwMTlyNWVlOWQzU0xm?=
 =?utf-8?B?TnFCaEhUSWtQaVRGM29aOWo5eDRaN2RFZjB3dnd5YzlvcG9FdXNOcU9mcmtV?=
 =?utf-8?B?R3lVb1pOODdBMktkd05QUDZDa0FvQlRDWjZYZFRUcXB1ZzNQMkVNVlVHWFlx?=
 =?utf-8?B?cGxPcGVKb1hSUHg2OHEvaWxGUTZoaHNueG4xK1JxUjRITDN4RGY4NFpxZk85?=
 =?utf-8?B?MUxiUSt6dWcvSE12ZVZsZU51SXFCekt6S09FOFlOckxibXV4MkFBOCtESVh1?=
 =?utf-8?B?ei9JelZwOHI5ek1XeWJHZnNwZWpsSWNRb0JhOTdKY2ZIOGVWMGJmd0c2T1l2?=
 =?utf-8?B?RGM2c3ExbmhvMWJFZ0hVQTlKeDIxQ29VK3VvWmZSY2lVUHF6WXhOZFpZVjJr?=
 =?utf-8?B?YjdBQlNOekJMaTZiTGp1RURYMlgzRjhER1h0ZXRiQ0ZnWUh0Vzh1WGZaYUps?=
 =?utf-8?B?Qkhsc0NiSnVQbGZEWGhKZ2NKUXZyOXFXS3IyYnQ5MlROSFpidjZaUVdVelhh?=
 =?utf-8?B?RHdpMExFYnVaRy84U2NSQzF3NEZHUFVYZERBRi96VW50S2x1MmRIb3htMFdm?=
 =?utf-8?B?bkZDWlU2TlNDeVE0WEhubkVwRlEwTkQ5WDltR2dxZnNBblk3NzJTNUhZZ3h4?=
 =?utf-8?B?TnY4REJ5WUdLTzRDNUJhZmVDNzlWWFZMUENHa0ttcm1XSytWa3B6bHkwYkhH?=
 =?utf-8?B?cFBtbnlIRmRUT3JqN2lMM3lheStScS9YdVI4NUZpU0pCYTFLV3Fkb0Z0OElp?=
 =?utf-8?B?YXBOV3FaLzQxekNXQ0wwc3kzUHhBdU0zeWsvRnRFaElWcURTUkQ2SGNTZUYz?=
 =?utf-8?B?Wm1kelpTV3lZejFjVVFLL1JqVm1rM0MzeUN0enlpS09vZytWSk83SEVTREVn?=
 =?utf-8?B?cFlFQUdRYTJ4MzliQ1NiUTM0eDFDcG5sVHdacWlzbDd1dS9HSWhvaVptRk9T?=
 =?utf-8?B?clNRYVdVcEd3bUFTd0VHZ2MvNWIxUEZXdWdPaStuZmtrMTBFVXc3UTV0ZkNE?=
 =?utf-8?B?cW5VRUlsNC8rak5ydDRmMVhvWkZ3dGlPTWFTTmE0eSt1WHFUMEsrRnJhM2VH?=
 =?utf-8?B?SHd5dVNwS3d4UFRLeEt5QTE0MHdPTElHaGZ6eDd5eWk2Yy9XaGtUNjZtYXdH?=
 =?utf-8?B?bzZsVTRiY1I3dlFjM3QwMGhFQVlNQnVwbUUwcFRzZFRsdkU5eW1lekZGUGJB?=
 =?utf-8?B?dHNnNDd1dFVBRWx1aTl4TUN3dlRYdXBpVzg2bklsTi9JWFducEpmL0pYVnRQ?=
 =?utf-8?B?Y213NjBSclFqcWRzcEhUK2NqK2IxeitYL2ZKUHhXWjFUc3oyMUIwUT09?=
X-OriginatorOrg: citrix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 590e5def-bb93-4a6f-2ec4-08df4eed4c98
X-MS-Exchange-CrossTenant-AuthSource: CH8PR03MB8275.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 14:22:01.1058
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 335836de-42ef-43a2-b145-348c2ee9ca5b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: gQucsOFuIKc07TcmDlqM+VY31/4/+O+rqwakgfmS5lROnUwyIuFdENl85UGuQHinT8V8GmswUqmzlJDpha07HVgLjfSxPPboc6asFJhNdac=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH5PR03MB7981
X-purgate-ID: tlsNG-42698a/1796048527-A90CD9EA-08E50DDF/0/0
X-purgate-type: clean
X-purgate-size: 432
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 17/08/2026 9:54 am, Jan Beulich wrote:
> That's what Flask needs, and by unifying the hooks flask_map_domain_msi()
> can then also serve both flask_{,un}map_domain_irq().
>
> Signed-off-by: Jan Beulich <jbeulich@suse.com>
> Acked-by: Daniel P. Smith <dpsmith@apertussolutions.com>

Acked-by: Andrew Cooper <andrew.cooper3@citrix.com>

> ---
> How come Arm doesn't use xsm_unmap_domain_irq()?

This is clearly a gap.

