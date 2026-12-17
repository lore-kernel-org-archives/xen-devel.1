Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54A0C606A31D
	for <xen-devel@archiver.kernel.org>; Thu, 17 Dec 2026 10:20:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tSjbsrf5
Received: from list by lists.xenproject.org with outflank-mailman.1536889.1716689 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xe8ap-0002nK-If; Thu, 17 Dec 2026 10:20:11 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1536889.1716689; Thu, 17 Dec 2026 10:20:11 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xe8ap-0002nD-Fe; Thu, 17 Dec 2026 10:20:11 +0000
Received: by outflank-mailman (input) for mailman id 1536889;
 Thu, 17 Dec 2026 10:20:10 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <oleksii.kurochko@gmail.com>) id 1xe8ao-0002n5-8q
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 10:20:10 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xe8an-000CE6-Hm
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 11:20:09 +0100
Received: from [10.42.69.4] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b23b754-8faa-0a2a0a5109dd-0a2a45049be0-8
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 11:20:09 +0100
Received: from [209.85.208.45] (helo=mail-ed1-f45.google.com)
 by tlsNG-ebf023.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b23b759-b57f-0a2a45040019-d155d02df07b-3
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 11:20:09 +0100
Received: by mail-ed1-f45.google.com with SMTP id
 4fb4d7f45d1cf-6c8e6b96538so531424a12.2
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 02:20:09 -0800 (PST)
Received: from [192.168.1.6] (user-109-243-65-71.play-internet.pl.
 [109.243.65.71]) by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6c805650e85sm2659039a12.6.2026.12.17.02.20.07
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 17 Dec 2026 02:20:08 -0800 (PST)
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
        d=gmail.com; s=20260707; t=1797502809; x=1798107609; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7jZfTfNhGkiICGfeUaUiZOpOZILFQ8lA8CbyIR/dCDc=;
        b=tSjbsrf5vkzfkEyafZeHDRT0lF0Ed2D9LtMHD45Wc/oiDK4swxd8ZZfCBlHneNQGpV
         qEGFJCbsejjv4A99yKe+lMyaemLPtSfmQobC30EjMVRu6FkKQjFo3qrYCZarrGMusfXu
         aEAJ7rEzdu6vULi/Q62nfD/q3u5glLSoX65rS5CB4ImIRD/sIdmMD8zwaUmCUZNAzgqT
         9p3wUrqonbhg3Kl5ZgFZl4IKlflph/Oadf0uda7SIClH/vYvtZBBpKpop2BoWli6GoAK
         uXO2nZKItu6E4tM4CjbbQAUOTbXIJXuJvJJuunos614tbeiPXuDgj3VCRLPuoLL7nQIx
         2nYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797502809; x=1798107609;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7jZfTfNhGkiICGfeUaUiZOpOZILFQ8lA8CbyIR/dCDc=;
        b=Nb5sSmtYoxjixSP9qmZ16ucafCJcTCO80B40TKVU0gV7yKsDyN/v7h+9cXWdbVoQD7
         SzXFyNksCulHS9pB3pE+Wo1C5bfCW3xHd9QWqPnIolY8E9fhbi0A8Z5DW98QCujCOeqY
         zZHtTIfV1dQ108B2m9wKfUxJhsr6SOxmnV+TX0iM2mNCI/fHaVki6Q3k/RD73wh/mRF6
         wiDo/YCRFbWDOQDR6DjzBo6Y1kPNS4DDbbtg1uq4O+7AZn3uq6t9JLe7dKrlmml3CGdA
         GGAd6VERYMgMTsAJESfc3Sta2A+cxGQsO7tm0YHnKsHI82+kUniFdoe83Do8BijZb9vB
         D09w==
X-Gm-Message-State: AB4q+uG4VAMg4PHITUg7eLjIwMz1LtKIa3Hxv2F7Wg8fH2BTVUmFYakd
	H++hypQRjPttZMRICuOLWcNUa2RlklWT2mY6fHfZZm8yPKDjApoRwMCa
X-Gm-Gg: AZFdTZchfdmDBYPns/17lC9Etoj1V2WvPthtVrcOy5YQvgft2C35x049li2gltbNWRM
	VnAauldT185MAW/4plvlPz9NICFsT1vfrRmnCF1+WcA1Xhn4xRR4LW+0cIvPWf+BFJlsKS8puxE
	SQP3ByEhXtRjgbClC13cMcXAu8st+nyAMyWJwtWcSqfPJUrDYRuz/IJcP6V8IdgGmymryB+AFrA
	nsSdUyjfZ8UNpjs6UW1/3h2UUAR45eRNGAu0X0SR8ReCh/7kHk7OcYfvKXm8VsNiQkEtGZp5fIT
	sjOkdECAURI3HKGgwJps21nwIeHyLJSbHmL5rBcSheeFa2tqVLa0gRq0uqP0vr50c4g7nqJRc/i
	cuF1eR797jwjEaN8ixtNJh0Vqp2tuUfFMXluviA6asRZzSvmk3enMB5Nu29vH5H6g4VDZ+E8nqw
	/J0DYZnRnbVwUUJ3OwGoOa29Y65txl24+0YTDJYBgui3eLi1O+iU/mLwVoom4MqdFEVeg2xJjw3
	4IP80i5PXXb05Mnj0e/nBJzeEg3SoKnvk28WsaaHa3+ggwaX3Lf/DiDiwBQxwR6L1cWPuNe6jiG
	2ZBSFffh9HLaHsdBcHpI4NRpgnnS1yMzoZYMnlCdX2yOfCbR/lYzmuO6eb9068yUGcGmFaxat0z
	mgbaUMCWj7e3Qyihocc1UAX4=
X-Received: by 2002:a05:6402:4603:b0:6c4:6d13:fae9 with SMTP id 4fb4d7f45d1cf-6cb35b4d25amr668701a12.40.1797502808413;
        Thu, 17 Dec 2026 02:20:08 -0800 (PST)
Message-ID: <d28d64d0-9828-49b8-ae2e-981775d8a45c@gmail.com>
Date: Thu, 17 Dec 2026 11:20:07 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 29/42] xen/riscv: wake up a descheduled vCPU on a guest
 external interrupt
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
 <bc6e8e3c575a23b8e13f55b8f83bf3f8904b0833.1794562488.git.oleksii.kurochko@gmail.com>
 <1797438346.8631fc262581453bbf619ec5b2062170.1a27fac94c800072f0@vates.tech>
Content-Language: en-US
From: Oleksii Kurochko <oleksii.kurochko@gmail.com>
In-Reply-To: <1797438346.8631fc262581453bbf619ec5b2062170.1a27fac94c800072f0@vates.tech>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-purgate-ID: tlsNG-ebf023/1797502809-52CCFB50-DBDEB327/0/0
X-purgate-type: clean
X-purgate-size: 8534
X-Spam-Status: No, score=-4.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/16/26 5:25 PM, Baptiste Le Duc wrote:
>> [ ... 142 lines skipped ... ]
>> +void hgei_interrupt(void)
>> +{
>> +    unsigned long hgei_mask, flags;
>> +    struct vgein_ctrl *vgein = &this_cpu(vgein);
>> +
>> +    hgei_mask = csr_read(CSR_HGEIP);
>> +    hgei_mask &= csr_read(CSR_HGEIE);
>> +
>> +    csr_clear(CSR_HGEIE, hgei_mask);
> 
> Nit: here we are acking the interrupt, right? Could we have a small
> comment like:
> 
>      /* Ack the interrupt */

Not quite: there is nothing to ack. HGEIP is read-only and shows a
file's interrupt until the guest takes it from the file, and the SGEI
fires as long as HGEIP & HGEIE is non-zero. So the handler masks the
files in HGEIE, to keep the SGEI from firing again until the vCPUs have
run, and imsic_ctxt_switch_from() unmasks a file when its vCPU is
switched out. I'll add:

     /*
      * HGEIP can't be cleared: it shows a file's interrupt until the guest
      * takes it. Mask the files in HGEIE instead, so that the SGEI doesn't
      * keep firing; imsic_ctxt_switch_from() unmasks a file again when the
      * vCPU owning it is switched out.
      */

Does it make sense to you?

> 
>> [ ... 29 lines skipped ... ]
>>   static void csrs_ctxt_switch_from(struct vcpu *p)
>>   {
>>       /*
>> -     * hedeleg, hideleg, henvcfg, hcounteren, htimedelta and hstateen0 aren't
>> -     * saved: neither the guest nor Xen changes them other than by
>> +     * hedeleg, hideleg, hie, henvcfg, hcounteren, htimedelta and hstateen0
>> +     * aren't saved: neither the guest nor Xen changes them other than by
>>        * csrs_ctxt_switch_to() writing them from v->arch.*, which is left
>> -     * unchanged after vcpu_csr_init().
>> +     * unchanged after vcpu_csr_init(). The exception are the VS-level bits
> 
> Nit: s/exception/exceptions

Will fix in v5.

> 
>> [ ... 16 lines skipped ... ]
>>       csr_write(CSR_VSSTATUS, n->arch.vsstatus);
>> +    /*
>> +     * Has to come after hideleg and hie: the bits of vsie delegated by
>> +     * hideleg alias the VS-level bits of hie, which n->arch.hie has clear.
> 
> Nit: I don't think "which n->arch.hie has clear" is a real argument in
> that case. In fact, even if hie didn't have these bits cleared, it would
> have overwritten the bits of hie.
> 

Right, the order matters because they are the same bits, whatever
n->arch.hie holds. I'll reword it to:

     /*
      * Has to come after hideleg and hie: vsie reaches only the bits 
hideleg
      * delegates, and those alias the VS-level bits of hie, so the later of
      * the two writes is the one which sets them.
      */

Does it make sense to you?

>> [ ... 20 lines skipped ... ]
>> +void cf_check imsic_ctxt_switch_from(struct vcpu *p)
>> +{
>> +    struct vimsic_state *imsic_state = p->arch.vimsic_state;
>> +    unsigned long flags;
>> +
>> +    /*
>> +     * A vCPU using the s/w IMSIC VS-file (guest_file_id == 0) has no h/w
>> +     * VS-file bound to a physical CPU, so there is nothing to observe.
>> +     */
>> +    if ( !vcpu_guest_file_id(p) )
>> +        return;
>> +
>> +    read_lock_irqsave(&imsic_state->vsfile_lock, flags);
>> +
>> +    /*
>> +     * The file may still belong to another pCPU. Its bit in this pCPU's
>> +     * HGEIE would name a file of this pCPU, so leave HGEIE alone.
>> +     */
> 
> I have trouble understanding "still", and more generally the comment
> here. This function is called for p (i.e. the previous vCPU), right?
> If so, p has just run on this pCPU, so how can its file already belong
> to another one?

In this patch it can't: nothing moves a vCPU's file yet, so the check
doesn't belong here. It becomes needed with "xen/riscv: move a vCPU's
guest interrupt file on its way to the guest", where the file is moved
only right before the vCPU enters the guest: p can then be switched in
on its new pCPU, and switched out of it again, before its file has been
moved there. "Run" in the comment was misleading, as the guest never
ran there, only Xen on p's behalf. So just for better understanding the 
case is the following:

             pCPU A                            pCPU B
    (file 3 = v's)                    (file 3 = w's)

    v runs the guest
    (VGEIN=3 -> file 3 of A)
    v switched out:
    switch_from(v):
      vsfile_cpu == A
      -> set HGEIE_A[3]
             |
             |    v is put on B
             |  ------------------------->
             |                          v switched in:
             |                          switch_to(v):
             |                            vsfile_cpu != B
             |                            -> HGEIE_B left alone  (1)
             |                          another SCHEDULE_SOFTIRQ
             |                          pending, v switched out:
             |                          switch_from(v):
             |                            vsfile_cpu != B
             |                            -> HGEIE_B left alone  (2)
             |
             |                          (v never got as far as the
             |                           move of its file, which is
             |                           done on the way to the
             |                           guest)
    HGEIE_A[3] still set:
    an MSI to v's file
    -> SGEI on A -> v kicked

Between (1) and (2), p "has run" on B only in the sense that Xen ran on
its behalf (the rest of schedule() and the softirq processing): it never
entered the guest, as hstatus.VGEIN only selects a file of the local
IMSIC and the file is moved before the guest is entered. The same
happens if the move fails: imsic_vsfile_acquire() crashes the domain,
the file stays on A, and v is switched out of B.

Without the check:
  - at (1), clearing HGEIE_B[3] would drop the bit switch_from(w) set for
    a descheduled w, and w would miss its wake-up;
  - at (2), setting HGEIE_B[3] would make B observe w's file: if w is
    running, its next interrupt would raise a spurious SGEI on B. v's own
    file needs nothing on B, as A still observes it.

In this patch nothing moves a file yet, so the check only prepares the
hooks for that.

In v5 I'm moving the check, together with the read side of vsfile_lock,
to that patch, with the comment reworded to:

     /*
      * @p may have been switched in on this pCPU before its file was moved
      * here. Its bit in this pCPU's HGEIE would name a file of this 
pCPU, so
      * leave HGEIE alone: the pCPU owning the file still observes it.
      */

and its commit message describing both cases:

     old pCPU of v                     new pCPU of v
     -------------                     -------------
     v switched out: HGEIE[a] = 1
     v moved to the new pCPU
                                       v switched in:
                                         HGEIE left alone
                                       v switched out again before
                                       entering the guest:
                                         HGEIE left alone
     MSI to file a: SGEI, v kicked


Will it be better?

> 
> Moreover, in the commit message you only described the switched-in case:
>> A vCPU can be switched in on a pCPU before
>> its file has been moved there
> without telling about this case you are trying to avoid.

Covered by the above: the paragraph moves to that patch as well and now
describes the switched-out case too.

> 
>> [ ... 25 lines skipped ... ]
>> +void cf_check imsic_ctxt_switch_to(struct vcpu *n)
>> +{
>> +    struct vimsic_state *imsic_state = n->arch.vimsic_state;
>> +    unsigned long flags;
>> +
>> +    /* A s/w VS-file is never observed through HGEIP. */
>> +    if ( !vcpu_guest_file_id(n) )
>> +        return;
>> +
>> +    /*
>> +     * The vCPU is about to run, so hstatus.VGEIN delivers the VS-file's
>> +     * interrupts to it directly and there is nothing left for Xen to observe.
>> +     *
>> +     * The file may still belong to another pCPU. Its bit in this pCPU's
>> +     * HGEIE would name a file of this pCPU, so leave HGEIE alone.
>> +     */
> 
> Nit: here it would be worth using the same wording as the one in the commit
> message, like:
> 
>      The file may not have been moved to this pCPU yet. Its bit in this
>      pCPU's HGEIE would name a file of this pCPU, so leave HGEIE alone.
> 
Will do in v5.

Thanks.

~ Oleksii

