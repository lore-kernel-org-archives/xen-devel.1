Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 387FE606A31A
	for <xen-devel@archiver.kernel.org>; Tue,  1 Dec 2026 07:58:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=H/c3x8pn
Received: from list by lists.xenproject.org with outflank-mailman.1508257.1701183 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYIkA-0006Z6-FV; Tue, 01 Dec 2026 07:57:42 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1508257.1701183; Tue, 01 Dec 2026 07:57:42 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYIkA-0006Yz-Cn; Tue, 01 Dec 2026 07:57:42 +0000
Received: by outflank-mailman (input) for mailman id 1508257;
 Tue, 01 Dec 2026 07:57:41 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@suse.com>) id 1xYIk9-0006Xe-6D
 for xen-devel@lists.xen.org; Tue, 01 Dec 2026 07:57:41 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xYIk8-0087Vm-77
 for xen-devel@lists.xen.org; Tue, 01 Dec 2026 08:57:40 +0100
Received: from [10.42.69.3] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b0e7de7-e002-0a2a0a5209dd-0a2a4503cea0-36
 for <xen-devel@lists.xen.org>; Tue, 01 Dec 2026 08:57:40 +0100
Received: from [209.85.221.50] (helo=mail-wr1-f50.google.com)
 by tlsNG-33051d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b0e7df3-fae8-0a2a45030019-d155dd32c493-3
 for <xen-devel@lists.xen.org>; Tue, 01 Dec 2026 08:57:39 +0100
Received: by mail-wr1-f50.google.com with SMTP id
 ffacd0b85a97d-4a7b8abe209so8808276f8f.0
 for <xen-devel@lists.xen.org>; Mon, 30 Nov 2026 23:57:39 -0800 (PST)
Received: from [10.156.60.236] (ip-037-024-206-209.um08.pools.vodafone-ip.de.
 [37.24.206.209]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ad644140b5sm65861261f8f.17.2026.11.30.23.57.38
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 30 Nov 2026 23:57:39 -0800 (PST)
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
        d=suse.com; s=google; t=1796111859; x=1796716659; darn=lists.xen.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/IDrfysua0WSjMhV+1IkoZnjlXnq34KwLkuYOaR8unc=;
        b=H/c3x8pn5fEafmoj9NrUhCbPTYDsnMy8+fNvIQT+x4VFUgOrwbHqT64VwJXTlouZID
         SKbUblbWrSb0/o5es8aW48AZn/tX5F7zLBqFus4ohgNnmCZzUWQMjL7N0UQUjiGcQsqP
         RBqo8BlxvqOOzNeDd9YdHJ/sIi8nE/rUw1y04jvqc01Tf++KcDHg+7oMhmhLY4aYs1Ht
         C3e6lzXVnTnECOmTUh4N1zaZeTWdGjY48HB1zFDunOOoynJwV719NIx1FJ+LFMaWRqBd
         anEidQzxPInfeCS0zaczP0X19mSLdSig7t5e7LEGpovHmURgdwMLaMdmBa2g0ZojG7vq
         VS1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796111859; x=1796716659;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/IDrfysua0WSjMhV+1IkoZnjlXnq34KwLkuYOaR8unc=;
        b=Z638m6OHU2wIMHtgJ2MJqjCwe8yvVoEZGP6cVR/E3Gzg8Ke6qBQM55OV5CqeZyH4m9
         rMMjv3P0Aye+cb8wPP0e6hHsB9XsrEORvU9OnFw4nQSdH1ZqPgIhRpee/vFXmwsJRv6r
         Un1H64bWxEzrAlyqAv8x1Q10vnfY+eyaeahPtVW3BVr4P2Ko3lmsBZT/kOQQR3RQ6Mlv
         Isey64a/vtLTVmPPZpO0NIJeiIjqh64zPPLKj06SPiDJVM0uyT8YUsiYaah08HM5J6nx
         zqbvh8krXIcROGMJektZEz+AYsZOyFmhgmjOcTAccKBuKcWhxBiAqzSa1Pjn0z9xT32i
         Y0aA==
X-Forwarded-Encrypted: i=1; AL+hErE4OAc9FsFFw4rxOpfo/a8PIhxl7WIUeI0I1ihlRVI+WtpXilx3mcMm5gZzmqv0a3OkHTmvsBvkMko=@lists.xen.org
X-Gm-Message-State: APuU4Z8hWDWdlLWCZl5I13LAmI1Nsw56u2ihDW+FdlUvZqxAbcFnuAiY
	9ocSxtLmYXCzA3DeceTpgrUXhtMGoa/I3X/nDRiGm40KCVxx1iArysEv2VdvO03PCQ==
X-Gm-Gg: AZFdTZdYiDZWGMDwkpFwhBqDrwyCAYKF6sHbAqvVF8/QdmS2fL3ge3AXOixCyohOjBh
	n2NXlhFhw8B06hMGzjZqkt+7uYGk3kGnq019Vlkg/s700K7JOrOhQHDvLjxugIjj8ZHMsevgyo9
	CpTi0oVGXg5brUzjaJNPUqlJIXF5Xssa5kWesN86rjqQ5LDphJdwaHPv54+zML/67mHw1oFCcos
	5+8NCDfS+v9J0fCbF0wKI+mIvpUszQr7sJq6Mg7jfm8kTIp8lhub7aM9ttmTdgs+o9uVX1hACpp
	xZt5pU1txFdaxCaH9gJdXpxVZg16+1s53tL5h916NBmRVofGL/HL9d/82Jt/ntfEooZDT6+O6aI
	Jj3mWd0nAKSdMhnt8/aI51+attR5vKU3iOtVt2jrhTjbYyMr2txeow5/IDlpiIVUQZewlMSStog
	gpur39B1uMwofUxQ64H2DnfM6wCTJjeSq8pYtt0cyNCR/LbQ8sVwNArBibaMuar2s0h55YenGtY
	dHuPMt5bJyG2f2tEecAhX3bqFhIqNE2QAidWZ69h6BgFoVDQ/FL8RmEt1tvUtnTfpCrfOzoJ4B1
	lJfJFRipvzFMrhRWtiWWUTgfTZ+QNs1+VHDPyLfcafmM8pyqnKr/lFeqQwvfcbzEVdU1Hdt2pwy
	+O4lpoVAc4/tF2qN9
X-Received: by 2002:a05:6000:4812:b0:48d:b650:69aa with SMTP id ffacd0b85a97d-4abb55185e4mr68915371f8f.50.1796111859477;
        Mon, 30 Nov 2026 23:57:39 -0800 (PST)
Message-ID: <f4c756bc-3f98-4db8-942f-b981e6398361@suse.com>
Date: Tue, 1 Dec 2026 08:57:38 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [BUG] Xen BUG at mce_amd.c:100 (mc_ec2type) on Zen 3; host left
 wedged, no reboot
To: Peter Deggendorfer <pd@cortex-media.de>
Cc: =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>,
 Teddy Astie <teddy.astie@vates.tech>, Jason Andryuk <jason.andryuk@amd.com>,
 Soham Dandapat <soham.dandapat@amd.com>, xen-devel@lists.xen.org,
 Andrew Cooper <andrew.cooper3@citrix.com>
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
 <f6e06278-f447-4a12-a073-b7db477c2cd6@cortex-media.de>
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
In-Reply-To: <f6e06278-f447-4a12-a073-b7db477c2cd6@cortex-media.de>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-purgate-ID: tlsNG-33051d/1796111860-6E4CF4E9-B98F915E/0/0
X-purgate-type: clean
X-purgate-size: 1201
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_1 autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 30.11.2026 14:13, Peter Deggendorfer wrote:
> On your question why only CPU2 -- could it be that the Linux and Xen
> numbering differ here?

Yes, numbering differs. But the question wasn't so much on particularly
the "2", but rather ..

> If I understand correctly, Linux counts all first
> threads before the second threads, so the patch's "CPU 1 (APIC ID 2)"
> would be core 1, first thread. Here, xenpm get-cpu-topology shows CPU2
> as core 1 (CPU0/1 being core 0), and the /dev/mcelog records Xen
> produced all carry apicid 2. So might this be the same single thread in
> all reports, rather than a secondary one?
> 
> The patch author also says only CPU 0 has the shared banks, with banks
> 4 and 7-27 unpopulated elsewhere, but that only APIC ID 2 ever returned
> junk ("No other CPU ever did in over 250 million reads") -- and he
> doesn't know why either.

... this aspect of it being exactly one of the threads which exhibits the
issue. If your system is single-socket with 2 threads per core, then I
have a wild guess: Cores with both threads having the bank unpopulated
aren't affected, it may be only the secondary thread of core 0 which has
this issue.

Jan

