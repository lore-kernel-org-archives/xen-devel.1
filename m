Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59BFB606A31A
	for <xen-devel@archiver.kernel.org>; Mon, 21 Dec 2026 08:28:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aol.com header.i=@aol.com header.a=rsa-sha256 header.s=a2048 header.b=szS7h+RA
Received: from list by lists.xenproject.org with outflank-mailman.1543710.1718987 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfYka-0003Ku-S0; Mon, 21 Dec 2026 08:28:08 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1543710.1718987; Mon, 21 Dec 2026 08:28:08 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfYka-0003Kn-Nt; Mon, 21 Dec 2026 08:28:08 +0000
Received: by outflank-mailman (input) for mailman id 1543710;
 Mon, 21 Dec 2026 08:28:08 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@aol.com>) id 1xfYka-0003Kh-Bd
 for xen-devel@lists.xenproject.org; Mon, 21 Dec 2026 08:28:08 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xfYkZ-00BqrP-01
 for xen-devel@lists.xenproject.org; Mon, 21 Dec 2026 09:28:07 +0100
Received: from [10.42.69.6] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b28e30c-bab6-0a2a0a5309dd-0a2a45068a46-16
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 09:28:06 +0100
Received: from [74.6.129.123] (helo=sonic309-13.consmr.mail.bf2.yahoo.com)
 by tlsNG-16d1c6.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b28e315-195a-0a2a45060019-4a06817bb68b-3
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 09:28:06 +0100
Received: from sonic.gate.mail.ne1.yahoo.com by
 sonic309.consmr.mail.bf2.yahoo.com with HTTP; Mon, 21 Dec 2026 08:28:04 +0000
Received: by hermes--production-ir2-7c4859dc89-qhgqd (Yahoo Inc. Hermes SMTP
 Server) with ESMTPA ID dff7a381804537b1094fed8291bee64f; 
 Mon, 21 Dec 2026 08:28:02 +0000 (UTC)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=a2048 header.d=aol.com header.i="@aol.com" header.h="Date:Subject:To:Cc:References:From:In-Reply-To:Content-Type"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=aol.com; s=a2048;
 t=1797841684; bh=nnj4kAXZniZfajVX8n4TjaeLULcZgrcdiTXN1yjHOdM=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To:Content-Type:From:Subject:Reply-To:Content-Type;
 b=szS7h+RAArmyUW8X1WNCibHlvFG/1otW0qtPyUgepcyWvaRdiN/dC5LY5BaeXJuzizjcI26jkLJ
 PjrK6MCztDXiJNjn/f/pLd0/OH3+wjbJrb65mvr3JQMBPlSR5FSulR7RTOoLY/zFe8c6SOtr6ASuJ
 gzqh7X5EItNUupRl+m8qkgyHGqTZ7FUZpZnjuvx1wQSVUR/pg5ZaPs5Pn07RSwJ/PzlMpD4fTOLGb
 xhZtaaBd7PULoLlfr9vI3h9rkup+V0gq6bWYCCueL6cxdPjzXB7KyZURmTNIgvN8ElTTrijUwBebG
 8snolVsQv3TrbGaYwUmt6UC4xIP2v6oJck5g==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797841684; bh=TA8CD3KPw6u5K81b7Wvo7o12VK/kDm+2W8e2O42EKx7=;
 h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=eWzM5Dqg0Tj1cld5pDtUMCVKK7V
 IgSiWoIUkQpRq/AMAor/Ag6MeCHgLHYzjrHRRusuGFAU+mJILZTciN8CkyxTNrV6qRfLtCFkTy4EI
 R+CZdXxEQua9WtWginGq/wQRGbF2MCeLDraTX4+4y553y6lOYprNLlEwCaEJfMFlofRIR2Z/YdEZZ
 iX0lynSfmhHAX5Gjw2F1le+zwptN4ozk7C4ABdR5722jbJv/rmwA8xK+tw3x476glkbjIjLbUi6a5
 G60yIE4cxOXvKNXkjGiUBVh3wRK/nsX8+beIkXn2YGoQvGJc01v9HN9nOuS52NpPJjUCDbEbpWw8f
 QDH2zFQ==
X-YMail-OSG: QrFPDCwVM1nSE0oeoSO0ACX00EacLYNpDqCWZbt_OtNzJySS3C.bqyFK2MMHepM
 74dwyD6k4TddqF_YOnZhZIZwGi74QINVPAm_PtWxVXNNS31PfwHbrTHAKY_8yvLkCtZNXNgcQkdx
 Ayjx2oWtIIfCMPGpifnKsJBli.1diXLSROCauxnp7r6TqSA4TXEmwSYtZVrgAKG2tD59UzBQrLhg
 _MziAyDM1lJmnqirXMB97a9ccjY65tcke0ZQBF3PZQkFlN6dn4arVPkMJnsKn025Wo4vUVJDfaLr
 VA7jrEptpTPrhu_NnzIVzoSroixvTCSw9uKdkduZJ5kdtzeaudvZlZya1yhWMBjBqep7SOKWp247
 1rjlhzOt9B4CTPTODk7nEBAE602SZJVhmvyDIyI696TLqcr.qTSeddXxWzxtOpF7Xh.V3B_k1OBf
 EFispGc6F18lt_sAbwIcxGwkMs2RTJqfdFnPrU6z0TWbeec2wKm.c7KWSiRYVK7jwGhY4i7HlskW
 2pM9_cZy8XFmSVLrEWrosTAGE1U6RN94MwpanDpR2uIV3Y9xSh8VPUp3OcBRBjgZEL7NF.Aq9w1D
 ULUW_C0LYkPu4qd3K2Mh553Vu8IlYpJG6kxuMzBoyqx554Rakb8MH145iMwkd4fu63VQ7jg2OtXp
 85QdDCzARl3sdFpygzz0yWZ7z2Zjd9ON0S1vyb2qLq_wLpN.4KEHMU3zRdLmSK1RiyOx7ZYs641T
 K68dHT9AVpEDghDjixxCF5jqpw3m_Y8KA.yF_YQeCXFVhOb.Xqw.RUVx6pnR3EnZI.ydXhXTDNZM
 nPA.AUhL8t5ydlreDUYysVPybCvA.8sra.5YMIG762fQfBjLUGdY3A69eGjC3.TxceYwtgtWp7r0
 .pZ1SEWbRTFIZ6sEkmKgxM6RU4dUZ67B6o9omM5D8nxnC8_xg2FoVy0VSDeO.7KkEz4w4fnlZv5O
 u1ammHSKCzQ6Ro0W.kww20pOWq9ClhvSIyV0tx_NpcWJeZPX5uZwfw.Jd4IQXfGKRfnkemzkl3LV
 PPP7zCL5D4tzCulSQEV.l26yzozMA45JemNX9E4SEcuyTV77U1ZKp9bcdtzNzFGZ8Vb1K7PWPMR7
 IsjEv.7z0.9O69v3uouwnE7DPSKXfbNWuWxN1e.iQvgnCBk81WneNJM6tZI1jrJ_irxJ3TTfsHJA
 9YiNFWkA0pXFTk8NfptbswPsXm8RUugmrm4IFARyfhGXWnqyApZYSpZVvImX0RJ9MtcNIg52sPXS
 W8.SE_MH23kSbWZthPyIswPxu8ufQ01ZAZwrW3v_FLksrVC.eK_r8oH4iQefSBg6xFle5ekZBvlV
 _IEbKXJuoqgjCZxT9S4nXmXgQwn4e6SqAH77tUQDWJbmG4PhEqNyNmus42W5lMKGhWuPr9p8JYwG
 TYUoZS8W8HKgPuuKycY0xjLOxcd59Dt.YPYW8ouUVUL0kZbCbM3ABHNaJeM.Lx1O_sxOA5dIqDzn
 WGFoHU755aDE3GmepKzkCtf71gBWwFXXKJ5zeGPvIhmv9AqrXpQfcb53i2vX9vcnB0UnYjN5pEjz
 oYCkKFeB8pS9lioNdfXbZBUUdMkgtzPRabmU.4Zwk4P3g.28RSdaWnOTGpHssndA3YFKV63pIB8i
 V.m_zYAOeZd.R48Q_CGlPyU1H2gHPSA_zwhu3K8W4Aaps7D9NUp2p0EKpNSI5hZCdj60Pl3zOPUH
 soBMeljqdkndLh6hD8D4q5d8q8SARVGT66S5ukv2W0dRlnZocXAvehQ4OcC_a.ub1aLwboOnklek
 PicZUFW6HzzHAL4mQXokjGCQ4pInHBuGcqnQALrxFg5hwwAYfxRSjupm9qSwoHs6KaSSE7VA_ErK
 efLWESDlDnQu3o1ixe7I8cEIVx8x3PH2_vcYHZRwjKzKSoePOCPAPvSRMdgfvIsCgH9_XOyYx1qc
 ANFQ7Y37TWNdCkJJ6WbNkLlZMBz5ChNTkoH4UDKbdS.rXeD7WKXu2dMDk3xRJFmBFE6hIVXer6hR
 fsshnr_LYgbFdjcWhftjYBWOCex4KQ1ozKURSjbx6HvPrd4MG.VkULucMdWRZL4VqdnMEtfurMeb
 v.J.QlWvJbmIo427P4G153ymuIw4o5jfvJMVFeU7g.fEYViK9eWSOXwlb45VWi8utCApLI9n7fZt
 2CaFWhB3QhCxXJ9XJXqsphWvdNYHwQrPyYoQH26ir.wdfV2kJRhDBklOZjqdWJY_R7DcSuJRf1TN
 GG7GDCV_jkvaPiaYPX9d.nzhs7ILV4Qv63x5f1lMapiTk1PI.n0O..cNtimVW0D1_YZOumtk-
X-Sonic-MF: <jbeulich@aol.com>
X-Sonic-ID: 30c4e5ca-e7f6-45ed-a55f-8de1ea3d0bcc
Message-ID: <4e71c7e5-1ce5-4249-bbd3-e562affe06a3@aol.com>
Date: Mon, 21 Dec 2026 09:27:59 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] xen: handle domain_shutdown() return values
To: Mykola Kvach <xakep.amatop@gmail.com>,
 Stefano Stabellini <sstabellini@kernel.org>
Cc: Mykola Kvach <Mykola_Kvach@epam.com>, Julien Grall <julien@xen.org>,
 Bertrand Marquis <bertrand.marquis@arm.com>,
 Michal Orzel <michal.orzel@amd.com>,
 Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>,
 Andrew Cooper <andrew.cooper3@citrix.com>,
 Anthony PERARD <anthony.perard@vates.tech>,
 =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>,
 Teddy Astie <teddy.astie@vates.tech>, Dario Faggioli <dfaggioli@suse.com>,
 Juergen Gross <jgross@suse.com>, George Dunlap <gwd@xenproject.org>,
 "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
References: <20261120160804.230032-1-mykola_kvach@epam.com>
 <23166d22-4d96-41c0-8da5-789fdc8b3cd7@suse.com>
 <CAGeoDV9wpYtgQJvL_ajGT8eZCzCt_BVm+niCXkps2WtdqoaCaw@mail.gmail.com>
 <237340f5-a75f-48d6-baf8-daebd8083968@suse.com>
 <CAGeoDV8J6dxwOP9ZzAZ2FVUR_S26jcpDDU72EMmtCcNRQs_Mpw@mail.gmail.com>
 <bbb7d38a-7415-9187-87e2-4723c1eddccf@kernel.org>
 <CAGeoDV9JV0QZ1O4ihNHh2UWke-fqKLkYgv4tT1KNSbjuSLd9fA@mail.gmail.com>
Content-Language: en-US
From: Jan Beulich <jbeulich@aol.com>
In-Reply-To: <CAGeoDV9JV0QZ1O4ihNHh2UWke-fqKLkYgv4tT1KNSbjuSLd9fA@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Mailer: WebService/1.1.27227 mail.backend.jedi.jws.acl:role.jedi.acl.token.atz.jws.hermes.aol
X-purgate-ID: tlsNG-16d1c6/1797841686-F5A0C77B-797EC27F/0/0
X-purgate-type: clean
X-purgate-size: 4224
X-Spam-Status: No, score=-9.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 19.12.2026 02:01, Mykola Kvach wrote:
> On Wed, Dec 16, 2026 at 3:35 AM Stefano Stabellini
> <sstabellini@kernel.org> wrote:
>> On Tue, 15 Dec 2026, Mykola Kvach wrote:
>>> On Wed, Dec 2, 2026 at 9:20 AM Jan Beulich <jbeulich@suse.com> wrote:
>>>> On 01.12.2026 21:21, Mykola Kvach wrote:
>>>>> On Mon, Nov 23, 2026 at 10:19 AM Jan Beulich <jbeulich@suse.com> wrote:
>>>>>> On 20.11.2026 17:08, Mykola Kvach wrote:
>>>>>>> --- a/xen/arch/x86/compat.c
>>>>>>> +++ b/xen/arch/x86/compat.c
>>>>>>> @@ -39,14 +39,11 @@ long do_sched_op_compat(int cmd, unsigned long arg)
>>>>>>>      case SCHEDOP_shutdown:
>>>>>>>          TRACE_TIME(TRC_SCHED_SHUTDOWN,
>>>>>>>                     current->domain->domain_id, current->vcpu_id, arg);
>>>>>>> -        domain_shutdown(current->domain, (u8)arg);
>>>>>>> -        break;
>>>>>>> +        return domain_shutdown(current->domain, (u8)arg);
>>>>>>>
>>>>>>>      default:
>>>>>>>          return -ENOSYS;
>>>>>>>      }
>>>>>>> -
>>>>>>> -    return 0;
>>>>>>>  }
>>>>>>
>>>>>> I'm not quite sure whether we ought to alter the behavior of this (very)
>>>>>> legacy hypercall. The case you mention in the description (shim) post-
>>>>>> dates this hypercall's replacement by many years.
>>
>> I'd keep the hunk. Without the shim nothing changes. With the shim, the
>> guest now gets 1 on a cancelled suspend, which is the correct behavior.
> 
> I agree that 1 is the correct return value for a cancelled suspend.
> This matches the behaviour without the shim and that of the newer
> sched_op hypercall.

How do both of you know what "correct behavior" is for this old hypercall?
I can't spot anything that's written down towards its behavior.

> Jan, I understand your concern about changing the behaviour of
> such an old hypercall.
> 
> In v3, I plan to split this change into a separate patch so that
> it can be reviewed independently. This way, even if we decide to
> leave the legacy hypercall untouched, the rest of the changes can
> still be applied.
> 
> Would this work for you?

Splitting may make things easier, yes.

>>>>>>> --- a/xen/common/sched/core.c
>>>>>>> +++ b/xen/common/sched/core.c
>>>>>>> @@ -1588,6 +1588,7 @@ static void cf_check domain_watchdog_timeout(void *data)
>>>>>>>       */
>>>>>>>      struct domain *d = _p((unsigned long)data & PAGE_MASK);
>>>>>>>      unsigned int id = (unsigned long)data & ~PAGE_MASK;
>>>>>>> +    int rc;
>>>>>>>
>>>>>>>      BUILD_BUG_ON(alignof(*d) < PAGE_SIZE);
>>>>>>>
>>>>>>> @@ -1595,7 +1596,10 @@ static void cf_check domain_watchdog_timeout(void *data)
>>>>>>>          return;
>>>>>>>
>>>>>>>      printk("Watchdog timer %u fired for %pd\n", id, d);
>>>>>>> -    domain_shutdown(d, SHUTDOWN_watchdog);
>>>>>>> +    rc = domain_shutdown(d, SHUTDOWN_watchdog);
>>>>>>> +    if ( unlikely(rc) )
>>>>>>> +        printk(XENLOG_G_ERR "Watchdog timer %u failed to shut down %pd: %d\n",
>>>>>>> +               id, d, rc);
>>>>>>>  }
>>>>>>
>>>>>> ... here I wonder whether we shouldn't go farther than merely logging a
>>>>>> message. If the domain can't be "shut down", maybe it should be crashed?
>>>>>
>>>>> domain_shutdown() can only fail in PV shim mode, where it forwards the
>>>>> request to L0. domain_crash() calls domain_shutdown() with
>>>>> SHUTDOWN_crash, which uses the same forwarding. So it would be a retry,
>>>>> not a separate fallback.
>>>>>
>>>>> For the watchdog, I agree that a failed shutdown can leave the guest
>>>>> running. But a crash would make xl use on_crash instead of
>>>>> on_watchdog.
>>>>>
>>>>> So I'd keep the log. If you still prefer a crash here, I'll add it.
>>
>> I'd keep the log and avoid crashing the domain.
> 
> Agreed. I would prefer to keep the original shutdown reason wherever
> possible.
> 
> Jan, would you be fine with keeping the error logging in
> __domain_crash() and domain_watchdog_timeout() as proposed in v2?
I think I won't NAK such a change, but I likely also wouldn't ack it. The
issue is that logging or not, we don't do what we're supposed to do: The
domain shouldn't continue to run. If we can't shut it down, can we
(permanently) pause it?

Jan

