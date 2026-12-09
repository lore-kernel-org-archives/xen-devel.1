Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07909606A31D
	for <xen-devel@archiver.kernel.org>; Wed,  9 Dec 2026 07:16:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=fYuTewyW
Received: from list by lists.xenproject.org with outflank-mailman.1519002.1707507 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbBu1-0003E1-9E; Wed, 09 Dec 2026 07:15:49 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1519002.1707507; Wed, 09 Dec 2026 07:15:49 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbBu1-0003Dt-4H; Wed, 09 Dec 2026 07:15:49 +0000
Received: by outflank-mailman (input) for mailman id 1519002;
 Wed, 09 Dec 2026 07:15:47 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@suse.com>) id 1xbBty-0003Dn-UL
 for xen-devel@lists.xen.org; Wed, 09 Dec 2026 07:15:47 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xbBtx-00EhWN-QM
 for xen-devel@lists.xen.org; Wed, 09 Dec 2026 08:15:45 +0100
Received: from [10.42.69.4] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b190018-8faa-0a2a0a5109dd-0a2a4504a09a-38
 for <xen-devel@lists.xen.org>; Wed, 09 Dec 2026 08:15:45 +0100
Received: from [209.85.128.48] (helo=mail-wm1-f48.google.com)
 by tlsNG-ebf023.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b190021-b57f-0a2a45040019-d1558030f145-3
 for <xen-devel@lists.xen.org>; Wed, 09 Dec 2026 08:15:45 +0100
Received: by mail-wm1-f48.google.com with SMTP id
 5b1f17b1804b1-4bb9d8e8e90so5338945e9.3
 for <xen-devel@lists.xen.org>; Tue, 08 Dec 2026 23:15:45 -0800 (PST)
Received: from [10.156.60.236] (ip-037-024-206-209.um08.pools.vodafone-ip.de.
 [37.24.206.209]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e02885b341sm4373942f8f.30.2026.12.08.23.15.44
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 08 Dec 2026 23:15:44 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=google header.d=suse.com header.i="@suse.com" header.h="Content-Transfer-Encoding:Content-Type:In-Reply-To:Autocrypt:From:Content-Language:References:Cc:To:Subject:User-Agent:MIME-Version:Date:Message-ID"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796800545; x=1797405345; darn=lists.xen.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4WPtJ82QPm7gc8rxeRKqmKLBm5XO8IMAHMMqoDOmq3g=;
        b=fYuTewyWZO1/Yu+lONwJk+syiqDT47Jsj5O6v1TamsvaCyCddEawzdqrLZOcoaWoo0
         OUwp8QQuIF0MRY2Yen8L/A8Ngl0MpNMfDnoxo9scoJSbgudRM4Kku+vpLLJHZLmSjROm
         FYrmLaovhn2woev4qYhPAovt+xFoEKgss3G/ebMKHn/LWd4zD/FEkD2y1CMfHsrPrX8E
         WrwqkbJh1G8cI4ZUzUYTbP8225GoaBfEBsuzI5n0IsZe4nHyZyn4Eip71MkdpZ74XDsq
         g4DSMA3mBe+i7WAT1fKI0TngKWpcHnm+PRHxBQ9t81/2K2JQliGHkFCuCgWMJr7PjHPB
         kdYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796800545; x=1797405345;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4WPtJ82QPm7gc8rxeRKqmKLBm5XO8IMAHMMqoDOmq3g=;
        b=JNZDmV4pWpIr3Y1vK3CVa/hyChhIAl5FOWYboE11HK+iU46cjBfSPBG25lMEZb0gds
         8AV+tkm0Bbj9pg9PwVu0urEX4yjq4t/ZmvjTkGS4e4B/cyWs41ryFYsXB0f2LRzQGM5F
         5bC2itEGnKuufOklZj2JhHBHCtJRxIZCA1CBx1kmbbr1eSitDebXdCN+jgffY06NdNll
         MUA7bCJqLS/7dUEYjBiYp/OdXfW1SujkXmR7II8Pp5hjo9KOBS9fKy3nUjlhGb//nzut
         KFoqXWl4MpoUL/lV7VdHzqB/HCNsA27GmXWxVdH8Gy86cVIeE+K0WUmetT+byHsjSQUa
         yI0Q==
X-Forwarded-Encrypted: i=1; AL+hErGw7dIdpBRqP8cf3ENhk2dFlsC9yw/+v0/mMzS5bRunqcgiehnlt89SkKPpxqixhk08UnFrzkms1oM=@lists.xen.org
X-Gm-Message-State: APuU4Z9mIISkWboimhun7JMoeEuzgMEq+NugyucGSC2vYw3X9C8Kezsa
	VmoWu2jooEaxBSTZg3MQU+QlLBMANbsG2d25piYdOE0AJo0aRkt9TS8JeHqbkpcUWw==
X-Gm-Gg: AZFdTZeODJ98l66Ivm4myiqH472iv8+ETjrzyNaNc3snJI2i7QU5z+1iVH2hSrfPA9K
	z0CGxfU0nxC/umpeLkn1m72DdY7vV2DVz+rmgJpPWoNj2o+odBuoMp/+lsoNybHn4nHmHx85EbS
	NNp1Px13aoIK6GZzIWjebVXKko2dOa0CvDTzBQHq7b+5AnMBqHt/YL1vKMR6Uyud5m+M92Ir/xF
	CcsapuvMkXEQk9yjyRbcIpXKTZx6sUzi6c6An7KotrwudaEpDz/PkDPMA9MC5y7+cZa1WfGRRig
	YDQ/MJSCkFea/N1P+v7zcP/Xw5GJok9uDY/98Lskuh4N4ka6yVvBiFKp5YFBsahqWUW8SWK58md
	W2nqBQG0HzbI1GPj3B20H4qJeaxUOLPHfeZT1nEl7dsjFXLqg7U27x2MAqmsf8lJtzv3ywaLcgZ
	XXRUObxXKa38QOpSXVlXD59F+ZembTOR0+Gycrc1J1MV2fW7cUS/sfdz/cYsvp+31XYbf7ZqzwR
	AbiTmA/6sIdeluCWB+KnNXABvG+2kUmsG5Oou2K9JFfenz3BZDIcMu2fhpAK1UEjPn/ZNSqYA+a
	IZwkGPL8va1c4+DcazGrWm1tVOFRVLCriI5UItZB8Bk4RyxZjMkIM8sv1CDyvf5LayJ9tXLkWUh
	y1NtQWHv5pKFGvDzS5g==
X-Received: by 2002:a05:600c:620f:b0:4bb:d92a:6d9a with SMTP id 5b1f17b1804b1-4bc0ed2ff3dmr34457115e9.10.1796800544997;
        Tue, 08 Dec 2026 23:15:44 -0800 (PST)
Message-ID: <a8549261-2edc-4bd0-bcf6-e8f3da5c36e8@suse.com>
Date: Wed, 9 Dec 2026 08:15:43 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: guest clock drift with viridian and hap=1
To: Tu Dinh <ngoc-tu.dinh@vates.tech>
Cc: Andrew Cooper <andrew.cooper3@citrix.com>,
 =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>,
 xen-devel@lists.xen.org, James Dingwall <james-xen@dingwall.me.uk>
References: <axfa5Pag_BRrTiMq@dingwall.me.uk>
 <1796756768.8631fc262581453bbf619ec5b2062170.1a2570c85e6000b28c@vates.tech>
Content-Language: en-US
From: Jan Beulich <jbeulich@suse.com>
Autocrypt: addr=jbeulich@suse.com; keydata=
 xsDiBFk3nEQRBADAEaSw6zC/EJkiwGPXbWtPxl2xCdSoeepS07jW8UgcHNurfHvUzogEq5xk
 hu507c3BarVjyWCJOylMNR98Yd8VqD9UfmX0Hb8/BrA+Hl6/DB/eqGptrf4BSRwcZQM32aZK
 7Pj2XbGWIUrZrd70x1eAP9QE3P79Y2oLrsCgbZJfEwCgvz9JjGmQqQkRiTVzlZVCJYcyGGsD
 /0tbFCzD2h20ahe8rC1gbb3K3qk+LpBtvjBu1RY9drYk0NymiGbJWZgab6t1jM7sk2vuf0Py
 O9Hf9XBmK0uE9IgMaiCpc32XV9oASz6UJebwkX+zF2jG5I1BfnO9g7KlotcA/v5ClMjgo6Gl
 MDY4HxoSRu3i1cqqSDtVlt+AOVBJBACrZcnHAUSuCXBPy0jOlBhxPqRWv6ND4c9PH1xjQ3NP
 nxJuMBS8rnNg22uyfAgmBKNLpLgAGVRMZGaGoJObGf72s6TeIqKJo/LtggAS9qAUiuKVnygo
 3wjfkS9A3DRO+SpU7JqWdsveeIQyeyEJ/8PTowmSQLakF+3fote9ybzd880fSmFuIEJldWxp
 Y2ggPGpiZXVsaWNoQHN1c2UuY29tPsJgBBMRAgAgBQJZN5xEAhsDBgsJCAcDAgQVAggDBBYC
 AwECHgECF4AACgkQoDSui/t3IH4J+wCfQ5jHdEjCRHj23O/5ttg9r9OIruwAn3103WUITZee
 e7Sbg12UgcQ5lv7SzsFNBFk3nEQQCACCuTjCjFOUdi5Nm244F+78kLghRcin/awv+IrTcIWF
 hUpSs1Y91iQQ7KItirz5uwCPlwejSJDQJLIS+QtJHaXDXeV6NI0Uef1hP20+y8qydDiVkv6l
 IreXjTb7DvksRgJNvCkWtYnlS3mYvQ9NzS9PhyALWbXnH6sIJd2O9lKS1Mrfq+y0IXCP10eS
 FFGg+Av3IQeFatkJAyju0PPthyTqxSI4lZYuJVPknzgaeuJv/2NccrPvmeDg6Coe7ZIeQ8Yj
 t0ARxu2xytAkkLCel1Lz1WLmwLstV30g80nkgZf/wr+/BXJW/oIvRlonUkxv+IbBM3dX2OV8
 AmRv1ySWPTP7AAMFB/9PQK/VtlNUJvg8GXj9ootzrteGfVZVVT4XBJkfwBcpC/XcPzldjv+3
 HYudvpdNK3lLujXeA5fLOH+Z/G9WBc5pFVSMocI71I8bT8lIAzreg0WvkWg5V2WZsUMlnDL9
 mpwIGFhlbM3gfDMs7MPMu8YQRFVdUvtSpaAs8OFfGQ0ia3LGZcjA6Ik2+xcqscEJzNH+qh8V
 m5jjp28yZgaqTaRbg3M/+MTbMpicpZuqF4rnB0AQD12/3BNWDR6bmh+EkYSMcEIpQmBM51qM
 EKYTQGybRCjpnKHGOxG0rfFY1085mBDZCH5Kx0cl0HVJuQKC+dV2ZY5AqjcKwAxpE75MLFkr
 wkkEGBECAAkFAlk3nEQCGwwACgkQoDSui/t3IH7nnwCfcJWUDUFKdCsBH/E5d+0ZnMQi+G0A
 nAuWpQkjM1ASeQwSHEeAWPgskBQL
In-Reply-To: <1796756768.8631fc262581453bbf619ec5b2062170.1a2570c85e6000b28c@vates.tech>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-ebf023/1796800545-530CDB50-DC031D3A/0/0
X-purgate-type: clean
X-purgate-size: 5126
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 08.12.2026 20:06, Tu Dinh wrote:
> On 08/12/2026 11:27, James Dingwall wrote:
>> Hi,
>>
>> This is a follow up on an issue originally raised here:
>>
>> https://lists.xen.org/archives/html/xen-devel/2025-05/msg01201.html
>>
>>
>> Since then we've be updating guest VMs to Windows 11 which suffers
>> significantly more when the viridian timer enlightenments are not enabled.
>> We have found that changing the guest `hap` option influences the clock
>> drift when viridian is set as:
>>
>> viridian = ['base', 'freq', 'time_ref_count', 'apic_assist', 'crash_ctl', 'no_vp_limit', 'cpu_hotplug', 'reference_tsc', 'synic', 'stimer']
>>
>> Two independent AI models have landed on the same conclusion that the timer
>> freeze/thaw in hap_track_dirty_vram() could be the cause:
>>
>>    1. When spice = 1 is active, QEMU's SPICE display listener
>>       (ui/spice-display.c) polls graphic_hw_update() ->
>>       xc_hvm_track_dirty_vram() continuously.
>>
>>    2. When hap = 1 is active, xc_hvm_track_dirty_vram() enters Xen's HAP
>>       log-dirty path (hap_track_dirty_vram() in xen/arch/x86/mm/hap/hap.c),
>>       which repeatedly calls domain_pause() / vcpu_pause() and EPT TLB
>>       shootdowns to read and reset EPT dirty bits.
>>
>>    3. Every vcpu_pause() / vcpu_unpause() cycle triggers pt_freeze_time()
>>       / pt_thaw_time() in Xen's Virtual Platform Timer code
>>       (xen/arch/x86/hvm/vpt.c), which accelerates periodic timer delivery
>>       (HPET by +1.2%, PIT by +2.4%) when called hundreds of times per second.
>>
>>    4. With hap = 0, Xen uses shadow paging dirty tracking instead of
>>       hap_track_dirty_vram() domain_pause() cycles—so vpt.c periodic timers
>>       are never repeatedly frozen/thawed, and the Windows clock stays
>>       completely steady (-0.185s flat across every sample).
>>
>> Using spice=1 accelerates the drift because the frequency this code path
>> is called is significantly higher.
>>
>> One of the models has generated a patch which prevents the timer freeze/thaw
>> through hap_track_dirty_vram.  Feeding this in to the other suggested there
>> are some edge cases and generated a modified version (added arch_pause_count
>> reference counting) which is below.  With this applied the guest clock is
>> steady.
>>
>> While the explanation seems reasonable to me and the patch fixes the observed
>> issue in limited testing, whether it is the correct diagnosis and if the
>> proposed resolution is appropriate isn't something I can answer.
> 
> It seems that the problem is that domain_pause() is pausing guest time 
> while emulating, whereas guest time (Viridian etc) should not be paused 
> in such cases.
> 
> Note the TLFS specification: "The reference counter continues to count 
> up as long as at least one virtual processor is not **explicitly** 
> suspended" (as opposed to "intercept suspend" caused by emulation). The 
> implication is that emulation should keep the Viridian timer running.

I was wondering there. Really this raises the question ...

> On 08/12/2026 16:32, Jan Beulich wrote:
>  > On 08.12.2026 12:14, Teddy Astie wrote:
>  >> Le 08/12/2026 à 11:27, James Dingwall a écrit :
>  >>> @@ -1063,6 +1064,14 @@ void domain_pause(struct domain *d);
>  >>>    void domain_pause_nosync(struct domain *d);
>  >>>    void domain_unpause(struct domain *d);
>  >>>
>  >>> +/*
>  >>> + * Synchronously stop vCPUs without architecture pause/unpause 
> notifications.
>  >>> + * For temporary internal quiescing only, not suspend or save/restore.
>  >>> + * Each domain_pause_noarch() must be paired with 
> domain_unpause_noarch().
>  >>> + */
>  >>> +void domain_pause_noarch(struct domain *d);
>  >>> +void domain_unpause_noarch(struct domain *d);
>  >>> +
>  >>>    int domain_pause_by_systemcontroller(struct domain *d);
>  >>>    int domain_pause_by_systemcontroller_nosync(struct domain *d);
>  >>>    int domain_unpause_by_systemcontroller(struct domain *d);
>  >>
>  >> I think that only works as we only have viridian logic in
>  >> arch_domain_pause(), but I'm not sure this is a acceptable solution in
>  >> case we add something else to that list.
>  >
>  > Indeed, we may need a domain_{,un}pause_ext() taking a flags 
> argument, where
>  > the suppression of freeze/thaw would be one of the flags.
> 
> What about adding a pair of 
> arch_domain_freeze_time/arch_domain_thaw_time functions and moving the 
> Viridian logic there? domain_pause_ext/domain_unpause_ext can be added 
> to use these functions depending on the flags, and then 
> hap_track_dirty_vram (plus any other places where time freeze is not 
> desired) can use these pause calls instead, one by one. I have a series 
> that I can post later.

... whether these are really the only two uses which would need converting.
I suspect there are more, and I wouldn't exclude it may be a majority. In
which case maybe the approach wants (needs?) to be a little different.

(Btw. the "_ext" part of the suggested name is of course subject to
improvement.)

Jan

