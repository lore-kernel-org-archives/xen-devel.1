Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F5A0606A681
	for <xen-devel@archiver.kernel.org>; Tue, 22 Dec 2026 16:41:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B9JshU5h
Received: from list by lists.xenproject.org with outflank-mailman.1545329.1720420 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xg2vg-0007jS-BO; Tue, 22 Dec 2026 16:41:36 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1545329.1720420; Tue, 22 Dec 2026 16:41:36 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xg2vg-0007jH-6m; Tue, 22 Dec 2026 16:41:36 +0000
Received: by outflank-mailman (input) for mailman id 1545329;
 Tue, 22 Dec 2026 16:41:34 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <oleksii.kurochko@gmail.com>) id 1xg2ve-0007jB-Ki
 for xen-devel@lists.xenproject.org; Tue, 22 Dec 2026 16:41:34 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xg2vd-007rnp-Tx
 for xen-devel@lists.xenproject.org; Tue, 22 Dec 2026 17:41:33 +0100
Received: from [10.42.69.2] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b2aa81f-8faa-0a2a0a5109dd-0a2a4502ab48-38
 for <xen-devel@lists.xenproject.org>; Tue, 22 Dec 2026 17:41:33 +0100
Received: from [209.85.128.41] (helo=mail-wm1-f41.google.com)
 by tlsNG-720697.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b2aa83d-4900-0a2a45020019-d1558029d8ad-3
 for <xen-devel@lists.xenproject.org>; Tue, 22 Dec 2026 17:41:33 +0100
Received: by mail-wm1-f41.google.com with SMTP id
 5b1f17b1804b1-4bdbf05de88so7651655e9.2
 for <xen-devel@lists.xenproject.org>; Tue, 22 Dec 2026 08:41:33 -0800 (PST)
Received: from [192.168.1.6] (user-109-243-65-71.play-internet.pl.
 [109.243.65.71]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdae2a5171sm356113055e9.2.2026.12.22.08.41.32
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 22 Dec 2026 08:41:32 -0800 (PST)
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
        d=gmail.com; s=20260707; t=1797957693; x=1798562493; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WAjJNVJO0QU9tdoAtKXbeAMIwXHzo434mf9SHUn0naw=;
        b=B9JshU5hwtOTIwFvx5bc/XdxKnxX+j9R/19lZbzVVXA4KtXokGS4BNSx+wMGy/N5Np
         +QuDFdxtxn9rJV7yPI9Lf2HChloAxmQ3PeqgG+hpNlUIbkl/DVcsd9vMaDiMQDlFD8oK
         CjV1bWRRnlfUgz4zrNrtGH3ocV7QjAGEigqTWu97fRcRgS/riTBndLddiqcjZ34zGRF2
         GDhAI+lw5UwC9Imbl2mIx42NkMyEsYpOr00MCLw0BrtV+C/cTsqTs67uXWzylbLy94iV
         WxodlXo3lOMk/xKCezRyJB7DFxe6KVN5BWcoDYO5sjPF6W1rMG4yDoMzb0KwXqiRFe5A
         d+1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797957693; x=1798562493;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WAjJNVJO0QU9tdoAtKXbeAMIwXHzo434mf9SHUn0naw=;
        b=c9yZ+Pb/fOAfSutv+FjQ9qpOTbp3Fg+Vn6LevqWuOP5+q2i536JodjUI9hQsO/EMUE
         YL5vpV3orxWfrKu8ApDE2Dkqq2iGYsQRebPwOGhJ0j7Lf2gibrRrl9UvoxuIcFHw7skW
         g6pz0TlTec/4gENB782jjk5WuVbYNOyeGzjQUSE9ScAYbieezNZJwDTTfhI28W1g/BZ1
         PnMySESLsrnw/fhF+S9TizOqyKwrgW+au2mVzqlSMUnObRnOoh1aYIS5+zmT+vuk8Bfw
         pTZ+xAAbD9HfXjNiUJuzNjmlnSDwbk1FsXoWK5HjzOy66U4C+sKQExuTVlFI2MZMqOY0
         gfpw==
X-Forwarded-Encrypted: i=1; AL+hErGX0b1/ciR6rAKAG6lGt/RGNNmf5gPIWlNXMK+HTMkoGWCYFcXfMhGXN7fHUoORQq9iNj2+PxvQINE=@lists.xenproject.org
X-Gm-Message-State: AB4q+uGpqpNsLx7OcSXZrY3z0zy4+0xBtf/WXN/ebnj6TDsLp0bfGbmP
	BBax29Ghg0qNazdvia7j1wHJRSeqnNt46tOFG6czV3VjGg2jcQbqRVZ9
X-Gm-Gg: AZFdTZe++QUmffgZQ6tF/5DcBZIgldFfvph2kJX+SoBHe45D+OtLvQMXDQL+/MYisjZ
	hdrWG+v3IpPICrVWnb0ni27yJbUyRkKbWDwu17Vx1HkiJUlJ+QysFgyaSMVE3VDN9/qRk5x9eMG
	liOMQRvK0T8j+elBlsYZiufrq0vgQTTqmdtQdTac+UJ+6j3RuPz9xk+PgwqE/BxDH0aA2cjehvA
	AKGGUPMfWBfdsZ0A6zmLuU9gJ+Ydg7h/hNmC1JalqP57OZ5IBt2I10zKe+NZOAIIne0jaarN3J8
	R3RqHZmAm0LhCix4U++Kw51j3n6CQ7ZAn51ooTt0zeAwnequscqSAqaUKgB1g3agFtX/i4MuHLk
	7wOMKgp3EYI34BpX6me/Z2J0f0rPnW/mk/Ys7M+A+p5zaHcGoe0VK4RYFiuYiyoweTtwnoL6sRU
	5jtwW39VUDlQiRPs2/3N8uNyYbW4LhL0Mr4GvZzoMzw0en4dy1BuHqineiwdXFI1tZ0hJ3Pb/3e
	gbnvDqyinBF83h7Nya1uWAJ/wZbdcgeVsstGCGFkEVf9y8W3tmxwQq8MlToFVQuUj3yLQHst9JU
	Q+110ti3/RqrEaXGKSbTLQFdKA7YBWDRYzs9EDsAwefPx02RN1foFHdGVt/AEuJP4XJzVlaKx0F
	ntXc8notftNG8gv4F+5tkooU=
X-Received: by 2002:a05:600c:c107:b0:4bd:c114:f278 with SMTP id 5b1f17b1804b1-4bdcf8a16f6mr41983415e9.17.1797957693184;
        Tue, 22 Dec 2026 08:41:33 -0800 (PST)
Message-ID: <496d431b-e45e-49ba-8a28-bb8965e7213f@gmail.com>
Date: Tue, 22 Dec 2026 17:41:31 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 29/42] xen/riscv: wake up a descheduled vCPU on a guest
 external interrupt
To: Jan Beulich <jbeulich@aol.com>
Cc: Romain Caritey <Romain.Caritey@microchip.com>,
 Alistair Francis <alistair.francis@wdc.com>,
 Baptiste Le Duc <baptiste.le-duc@vates.tech>,
 Connor Davis <connojdavis@gmail.com>,
 Andrew Cooper <andrew.cooper3@citrix.com>,
 Anthony PERARD <anthony.perard@vates.tech>,
 Michal Orzel <michal.orzel@amd.com>, Julien Grall <julien@xen.org>,
 =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>,
 Stefano Stabellini <sstabellini@kernel.org>, xen-devel@lists.xenproject.org
References: <cover.1794562488.git.oleksii.kurochko@gmail.com>
 <bc6e8e3c575a23b8e13f55b8f83bf3f8904b0833.1794562488.git.oleksii.kurochko@gmail.com>
 <55df99b9-75c2-4c5d-8988-f71c9b740dec@aol.com>
Content-Language: en-US
From: Oleksii Kurochko <oleksii.kurochko@gmail.com>
In-Reply-To: <55df99b9-75c2-4c5d-8988-f71c9b740dec@aol.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-purgate-ID: tlsNG-720697/1797957693-F29966C6-C6941A73/0/0
X-purgate-type: clean
X-purgate-size: 4065
X-Spam-Status: No, score=-9.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/22/26 4:03 PM, Jan Beulich wrote:
> On 13.11.2026 16:48, Oleksii Kurochko wrote:
>> @@ -387,6 +388,71 @@ static int __init imsic_parse_node(const struct dt_device_node *node,
>>       return 0;
>>   }
>>   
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
>> +    if ( imsic_state->vsfile_cpu != smp_processor_id() )
>> +    {
>> +        read_unlock_irqrestore(&imsic_state->vsfile_lock, flags);
>> +        return;
>> +    }
>> +
>> +    /*
>> +     * Start to observe the VS-file from HS-mode. HGEIP reports a
>> +     * pending-and-enabled interrupt of the VS-file whether the vCPU runs or
>> +     * not, but once it is switched out hstatus.VGEIN no longer selects the
>> +     * file, so the interrupt isn't delivered to VS-mode. Setting the file's
>> +     * bit in HGEIE turns it into an SGEI instead, which lets Xen wake the
>> +     * vCPU up.
>> +     *
>> +     * An MSI is recorded in the VS-file's eip[] array until the guest claims
>> +     * it, and HGEIP isn't latched but reflects whether the file currently
>> +     * has a pending-and-enabled interrupt. Hence an interrupt which arrived
>> +     * before this point raises an SGEI as soon as the bit is set in HGEIE;
>> +     * nothing is lost in between.
>> +     */
>> +    csr_set(CSR_HGEIE, BIT(imsic_state->guest_file_id, UL));
>> +
>> +    read_unlock_irqrestore(&imsic_state->vsfile_lock, flags);
>> +}
> 
> I think this is a good example where having just one unlock (on a common
> return path) would be less fragile (towards future changes). Just like ...
> 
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
>> +    read_lock_irqsave(&imsic_state->vsfile_lock, flags);
>> +    if ( imsic_state->vsfile_cpu == smp_processor_id() )
>> +        csr_clear(CSR_HGEIE, BIT(imsic_state->guest_file_id, UL));
>> +    read_unlock_irqrestore(&imsic_state->vsfile_lock, flags);
>> +}
> 
> ... you have it here.


Agreed. Will apply the same pattern for imsic_ctxt_switch_from() as it 
is in imsic_ctxt_switch_to().

> 
>> --- a/xen/arch/riscv/include/asm/domain.h
>> +++ b/xen/arch/riscv/include/asm/domain.h
>> @@ -68,6 +68,7 @@ struct arch_vcpu {
>>       register_t hstateen0;
>>       uint64_t   htimedelta;
>>       register_t hvip;
>> +    register_t hie;
> 
> Looking at how this new field is used: Only vcpu_csr_init() ever modifies
> it. csrs_ctxt_switch_to() only ever writes the value established there.
> Why is the field needed then?
> 

It isn't needed indeed: SGEIE is the same for every vCPU, and the
VS-level bits of hie are taken care of by vsie, which they alias (all
three are delegated through hideleg). I'll drop the field and instead
enable SGEIs once per pCPU in vgein_init(), next to the initialisation
of HGEIE, clearing the bit again in vgein_deinit().

Thanks for the comments.

~ Oleksii

