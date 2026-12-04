Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1FA7606A322
	for <xen-devel@archiver.kernel.org>; Fri,  4 Dec 2026 06:43:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=XCVv2o8/
Received: from list by lists.xenproject.org with outflank-mailman.1513706.1705195 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZN0H-0004Ju-8L; Fri, 04 Dec 2026 06:42:45 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1513706.1705195; Fri, 04 Dec 2026 06:42:45 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZN0H-0004Jn-4E; Fri, 04 Dec 2026 06:42:45 +0000
Received: by outflank-mailman (input) for mailman id 1513706;
 Fri, 04 Dec 2026 06:42:43 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@suse.com>) id 1xZN0F-0004Jh-IS
 for xen-devel@lists.xenproject.org; Fri, 04 Dec 2026 06:42:43 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xZN0D-005plM-4O
 for xen-devel@lists.xenproject.org; Fri, 04 Dec 2026 07:42:41 +0100
Received: from [10.42.69.11] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b1260de-e002-0a2a0a5209dd-0a2a450be0ae-2
 for <xen-devel@lists.xenproject.org>; Fri, 04 Dec 2026 07:42:40 +0100
Received: from [209.85.128.49] (helo=mail-wm1-f49.google.com)
 by tlsNG-42698a.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b1260e0-b7e8-0a2a450b0019-d1558031cdeb-3
 for <xen-devel@lists.xenproject.org>; Fri, 04 Dec 2026 07:42:40 +0100
Received: by mail-wm1-f49.google.com with SMTP id
 5b1f17b1804b1-4bb64ef5a14so4260605e9.1
 for <xen-devel@lists.xenproject.org>; Thu, 03 Dec 2026 22:42:40 -0800 (PST)
Received: from ?IPV6:2003:ca:b72b:feca:d093:6b98:d2bb:86ae?
 (p200300cab72bfecad0936b98d2bb86ae.dip0.t-ipconnect.de.
 [2003:ca:b72b:feca:d093:6b98:d2bb:86ae])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbe06edeb7sm216227795e9.11.2026.12.03.22.42.39
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 03 Dec 2026 22:42:40 -0800 (PST)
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
        d=suse.com; s=google; t=1796366560; x=1796971360; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eCb/EUcLjQFrs9/fOtbZG1WZo1ftjvQgeW+iXGsV+jE=;
        b=XCVv2o8/QdRqo2BwqwamxM/WVY8y1kkdU6JoWjZILZUQSe89tbwlVzyuc2Pko9JgEs
         qjylMTBYVNPdeW/AKWVVsTO6Ujbn7ziemT0y7h+tqgRaCxwtnQuTEYS8QGBRS1DeQRCc
         /dPAQvxZrR4wozAJtODR5M5Tjsd1AkeTNdlODnFnZxI0dpTky96hsoVzwLPxtuRx/Itq
         S/Lk0j03Iv6fXOIbfQFh8CBqb7cfPXNCsdQNczk7KS4h5QSEOa2NRhwP2oLpOlIaCDr2
         TGKZnzZ1FsQ/C59Hk0e7KUSDlNfhMxtV27zEzzoSl/uHW8CZWLfJ40lEqBtIHNMzrot0
         hPtg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796366560; x=1796971360;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eCb/EUcLjQFrs9/fOtbZG1WZo1ftjvQgeW+iXGsV+jE=;
        b=X3K2qylGbzh/pVX7ph6JDRrzgpZ+LFyYtLBHs5XNKEQa1ghASkpOevmzVjE1XmUEK+
         BgkA9gUwuu0WMhSnuyuBzl1mSIxumWMOueua7opj2sm8hICx6+1S8Dgm+IrbqtaNpxSw
         LGhVabinwyuV/24AWMML4xd6CGvslhodrMvzMnwUznuVGy//T1TtC7LH9V2FP8kTZEOc
         C0vNeXjzcrJN+HEOz5GIz+i/gQv/S6oW4OmqqGaPvBP2IzT+5v9KJKomQrsy/LgawYgR
         GJVDPcwqtOJIJUsslKKSH8YzhzzFWA5h/v3/OofIfNSLmyx+prjNPiKOoI7KUIlZUCrN
         idew==
X-Forwarded-Encrypted: i=1; AL+hErGP/Z+h4UVCCtlub9OaM4ANojJyYq4mc3OuLVvJeFVIsBnvO+X9qcN+03CgGRk8waweSTc9OSizzuE=@lists.xenproject.org
X-Gm-Message-State: APuU4Z/9fNvXUk/DEmurScAD9YVWQegvfyMlah6f3yexoiQOTAn5Nk+W
	2Ut6viLHoz1OSCHVEzuAjCmT9vfoRn2px07gTPvMf0tnVpaY/15QWQoh9zaI3DqxMQ==
X-Gm-Gg: AZFdTZf6aF/eINZgGbrDJexn1CeBmVnk7T1TKoKUfTnNAL85UtEVHqVOR7R3IyR+N27
	tz4lb6Wh0S4QQpRVHK74jpHakZYlXijIXMxE6oqhszWj9ooIxmHm7J+mVgnbOB07OfWbfkPe9RY
	I6oXChG2KTQOyDPADX0q5l+p8IqOw3/yMP0uQRG4uUogs5o1qcR6S1ArDza/UNk5Ed5PpeWnbPF
	bl0q/xaIaB7EMb5awJbDV1G88ugGGLP/ATFOUQZQeV3nXiXhwrsZIiJxR4CXTSF78FEoETko/Ph
	N+3vBEp2TaRJBMGpO4zgNyYWKPBiLaDwjDWRFVvibpT9s0L2G1ztxZ4m0JjFV0QTGbFBzon62XC
	nfZhCaQvhZ94qg9yMfEhMxqEzwycWX3dq1uiLPhM3ef9zZfm2sTgPM2lSY7NxppMObjV1mboQOG
	2TLf4CI2ixLEcoRbssyJNqzmcQ35SwQeEMO5YTee7zJrjEWenLekZsAQ70QtIo+09E9o7n3swbX
	UONt8ayxnaWgIgJntxJBt0R7Y3DaWH0QWfUFdspGhvYd4ek+SvaLteAz/LgmlqeJa18I8GapgWP
	TBBLCbSPiUJlzti+Iux4ooBpCox96MWfnYtV2hOsYB0H2IW+c2//AbxUxs4vEd3DsQUoVDpFASq
	Ya/um6Yha5LVSLlEZa8kp7Wp9uK57g8cdgG8cEFafzk+NK9AYYkukIp79XJoN
X-Received: by 2002:a05:600c:4584:b0:4a1:6992:f861 with SMTP id 5b1f17b1804b1-4bbeb6eed30mr17131075e9.1.1796366560290;
        Thu, 03 Dec 2026 22:42:40 -0800 (PST)
Message-ID: <42f3d5c3-2539-447b-a0c9-70b01fafe736@suse.com>
Date: Fri, 4 Dec 2026 07:42:37 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] xmalloc: correct _xrealloc() for large or changing
 alignment
To: Stephen Cheng <stephen.cheng@citrix.com>
Cc: andrew.cooper3@citrix.com, anthony.perard@vates.tech, julien@xen.org,
 michal.orzel@amd.com, roger@xenproject.org, sstabellini@kernel.org,
 xen-devel@lists.xenproject.org
References: <b1ea2805-fffa-42f2-914a-abfcbd748c9d@suse.com>
 <20261204025555.436959-1-stephen.cheng@citrix.com>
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
In-Reply-To: <20261204025555.436959-1-stephen.cheng@citrix.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-purgate-ID: tlsNG-42698a/1796366560-AAAD89EA-D013D01F/0/0
X-purgate-type: clean
X-purgate-size: 797
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 04.12.2026 03:55, Stephen Cheng wrote:
> On 03/12/2026 13:18, Jan Beulich wrote:
>> +            if ( p != ptr )
>> +                ptr = memmove(p, ptr, min(curr_size - (p - p0), size));
> 
> Should this be min(curr_size - (ptr - p0), size), i.e. use the old
> padding, like the "curr_size -= ptr - p" below?

Oh, yes, it should. I failed to make the necessary adjustment when moving.

> With the new padding,
> when the pointer moves down and size is larger than the old data,
> memmove() reads past the end of the block. That is harmless in practice.

Reading past the end of a block is rarely entirely harmless.

> With or without that change:
> Reviewed-by: Stephen Cheng <stephen.cheng@citrix.com>
> Tested-by: Stephen Cheng <stephen.cheng@citrix.com>
Thanks.

Jan

