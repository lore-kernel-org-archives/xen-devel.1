Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9A83606A320
	for <xen-devel@archiver.kernel.org>; Mon, 30 Nov 2026 13:14:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cortex-media.de header.i=@cortex-media.de header.a=rsa-sha256 header.s=20250930 header.b=CtPRxQ7c
Received: from list by lists.xenproject.org with outflank-mailman.1507635.1700673 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xY1Cl-0000Rb-D6; Mon, 30 Nov 2026 13:14:03 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1507635.1700673; Mon, 30 Nov 2026 13:14:03 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xY1Cl-0000RU-AY; Mon, 30 Nov 2026 13:14:03 +0000
Received: by outflank-mailman (input) for mailman id 1507635;
 Mon, 30 Nov 2026 13:14:02 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <pd@cortex-media.de>) id 1xY1Cj-0000RN-LZ
 for xen-devel@lists.xen.org; Mon, 30 Nov 2026 13:14:02 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xY1Ci-005cjt-NF
 for xen-devel@lists.xen.org; Mon, 30 Nov 2026 14:14:00 +0100
Received: from [10.42.69.1] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <pd@cortex-media.de>)
 id 6b0d7680-bab6-0a2a0a5309dd-0a2a450182bc-44
 for <xen-devel@lists.xen.org>; Mon, 30 Nov 2026 14:14:00 +0100
Received: from [136.243.217.222] (helo=mail.cortex-media.de)
 by tlsNG-d62444.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <pd@cortex-media.de>)
 id 6b0d7698-5bcc-0a2a45010019-88f3d9deeb66-3
 for <xen-devel@lists.xen.org>; Mon, 30 Nov 2026 14:14:00 +0100
Received: by mail.cortex-media.de (Postfix) id B8A9138C040;
 Mon, 30 Nov 2026 14:13:59 +0100 (CET)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=20250930 header.d=cortex-media.de header.i="@cortex-media.de" header.h="Date:Subject:To:Cc:References:From:In-Reply-To"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=cortex-media.de;
	s=20250930; t=1796044440;
	bh=rt9jQSFJeETRs+pSMlZGKxJnkwyiJ0+OYfS+j95RL8c=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=CtPRxQ7cMDuMgSkIcl98/Bykov03MMY5kRhaXi1G0WcfAoibO5NCmRemzXRifj6sW
	 /CTlImxNHwCwE7X8zUQyFKlJxD2nC+VLLsGbkee4dV+676d0Q3ltqJpbZeSkOKK+Eh
	 727x/lrzfY+9lGmI9eUGVt4fIgHEW3vPk8pJltK3w26l4+qH37yM5sPb5ytMLmKxe3
	 GlCDAy85co/U7C3XfUAFlDLXuVy7aVeAlm+0z/x8qIlk1196JkND6TO8i/urASEHMo
	 1Se76qX92ZK0Vdp6f+N0E6A9DV3XIUUlyOsUjknaiCK9+/xtdzrJeKs2VTFXt8K04P
	 Z6QPDjCZ8vs+A==
Message-ID: <f6e06278-f447-4a12-a073-b7db477c2cd6@cortex-media.de>
Date: Mon, 30 Nov 2026 14:13:59 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [BUG] Xen BUG at mce_amd.c:100 (mc_ec2type) on Zen 3; host left
 wedged, no reboot
To: Andrew Cooper <andrew.cooper3@citrix.com>, Jan Beulich <jbeulich@suse.com>
Cc: =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>,
 Teddy Astie <teddy.astie@vates.tech>, Jason Andryuk <jason.andryuk@amd.com>,
 Soham Dandapat <soham.dandapat@amd.com>, xen-devel@lists.xen.org
References: <b9a98b3b-d11e-4463-ac80-4145ca991925@cortex-media.de>
 <e32a3056-c025-4d89-a494-ad7e8b6e2580@citrix.com>
 <b35c6a2f-753c-4691-aa9f-f67f2f7f37ef@cortex-media.de>
 <eff24ce3-bb48-4d2b-993c-65974d3af00e@cortex-media.de>
 <ad48ac1c-176d-407f-87e1-ae303e8eb195@suse.com>
 <8138ed44-727f-45bc-9673-9684e922595b@cortex-media.de>
 <ecfac9d0-eb72-4bb4-8aab-879cfa5dffd9@suse.com>
 <2a44faa9-9a9f-4681-84d6-8267acbec9b0@cortex-media.de>
 <a1785adc-93e9-42dc-a3cb-9e8edf00289c@suse.com>
 <d39dd9e5-b58c-4504-b559-cc449a8f7f87@cortex-media.de>
 <0d3f95a2-6eb7-47d1-9910-bee2a048af22@suse.com>
 <044602ca-3665-47c9-b250-b1f19cb0b2bc@cortex-media.de>
 <a519d8af-262e-4630-afc0-e04bfbc8e5e6@suse.com>
 <cf2cb273-0dbc-4a21-8d86-73c6c4261e2c@cortex-media.de>
 <8d1b403f-bdd5-42b6-93a9-b6fdd8494428@cortex-media.de>
 <8bc97eec-8ae3-4d7f-b603-b7ed43f12960@suse.com>
 <db05687e-ccb4-499d-8ab4-11fca50d7b57@citrix.com>
From: Peter Deggendorfer <pd@cortex-media.de>
In-Reply-To: <db05687e-ccb4-499d-8ab4-11fca50d7b57@citrix.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-d62444/1796044440-BD2EC5FD-E9394421/0/0
X-purgate-type: clean
X-purgate-size: 16293
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Am 30.11.2026 um 13:41 schrieb Andrew Cooper:
> On 30/11/2026 12:30 pm, Jan Beulich wrote:
>> On 30.11.2026 13:09, Peter Deggendorfer wrote:
>>> Am 30.11.2026 um 13:00 schrieb Peter Deggendorfer:
>>>> Am 16.11.2026 um 16:41 schrieb Jan Beulich:
>>>>> On 13.11.2026 08:08, Peter Deggendorfer wrote:
>>>>>> Am 11.11.2026 um 08:41 schrieb Jan Beulich:
>>>>>>> On 10.11.2026 10:59, Peter Deggendorfer wrote:
>>>>>>>> Am 02.11.2026 um 13:54 schrieb Jan Beulich:
>>>>>>>>> On 31.10.2026 14:44, Peter Deggendorfer wrote:
>>>>>>>>>> As requested, I added a printk to mcheck_mca_logout(), and the
>>>>>>>>>> BUG() in
>>>>>>>>>> mc_ec2type() is still replaced. These are the only changes
>>>>>>>>>> against the
>>>>>>>>>> Debian package:
>>>>>>>>>>
>>>>>>>>>> --- a/xen/arch/x86/cpu/mcheck/mce_amd.c
>>>>>>>>>> +++ b/xen/arch/x86/cpu/mcheck/mce_amd.c
>>>>>>>>>> @@ -97,7 +97,7 @@
>>>>>>>>>>           if ( errorcode & MC_EC_TLB_TYPE )
>>>>>>>>>>               return MC_EC_TLB_TYPE;
>>>>>>>>>>           /* Unreached */
>>>>>>>>>> -    BUG();
>>>>>>>>>> +    printk(XENLOG_WARNING "MCE: unknown AMD error code %#x\n",
>>>>>>>>>> errorcode);
>>>>>>>>>>           return 0;
>>>>>>>>>>       }
>>>>>>>>>>
>>>>>>>>>> --- a/xen/arch/x86/cpu/mcheck/mce.c
>>>>>>>>>> +++ b/xen/arch/x86/cpu/mcheck/mce.c
>>>>>>>>>> @@ -304,3 +304,6 @@
>>>>>>>>>>               if ( !(status & MCi_STATUS_VAL) )
>>>>>>>>>>                   continue; /* this bank has no valid telemetry */
>>>>>>>>>>
>>>>>>>>>> +        if ( who == MCA_POLLER )
>>>>>>>>>> +            printk(XENLOG_WARNING "MCE: CPU%u bank %d status
>>>>>>>>>> %#"PRIx64"\n",
>>>>>>>>>> +                   smp_processor_id(), i, status);
>>>>>>>>>>
>>>>>>>>>>
>>>>>>>>>> We now have some data points:
>>>>>>>>>>
>>>>>>>>>> (XEN) [2026-10-27 13:42:10.588] MCE: CPU2 bank 23 status
>>>>>>>>>> 0x830824448b48ffff
>>>>>>>>>> (XEN) [2026-10-27 18:19:55.593] MCE: CPU2 bank 23 status
>>>>>>>>>> 0xffffffffffffffff
>>>>>>>>>> (XEN) [2026-10-27 22:11:10.596] MCE: CPU2 bank 17 status
>>>>>>>>>> 0xffff832036a40048
>>>>>>>>>> (XEN) [2026-10-27 22:11:10.596] MCE: unknown AMD error code 0x48
>>>>>>>>>> (XEN) [2026-10-28 00:33:55.597] MCE: CPU2 bank 10 status
>>>>>>>>>> 0xffff82d04022a8af
>>>>>>>>>> (XEN) [2026-10-28 05:26:40.599] MCE: CPU2 bank 17 status
>>>>>>>>>> 0xffff82d0402408e3
>>>>>>>>>> (XEN) [2026-10-29 23:17:25.618] MCE: CPU2 bank 17 status
>>>>>>>>>> 0xffff82d04022a8af
>>>>>>>>>> (XEN) [2026-10-30 03:25:10.622] MCE: CPU2 bank 23 status
>>>>>>>>>> 0xffffffffffffffff
>>>>>>>>>> (XEN) [2026-10-30 10:05:55.625] MCE: CPU2 bank 10 status
>>>>>>>>>> 0xffffffffffffffff
>>>>>>>>>> (XEN) [2026-10-31 00:58:10.625] MCE: CPU2 bank 17 status
>>>>>>>>>> 0xffff888100b872e8
>>>>>>>>>> (XEN) [2026-10-31 00:58:10.625] MCE: unknown AMD error code 0x72e8
>>>>>>>>>> (XEN) [2026-10-31 04:17:55.632] MCE: CPU2 bank 23 status
>>>>>>>>>> 0xffff831f00006000
>>>>>>>>>> (XEN) [2026-10-31 04:17:55.632] MCE: unknown AMD error code 0x6000
>>>>>>>>>>
>>>>>>>>>> Only 3 of these would have hit the BUG(); the others have UC
>>>>>>>>>> clear or
>>>>>>>>>> an error code that happens to contain a type bit.
>>>>>>>>>>
>>>>>>>>>> The values look like pointers rather than status registers:
>>>>>>>>>>
>>>>>>>>>>        ffff82d040......  Xen text/data -- the prefix of every RIP
>>>>>>>>>> in my
>>>>>>>>>>                          earlier panic dumps
>>>>>>>>>>        ffff831f........ / ffff8320........  same range as rsp in
>>>>>>>>>> those
>>>>>>>>>>                          dumps (e.g. ffff831fe6b3fc38,
>>>>>>>>>> ffff832036a87c38)
>>>>>>>>>>        ffff888100b872e8  dom0 Linux range?
>>>>>>>>> Plus the very first of the entries above is a pointer value
>>>>>>>>> rotated by 16 bits.
>>>>>>>>>
>>>>>>>>>> Two things that make me doubt these are real status values at all:
>>>>>>>>>> 0xffff82d04022a8af appears twice, 47 hours apart, for two different
>>>>>>>>>> banks (10 and 17). And all timestamps are congruent mod 15 seconds,
>>>>>>>>>> i.e. this is the poller hitting it on a small fraction of passes.
>>>>>>>>> There's no question that the values are garbage. We just need to
>>>>>>>>> find out why
>>>>>>>>> that is. As we have to explore all (remote) possibilities, first
>>>>>>>>> of all - you
>>>>>>>>> don't play any games involving the XEN_MC_msrinject hypercall, do
>>>>>>>>> you? For
>>>>>>>>> the immediate purpose here, and since ...
>>>>>>>> No, I never used XEN_MC_msrinject hypercall on this host; it's a
>>>>>>>> plain Debian trixie installation.
>>>>>>>>
>>>>>>>>
>>>>>>>>>> I don't know where the read goes wrong.
>>>>>>>>> ... I can't make sense of the behavior either, I'm inclined to
>>>>>>>>> suggest that
>>>>>>>>> you add this hunk to your debugging patch:
>>>>>>>>>
>>>>>>>>> --- a/xen/arch/x86/cpu/mcheck/mce.h
>>>>>>>>> +++ b/xen/arch/x86/cpu/mcheck/mce.h
>>>>>>>>> @@ -79,7 +79,6 @@
>>>>>>>>>      static inline uint64_t mca_rdmsr(unsigned int msr)
>>>>>>>>>      {
>>>>>>>>>          uint64_t val;
>>>>>>>>> -    if (intpose_lookup(smp_processor_id(), msr, &val) == NULL)
>>>>>>>>>              rdmsrl(msr, val);
>>>>>>>>>          return val;
>>>>>>>>>      }
>>>>>>> Can you please replace this by
>>>>>>>
>>>>>>> --- a/xen/arch/x86/cpu/mcheck/mce.h
>>>>>>> +++ b/xen/arch/x86/cpu/mcheck/mce.h
>>>>>>> @@ -79,8 +79,18 @@ extern bool intpose_inval(unsigned int c
>>>>>>>     static inline uint64_t mca_rdmsr(unsigned int msr)
>>>>>>>     {
>>>>>>>         uint64_t val;
>>>>>>> -    if (intpose_lookup(smp_processor_id(), msr, &val) == NULL)
>>>>>>> -        rdmsrl(msr, val);
>>>>>>> +
>>>>>>> +    if ( !intpose_lookup(smp_processor_id(), msr, &val) )
>>>>>>> +    {
>>>>>>> +        unsigned long lo = 0x555555555555UL, hi = 0xaaaaaaaaU;
>>>>>>> +
>>>>>>> +        asm volatile ( "rdmsr"
>>>>>>> +                       : "+a" (lo), "+d" (hi)
>>>>>>> +                       : "c" (msr) );
>>>>>>> +
>>>>>>> +        val = (hi << 32) | lo;
>>>>>>> +    }
>>>>>>> +
>>>>>>>         return val;
>>>>>>>     }
>>>>>> (XEN) [2026-11-12 17:31:32.982] MCE: CPU2 bank 10 status
>>>>>> 0xffff82d0402409a3
>>>>>> (XEN) [2026-11-12 17:31:32.982] MCE: CPU2 bank 10 -> 0
>>>>>> (XEN) [2026-11-12 20:37:02.988] MCE: CPU2 bank 23 status
>>>>>> 0xffff82d0402409a3
>>>>>> (XEN) [2026-11-12 20:37:02.988] MCE: CPU2 bank 23 -> 0
>>>>>> (XEN) [2026-11-13 05:18:02.990] MCE: CPU2 bank 10 status
>>>>>> 0xffff8315c0010000
>>>>>> (XEN) [2026-11-13 05:18:02.990] MCE: CPU2 bank 10 -> 0
>>>>>>
>>>>>> The sentinel values never show up; RAX/RDX do get overwritten, just not
>>>>>> with the MSR contents. Against this build's xen-syms.map,
>>>>>> 0xffff82d0402409a3 is softirq.c#__do_softirq+0x73.
>>>>> We've discussed this again among maintainers, and despite ...
>>>>>
>>>>>>>>>> /dev/mcelog records match the log lines one-to-one (same banks,
>>>>>>>>>> same order, all CPU 2), but carry status zero in every case. The
>>>>>>>>>> record's
>>>>>>>>>> status comes from the second read in mca_init_bank(), before
>>>>>>>>>> mcabank_clear(), so that second read returned 0.
>>>>>>>>> Based on this observation, another thing you may want to try is
>>>>>>>>> extend the
>>>>>>>>> existing hunk you have to
>>>>>>>>>
>>>>>>>>> --- a/xen/arch/x86/cpu/mcheck/mce.c
>>>>>>>>> +++ b/xen/arch/x86/cpu/mcheck/mce.c
>>>>>>>>> @@ -304,6 +304,17 @@
>>>>>>>>>               if ( !(status & MCi_STATUS_VAL) )
>>>>>>>>>                   continue; /* this bank has no valid telemetry */
>>>>>>>>>
>>>>>>>>> +        if ( who == MCA_POLLER )
>>>>>>>>> +        {
>>>>>>>>> +            printk("MCE: CPU%u bank %d status %#"PRIx64"\n",
>>>>>>>>> +                   smp_processor_id(), i, status);
>>>>>>>>> +            status = mca_rdmsr(MSR_IA32_MCx_STATUS(i));
>>>>>>>>> +            printk("MCE: CPU%u bank %d -> %#"PRIx64"\n",
>>>>>>>>> +                   smp_processor_id(), i, status);
>>>>>>>>> +            if ( !(status & MCi_STATUS_VAL) )
>>>>>>>>> +                continue;
>>>>>>>>> +        }
>>>>>>>>> +
>>>>>>>>>              /*
>>>>>>>>>               * For Intel Latest CPU CMCI/MCE Handler caller, we
>>>>>>>>> need to
>>>>>>>>>               * decide whether to clear bank by MCi_STATUS bit
>>>>>>>>> value such as
>>>>>>>>>
>>>>>>>> Since 2026-11-03 the host runs Xen 4.20.5-pre (Debian
>>>>>>>> 4.20.4+39-gf1e1321c87-0+deb13u1) with your two debugging hunks
>>>>>>>> (intpose_lookup() removed from mca_rdmsr(), re-read in the poller)
>>>>>>>> and
>>>>>>>> your "x86/MCE: reduce redundant code" series (both patches). In 7
>>>>>>>> days:
>>>>>>>>
>>>>>>>>
>>>>>>>> (XEN) [2026-11-03 13:54:50.378] MCE: CPU2 bank 25 status
>>>>>>>> 0x8000001fe67e1163
>>>>>>>> (XEN) [2026-11-03 13:54:50.378] MCE: CPU2 bank 25 -> 0
>>>>>>>> (XEN) [2026-11-03 14:52:20.360] MCE: CPU2 bank 7 status
>>>>>>>> 0x8000000080000000
>>>>>>>> (XEN) [2026-11-03 14:52:20.360] MCE: CPU2 bank 7 -> 0
>>>>>>>> (XEN) [2026-11-03 20:01:20.264] MCE: CPU2 bank 25 status
>>>>>>>> 0xffff82d04022a8ef
>>>>>>>> (XEN) [2026-11-03 20:01:20.264] MCE: CPU2 bank 25 -> 0
>>>>>>>> (XEN) [2026-11-05 14:31:19.276] MCE: CPU2 bank 25 status
>>>>>>>> 0x8000001fe67e1163
>>>>>>>> (XEN) [2026-11-05 14:31:19.276] MCE: CPU2 bank 25 -> 0
>>>>>>>> (XEN) [2026-11-06 11:27:18.812] MCE: CPU2 bank 24 status
>>>>>>>> 0xffff832036a754c0
>>>>>>>> (XEN) [2026-11-06 11:27:18.812] MCE: CPU2 bank 24 -> 0
>>>>>>>> (XEN) [2026-11-06 18:26:48.671] MCE: CPU2 bank 7 status
>>>>>>>> 0xffff831fe6b154c0
>>>>>>>> (XEN) [2026-11-06 18:26:48.671] MCE: CPU2 bank 7 -> 0
>>>>>>>> (XEN) [2026-11-07 06:31:48.345] MCE: CPU2 bank 16 status
>>>>>>>> 0xffff8313f11d2010
>>>>>>>> (XEN) [2026-11-07 06:31:48.345] MCE: CPU2 bank 16 -> 0
>>>>>>>> (XEN) [2026-11-07 09:41:48.243] MCE: CPU2 bank 16 status
>>>>>>>> 0xffffffffffffffff
>>>>>>>> (XEN) [2026-11-07 09:41:48.243] MCE: CPU2 bank 16 -> 0
>>>>>>>> (XEN) [2026-11-07 21:32:17.875] MCE: CPU2 bank 7 status
>>>>>>>> 0xffff83203a5ea2d0
>>>>>>>> (XEN) [2026-11-07 21:32:17.875] MCE: CPU2 bank 7 -> 0
>>>>>>>> (XEN) [2026-11-08 06:25:47.633] MCE: CPU2 bank 16 status
>>>>>>>> 0xffffffffffffffff
>>>>>>>> (XEN) [2026-11-08 06:25:47.633] MCE: CPU2 bank 16 -> 0
>>>>>>>> (XEN) [2026-11-08 15:11:17.390] MCE: CPU2 bank 16 status
>>>>>>>> 0xffff82d040588f80
>>>>>>>> (XEN) [2026-11-08 15:11:17.390] MCE: CPU2 bank 16 -> 0
>>>>>>>> (XEN) [2026-11-09 07:29:46.980] MCE: CPU2 bank 16 status
>>>>>>>> 0xffffffffffffffff
>>>>>>>> (XEN) [2026-11-09 07:29:46.980] MCE: CPU2 bank 16 -> 0
>>>>>>>> (XEN) [2026-11-09 10:49:46.880] MCE: CPU2 bank 7 status
>>>>>>>> 0xffffffffffffffff
>>>>>>>> (XEN) [2026-11-09 10:49:46.880] MCE: CPU2 bank 7 -> 0
>>>>>>>> (XEN) [2026-11-09 13:09:16.822] MCE: CPU2 bank 7 status
>>>>>>>> 0xffffffffffffffff
>>>>>>>> (XEN) [2026-11-09 13:09:16.822] MCE: CPU2 bank 7 -> 0
>>>>>>> ... this it almost looks as if the first RDMSR is "skipped"
>>>>>>> altogether. The
>>>>>>> changed debugging hunk might further confirm that, at which point I
>>>>>>> think
>>>>>>> we need to assume that there is some issue with the hardware here
>>>>>>> (which is
>>>>>>> already suggested by all instances being confined to CPU2).
>>>>>> So the first RDMSR isn't being skipped after all.
>>>>>>
>>>>>> Still puzzles me that the full hardware replacement in October changed
>>>>>> nothing, if this is CPU-specific.
>>>>> ... this being pretty much inexplicable (albeit aiui it's still only
>>>>> a single
>>>>> system where you observe this), we don't really see what else we can
>>>>> do on
>>>>> the software side. You may now want to talk to AMD.
>>>>>
>>>>> One further thought was raised for the software side, though: Did you
>>>>> ever
>>>>> run plain Linux (under comparable load) on this hardware? If not,
>>>>> could you
>>>>> maybe try to, to see whether similar artifacts appear there?
>>>> Thank you, Jan -- and thanks to the other maintainers for discussing
>>>> this. I really appreciate the time you've put into looking at it.
>>>>
>>>> Two updates:
>>>>
>>>> We have now upgraded a second host to 4.20 and see exactly the same
>>>> behaviour there: garbage values on the first read, 0 on the re-read,
>>>> CPU 2. So it is no longer a single system.
>>>>
>>>> While searching around, I found several reports that look closely
>>>> related, all on Zen 3:
>>>>
>>>> https://forum.proxmox.com/threads/184025/
>>>>    Ryzen 9 5950X, same cpuid (0x00a20f12), same mcgcap (0x11c),
>>>>    status values such as 0xffffffffffffffff and 0xffffffff980d9d10,
>>>>    with the kernel reporting "Bank 27 is reserved" / "Bank 18 is
>>>>    reserved".
>>>>
>>>> https://github.com/8do-abehn/lab/issues/435
>>>>    Three Ryzen 9 5900X hosts. Five events on five different banks, all
>>>>    reported as reserved, four of them carrying the identical status
>>>>    value 0xffffffff89c0b000, with Error Addr, IPID and Syndrome all
>>>>    zero.
>>>>
>>>> That last one matches what I saw with 0xffff82d04022a8af appearing for
>>>> two different banks. In all those cases Linux recognises the bank as
>>>> reserved and logs it; it doesn't act on it.
>>>>
>>>> On your question: we have run plain Debian on this hardware and never
>>>> saw any problems there.
>>>>
>>>> One practical question. Would you consider the re-read hunk acceptable
>>>> to keep running in production for now?
>> I wouldn't call doing so outright risky, but anything like this cannot
>> really be answered without first understanding what's going on. Which ...
>>
>>>> Peter
>>> Right after sending that, I came across a patch on linux-edac from
>>> 2026-11-07 that explains the mechanism:
>>>
>>>     [PATCH] x86/mce/amd: Don't poll unpopulated SMCA banks
>>> https://lore.kernel.org/linux-edac/20261107111211.578991-1-zakbrightonknight@gmail.com/
>> ... we're now a fair bit closer to. Albeit I still don't see why it would
>> only ever be CPU2 where this issue is seen. From the description there,
>> (at least) all secondary threads should exhibit the same behavior.

On your question why only CPU2 -- could it be that the Linux and Xen
numbering differ here? If I understand correctly, Linux counts all first
threads before the second threads, so the patch's "CPU 1 (APIC ID 2)"
would be core 1, first thread. Here, xenpm get-cpu-topology shows CPU2
as core 1 (CPU0/1 being core 0), and the /dev/mcelog records Xen
produced all carry apicid 2. So might this be the same single thread in
all reports, rather than a secondary one?

The patch author also says only CPU 0 has the shared banks, with banks
4 and 7-27 unpopulated elsewhere, but that only APIC ID 2 ever returned
junk ("No other CPU ever did in over 250 million reads") -- and he
doesn't know why either.


>> I can't find an erratum matching this description in the Revision
>> Guide.  But that doesn't mean much; AMD are rather slow at keeping their
>> docs up to date.
>>
>> It looks suspiciously like the STATUS regs are wired into a bus they
>> shouldn't be on.  There's clearly some other trigger seeing as it
>> started after an update.

On the trigger: the Xen 4.17 I ran before (Debian bookworm) didn't poll
any MCA bank at all because of the mca_allbanks issue (fixed by
532988dccc19), so the poller only started reading these banks with 4.20.
The Proxmox reports start with Linux 7.0; Linux reworked AMD polling in
6.19 (7cb735d7c0cb, "x86/mce: Unify AMD DFR handler with MCA Polling"),
though the Arch and Fedora threads linked from the patch may be older.


>> The fun part is that this is probably a vulnerability.  Your system,
>> Vermeer, supports encrypted VMs, and we're clearly getting instruction
>> stream contents amongst other things.

uh ...

