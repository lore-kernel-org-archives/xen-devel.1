Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3B2D606A335
	for <xen-devel@archiver.kernel.org>; Wed, 30 Dec 2026 12:36:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t6tyammG
Received: from list by lists.xenproject.org with outflank-mailman.1552601.1724088 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xisv0-00029o-Qn; Wed, 30 Dec 2026 12:36:38 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1552601.1724088; Wed, 30 Dec 2026 12:36:38 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xisv0-00029h-Nm; Wed, 30 Dec 2026 12:36:38 +0000
Received: by outflank-mailman (input) for mailman id 1552601;
 Wed, 30 Dec 2026 12:36:37 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <oleksii.kurochko@gmail.com>) id 1xisuz-00029b-0F
 for xen-devel@lists.xenproject.org; Wed, 30 Dec 2026 12:36:37 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xisuy-00CW9w-5i
 for xen-devel@lists.xenproject.org; Wed, 30 Dec 2026 13:36:36 +0100
Received: from [10.42.69.8] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b34fad3-02d0-0a2a0a5309dd-0a2a4508b206-2
 for <xen-devel@lists.xenproject.org>; Wed, 30 Dec 2026 13:36:36 +0100
Received: from [209.85.128.53] (helo=mail-wm1-f53.google.com)
 by tlsNG-c1860d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b34fad4-f659-0a2a45080019-d1558035c9d9-3
 for <xen-devel@lists.xenproject.org>; Wed, 30 Dec 2026 13:36:36 +0100
Received: by mail-wm1-f53.google.com with SMTP id
 5b1f17b1804b1-4bd46dde6e3so42269635e9.3
 for <xen-devel@lists.xenproject.org>; Wed, 30 Dec 2026 04:36:36 -0800 (PST)
Received: from [192.168.1.6] (user-109-243-65-71.play-internet.pl.
 [109.243.65.71]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4efd74898d5sm64022158f8f.25.2026.12.30.04.36.34
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 30 Dec 2026 04:36:35 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=20260707 header.d=gmail.com header.i="@gmail.com" header.h="Content-Transfer-Encoding:Content-Type:In-Reply-To:From:Content-Language:References:Cc:To:Subject:User-Agent:MIME-Version:Date:Message-ID"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798634195; x=1799238995; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=d0roN9QP9ZoqkouS7P0iYNhHoDCaQ/SuY0C/vJBrqds=;
        b=t6tyammGAN/m0ekCpvaQKAWGQqTDxE9FsprcxV+OP4SF6gBO1TgwIM5tcKrEPXcjNT
         604Ta7oDV0yaOTiUD9zm2cpchCQ6V9iABXviwNsyawTAqfdhLrHz4Mcyd7sQNPK+sp+r
         EkSiwZutwjFS33equxX/HHrXASZskQrMiyHUJD+3C9X58fcP0A+ALYgDtcUhUSP9A+ty
         h8izQD4n9xN3WB966iME3Ity1udjiCep29d/lkSqzYkkPeuV1/4b0fo2uxU4Jn6Lus66
         UUpoXt0fVrY+St593j77sYWMJtWT2kvj+E2SILtxt4ftb9Ko8NBSBVmK+jDee7xlRRX6
         cTFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798634195; x=1799238995;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d0roN9QP9ZoqkouS7P0iYNhHoDCaQ/SuY0C/vJBrqds=;
        b=h9j+H18ZxLkCYERs7xBrF4LJcgF0YfDIepCooRogYgmGlMOawtesw+h7J4peLm4m3c
         ekBlaIVuGY8YPhEQ+PQBLX34cmrpmU52qNfCKRMWxzMq4TP6qi20f6zumWekTXj/HbpX
         8yxlubfXuoevsRGBLKKgR4ZxGvjCOoUYROtIoLt4MoKKmxvuRFKf0UVPCnTvdkeXLi+/
         GJwema2U1LtO97GMnM7kgp/Pm8JkG0thjhZm91oljqFKZHaA721E095WWvhJhPLEcSpQ
         joYjB7B+e5neJNfQ2v0sB2iiNREddPWoJXl+KpqcCvrpd3anM1nf0MSjCi/yaQ3lqxsr
         iNaQ==
X-Gm-Message-State: AB4q+uHnkjgUuQXbMpar2pYPDYZZqeIE7RVYJF7QWsUYBw3nfa0qwcT6
	y7XvW/8BrvvLFd0UZtL7otitDp3uV/rm4s9+tnfE/BIm64gLguvaq0Rb
X-Gm-Gg: AZFdTZcic8NJL4DGWCvmn8G9NUYgZViS2Z+hH5xYXZHE+F20uWudXnvuxQHGD0ea5nh
	Rj1XvYpsUfohB+/XK5SkvLgLukqe+vgVAQUhUPWyLxLqvAlutkKrrNUUGowC+kEcvYwNfq1F2WO
	mFpVeT9qd7jBPD4gbISNzEhiWPdj+LeCzQI9cGNKoQ4sh4sxPqRTF1UXxTWVbwLqxmUGcKzVlj/
	rS97R4ji8Tt6ck1Gxgiq/UPHuUnGOqeI58IAMwmRpbM5d2ZxLLdzWJgS7trfnTa0cwdnW9XdoDG
	MrfNW4xdty63vrk4Xu6BlLsdnuRexWUVihBML+1DfiDoFiGhIzZG61Ae1+5vlh7iqC1rekOQScM
	WvDTq591Jkh9LEuKyadaw7CfARpOQ9C5iVZ4QdkrUpnHxaRG02VMzXWDUBkLzjuIBA5pbhqDrG1
	WaTa1/voFfurQrzCvjcm/v/5ENOeh0ykInXyjifc/zfpHl2enHypL+sOFDRLSaah4XpitdPzJhf
	ty8sZupV8v9Fak81OJC6ecZVMsmFhytfj0J6XSkBZfByhU0FzXBjWqUJIdIQEg9/x3atyv8LpeN
	axUDy8nC7H1MFEQ4TnmsezrdfqZWdn8UdtX8rKVGp+SkrQ5Hfsf7p/fSBzyCAMt3BRjUrBbETsz
	VxuXaRXNQKmmb4s/rhEZnvFY=
X-Received: by 2002:a05:600c:e41a:b0:4bd:c354:3892 with SMTP id 5b1f17b1804b1-4bdcf85bb6fmr345508685e9.2.1798634195454;
        Wed, 30 Dec 2026 04:36:35 -0800 (PST)
Message-ID: <96dcaff4-dd8b-457e-90ba-69ce785549c1@gmail.com>
Date: Wed, 30 Dec 2026 13:36:34 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 07/39] xen/riscv: claim the VMID before writing HGATP
To: Baptiste Le Duc <baptiste.le-duc@vates.tech>
Cc: xen-devel@lists.xenproject.org,
 Alistair Francis <alistair.francis@wdc.com>,
 Connor Davis <connojdavis@gmail.com>,
 Andrew Cooper <andrew.cooper3@citrix.com>,
 Anthony PERARD <anthony.perard@vates.tech>,
 Michal Orzel <michal.orzel@amd.com>, Jan Beulich <jan@xenproject.org>,
 Julien Grall <julien@xen.org>, =?UTF-8?Q?Roger_Pau_Monn=C3=A9?=
 <roger.pau@amd.com>, Stefano Stabellini <sstabellini@kernel.org>
References: <cover.1798106449.git.oleksii.kurochko@gmail.com>
 <3b8f42277c274188f086f4ac89f3fe58f9406ecd.1798106449.git.oleksii.kurochko@gmail.com>
 <1798564403.8631fc262581453bbf619ec5b2062170.1a2c2cad9c8000ce5a@vates.tech>
Content-Language: en-US
From: Oleksii Kurochko <oleksii.kurochko@gmail.com>
In-Reply-To: <1798564403.8631fc262581453bbf619ec5b2062170.1a2c2cad9c8000ce5a@vates.tech>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-purgate-ID: tlsNG-c1860d/1798634196-CC97287B-4C41A05C/0/0
X-purgate-type: clean
X-purgate-size: 5344
X-Spam-Status: No, score=-4.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/29/26 6:13 PM, Baptiste Le Duc wrote:
>> [ ... 23 lines skipped ... ]
>>   - When the domain changes, the hart leaves the old domain's
>>     dirty_cpumask while its TLB may still hold that domain's G-stage
>>     translations, so it is moved to a new VMID generation, which makes
>>     none of them reachable again. It joins the new domain's dirty_cpumask
>>     before HGATP is written; a full barrier there, paired with one in
>>     p2m_tlb_flush(), guarantees that a concurrent P2M change either
>>     reaches the hart with an HFENCE.GVMA or is visible to it before it
>>     walks the p2m.
>>
> 
> Nit: suggested rewording:
> 
>      - When the domain changes, the hart stops using the old domain's
>        p2m, so it leaves that domain's dirty_cpumask to not be
>        interrupted by an HFENCE.GVMA request on each of its later P2M
>        changes. The hart's TLB may still hold G-stage translations of
>        that domain though, which can become stale as p2m_tlb_flush() no
>        longer reaches the hart, so move the hart to a new VMID generation.
>        The hart is then added to the new domain's dirty_cpumask before
>        HGATP is written, so that p2m_tlb_flush() reaches it. Another hart
>        may be changing the new domain's P2M at the same time, and read
>        dirty_cpumask just before the switching hart is added to it, so add
>        full barriers in p2m_vmid_switch_to() and p2m_tlb_flush().
> 
>> [ ... 18 lines skipped ... ]
>>   - Describe in the commit message how the VMID is claimed now, and what
>>     a stale VMID in HGATP leads to.
> 
> I just saw that I didn't ask you to reword the paragraph above, sorry
> for that. Feel free to discard it, it's not a blocker.

I'll take your wording, with two adaptations:

- After "move the hart to a new VMID generation" I kept why that helps:
   the vCPUs which ran on the hart claim new VMIDs, and those of the old
   generation are re-issued only after a local HFENCE.GVMA. Without it,
   it isn't clear how a new generation deals with the stale translations.

- I reworded the last sentence. The barriers don't prevent the other
   hart from reading dirty_cpumask just before this hart is added to it:
   that can still happen, and is fine, as this hart then sees the change
   when it walks the p2m. What they rule out is the two missing each
   other: the read of dirty_cpumask missing this hart while this hart
   walks the p2m without seeing the change. So the paragraph now says
   that, and what is guaranteed: either the change reaches the hart with
   an HFENCE.GVMA, or the hart sees it before it walks the p2m.

I also changed "to not be interrupted by an HFENCE.GVMA request on each
of its later P2M changes" to "not to be sent an HFENCE.GVMA on each
later change of that P2M", as "its" could be read as the hart's.

So the final option will be:

  - When the domain changes, the hart stops using the old domain's p2m,
    so it leaves that domain's dirty_cpumask, not to be sent an
    HFENCE.GVMA on each later change of that P2M. Its TLB may still hold
    G-stage translations of that domain though, which can become stale as
    p2m_tlb_flush() no longer reaches the hart, so the hart is moved to a
    new VMID generation: the vCPUs which ran on it claim new VMIDs, and
    those of the old generation are re-issued only after a local
    HFENCE.GVMA. The hart is then added to the new domain's dirty_cpumask
    before HGATP is written, so that p2m_tlb_flush() reaches it. Another
    hart may be changing the new domain's P2M at the same time: without
    ordering, its read of dirty_cpumask may miss this hart while this hart
    walks the p2m without seeing the change. Full barriers in
    p2m_vmid_switch_to() and p2m_tlb_flush() rule that out: either the
    change reaches the hart with an HFENCE.GVMA, or the hart sees it
    before it walks the p2m.

Does it look okay to you?

> 
>> [ ... 170 lines skipped ... ]
>> +    /*
>> +     * Claim the VMID before the caller writes HGATP rather than on guest
>> +     * entry: from that write on, speculation may fill the TLB with this
>> +     * domain's G-stage entries tagged with that VMID. A stale VMID may
>> +     * already have been re-issued to a vCPU of another domain, which would
>> +     * then hit these entries.
>> +     */
>> +    need_flush = vmid_handle_vmenter(&n->arch.vmid);
>> +
>> +    /*
>> +     * A VMID isn't re-used until the generation it was issued in wraps, so a
>> +     * G-stage flush is needed only when vmid_handle_vmenter() says so.
>> +     */
>> +    if ( unlikely(need_flush) )
>> +        local_hfence_gvma_all();
> 
> HGATP still points at the old domain's p2m here, so the hart may
> speculatively refill the entries just flushed, before HGATP is written.
> As it already left the old domain's dirty_cpumask, nothing flushes them
> afterwards, and another domain can hit them: directly with VMIDs disabled
> (both use VMID 0), or once the old VMID is re-issued after a wrap.
> 
> Could the flush be moved after the HGATP write, as p2m_handle_vmenter()
> did? The sequence would then be:
> 
>      claim VMID -> write HGATP -> flush if needed -> write VSATP
> 

Agree with that. Flush should be after HGATP.

~ Oleksii

