Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D07F3606A31F
	for <xen-devel@archiver.kernel.org>; Tue, 29 Dec 2026 11:48:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xTlBDFeZ
Received: from list by lists.xenproject.org with outflank-mailman.1552085.1723801 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xiVgv-0006UE-CZ; Tue, 29 Dec 2026 11:48:33 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1552085.1723801; Tue, 29 Dec 2026 11:48:33 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xiVgv-0006U7-8g; Tue, 29 Dec 2026 11:48:33 +0000
Received: by outflank-mailman (input) for mailman id 1552085;
 Tue, 29 Dec 2026 11:48:31 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <oleksii.kurochko@gmail.com>) id 1xiVgt-0006U1-Cf
 for xen-devel@lists.xenproject.org; Tue, 29 Dec 2026 11:48:31 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xiVgs-00AaKA-Pm
 for xen-devel@lists.xenproject.org; Tue, 29 Dec 2026 12:48:30 +0100
Received: from [10.42.69.4] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b339e03-02d0-0a2a0a5309dd-0a2a4504d982-8
 for <xen-devel@lists.xenproject.org>; Tue, 29 Dec 2026 12:48:30 +0100
Received: from [209.85.128.49] (helo=mail-wm1-f49.google.com)
 by tlsNG-ebf023.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b339e0e-b57f-0a2a45040019-d1558031d929-3
 for <xen-devel@lists.xenproject.org>; Tue, 29 Dec 2026 12:48:30 +0100
Received: by mail-wm1-f49.google.com with SMTP id
 5b1f17b1804b1-4bb64ef5a00so40886855e9.3
 for <xen-devel@lists.xenproject.org>; Tue, 29 Dec 2026 03:48:30 -0800 (PST)
Received: from [192.168.1.6] (user-109-243-65-71.play-internet.pl.
 [109.243.65.71]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb5d788e9sm569884915e9.5.2026.12.29.03.48.29
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 29 Dec 2026 03:48:29 -0800 (PST)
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
        d=gmail.com; s=20260707; t=1798544910; x=1799149710; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XTKrJh++LzjMnMilnyvgaY44Jyk2+jqWqC+qxMy4hRQ=;
        b=xTlBDFeZMM9Sd99o4KyfwVlKVYFGWHc6+ipuf7E2ZN2TC/sTiMUlX0h+7STJPsFuUq
         DusndRdFwSHnfRGYZC9xBk01HtHUN0Lp0gPXdLbJn8fGxpHRWl/h/niDFFVwQ2AaZHcD
         M4aHpMEjSOZWNQo9WeYzLHmtSTKYCjeU0a3kJtHUD7gqJsDXYDt2mWxgzNaBUxQaVWEs
         44iUF63mjHoqtAxc1oJfUzC0ZvLWs5k5KozYn7mBzqvofHmfpeslTJBadJrCNGBHLXNl
         p0bgopX1KVwuOHVph+NDfkAp0w8uT1MOrraUlJCcENwldiTzMftlP+vSVHYSkJky1N0z
         HMsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798544910; x=1799149710;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XTKrJh++LzjMnMilnyvgaY44Jyk2+jqWqC+qxMy4hRQ=;
        b=tG/Ez3NvyxFe7EZHtfNddwwfql7ZkSdiXhlB1nJNHuEvmRwqANl1dnxHD/Cf6/zXOy
         10SkhZ1dh2OWOqzJp44ny5+QE4oS5GaKb6AeZYQLrLzcAe3UcQwW89boXRZWmp3u6XcU
         WrzenHi5NpqO32zl0i0a/X4V1q+16z/6nAMfneZmF+Xkj5lSzj7W+YFnofqSsW/dpaIQ
         4kDUbNTEQpSrNSQnzUpRJIizAK12Sg8GKA88GuVntjQz8rMOyEbQyml7hDK4SrMfLBqa
         wfGuOyPa31uzzc7RwPZRGnEp6mElD3EkTDaGIdnlClRyYHk3fCXOV+uoZehUxj8O6nI1
         b0Kg==
X-Gm-Message-State: AB4q+uEbEpyL/HDI2aUQJCYnletuzzlPP/xlu7edM/wJ49OOv4gQfBYA
	h4R5SCQhJ562T4RF5gj1Jz0+JgijXHvEzeDLmgQw5dyRUlOM8ND4+tjo
X-Gm-Gg: AZFdTZcbnT9YV1YnctRg2AG7rZfHl4wWh6OlRHw//PQxJ9Kbib+xe+92CxF2eKViHju
	RfUcF1TCOhETPwWhx1awjWuJn59R9Xojpn3Upt3cku66rKlFhx67DoZOZBeUufi5QOFrf52kMkz
	L2BhY7FQo3BDLWqvOvB4GlMdKcxRRXX61ge/OYcYqTA5UfSqyi4vj02P+YaYMLmEiJNZlZvrfu2
	7GD1y90v2UbGLkNoJjMAkIYC2kYJZaRwiBusNlDc0RCx1J1fhQuguTGdSMlKT8lcFSHE8MwUy9A
	u9upKhPIRFQvhPkdJgzruBdp39hLSkH/gb68nNlGUeDp2fm10JjVK1ZPr/UipAbr/8p1hNhl27F
	BcYOEb+qHCFe2AAQ+dexkcvoQ0XGezWwKgGhiJVSarV3H5lj949FOccb+Q0UnBuseWxCDhjqvyj
	PdVfHMjbI1adiCs5qxGkhYvJY1cfRzsS856ti3+2bNgl4y8+CNDig1YRzA+jNFSTGTj5u3qNSUB
	06qxsxxysXQrU7dLPMzyvT4RIZPNLnmV02QBYcQLAKDJq1T28U17ROVKaUTjcwFOVF5ghFjtDX2
	YDxxQni0z2mwUbPgL7E2zNSDdJNgA3aceQZLkk4+M/OSQ4b7gYtG/V11wY4mmrZwoQfbEXJEOPw
	JvHJR4JZShyqrXzVjwLJMStqn
X-Received: by 2002:a05:600c:8b74:b0:4bd:be32:98a2 with SMTP id 5b1f17b1804b1-4bdcf8924f0mr350993345e9.11.1798544910014;
        Tue, 29 Dec 2026 03:48:30 -0800 (PST)
Message-ID: <5bdf44e6-b97e-4227-a110-4a8510890114@gmail.com>
Date: Tue, 29 Dec 2026 12:48:28 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 03/39] xen/riscv: distinguish h/w and virtual vINTC
 sources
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
 <7cb527e958f95108e9b46e84027bc104126cfb6d.1798106449.git.oleksii.kurochko@gmail.com>
 <1798470852.8631fc262581453bbf619ec5b2062170.1a2bd375f4c000eb57@vates.tech>
Content-Language: en-US
From: Oleksii Kurochko <oleksii.kurochko@gmail.com>
In-Reply-To: <1798470852.8631fc262581453bbf619ec5b2062170.1a2bd375f4c000eb57@vates.tech>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-purgate-ID: tlsNG-ebf023/1798544910-512DCB50-D5209428/0/0
X-purgate-type: clean
X-purgate-size: 6766
X-Spam-Status: No, score=-9.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/28/26 4:14 PM, Baptiste Le Duc wrote:
>> [ ... 6 lines skipped ... ]
>>    - map_irq_to_domain() accepts -EEXIST from vintc_reserve_virq() and
>>      goes on calling route_irq_to_guest(). That is expected for an IRQ
>>      shared between h/w sources, but would be wrong for a vIRQ reserved for
>>      a virtual source, as the h/w IRQ would then get routed to it.
> 
> Very small nit, and my own wording from v4 (sorry): "as a h/w IRQ would
> then get routed to it" reads better, as no specific h/w IRQ has been
> mentioned before.
> 

Acked.

>> [ ... 49 lines skipped ... ]
>> diff --git a/xen/arch/riscv/device.c b/xen/arch/riscv/device.c
>> index fc41c075c7..902ca11e4c 100644
>> --- a/xen/arch/riscv/device.c
>> +++ b/xen/arch/riscv/device.c
>> @@ -24,15 +24,22 @@ int __overlay_init map_irq_to_domain(struct domain *d, unsigned int irq,
>>       if ( need_mapping )
>>       {
>>           /*
>> -         * -EEXIST merely means that the IRQ has already been reserved, which
>> -         * legitimately happens when the IRQ is shared between devices. Any
>> -         * other failure has to be fatal: the IRQ would otherwise be routed to
>> -         * the domain without domain_vintc_deinit() ever releasing it again.
>> +         * An IRQ shared between devices is mapped once per device: for the
>> +         * first of them, vintc_reserve_virq() reserved the vIRQ and
>> +         * route_irq_to_guest() connected it to the IRQ, so for the next ones
>> +         * -EEXIST on a h/w source is expected and harmless. A vIRQ reserved
>> +         * for a virtual source, whose line an emulator in Xen drives, mustn't
>> +         * be taken over by a h/w IRQ, though. Any other failure has to be
>> +         * fatal too: the IRQ would otherwise be routed to the domain without
>> +         * domain_vintc_deinit() ever releasing it again.
>>            */
>>           res = vintc_reserve_virq(d, irq);
>> -        if ( res && (res != -EEXIST) )
>> +        if ( res == -EEXIST && test_bit(irq, d->arch.vintc->hw_irqs) )
>> +            res = 0;
>> +        if ( res )
>>           {
>> -            printk(XENLOG_ERR "Unable to reserve vIRQ %u for %pd\n", irq, d);
>> +            printk(XENLOG_ERR "Unable to reserve vIRQ %u for %pd: %d\n",
>> +                   irq, d, res);
>>               return res;
> 
> Shouldn't vintc_reserve_virq() do this check itself? Having the caller look
> into hw_irqs and turn an error back into 0 reads a bit odd.
> 
> It already has both bitmaps at hand, so it could return -EEXIST only for a
> real conflict, i.e. when the vIRQ is already reserved for a virtual source:
> 
>      if ( test_and_set_bit(virq, d->arch.vintc->used_irqs) &&
>           !test_bit(virq, d->arch.vintc->hw_irqs) )
>          return -EEXIST;
> 
>      return 0;
> 
> The caller would then only need a plain "if ( res )", and the
> explanation about shared IRQs could move next to the check. It would
> also simplify the comment above vintc_reserve_virq(), which currently
> has to say that -EEXIST "legitimately happens when an IRQ is shared
> between devices" but is a failure for a virtual source. With the check
> moved, -EEXIST would always be a failure.
> 

Agree, it would be better. I will do in the following way:

  /*
- * Mark @virq as used by @d so that domain_vintc_deinit() knows that it 
has to
- * be released.
+ * Mark @virq as used by @d.
   *
- * Returns 0 on success, -EEXIST if @virq has already been reserved, which
- * legitimately happens when an IRQ is shared between devices, and 
-ERANGE if
- * @virq is outside the range of the interrupt sources the vINTC provides.
- * A virtual source can't be shared, so for one -EEXIST is a failure.
+ * Returns 0 on success, -EEXIST if @virq has already been reserved for a
+ * virtual source, and -ERANGE if @virq is outside the range of the 
interrupt
+ * sources the vINTC provides.
   */
  int __overlay_init vintc_reserve_virq(const struct domain *d,
                                        unsigned int virq)
@@ -188,5 +186,16 @@ int __overlay_init vintc_reserve_virq(const struct 
domain *d,
      if ( virq >= d->arch.vintc->nr_virqs )
          return -ERANGE;

-    return test_and_set_bit(virq, d->arch.vintc->used_irqs) ? -EEXIST : 0;
+    /*
+     * Each device sharing an IRQ gets here, so for all but the first 
of them
+     * @virq is found reserved, with the IRQ already routed to it. A 
virtual
+     * source, though, is emulated by the vINTC on behalf of a device 
emulator
+     * in Xen: routing an IRQ to it would hand it over to the h/w interrupt
+     * controller, which never sees the line the emulator drives.
+     */
+    if ( test_and_set_bit(virq, d->arch.vintc->used_irqs) &&
+         !test_bit(virq, d->arch.vintc->hw_irqs) )
+        return -EEXIST;
+
+    return 0;
  }

with the following update in the commit message:

  Track the h/w sources in a new hw_irqs bitmap, the subset of used_irqs a
  physical IRQ is routed to. intc_route_irq_to_guest() sets the bit, which
  requires passing it the domain and the vIRQ, as hw_irqs is per-domain
-and indexed by vIRQ. On -EEXIST, map_irq_to_domain() now goes on only if
-the vIRQ is already a h/w source and fails if it is a virtual one, and
+and indexed by vIRQ. vintc_reserve_virq() now accepts a vIRQ found
+reserved only if it is a h/w source already and returns -EEXIST for a
+virtual one, so map_irq_to_domain() fails on any error, and
  domain_vintc_deinit() releases h/w sources only.

>> [ ... 2 lines skipped ... ]
>> diff --git a/xen/arch/riscv/include/asm/intc.h b/xen/arch/riscv/include/asm/intc.h
>> index 9093173357..7a31c6a298 100644
>> --- a/xen/arch/riscv/include/asm/intc.h
>> +++ b/xen/arch/riscv/include/asm/intc.h
>> @@ -69,6 +69,8 @@ struct vintc_ops {
>>   struct vintc {
>>       unsigned int nr_virqs;
>>       unsigned long *used_irqs;
>> +    /* Sources of used_irqs a h/w IRQ is routed to; the rest are virtual. */
>> +    unsigned long *hw_irqs;
>>       /* Callbacks invoked during domain construction only. */
>>       const struct vintc_init_ops *init_ops;
>>       /* Runtime callbacks used for the lifetime of the guest. */
>> @@ -82,7 +84,8 @@ void register_intc_ops(const struct intc_hw_init_ops *init_ops);
>>   void intc_init(void);
>>   
>>   void intc_route_irq_to_xen(struct irq_desc *desc, unsigned int priority);
>> -int intc_route_irq_to_guest(struct irq_desc *desc, unsigned int priority);
>> +int intc_route_irq_to_guest(const struct domain *d, unsigned int virq,
> 
> Nit: this sets a bit in d's hw_irqs, so d isn't logically const.
> 

Lets drop const then.

Thanks.

~ Oleksii


