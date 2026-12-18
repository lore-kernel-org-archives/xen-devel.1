Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B939606A32D
	for <xen-devel@archiver.kernel.org>; Fri, 18 Dec 2026 14:27:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W+PIn6c9
Received: from list by lists.xenproject.org with outflank-mailman.1540282.1718049 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeYvN-00065Z-TA; Fri, 18 Dec 2026 14:27:09 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1540282.1718049; Fri, 18 Dec 2026 14:27:09 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeYvN-00065S-Q9; Fri, 18 Dec 2026 14:27:09 +0000
Received: by outflank-mailman (input) for mailman id 1540282;
 Fri, 18 Dec 2026 14:27:08 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <oleksii.kurochko@gmail.com>) id 1xeYvM-00065J-21
 for xen-devel@lists.xenproject.org; Fri, 18 Dec 2026 14:27:08 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xeYvL-00AKl8-Eu
 for xen-devel@lists.xenproject.org; Fri, 18 Dec 2026 15:27:07 +0100
Received: from [10.42.69.8] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b2542a0-bab6-0a2a0a5309dd-0a2a4508a4e6-28
 for <xen-devel@lists.xenproject.org>; Fri, 18 Dec 2026 15:27:07 +0100
Received: from [209.85.218.48] (helo=mail-ej1-f48.google.com)
 by tlsNG-c1860d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b2542bb-f659-0a2a45080019-d155da30ed03-3
 for <xen-devel@lists.xenproject.org>; Fri, 18 Dec 2026 15:27:07 +0100
Received: by mail-ej1-f48.google.com with SMTP id
 a640c23a62f3a-c55995a9ca3so274023966b.1
 for <xen-devel@lists.xenproject.org>; Fri, 18 Dec 2026 06:27:07 -0800 (PST)
Received: from [192.168.1.6] (user-109-243-65-71.play-internet.pl.
 [109.243.65.71]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c5670ef3da2sm268814066b.66.2026.12.18.06.27.05
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 18 Dec 2026 06:27:06 -0800 (PST)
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
        d=gmail.com; s=20260707; t=1797604027; x=1798208827; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Qzxexytmkh6G19qGZkDiLda0Pe8lN2yVfWD6inaZ4ek=;
        b=W+PIn6c9KZ9UFgD1QxV722HRHO8ExXlMAdfy1OrO7jO5zAzK/5JEg31A9bpQIPB7cx
         3AeecAC04UfKX4DvXh/1EeO1VAkhw0WYLNkdL6eGR3tqmHrNUxjOQhJsHLG/QGv8Uk4O
         TNQW4ZK+Xlw4PcL+8sqIx7diSDmTTOC+sMuYwyVDj/BGn1wJ3Uk2p/zzysFjDGhtbW0a
         zlbEoJgqUcFyiQ+LB5QaW8/CWald1aAOfPO/Qp8eg+fr15mn76BIZrCo70EKMQtuMRUA
         rKB2Amnn+ukHeqk2yEApd7kdNp0i4M/4XNBduxOBn7YVlDPBilULMxyV8j0EbylZ1Dxk
         vcrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797604027; x=1798208827;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Qzxexytmkh6G19qGZkDiLda0Pe8lN2yVfWD6inaZ4ek=;
        b=XJVvOAfmd1NUz9RbYq3xqSS+5mshXb1D3alPBg/qpRfuIrHQwZ5lvjF9LjJQ+Q4sbw
         sGIFOEmMqUeck+PLQeRTRz3sb7jv2nqTDGCMrEkXPysgAV6Soa1sf11La86El4TGiPTO
         sGcebeaku4gkpS4RPleHaYUoTi4smjx2AtiUu3x+uM5dYO0V6Xm/T03T0QO4t1GpZG22
         acbJasmNRKca8Do6JTXZxyCGbi3miBI1H4yuKmAFbkBplwzPyT6+JYeO7vCO+qI1fJRq
         QXfsjzNRuZp0n3NnUJ2yKjShfpzydZRf1oefeSvg5R7wGPgqrI2x3z0TY6t4ANJa31Im
         ZTvg==
X-Gm-Message-State: AB4q+uETLuQ2ZuE+lJWBCF2SvzlH20cAoUuBA5o9nKyAEvT1SHA2mq6X
	MPxT4Fxhj6jplJ3paAyQzrHzB79TEHcj+V+uzd3SM3Y8ukIhLWkWpPND
X-Gm-Gg: AZFdTZeHJbJ0DdWiKE6b+NoMiJjWYL/7kYvc6XYcnQoTX/2NuqHZQ1IAOJgq/vCuI1J
	Lp5sDKhF0w5cbdgKcW7BlqmRQBrbrO+jy6GnQ4BtOFAwtniF4VhNt0XSykIX+qQGh5iGT4NM6p9
	NMTHjGULB68hlXwv2WlMUEw+WjiZmeeuMuoTqKHaRwd0roHONPTDbnhUiiMc9fnRIybdlVy0xY2
	eaYfprTm/z3LqLSSxy7+oyyp7YlsKc3JMBgPATKV5Uz3v4HAy4Kv6e4kR/XB387e1PcTdGeYaZO
	5tjx3aljXGZ38fsq/ETh9fEZgKQ1d2+tzra24MORnoV/Qg/IaNkUfBQ3XNyTmUBhZPHOgeNAgMt
	td6pyo6gZI5kL7AcDszQKjCs89DUbtu7J/BT+kOwIami59mdZL1g2PUgHibHZsemWY59r0mztXH
	5+Ci249gDJK+DaRdNDwvLc2e+TrrJBd37CE+wGu+C3z86rDYzKpNTtmyL+zPiyvtWQ21RlL4wJU
	K6/dvOfynuweWyRMcv7BWVo4aJ6yWG8adAo9wxDhFy/oZomdoLN1M9xHE9s6GGIfHehRwj+vtCb
	cjbwGz0yW/LIs7at3vu9AVA6FUDOtf2svkm2x9zZZdy3zUem6ZleZ/YPP5l8cM5XPWJmbNv9IqL
	MQYHK+A7rXdujiDH573a/OLs=
X-Received: by 2002:a17:907:d90:b0:c55:6b54:d327 with SMTP id a640c23a62f3a-c56a35b8355mr348505366b.24.1797604026730;
        Fri, 18 Dec 2026 06:27:06 -0800 (PST)
Message-ID: <c6e6a623-4d5f-45a8-adea-7864c6a05188@gmail.com>
Date: Fri, 18 Dec 2026 15:27:05 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 34/42] xen/riscv: restore register state in the new
 IMSIC VS-file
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
 <8b393735b7acefb6dbdf62356bd716878b156f42.1794562488.git.oleksii.kurochko@gmail.com>
 <1797599690.8631fc262581453bbf619ec5b2062170.1a2894a7da6000ddb7@vates.tech>
Content-Language: en-US
From: Oleksii Kurochko <oleksii.kurochko@gmail.com>
In-Reply-To: <1797599690.8631fc262581453bbf619ec5b2062170.1a2894a7da6000ddb7@vates.tech>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-purgate-ID: tlsNG-c1860d/1797604027-CE54487B-FCD8491A/0/0
X-purgate-type: clean
X-purgate-size: 2114
X-Spam-Status: No, score=-4.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/18/26 2:14 PM, Baptiste Le Duc wrote:
>> [ ... 108 lines skipped ... ]
>> +static void imsic_vsfile_local_update(const struct imsic_vsfile_data *idata)
>> +{
>> +    unsigned int i;
>> +    const struct imsic_mrif *mrif = idata->mrif;
>> +    struct imsic_vsfile_ctx ctx;
>> +    unsigned long flags;
>> +
>> +    /* We can only update if we have a HW IMSIC context */
>> +    if ( !idata->hgei )
>> +        return;
>> +
>> +    /*
>> +     * No atomic accessors are needed to read the values out of the MRIF here,
>> +     * as this is always called with a pointer to a temporary MRIF on the
>> +     * stack.
>> +     */
>> +
>> +    /* Nothing on this pCPU is to run with the file selected meanwhile. */
>> +    local_irq_save(flags);
> I'm curious to know what kind of things could be executed here that
> would require local_irq_save(). Could you describe such a situation,
> please?
> 

Nothing breaks today if an interrupt comes in there, as far as I can
tell. Between imsic_vsfile_select() and imsic_vsfile_deselect(),
hstatus.VGEIN and vsiselect no longer belong to the vCPU running on
this pCPU, and the interrupt handlers we have cope with that: a
function call IPI running imsic_vsfile_local_drain() for another file
of this pCPU does its own select/deselect, which nests properly, and
saves and restores both CSRs; imsic_aplic_sync() uses
siselect/sireg; hgei_interrupt() only deals with hgeip/hgeie; and the
trap entry saves and restores hstatus.

Disabling IRQs is meant to keep it that way: it keeps the window in
which the VS-level CSRs of this pCPU name another file invisible to
anything else running on it, so that no interrupt handler ever has to
take into account that, e.g., hip.VSEIP or vstopei may reflect a file
which isn't the running vCPU's. It also gives
imsic_vsfile_local_update() the same environment as the other
imsic_vsfile_local_*() helpers, which imsic_call_on_cpu() runs with
IRQs disabled, whether locally or from the IPI.

So strictly speaking at the moment of current code they could be just 
dropped.

~ Oleksii

