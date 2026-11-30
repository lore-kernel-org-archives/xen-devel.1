Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 725AA606A31C
	for <xen-devel@archiver.kernel.org>; Mon, 30 Nov 2026 09:26:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mj1lQkF4
Received: from list by lists.xenproject.org with outflank-mailman.1507480.1700481 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xXxe3-0000ga-RC; Mon, 30 Nov 2026 09:25:59 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1507480.1700481; Mon, 30 Nov 2026 09:25:59 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xXxe3-0000gT-OV; Mon, 30 Nov 2026 09:25:59 +0000
Received: by outflank-mailman (input) for mailman id 1507480;
 Mon, 30 Nov 2026 09:25:59 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92) id 1xXxe3-0000gN-2a
 for xen-devel@lists.xenproject.org; Mon, 30 Nov 2026 09:25:59 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xXxe1-004rAO-SQ
 for xen-devel@lists.xenproject.org; Mon, 30 Nov 2026 10:25:57 +0100
Received: from [10.42.69.8] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b0d4120-2eae-0a2a0a5409dd-0a2a4508e6a8-36
 for <xen-devel@lists.xenproject.org>; Mon, 30 Nov 2026 10:25:57 +0100
Received: from [209.85.221.44] (helo=mail-wr1-f44.google.com)
 by tlsNG-c1860d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b0d4125-f659-0a2a45080019-d155dd2cb82c-3
 for <xen-devel@lists.xenproject.org>; Mon, 30 Nov 2026 10:25:57 +0100
Received: by mail-wr1-f44.google.com with SMTP id
 ffacd0b85a97d-4a42b34e930so9027571f8f.2
 for <xen-devel@lists.xenproject.org>; Mon, 30 Nov 2026 01:25:57 -0800 (PST)
Received: from [192.168.1.6] (user-109-243-65-71.play-internet.pl.
 [109.243.65.71]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab65cb4341sm62808666f8f.4.2026.11.30.01.25.56
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 30 Nov 2026 01:25:56 -0800 (PST)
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
        d=gmail.com; s=20260707; t=1796030757; x=1796635557; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zKUhEqJs99E/fZq/9S7DT/1MFZnrDVmMHjm5JMKmc6w=;
        b=mj1lQkF4ovp6y5C9Q4jgSBakmL+KushcVs+sKWQbhD/JZ99X7CSlnklnIRE+9nKvNC
         kwwz5vvw4kHFcsLUdOyQQ426nIZTGQF/hZqxpkbapCsnr53ZqzM3cxzo+2AwmY8RAKfW
         0hsxm0jlg74d795e2Dnn55uHHeXj7xZeP1Rl5IVrmLxo8vWmrMy62fhjsQt3g11WIej+
         QH2AxysaNAAeR1+9HOS04a5ywZB5do4DhncelnZjl01tn2sm2ju2HfZCGyp6fRMdhYqU
         EmSFv7ms38eYYNLDmhhYtJj4t6HJ/kKCM542WVau5frjoYsBDSW9z7zLxX/H9u+xsCOt
         Qxww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796030757; x=1796635557;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zKUhEqJs99E/fZq/9S7DT/1MFZnrDVmMHjm5JMKmc6w=;
        b=uc4YG51AFxbkBEu5hJ0TSMdVF8QNv5E7zrXwDKxMTcMRHkrT7CmNkI7EePlj3fnPAe
         5zx4IusUI5+vNWQTOeOU7Hf+u88hR704HNDueSKdz5WLny0nZYZFSkkpDfaK+TIIutJn
         F5lYg48v4dBdEg8/HCqT7GkgDOjvPdZdDolI6yRQE0BTwsO8A2MkCbsFvaVfc7IeVZ/w
         H9thHwsvOKNIFZdz6Gj1WoEo5pIpRJ6USbp1Jcun5x5IUeHiluKqzFOFi9wHMSOUxI0Z
         5+M86M6v7z5OcJ8bIVXB4qj+F3jZLDa8HggX7dSLl8KdNQYlCf0cZvBvc/prAl+2Z2Oz
         VrMQ==
X-Gm-Message-State: APuU4Z+WCeLoTKzl8tPjXa6/XDSzN3uc2fPZ2gPa2DBTNr56UyJ12nkW
	geFuBrAI6VwXTbXstq3YRc8lcjZQTUGBvTntMYA0fAdfZZ4x+MkSCkcW
X-Gm-Gg: AZFdTZeen/JbBCTQljvtLJ8Z2oPGAxtOfvT9NXY+K3NWo7d/Q6+E42GGSb1ZKAyMpDQ
	HeC2FyCOKH5ocTPXjog7u+ADjwfZwWvm+InyhhII+vNbZsmQ59dy1P/p3DjNmeQ0r/WeDoJN6h+
	7apJJIxQQ3w0V6I7ySL38Ul5zM7XwS519lBqA7W6Cb8ONkrkD4mMCWxW77yIPqt5buo55Sa5VAD
	pXOzrYIqvjg4D2NadW3vfAVGNpSDlW/x5aXwXk14sNBnyRWF9wiSpJAOSpHEoJE9bpUTKzoVban
	b9SwD1QVX1BCxzX9/STutsCZl/SsZ9rq2u4KoXiuaurkAVEtB4bs3HeVcrOqNgJQn60yZABahCf
	KTLekC90qs8ViFEjLyqqDDMRl377Mk5s+b5QC+8zCsOULGpVbJ62TUA2kU3blX+WU1AEKSh/LIK
	sL+HZn2X3zHJfj51QbxwiOHCcijMl8APOOCLwUIXI2eYU+vjBixKNTqsyAy87go81dTFmFoEtCr
	PY1czjlaJBXvvmunMQgsDIraYwa0Vmk3BOpfMvyFja2WEn9E1XbhDNob92b7vOAB8ILmNaBgbQX
	ISf3XXT6rc9W2HlNDZibsyEnFFYSAp9DqfORwd/wBUwQBEP0jTotuMXd9RwrlKkNGKVRSK+UYWk
	n4A==
X-Received: by 2002:a05:6000:4b1e:b0:49f:800e:aefc with SMTP id ffacd0b85a97d-4abb1baaa33mr62806410f8f.14.1796030757160;
        Mon, 30 Nov 2026 01:25:57 -0800 (PST)
Message-ID: <1c65f1d7-deb0-4268-bc58-651c59abf9d9@gmail.com>
Date: Mon, 30 Nov 2026 10:25:55 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 05/42] xen/riscv: build the target hart index via
 aplic_hart_index()
To: Jan Beulich <jbeulich@suse.com>,
 Baptiste Le Duc <baptiste.le-duc@vates.tech>
Cc: xen-devel@lists.xenproject.org,
 Romain Caritey <Romain.Caritey@microchip.com>,
 Alistair Francis <alistair.francis@wdc.com>,
 Connor Davis <connojdavis@gmail.com>,
 Andrew Cooper <andrew.cooper3@citrix.com>,
 Anthony PERARD <anthony.perard@vates.tech>,
 Michal Orzel <michal.orzel@amd.com>, Julien Grall <julien@xen.org>,
 =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>,
 Stefano Stabellini <sstabellini@kernel.org>
References: <cover.1794562488.git.oleksii.kurochko@gmail.com>
 <c190e50262ea2b4987bc66c1ed324ac6bb9c03ef.1794562488.git.oleksii.kurochko@gmail.com>
 <1795795227.8631fc262581453bbf619ec5b2062170.1a21dbc95100004767@vates.tech>
 <25ebb992-8372-4ddb-85f5-4fc66125302b@suse.com>
Content-Language: en-US
From: Oleksii Kurochko <oleksii.kurochko@gmail.com>
In-Reply-To: <25ebb992-8372-4ddb-85f5-4fc66125302b@suse.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-purgate-ID: tlsNG-c1860d/1796030757-D795A87B-BBF29891/10/73395122804
X-purgate-type: spam
X-purgate-size: 1601
X-Spam-Status: No, score=-9.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 11/30/26 9:40 AM, Jan Beulich wrote:
> On 27.11.2026 17:00, Baptiste Le Duc wrote:
>>> [ ... 129 lines skipped ... ]
>>> +static unsigned long aplic_hart_index(unsigned int cpu)
>>> +{
>>> +    const struct imsic_config *imsic = imsic_get_config();
>>> +    const struct imsic_msi *msi = &imsic->msi[cpu];
>>> +    /* Low Hart Index Shift */
>>> +    unsigned int lhxs = imsic->guest_index_bits;
>>> +    /* Low Hart Index Width */
>>> +    unsigned int lhxw = imsic->hart_index_bits;
>>> +    /* High Hart Index Width */
>>> +    unsigned int hhxw = imsic->group_index_bits;
>>> +    /* High Hart Index Shift */
>>> +    unsigned int hhxs =
>>> +        imsic->group_index_shift - APLIC_xMSICFGADDR_PPN_SHIFT * 2;
>>> +    /*
>>> +     * msi->base_addr is the base of the MMIO regset this CPU's interrupt
>>> +     * files live in, and one regset can cover several harts; msi->offset
>>> +     * selects this CPU's block inside it. The hart index bits are part of
>> Very small nit: too keep being consistant with above wording and with
>> the spec, it should be better to use "The Hart Index bits are...." to
>> not confuse with "h" again...
>>
>> I think it doesn't need an extra version. Jan, if you acked this patch,
>> could you please do it while commiting?
> 
> Sure, I can make that adjustment; it's not quite clear to me though where
> the possible confusion lies. Oleksii, thoughts?

I will be happy with that!

> 
>> Reviewed-by: Baptiste Le Duc <baptiste.le-duc@vates.tech>
> 
> Acked-by: Jan Beulich <jbeulich@suse.com>

Thanks.

~ Oleksii

