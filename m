Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8939E606A33C
	for <xen-devel@archiver.kernel.org>; Tue, 22 Dec 2026 11:31:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o2EK4Ctt
Received: from list by lists.xenproject.org with outflank-mailman.1544987.1720125 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfy5S-0000iw-5E; Tue, 22 Dec 2026 11:31:22 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1544987.1720125; Tue, 22 Dec 2026 11:31:22 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfy5S-0000io-1U; Tue, 22 Dec 2026 11:31:22 +0000
Received: by outflank-mailman (input) for mailman id 1544987;
 Tue, 22 Dec 2026 11:31:21 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <oleksii.kurochko@gmail.com>) id 1xfy5R-0000ii-3B
 for xen-devel@lists.xenproject.org; Tue, 22 Dec 2026 11:31:21 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xfy5Q-006xWh-GO
 for xen-devel@lists.xenproject.org; Tue, 22 Dec 2026 12:31:20 +0100
Received: from [10.42.69.6] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b2a5f86-2eae-0a2a0a5409dd-0a2a4506c854-6
 for <xen-devel@lists.xenproject.org>; Tue, 22 Dec 2026 12:31:20 +0100
Received: from [209.85.221.49] (helo=mail-wr1-f49.google.com)
 by tlsNG-16d1c6.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b2a5f88-195a-0a2a45060019-d155dd31d4c5-3
 for <xen-devel@lists.xenproject.org>; Tue, 22 Dec 2026 12:31:20 +0100
Received: by mail-wr1-f49.google.com with SMTP id
 ffacd0b85a97d-4efa36da9ccso412496f8f.0
 for <xen-devel@lists.xenproject.org>; Tue, 22 Dec 2026 03:31:20 -0800 (PST)
Received: from [192.168.1.6] (user-109-243-65-71.play-internet.pl.
 [109.243.65.71]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f0a61d2a20sm2880850f8f.7.2026.12.22.03.31.18
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 22 Dec 2026 03:31:19 -0800 (PST)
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
        d=gmail.com; s=20260707; t=1797939080; x=1798543880; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=q8gAceX1Tyq7AhJfJEtbm0WfvdUHcDaxL9EcTKVX2ck=;
        b=o2EK4Ctt/uHURQwODQAVvcxv3DFpDFgVaKA4YMsy9ntoOem1b+gwJiBbZjuj4wGVOb
         5m1s7KFAMZsb48/MdllanBdxIxycNTXvNqdRG62MRDS5fnBQO/3RzXj8BlDkzl8wuCdL
         A+f5/raiBooPUi9UxPfrzKCcEDMSjYG38PJgBE3vkGaAjmi6Mu87ef3ksFEzCyfwIr41
         EyOhSuwoVcj/elAL2qwB/kpurCux9ykhE3Ukf08sZ3JLwRdUfjKDMxuH0ScqzL8aOyEK
         e5NX2TUlg7xrDTbNl5c/dm0d6BIvJcbMEV4TTL+RBhcNBJwrQlRj0yJtZqwxgdKXLsuz
         MbUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797939080; x=1798543880;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=q8gAceX1Tyq7AhJfJEtbm0WfvdUHcDaxL9EcTKVX2ck=;
        b=ruLypr3qdci8wFkelljFmRZeBzOikxgOyDkfYoDq0HOvQZkGcjSgsrERkCb8HJVp85
         /kyEmO9rIZxHAo2aeQue10YVF3IspbS8ZC/dQ7hwEY2CdjVCkoLS5n/cIIALuTNNxfPG
         4TLtVqvXkxRY3rEzIhVd8v7kehW1lRxxPC5yje2hTEJ15iA2bMr+zKweu2aEYwESjdiy
         ALcvMQ9oEHKcdQH4PFPEDgRwOlmMQms+o7Ks+awfcc6VCoQXcgCDD3ZTEmPGrHI9vQVl
         rDA2p05jhVPAqif6FutosmA5uJD7CRAb4etgPqaDHE+qTioF6unnjwlZwwyNKcmj8R0l
         dTsw==
X-Forwarded-Encrypted: i=1; AL+hErHaKgH5MonD5M8IGShT0aV/N7JUZccXUHZCMsT2W8lxdj8CUwAQ5pkSI8dc7OzDoRMcvYbz6mHHOrs=@lists.xenproject.org
X-Gm-Message-State: AB4q+uFz6zpiFLofco5K0hGPRrnArOH3+hGj+gNRs4X7tKGax4iPUG/2
	RnIJYalfFsi3RzY2wH3Tx6xbnH5hq2XjfDyaPyzTENv/zdo3EaiEYyBf
X-Gm-Gg: AZFdTZdwiwWTmSr3pRbyj6U/aR/YqZqj7xwqIDVl+urxFuLvA0Etj2meGG5/JkeSVf/
	O6w5NRrHUusUK33JIpkoXZLQyDe0soN8eDgBqULUhKq4gMxg0V+LVpHsFs+MmqOrJ25T9P0E5Ei
	c9PUuqNp//3SECB+ZAN8lOh7J6nlRY2Dc7yhTwwoyCzEGfA+ZRB7VUihv9uRURjY2hRExo81VZE
	b7VYP2JDHlPgREZ53NAcFgdNVzSUzGxTHGKdOw3fXr1IYvIWTnEm+Uyuj50n/1T5h+bgOnjDiXj
	dMpLrPE/URt0ikqThtD95CfCVakOGb+VzxYLccsqLuEcFY+XKMicJrmKxkDJ05GOf6jSiQXr05D
	owYn8V/o9skaRvzQZyyrZUjXFli+tpUtmzpipiwd4QMGEYwokQ9VA+Hwc2QxG/Ar/SNGU+kyEaO
	kaH3j2ZUNsT7wwK/fnrhSvSDCSvzeU1SVJinmdNBGlXLIFOQfADuNs9LvIsh2T+Z14fXR9YodZF
	uPxFUikC+9UBmQmtge7Kl+gNjT7qOiOk8BvqyRs6YTrr3eZ6bmU7nX8TkWRuoZytIkfN37qcA8f
	LUFHTWOYlTL/xyb5XbJgDnHb4fjq7JSR1lkF2d+RN7Z9CV2A11hCHxCyxLn6JoNF74T1AXJNCyK
	Oe8jdFlP5JOJemjltwWgK2Eo=
X-Received: by 2002:a05:6000:41de:b0:4a8:a1fe:ea94 with SMTP id ffacd0b85a97d-4effb7b554dmr3778236f8f.3.1797939079554;
        Tue, 22 Dec 2026 03:31:19 -0800 (PST)
Message-ID: <6a0fca8b-652a-4756-aae1-a8835eef5a6e@gmail.com>
Date: Tue, 22 Dec 2026 12:31:17 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 19/42] xen/riscv: add guest memory read helper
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
 <3fceebfe7b50e267c57d8c2af9fe75e9e9ef3146.1794562488.git.oleksii.kurochko@gmail.com>
 <35e50354-3e2c-482e-9e46-4cc81b462e20@aol.com>
Content-Language: en-US
From: Oleksii Kurochko <oleksii.kurochko@gmail.com>
In-Reply-To: <35e50354-3e2c-482e-9e46-4cc81b462e20@aol.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-purgate-ID: tlsNG-16d1c6/1797939080-F440377B-44D1BDE3/0/0
X-purgate-type: clean
X-purgate-size: 6365
X-Spam-Status: No, score=-9.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/21/26 11:19 AM, Jan Beulich wrote:
> On 13.11.2026 16:48, Oleksii Kurochko wrote:
>> @@ -114,3 +115,70 @@ unsigned long copy_to_guest_phys(struct domain *d, paddr_t gpa, void *buf,
>>       return copy_guest(buf, gpa, len, GPA_INFO(d),
>>                         COPY_to_guest | COPY_gpa);
>>   }
>> +
>> +unsigned long read_guest(unsigned long guest_addr, bool read_insn,
>> +                         struct trap_info *trap)
>> +{
>> +    /*
>> +     * Poison the result: if the very first access faults, the fixup skips
>> +     * over the loads without writing it. Callers must check trap->scause.
>> +     */
>> +    unsigned long val = ~0UL, tmp;
>> +
>> +    /*
>> +     * hlv/hlvx use hstatus.SPVP for the privilege of the access, and the
>> +     * live vsatp/hgatp for the translation. Xen never installs a value of
>> +     * its own in hstatus (it is only saved on trap entry and restored
>> +     * before sret) and it doesn't reschedule before returning to the
>> +     * guest, so all three still belong to the vCPU which trapped.
>> +     */
>> +    if ( read_insn )
>> +    {
>> +        asm volatile ( "\n"
>> +            "1: hlvx.hu %[val], (%[addr])\n"
>> +            ASM_EXTABLE_TRAP_INFO(1b, 3f, %[ti])
>> +            /*
>> +             * bits[1:0] != 0b11: 16-bit (compressed) instruction, nothing
>> +             * more to read.
>> +             */
>> +            "   andi %[tmp], %[val], 3\n"
>> +            "   addi %[tmp], %[tmp], -3\n"
>> +            "   bnez %[tmp], 3f\n"
>> +            "   addi %[addr], %[addr], 2\n"
>> +            "\n"
> 
> Might this logic not better be left to the compiler, avoiding open-coding of
> some macros you have (I think)?
> 
>> +            "2: hlvx.hu %[tmp], (%[addr])\n"
>> +            ASM_EXTABLE_TRAP_INFO(2b, 3f, %[ti])
>> +            "   slli %[tmp], %[tmp], 16\n"
>> +            "   or %[val], %[val], %[tmp]\n"
> 
> Same for this part perhaps.

Indeed, only the loads themselves need to be in asm(), for their
exception table entries. I'll split out read_guest_insn_parcel(),
doing a single hlvx.hu, and check for a compressed encoding with
INSN_IS_16BIT() and combine the two parcels in C. Something like:

--- a/xen/arch/riscv/guestcopy.c
+++ b/xen/arch/riscv/guestcopy.c
@@ -116,6 +116,25 @@ unsigned long copy_to_guest_phys(struct domain *d, 
paddr_t gpa, void *buf,
                        COPY_to_guest | COPY_gpa);
  }

+/*
+ * Read the 16-bit instruction parcel at @addr with hlvx.hu. On a fault,
+ * @trap is filled in and ~0 is returned.
+ */
+static unsigned long read_guest_insn_parcel(unsigned long addr,
+                                            struct trap_info *trap)
+{
+    unsigned long val = ~0UL;
+
+    asm volatile ( "\n"
+        "1: hlvx.hu %[val], (%[addr])\n"
+        "2:\n"
+        ASM_EXTABLE_TRAP_INFO(1b, 2b, %[ti])
+        : [val] "+&r" (val), "+m" (*trap)
+        : [addr] "r" (addr), [ti] "r" (trap) );
+
+    return val;
+}
+
  unsigned long read_guest(unsigned long guest_addr, bool read_insn,
                           struct trap_info *trap)
  {
@@ -123,7 +142,7 @@ unsigned long read_guest(unsigned long guest_addr, 
bool read_insn,
       * Poison the result: if the very first access faults, the fixup skips
       * over the loads without writing it. Callers must check trap->scause.
       */
-    unsigned long val = ~0UL, tmp;
+    unsigned long val = ~0UL;

      /*
       * hlv/hlvx use hstatus.SPVP for the privilege of the access, and the
@@ -134,26 +153,10 @@ unsigned long read_guest(unsigned long guest_addr, 
bool read_insn,
       */
      if ( read_insn )
      {
-        asm volatile ( "\n"
-            "1: hlvx.hu %[val], (%[addr])\n"
-            ASM_EXTABLE_TRAP_INFO(1b, 3f, %[ti])
-            /*
-             * bits[1:0] != 0b11: 16-bit (compressed) instruction, nothing
-             * more to read.
-             */
-            "   andi %[tmp], %[val], 3\n"
-            "   addi %[tmp], %[tmp], -3\n"
-            "   bnez %[tmp], 3f\n"
-            "   addi %[addr], %[addr], 2\n"
-            "\n"
-            "2: hlvx.hu %[tmp], (%[addr])\n"
-            ASM_EXTABLE_TRAP_INFO(2b, 3f, %[ti])
-            "   slli %[tmp], %[tmp], 16\n"
-            "   or %[val], %[val], %[tmp]\n"
-            "3:\n"
-        : [val] "+&r" (val), [tmp] "=&r" (tmp), [addr] "+&r" (guest_addr),
-          "+m" (*trap)
-        : [ti] "r" (trap) );
+        val = read_guest_insn_parcel(guest_addr, trap);
+
+        if ( !trap->scause && !INSN_IS_16BIT(val) )
+            val |= read_guest_insn_parcel(guest_addr + 2, trap) << 16;




>> +            "3:\n"
>> +        : [val] "+&r" (val), [tmp] "=&r" (tmp), [addr] "+&r" (guest_addr),
>> +          "+m" (*trap)
>> +        : [ti] "r" (trap) );
>> +
>> +        /*
>> +         * Although HLVX instructions' explicit memory accesses require execute
>> +         * permissions, they still raise the same exceptions as other load
>> +         * instructions, rather than raising fetch exceptions instead.
>> +         */
>> +        if ( trap->scause == CAUSE_LOAD_PAGE_FAULT )
>> +            trap->scause = CAUSE_FETCH_PAGE_FAULT;
>> +    }
>> +    else
>> +    {
>> +        asm volatile ( "\n"
>> +            "1: "
>> +#if defined(CONFIG_RISCV_64)
>> +            "hlv.d %[val], (%[addr])\n"
>> +#elif defined(CONFIG_RISCV_32)
>> +            "hlv.w %[val], (%[addr])\n"
>> +#else
>> +# error "unsupported RISC-V variant: no hlv for a machine word"
>> +#endif
>> +            "2:\n"
>> +            ASM_EXTABLE_TRAP_INFO(1b, 2b, %[ti])
>> +        : [val] "+&r" (val), "+m" (*trap)
>> +        : [addr] "r" (guest_addr), [ti] "r" (trap) );
>> +    }
> 
> How come you always read full (hypervisor) xlen quantities? For insn fetch
> you don't need a size passed in, but can you really get away without size
> for reads (and later also writes)?

There's no user of the data path: the only caller fetches an
instruction. I'll drop it, together with @read_insn, and rename the
function to read_guest_insn(). A data read (or write) indeed needs a
size, and the guest's XLEN rather than Xen's, so it's better introduced,
with both, by whichever patch first needs it.

Thanks.

~ Oleksii

