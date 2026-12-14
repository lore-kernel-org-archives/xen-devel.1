Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 144C3606A31D
	for <xen-devel@archiver.kernel.org>; Mon, 14 Dec 2026 12:30:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EeqiS6nF
Received: from list by lists.xenproject.org with outflank-mailman.1529996.1712768 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xd5CU-0005Hv-Lo; Mon, 14 Dec 2026 12:30:42 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1529996.1712768; Mon, 14 Dec 2026 12:30:42 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xd5CU-0005Ho-Iu; Mon, 14 Dec 2026 12:30:42 +0000
Received: by outflank-mailman (input) for mailman id 1529996;
 Mon, 14 Dec 2026 12:30:41 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <oleksii.kurochko@gmail.com>) id 1xd5CT-0005Hi-2O
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 12:30:41 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xd5CS-00HIag-3M
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 13:30:40 +0100
Received: from [10.42.69.3] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b1fe169-8faa-0a2a0a5109dd-0a2a4503dcb0-36
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 13:30:40 +0100
Received: from [209.85.218.54] (helo=mail-ej1-f54.google.com)
 by tlsNG-33051d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b1fe16f-fae8-0a2a45030019-d155da36a4c4-3
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 13:30:40 +0100
Received: by mail-ej1-f54.google.com with SMTP id
 a640c23a62f3a-c527383d51eso490779566b.0
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 04:30:39 -0800 (PST)
Received: from [192.168.1.6] (user-109-243-65-71.play-internet.pl.
 [109.243.65.71]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e64a15279csm7925434f8f.7.2026.12.14.04.30.38
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 14 Dec 2026 04:30:38 -0800 (PST)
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
        d=gmail.com; s=20260707; t=1797251439; x=1797856239; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=03QdVcCcMCffCBfBeCT6gFlFeN6b5UMikw57eA4gjDE=;
        b=EeqiS6nFN0qT5wRLbNB1ZYt1euHLB+BqfERyMr6Zdbp4BJNZ+wl5SYJ0RDV8fR1wzs
         CH8De6KRhATx30uJylIdW3vIj11KNfnQTyuc2PHeW6zyDP4h0vd10mIx2oDh8JXGJeaS
         MXX9DVRNGXHcCWNgjtqw5Id0hJetTDD1ZA7g2a9xQ9Wj2mr/1G5qJKn6y/YuSQW93vqg
         0f6cqfYINqvCIL2icBcBZDZh+3Z+Hm4BeBy/w72dNqe2ZZuTsjEHjBcuwG5jxM1GUtUl
         FQ1t6nVSl6RhGA+BePVY5jvO3jWQDjwNs3YJfDSZ2D9innHhBj/3Pz/vsbu8EMSo8sGw
         6PAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797251439; x=1797856239;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=03QdVcCcMCffCBfBeCT6gFlFeN6b5UMikw57eA4gjDE=;
        b=u2FhIJnqYw13C18+L0izFnZhEjinhq0ormrRnxByFheeYXtES6xTJHum7EK1Sgd3va
         z/0wcNIM42sLRuz/n6xSPQO/SDaMmnIowhctNPgM03QQEUbZUmWS12qwELWMbUpv/7j+
         IyE5dtnjnFrosMYIcpuCdDdj0ItIsrmORC/HIY+I5CKp4XwzUQ6rChIJJjauZuTpH9bs
         Yabno/fHxGb1xYAjwPfFpvlvOzz4Cv/YY+m/lzqjeg1Iw2C6nhKrcXBBKFx7riS0AJ9Y
         34L+hVhpLichhJeiNOrP39T+eiPmnOtsknl6VSQgj0bMezrYijJ9QxLWPxCNcDBtajw4
         iBEw==
X-Gm-Message-State: AB4q+uEKs2+uewJmCIpPTlmo2QWDNQ+4iYL4puk+HiMv5BDxy9kDN4Wb
	vVZ5AAcOIIQrSoGjHbQkiAE6ab7QAYlI9Mwnvkrlyz/+N2hPCUUjzqIV
X-Gm-Gg: AZFdTZdYvK3yhWanLoh/Bb14ULtgDIrfvnoeg0SykXkEGpiUbM0lrCp59ktDflBUMeo
	zCrleoKkDuuglumZM7a0oAbIlUHMScj474SnWTx1qsH+PjDQC5lukJN481TodtDzahxjE8vAxwF
	Hhb3sdlbn6Ii88hMoD9PhNWW91PfNax4GAx5dxKobZQ/wHFPwroWequ/tD2QGcIG5FzhO3NoGUr
	vMPgjfOTbOQE+0h/G7Hw2SKolpJ0q250xI+CIn2OeqSB6IaEZDkXLpe/029Fl/j4NcjvhPk0u8l
	gFLbtz4ihZ6GEXHG1YPSPmJ1iFobUFk6nGczdTwskDYp0DZOKDxLZV9oxrcyCZPT1zmbZJ9RSOA
	CO00Qk16tqKnT9gaa6CwmpgAeHQV4gfKjTEOquYkPy+Ci3evc074F1vX++pLJrA036TpkSAIM0Q
	7FCwXGkmT7CsAlB58qTBeHR+ljVFHL1ZQrXN7YsublcLx7FqTIoo/cDRo+mIjhB4C4XEtrQ32yG
	jZRcgxPOI2GO/dhSDXdckjNgqfqEpZ/IQ8ildGNie8fyMmEB6ExmO0ulgAwalnkoBexL5PGIo7U
	g6jMhJUIvka/zVMFvPKiMMXhSsdY9ucOhai/VsWYYQHMrMQr1OSIvG78/o9kk3PKJ86mtO43n/6
	6BA==
X-Received: by 2002:a05:6938:e042:20b0:c55:5121:cc31 with SMTP id a640c23a62f3a-c55e96a5087mr337796166b.13.1797251439281;
        Mon, 14 Dec 2026 04:30:39 -0800 (PST)
Message-ID: <6765211f-d213-4ce4-a08a-5569f043be35@gmail.com>
Date: Mon, 14 Dec 2026 13:30:37 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 19/42] xen/riscv: add guest memory read helper
To: Baptiste Le Duc <baptiste.le-duc@vates.tech>
Cc: xen-devel@lists.xenproject.org,
 Romain Caritey <Romain.Caritey@microchip.com>,
 Alistair Francis <alistair.francis@wdc.com>,
 Connor Davis <connojdavis@gmail.com>,
 Andrew Cooper <andrew.cooper3@citrix.com>,
 Anthony PERARD <anthony.perard@vates.tech>,
 Michal Orzel <michal.orzel@amd.com>, Jan Beulich <jbeulich@suse.com>,
 Julien Grall <julien@xen.org>, =?UTF-8?Q?Roger_Pau_Monn=C3=A9?=
 <roger@xenproject.org>, Stefano Stabellini <sstabellini@kernel.org>
References: <cover.1794562488.git.oleksii.kurochko@gmail.com>
 <3fceebfe7b50e267c57d8c2af9fe75e9e9ef3146.1794562488.git.oleksii.kurochko@gmail.com>
 <1796830610.8631fc262581453bbf619ec5b2062170.1a25b73448f00079ba@vates.tech>
Content-Language: en-US
From: Oleksii Kurochko <oleksii.kurochko@gmail.com>
In-Reply-To: <1796830610.8631fc262581453bbf619ec5b2062170.1a25b73448f00079ba@vates.tech>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-purgate-ID: tlsNG-33051d/1797251440-6D4D74E9-CCB59F11/0/0
X-purgate-type: clean
X-purgate-size: 2498
X-Spam-Status: No, score=-4.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/9/26 4:36 PM, Baptiste Le Duc wrote:
>> [ ... 130 lines skipped ... ]
>> +        /*
>> +         * Although HLVX instructions' explicit memory accesses require execute
>> +         * permissions, they still raise the same exceptions as other load
>> +         * instructions, rather than raising fetch exceptions instead.
>> +         */
>> +        if ( trap->scause == CAUSE_LOAD_PAGE_FAULT )
>> +            trap->scause = CAUSE_FETCH_PAGE_FAULT;
> 
> Shouldn't we have CAUSE_LOAD_ACCESS -> CAUSE_FETCH_ACCESS too, for the
> same reason?
> 

A load page fault is the case that matters in practice. It comes from
the guest's own (VS-stage) page tables, for example when another vCPU
has changed or removed the mapping between the trap and the HLVX.
 From the guest's point of view, it is a fault on fetching the
instruction at sepc, so the guest must see a fetch page fault.

A load access fault is much less likely. A mapping changed by another
vCPU to point at a guest physical address where nothing is mapped, or
at emulated or passed-through MMIO, fails at the G-stage instead:
passed-through MMIO is mapped without execute permission in the p2m,
and HLVX needs it in both stages. That is a load guest-page fault,
which insn_fetch_faulted() already reports as a fetch access fault.
What's left is a guest RAM page whose supervisor/machine physical 
address the PMP or PMAs don't allow to be executed (or read), or a bus 
error. There, a guest fetch would fail with an instruction access fault 
too, so converting CAUSE_LOAD_ACCESS to CAUSE_FETCH_ACCESS is right, as 
for the page fault.

The one case where neither is right is a region which the PMP makes
execute-only: the spec requires HLVX to have both read and execute
permission on the supervisor physical address, so it faults where the
guest's fetch wouldn't. Xen cannot read the instruction then at all,
but as Xen itself writes the RAM it gives to guests, such a region
can't hold guest memory in practice, whatever the firmware's PMP
setup. With OpenSBI's default root domain, which grants (H)S-mode RWX
access to everything outside the firmware's own regions, it doesn't
arise at all.

The conversion costs nothing, so I will add it in the next version:

if ( trap->scause == CAUSE_LOAD_PAGE_FAULT )
     trap->scause = CAUSE_FETCH_PAGE_FAULT;
else if ( trap->scause == CAUSE_LOAD_ACCESS )
     trap->scause = CAUSE_FETCH_ACCESS;

Thanks for noticing that.

~ Oleksii

