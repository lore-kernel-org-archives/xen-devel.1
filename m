Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 315FD606A32D
	for <xen-devel@archiver.kernel.org>; Fri, 18 Dec 2026 08:57:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eltHnsx1
Received: from list by lists.xenproject.org with outflank-mailman.1539684.1717833 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeTmU-0000Th-AX; Fri, 18 Dec 2026 08:57:38 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1539684.1717833; Fri, 18 Dec 2026 08:57:38 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeTmU-0000Ta-71; Fri, 18 Dec 2026 08:57:38 +0000
Received: by outflank-mailman (input) for mailman id 1539684;
 Fri, 18 Dec 2026 08:57:37 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <oleksii.kurochko@gmail.com>) id 1xeTmT-0000TU-0e
 for xen-devel@lists.xenproject.org; Fri, 18 Dec 2026 08:57:37 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xeTmS-0097xL-9k
 for xen-devel@lists.xenproject.org; Fri, 18 Dec 2026 09:57:36 +0100
Received: from [10.42.69.1] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b24f576-2eae-0a2a0a5409dd-0a2a4501aa4e-34
 for <xen-devel@lists.xenproject.org>; Fri, 18 Dec 2026 09:57:36 +0100
Received: from [209.85.128.46] (helo=mail-wm1-f46.google.com)
 by tlsNG-d62444.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b24f580-5bcc-0a2a45010019-d155802eac0e-3
 for <xen-devel@lists.xenproject.org>; Fri, 18 Dec 2026 09:57:36 +0100
Received: by mail-wm1-f46.google.com with SMTP id
 5b1f17b1804b1-4bd84544573so12949675e9.0
 for <xen-devel@lists.xenproject.org>; Fri, 18 Dec 2026 00:57:36 -0800 (PST)
Received: from [192.168.1.6] (user-109-243-65-71.play-internet.pl.
 [109.243.65.71]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bda4aecf5dsm32486245e9.5.2026.12.18.00.57.34
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 18 Dec 2026 00:57:35 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=20260707 header.d=gmail.com header.i="@gmail.com" header.h="Content-Transfer-Encoding:Content-Type:In-Reply-To:Content-Language:References:Cc:To:Subject:From:User-Agent:MIME-Version:Date:Message-ID"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797584255; x=1798189055; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=UNeKW265NFHNwiFAAf4RvdGwHcDRNgTVzK+wj+f/xeY=;
        b=eltHnsx1qRRXYlRkpWH/yqBiHmSjT2BbF9ph4cmBUGRrj/rTaDNlTuBE17zw4Jwvwh
         FIW3lKFiIf0zjy2uPZcQf79FJ2iGkmY7XIda8Zw3gQZhfxUIFIfVF0FijaFHNeZFJ58K
         bRZg/E/0pS8CYkPT6GQPgZuyBcsXfdO3MbYRj8sl8VCzU2oTxANDjWCKFGzxH9PMU2FB
         KuvvK4UZ4WXxSmhfMw5pCtH8Jw8uM6Oqphfw8gMxJTAoDvhF0Fmwr951GqZAoSYZk8Cw
         412DzKOINwnCY/rkYB5WvSlxDgCNsM3vZfb6a8WTRGw911pC0HaaSLyZPHnBW5OxRdS6
         8zGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797584255; x=1798189055;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UNeKW265NFHNwiFAAf4RvdGwHcDRNgTVzK+wj+f/xeY=;
        b=lo5o+aE5ltAqajW5WrzgmDiWC39FjREjdMUbW1TR/yDQ/JMelM7UmPG8cURXhxYDwq
         yq/ocT9snhBJN0tYisIoM9n8Hm0CBnD+sTtFo9xXb80tYoX7lfGCFQfUJMopCLNg7S7d
         lBe+QkxPNykAy1O5i7JI+99sDneXmg1tidKKwTdG+iIVcfCgmNKVhgXy9Pyg/RJ6e4lt
         vObtZkpm8wxqVhdQunGqHQru9X+RFU2alIVY4YIljTkfv+cUtbTUHNpcKqjBMkAlrwRn
         +Vfo/7+w00sAuapSlzGb+aDdjBuoc2dbMPIVnrquH4M2WZx/L2vzeOShmXRvyKfpEauO
         g2Xw==
X-Gm-Message-State: AB4q+uGa3YWmfi8CtLoPR6M+kH2iZB6bzrNB5CxUzFVtjKxu35JJi/jc
	AOJKtVfyVcJ+wJnfnMVwvqTwzAJUnMPRETgJ7LuEp+fMAyUGyLZvbR2j
X-Gm-Gg: AZFdTZevRVAYJpIa30JRZ5i4PSVtc/JfNO4MclQaUUM11sUHjVG8akbR7tGdzweeEBZ
	sqGKZwkuNYgTpDjw6Mk9/kNChwMJ867Q779epTuAbMRvKvQT0WW8NUtnn/t5e0u95YxKB06i/68
	s1CLwoZ0rtwzLh+dChux8kAXmrS+vLw+hBEUJ9YKHXBEGdUn9OZ6lNdeKs3Sj32wW/TgKzFJNaJ
	kH3qHWq2RbpyzAeiBZIn544ziw5ZcRqSf0lmYX1KXHVuG7s+E2vvOcICZeD0ATFxR14KKw0z55x
	T8bLbCZcwpIwTUXJl9n6cMXh5yrk80+F5anqMIVeiKwB4Y64dfgtz7vXDK+rlUOUddZ6VmGyc1x
	iT2EnHXYnrjHP0jxig4pVQVGgjiuTovCBGDl4KJv5x81JLy79wPvAsdTv99LVTPisYJH4kRRvYM
	RdCXz1Gd32O3ogjnCdOZ0h+HmZFpIF/ULDFnHM4dvVBY9u9HfZgyMiIT6ABLQ+4YJA+ztOP/Y0B
	tO6sjJ46wbJe0x5xwiLL3CCv4UFn6fXwkOm4PVdox/O/pyAvichhw5pPeiymOfTOGcG6IPbGe2r
	fGOnIe65THpTtpsmeSHuPaI9k5JOfZLdR0cEiIBtzw7pRUGFpeFHNv85oAQrfZYD6XD0klyx5Hw
	LjyMvhgfe5F071Jts49ln5hA+lwebbpSFbosFw+1F6Z6D
X-Received: by 2002:a05:600c:8012:b0:4a4:3a2d:15da with SMTP id 5b1f17b1804b1-4bd9e0bacb3mr83061885e9.15.1797584255479;
        Fri, 18 Dec 2026 00:57:35 -0800 (PST)
Message-ID: <d7726d1e-e0a3-4ae4-928c-6abbcb31451b@gmail.com>
Date: Fri, 18 Dec 2026 09:57:34 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Oleksii Kurochko <oleksii.kurochko@gmail.com>
Subject: Re: [PATCH v4 32/42] xen/riscv: remap interrupts to new IMSIC VS-file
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
 <cd42546d29e683f0aa0cab44f0ec5622f48075c0.1794562488.git.oleksii.kurochko@gmail.com>
 <1797523838.8631fc262581453bbf619ec5b2062170.1a284c514cc000b29b@vates.tech>
Content-Language: en-US
In-Reply-To: <1797523838.8631fc262581453bbf619ec5b2062170.1a284c514cc000b29b@vates.tech>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-purgate-ID: tlsNG-d62444/1797584256-4D3525FD-2E928A84/0/0
X-purgate-type: clean
X-purgate-size: 4232
X-Spam-Status: No, score=-14.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/17/26 5:10 PM, Baptiste Le Duc wrote:
>> [ ... 191 lines skipped ... ]
>> +    /* Zero-out, map and start to use the new IMSIC VS-file */
>> +    vsfile_data.hgei = imsic_vsfile_acquire(v);
>> +    if ( !vsfile_data.hgei )
> 
> Based on imsic_vsfile_acquire(), the domain gets crashed
> (domain_crash()) if this branch is taken. However, hstatus.VGEIN still
> holds the old file's number, let's say N, which may not have been
> properly released.
> 
> domain_crash() just marks the vCPU as crashed but, as we don't have a
> toolstack yet, we re-enter the guest, and as hstatus targets the pCPU we
> are running on, it targets interrupt file N of the new pCPU, which could
> be the file of another domain. Therefore, to avoid that, we might want
> to set VGEIN to a safe value like 0 to target Xen's own file, which is
> harmless.
> 
> Another option would be to make sure a crashed vCPU can't re-enter the
> guest, with a panic() in imsic_vsfile_acquire() instead of
> domain_crash().

You're right that nothing stops the vCPU from re-entering the guest
right now: domain_crash() returns and only pauses the vCPUs with
vcpu_pause_nosync(), so the current one is descheduled only once
SCHEDULE_SOFTIRQ is processed, which check_for_pcpu_work() doesn't do
yet.

Two things limit this in practice. First, the path can't be reached at
this point: only CPU0 is brought up, so a vCPU's file never needs to be
moved and imsic_vsfile_move() isn't called. Second, I have a patch
which makes check_for_pcpu_work() process pending softirqs after
vintc_enter_guest(), so that a vCPU whose domain got crashed there is
descheduled instead of entering the guest:
  
https://gitlab.com/xen-project/people/olkur/xen/-/commit/28f52451b8cc5f95b013aa2fb183885b0281c408
I plan to send it after this series, together with the rest of what's
needed to actually pass control to a guest.

Still, I agree it's better not to depend on that, so in v5 I'll clear
hstatus.VGEIN when no new file could be taken:

      /* Zero-out, map and start to use the new IMSIC VS-file */
      vsfile_data.hgei = imsic_vsfile_acquire(v);
      if ( !vsfile_data.hgei )
+    {
+        imsic_vsfile_set_vgein(v, 0);
          return;
+    }

panic() would be too much: running out of guest interrupt files on a
pCPU is a resource shortage, not a reason to take the whole host down.

I'll add the following to the commit message:

   Should no new file be taken, clear hstatus.VGEIN: the domain is
   crashed, but the vCPU may still enter the guest, as nothing processes
   softirqs on its way back to the guest yet, and the id of the old file
   would name a file of the new pCPU's IMSIC.

and below the "---":

   Once check_for_pcpu_work() processes pending softirqs after
   vintc_enter_guest(), as done by "xen/riscv: drain pending softirqs
   before returning to a guest" [1], a vCPU whose domain was crashed
   there is descheduled instead of entering the guest.

   [1] 
https://gitlab.com/xen-project/people/olkur/xen/-/commit/28f52451b8cc5f95b013aa2fb183885b0281c408

What do you think?

> 
>> [ ... 25 lines skipped ... ]
>>   /*
>>    * Make the h/w guest interrupt file of @v belong to the pCPU @v runs on.
>>    *
>> @@ -1101,9 +1188,17 @@ static bool imsic_vsfile_needs_move(const struct vcpu *v)
>>   void imsic_migrate_vcpu(struct vcpu *v)
>>   {
>>       ASSERT(v == current);
>> +    ASSERT(!local_irq_is_enabled());
> 
> Nit: it could be worth explaining in the docstring why this precondition
> exists, as it is not trivial as far as I'm concerned.
> 

imsic_migrate_vcpu() is called on the way back to the guest, which runs
with IRQs disabled from the trap until sret, while the move needs them
enabled for the IPIs it sends; see the comment above
local_irq_enable(). I'll say in the comment above the function that it
is called with IRQs disabled in v5, something like:

- * Has to be called by @v itself (see the ASSERT() below), right before it
- * enters the guest. ...
+ * Has to be called by @v itself, right before it enters the guest, hence
+ * with IRQs disabled (see the ASSERT()s below). ...

Thanks for the comments!

~ Oleksii


