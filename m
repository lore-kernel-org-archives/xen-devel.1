Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 045A4606A31A
	for <xen-devel@archiver.kernel.org>; Fri, 11 Dec 2026 16:03:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kJxFs5PZ
Received: from list by lists.xenproject.org with outflank-mailman.1524266.1710788 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xc35o-0003jM-3v; Fri, 11 Dec 2026 16:03:32 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1524266.1710788; Fri, 11 Dec 2026 16:03:32 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xc35n-0003jE-VL; Fri, 11 Dec 2026 16:03:31 +0000
Received: by outflank-mailman (input) for mailman id 1524266;
 Fri, 11 Dec 2026 16:03:30 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <oleksii.kurochko@gmail.com>) id 1xc35m-0003j4-Fh
 for xen-devel@lists.xenproject.org; Fri, 11 Dec 2026 16:03:30 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xc35l-00GlPs-LB
 for xen-devel@lists.xenproject.org; Fri, 11 Dec 2026 17:03:29 +0100
Received: from [10.42.69.2] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b1c1ec4-e002-0a2a0a5209dd-0a2a4502caba-24
 for <xen-devel@lists.xenproject.org>; Fri, 11 Dec 2026 17:03:29 +0100
Received: from [209.85.128.54] (helo=mail-wm1-f54.google.com)
 by tlsNG-720697.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b1c1ed1-4900-0a2a45020019-d1558036d888-3
 for <xen-devel@lists.xenproject.org>; Fri, 11 Dec 2026 17:03:29 +0100
Received: by mail-wm1-f54.google.com with SMTP id
 5b1f17b1804b1-4bc2f602ac1so3260445e9.2
 for <xen-devel@lists.xenproject.org>; Fri, 11 Dec 2026 08:03:29 -0800 (PST)
Received: from [192.168.1.6] (user-109-243-65-71.play-internet.pl.
 [109.243.65.71]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc2a4d8dacsm55030795e9.15.2026.12.11.08.03.27
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 11 Dec 2026 08:03:28 -0800 (PST)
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
        d=gmail.com; s=20260707; t=1797005009; x=1797609809; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iXnDMP31ZkYm1L+HAZveDx8+mYl8ANOUVZL+WH5kVg0=;
        b=kJxFs5PZhFqzqBh88dqv07ehiQC+WyIiA9LPqRvygD7nCVIjsjXez2Zfe9qEcdhnW5
         45OvnKUlCl3ccPXkly9zBpZ/rzie3hCQnxQsU+YeomUdyi/IHEjjkUtf1jc37Nz8Mm4I
         ndEyttqJZ5BHPKO/idqW6e4JMwg7R1zeQK8ilfSE27CbsjJWdVJDHaoT7cvPkmU56LVF
         OJiSyYikn6uBDRAOpm+BYpyLZVExOKzFFEaFFrE+Zr34g7cJ9Yo/036oIgiSGdvLKIVz
         m/Iznusoc7n72e0M43dQoavuaftZaP4bFuzD3sdbMLVHHlv54r1b1dNJ3lXOUim7jDn1
         26fQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797005009; x=1797609809;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iXnDMP31ZkYm1L+HAZveDx8+mYl8ANOUVZL+WH5kVg0=;
        b=0kcIPZ7pgm8qfnfIkw3UoyMzcJ7U4fhCPv5CxBoZLCYT9D3xjUkE7togJzTsKec0m+
         26EwBC90xXxkOBCaRFTd/nyOIZvE3d7piJ6oHhapLfB1B1zviWvy5VPDkuXOmucsDRAG
         OE8VjwNk3eKdftpc2oEqrsP1j1iWkOtBa3w1MFur23aooke+SMjIBm5t25xICcpyJk3t
         KK7aE0mCGUsLRGlLyXRs8gEXGjsWkJMifD+Wp5urPyJapkbD680O9IUphBku7GTl8fAn
         ISzjH8E0xojqLzlm09HHp03/FqmB6N5+mUpQXopgLQNakAVhmFvNwdG6gqd6bT7MvcGo
         TXzg==
X-Gm-Message-State: APuU4Z/Zke4Bk54cTYGnYEEdC4oq7lemTXFZiuyHmIgxb3zgFs4F3cqT
	xl1mbm+b4I7VzINnVSW4yYdLCxgpa7e1HZ31+eGjmhu1tCDj6o7t9nbe
X-Gm-Gg: AZFdTZemRxu4ai3JkZXA56J5lBWjv3sOOaSklALgaQHPiGqhfqhK5jTwKhdswBogvwz
	yk9bbyucyzr9rUbIylXF2fiu8ajwy2Zp/GVuZqNmHyg332IhS7MmcBxikX1qGHPOivXEVc4Vs6C
	V3GCJtvrbudrWbZOSnCKWnQBjI9pVvI3WIGOQA4Zjb8K3dCoJJGZcaFA9QAItJEQiq012J6ezXA
	VUV0aVao/dw+b6Uzonj0zhCa5AZTWa3rR/J7gmiM8JM896MkswuApBPp54MjEIbirXLiQ9iRRe+
	O/jc+sqLSFTd4gtp5er3K4AJ5hzMLB7SWO0fFO1D1MnchynErzxXSsFM3lXU6sLTLBKENyYOOH9
	FvrOhoj8oGpCwNADsUpvChZIN5ie2xXRLEZYE2XwADlAKSSddbGXnJJOXtr7Ir0+WAFh1B+XTJn
	zgfuutB5EdaBdLlzbL/PD9TBU97in3iqxRhc0wmdwyv/iESm7htfxfAHgOiYRNVqTZ3xDAu9LL2
	6r/GCubcZEHdjHgS2PigNm9F/+TcK/vI4IbyQZjdV3KFFTsZHuJwErarJIKZ1AntKsmnyosd7a2
	BUpTLb9N+ME27AVJd0gQ/olaRA69evJoJZR+KyUmlgvu3GUu3Kk8Q+4f1GETdGIyOKyAKay3RHi
	q6tfajDATc4ktfIfvMbDkCYU=
X-Received: by 2002:a05:600c:3ba0:b0:4bc:696:ee68 with SMTP id 5b1f17b1804b1-4bc279f8cfdmr72004465e9.7.1797005008817;
        Fri, 11 Dec 2026 08:03:28 -0800 (PST)
Message-ID: <44bd9736-eb45-42ae-a69d-8dbdc88cf142@gmail.com>
Date: Fri, 11 Dec 2026 17:03:27 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 10/42] xen/riscv: leave the h/w source of an IRQ routed
 to a guest inactive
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
 <246887fb9762b1897dd81504f891fce84bef5f16.1794562488.git.oleksii.kurochko@gmail.com>
 <1796659282.8631fc262581453bbf619ec5b2062170.1a2513d02440001970@vates.tech>
Content-Language: en-US
From: Oleksii Kurochko <oleksii.kurochko@gmail.com>
In-Reply-To: <1796659282.8631fc262581453bbf619ec5b2062170.1a2513d02440001970@vates.tech>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-purgate-ID: tlsNG-720697/1797005009-3379D6C6-E3BC275E/0/0
X-purgate-type: clean
X-purgate-size: 6674
X-Spam-Status: No, score=-14.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/7/26 5:01 PM, Baptiste Le Duc wrote:
>> intc_route_irq_to_guest() has set the h/w IRQ to the trigger type given
>> by the host DT. A guest configures its h/w sources itself, though:
>> vAPLIC passes the guest's writes to their sourcecfg[] through to the h/w
>> registers. So whatever Xen writes there at routing time gets
>> overwritten, and until then a source the guest hasn't configured yet
>> isn't in its reset state, Inactive.
>>
>> Put the h/w source into Inactive instead, by IRQ_TYPE_NONE. That also
>> covers an IRQ an earlier domain has left configured, as nothing resets
>> the h/w source when the IRQ is released. desc->arch.type stays as it is,
>> and the guest learns the trigger type from its DT as before.
>>
> Nit: the reasoning is all there, but I think it would be easier to follow
> in the order things happen to the source. Something like:
> 
>      When Xen routes an IRQ to a guest, intc_route_irq_to_guest() sets
>      its h/w source to the trigger type given by the host DT. Yet, until
>      the guest configures the source, it should be in its reset state,
>      Inactive, so that no unexpected interrupt is raised. Actually, it
>      could happen because nothing resets the h/w source when an IRQ is
>      released, so it can still hold the stale state an earlier domain
>      left. The guest then configures the source itself, as vAPLIC passes
>      the guest's writes to sourcecfg[] through to the h/w, overwriting
>      what Xen wrote at routing time.
> 
>      Put the h/w source into Inactive at routing time instead, by
>      IRQ_TYPE_NONE. desc->arch.type stays as it is, and the guest learns
>      the trigger type from its DT as before.
> 

Agreed, I'll reorder the commit message along these lines.

> 
> Btw, why don't we also reset the h/w source when an IRQ is released?

Because we don't have real release cases what probably isn't the best 
option to leave as ->shutdown() of aplic_guest_irq_type is
a stub that hits BUG_ON("unimplemented"), so releasing such an IRQ, as
domain destruction does, brings the host down. And a ->shutdown() doing
nothing would leave the h/w source as the guest left it: active,
possibly enabled, and with target[] still naming the guest interrupt
file of one of the former owner's vCPUs. Once that file is given to a
vCPU of another domain, an interrupt still raised by the line would be
delivered there. Making the source inactive on release closes that, and
it also clears ie and ip, which are read-only zero for an inactive
source. I'll add a separate patch in v5 which makes ->shutdown() of
aplic_guest_irq_type do that:

ok@fedora:/run/media/ok/blue_disk/work/xen$ git show e89f4a04140c
commit e89f4a04140c5a04cd0438cc507b6c18b84c4822
Author: Oleksii Kurochko <oleksii.kurochko@gmail.com>
Date:   Fri Dec 11 16:49:16 2026 +0100

     xen/riscv: leave the h/w source of an IRQ released by a guest inactive

     When the last action of an IRQ routed to a guest goes away,
     release_guest_irq() calls ->shutdown() of aplic_guest_irq_type. That is
     a stub hitting BUG_ON("unimplemented"), so destroying a domain an IRQ
     is routed to brings the host down.

     A ->shutdown() doing nothing wouldn't be right either: the h/w source
     would stay as the guest has configured it, active, possibly enabled,
     and with target[] naming the guest interrupt file of one of the guest's
     vCPUs. Once that file is given to a vCPU of another domain, an
     interrupt still signalled on the line would be delivered to it.

     Implement ->shutdown() by putting the h/w source into Inactive, its
     reset state, by IRQ_TYPE_NONE, as intc_route_irq_to_guest() does when
     the IRQ is routed. An inactive source sends no MSI, and its enable and
     pending bits are read-only zero. desc->arch.type stays as it is.

     Signed-off-by: Oleksii Kurochko <oleksii.kurochko@gmail.com>
     ---
     Changes in v5:
      - New patch.
     ---

diff --git a/xen/arch/riscv/aplic.c b/xen/arch/riscv/aplic.c
index 3b90f0a4fba7..ca2e1c424af8 100644
--- a/xen/arch/riscv/aplic.c
+++ b/xen/arch/riscv/aplic.c
@@ -464,9 +464,18 @@ static unsigned int cf_check 
aplic_guest_irq_startup(struct irq_desc *desc)
  }

  /*
- * Shared by ->shutdown(), ->enable(), ->disable() and ->end(), which have
- * no state.
+ * Put the h/w source back into its reset state, Inactive, so that 
nothing of
+ * the guest's configuration of it is left for whoever gets the IRQ 
next: an
+ * active source could still send MSIs to the guest interrupt file target[]
+ * names, which may by then belong to a vCPU of another domain. An inactive
+ * source has its enable and pending bits read-only zero.
   */
+static void cf_check aplic_guest_irq_shutdown(struct irq_desc *desc)
+{
+    aplic_set_irq_type(desc, IRQ_TYPE_NONE);
+}
+
+/* Shared by ->enable(), ->disable() and ->end(), which have no state. */
  static void cf_check aplic_guest_irq_stub(struct irq_desc *desc)
  {
      BUG_ON("unimplemented");
@@ -481,7 +490,7 @@ static void cf_check 
aplic_guest_set_irq_affinity(struct irq_desc *desc,
  static const hw_irq_controller aplic_guest_irq_type = {
      .typename     = "aplic-guest",
      .startup      = aplic_guest_irq_startup,
-    .shutdown     = aplic_guest_irq_stub,
+    .shutdown     = aplic_guest_irq_shutdown,
      .enable       = aplic_guest_irq_stub,
      .disable      = aplic_guest_irq_stub,
      .end          = aplic_guest_irq_stub,

Does it look okay to you?

> 
>> [ ... 24 lines skipped ... ]
>> @@ -95,7 +95,7 @@ int intc_route_irq_to_guest(const struct domain *d, unsigned int virq,
>>       desc->handler = intc_hw_ops->guest_irq_type;
>>       desc->status |= IRQ_GUEST;
>>   
>> -    intc_set_irq_type(desc, desc->arch.type);
>> +    intc_set_irq_type(desc, IRQ_TYPE_NONE);
> 
> Nit: just a small remark, this goes to aplic_set_irq_type() which does a h/w
> write with APLIC_SOURCECFG_SM_INACTIVE into a aplic's sourcecfg
> register. Therefore, as mentionned earlier, target[] becomes UNSPECIFIED
> so the we should write target[] again when guest will try to configure the APLIC.
> (see my comment on patch 9 about vaplic's sourcecfg[] write).
> 

This is already handled by vAPLIC: when a guest write to sourcecfg[]
leaves a h/w source active, vaplic_sourcecfg_write() rewrites the h/w
target[] from the guest's copy (that's the change done for your comment
on patch 9). And as this patch comes before the vAPLIC emulation, there
is no point where a guest could activate the source without it.

Thanks.

~ Oleksii

