Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30345606A68D
	for <xen-devel@archiver.kernel.org>; Mon, 14 Dec 2026 11:20:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OCwAgRZ/
Received: from list by lists.xenproject.org with outflank-mailman.1529878.1712660 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xd46K-0006vu-9D; Mon, 14 Dec 2026 11:20:16 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1529878.1712660; Mon, 14 Dec 2026 11:20:16 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xd46K-0006vn-5m; Mon, 14 Dec 2026 11:20:16 +0000
Received: by outflank-mailman (input) for mailman id 1529878;
 Mon, 14 Dec 2026 11:20:14 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <oleksii.kurochko@gmail.com>) id 1xd46I-0006vh-Cw
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 11:20:14 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xd46H-00D7uQ-I7
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 12:20:13 +0100
Received: from [10.42.69.1] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b1fd0ed-e002-0a2a0a5209dd-0a2a4501b18c-2
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 12:20:13 +0100
Received: from [209.85.221.50] (helo=mail-wr1-f50.google.com)
 by tlsNG-d62444.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b1fd0ed-5bcc-0a2a45010019-d155dd32adb1-3
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 12:20:13 +0100
Received: by mail-wr1-f50.google.com with SMTP id
 ffacd0b85a97d-4a9be758734so1675881f8f.1
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 03:20:13 -0800 (PST)
Received: from [192.168.1.6] (user-109-243-65-71.play-internet.pl.
 [109.243.65.71]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e64c6d9166sm10272357f8f.24.2026.12.14.03.20.11
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 14 Dec 2026 03:20:12 -0800 (PST)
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
        d=gmail.com; s=20260707; t=1797247213; x=1797852013; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=P+eQg1ALqt5bhR0brtxRsdFKb8eNbuSG7hMgII4StHw=;
        b=OCwAgRZ/JLi518fPw/pjXzs4qLNUVhFoZAM19FeDfiWplRgmhOEFjufkyXzhS+TL0f
         Ff2XB+b5Ii+GyGgG3BaDbA6Wo/E6ZKBBorBhHbhvNlhCpeXXbPjwL+VLP9GwetwlPMD0
         pfnKwwvph0rDeLeJIjmZzreP/d63fDypOaU6q23c+e6xXoSdVslYktU1IQitgB4Iy1bh
         JMC8rRVjUM+hmDgpiInxnXcY0T/Y9wPtU4l0hiD74T9YyGaX0NLdOO5HrcvUHhNze0Zc
         Ke79bc193wyz9pvWYOf9oSrifl6xZpMBOjGDxlOeeu4EQhhGoB65x0+rF6QtBq5c4pA8
         JzXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797247213; x=1797852013;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=P+eQg1ALqt5bhR0brtxRsdFKb8eNbuSG7hMgII4StHw=;
        b=EvIZJioDV3spOTdLUkXXzhBah9nFBBHFCr3Ndk8yPw5ZJ3Fy0CNmaXsCQJe95S+7Je
         Skj2Cph15mu4HArorh47oEaD6rsLyoGdxDt45vB79LdDYiGYRvucCrEPCb2yfv6mMmxL
         cnXdMuba2XqbVy8LUP0yLRKI4UMz3NsIjA8s1V3Jin8C/lIotRsBRuCHScaSEwuP+p7M
         gAPKddvQaTNeExdZ1DKPVput+GcVAzr8/VA2CIDzLK0AlfYnAwEQIQ3We7oNZ/a7h4Oj
         F8E6leMKbvUlztg52kEmYv0/RCnhBaUzX6A6zQ5lDf/s64+sPMZ8y3l4NMO3e4xI5qXt
         Jjkw==
X-Gm-Message-State: AB4q+uGkUlW9VS4Oq40ty7+J/xhUA207hlGmDjM+tQrtL7VrP+nTdJcK
	RAMQ39klPJH57FZgtFKFydWpeqdF6wQuUyLgmQp5Mxo0FOjiFR9JlP48
X-Gm-Gg: AZFdTZfXeQ8YLwP5PR9v8sRGBiTtQPiPQeX9d0fZPoIOQfUs7INjC9rrzjpJ6vdOv2h
	V1qOLJuU8QEfZ8hfkoTudQEqEuDvd0GYnnNyl0ryfIMIsDWu4/EyWR5t2IdUTxSe/SEogSHiRrB
	Qo8ysIlKm/vGH6QBPuF5/ZqfqDSu0oXEszNaDi/yn0r5kbe1l7pYZuSGPBpWqSaqGNrfSB8woKI
	2/r6LfltVii6u25GJyVNlecQP4z5P1XQ9N0BetAlza9DUubAQktJaDdBO5Q9JoSnJm9P10Ed8ri
	fi0bQtCy11svTQ7o4pI5pCwDk1oF1bn/YYme+HEKuRY1pHgiBD4RQr+yIFo3rS4OAY8Fsabme1q
	C9TKFCLmRjRDbLyhBunKlOMAPmeucyj3Gf3f4u4K+RjzUobHlRrw/qc+BFICWGEneddgbqMrktd
	sFCbFpXs3ef+Z/th5uptoIqECck2GSNyUWlvIhUT28ZGI5cMcNEbtH6KclkJ8IMSCXHmRD8xD0z
	oeLQz61cRsHWuSW97IkS28b9NZ2XAo/4fWqtHIQVJLwaXOmDO4uWF09owrvbxwv0XBtox2cFwxh
	aVgvg4VNjcnMaunrBL2rfuUQQkxG5t9kARffmGSrw3l33+EAZEYep85C0zgeVxLts+JrQgqUvHJ
	AlQ==
X-Received: by 2002:a05:6000:29d7:b0:492:b5e9:4916 with SMTP id ffacd0b85a97d-4e4e723d667mr8325555f8f.24.1797247212653;
        Mon, 14 Dec 2026 03:20:12 -0800 (PST)
Message-ID: <4c960bfe-6ee3-4483-a8de-5bfdcd54a9b9@gmail.com>
Date: Mon, 14 Dec 2026 12:20:11 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 09/42] xen/riscv: implement virtual APLIC MMIO
 emulation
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
 <9e6fbb0f0b4f5584ba7c71f4a84b726749267041.1794562488.git.oleksii.kurochko@gmail.com>
 <1796397425.8631fc262581453bbf619ec5b2062170.1a241a162f6000feca@vates.tech>
 <bce82179-1b61-4d7e-abe1-1245f08e2ed5@gmail.com>
 <1797243788.8631fc262581453bbf619ec5b2062170.1a27413dc6e000289e@vates.tech>
Content-Language: en-US
From: Oleksii Kurochko <oleksii.kurochko@gmail.com>
In-Reply-To: <1797243788.8631fc262581453bbf619ec5b2062170.1a27413dc6e000289e@vates.tech>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-purgate-ID: tlsNG-d62444/1797247213-4E7445FD-57A9ADEF/0/0
X-purgate-type: clean
X-purgate-size: 2976
X-Spam-Status: No, score=-4.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/14/26 11:23 AM, Baptiste Le Duc wrote:
>>>> [ ... 48 lines skipped ... ]
>>> So as long as there is no h/w interrupt file, the h/w target[] is not
>>> updated: it keeps whatever it held. In that case, the guest is free to
>>> setie/setipnum the source and, per AIA, "If source i is changed from
>>> inactive to an active mode, ... the defined subfields of target[i] obtain
>>> UNSPECIFIED values". That's not a value Xen chose; in practice, it's what
>>> the previous owner left: Xen's own hart/EIID before route_irq_to_guest(),
>>> or another domain's hart + guest file.
>>> Couldn't this lead to unattended IRQs? If so, we might want to write the
>>> h/w target[] register to point to something harmless, like EIID 0.
>> Agree, it could. And not only here: as you quoted, target[i] becomes
>> UNSPECIFIED whenever a source is changed from inactive to an active
>> mode, so vaplic_sourcecfg_write() also has to write the h/w target[]
>> register when it activates a h/w source, from the guest's view if the
>> target vCPU has a h/w guest interrupt file and with something harmless
>> otherwise.
>>
>> As for EIID 0, my understanding is that it doesn't keep the APLIC from
>> sending the MSI, it only guarantees that the IMSIC ignores it. So it
>> would still be a write on the bus, to whichever interrupt file Hart
>> Index and Guest Index name. Pointing it at Xen's own S-level file of a
>> hart it runs on keeps that write harmless, so I'm fine with using EIID 0
>> for such cases.
> You're right, in such case a memory write would happen. I'm not a big
> fan of that as it is unnecessary, so couldn't we, in that case where we
> don't have h/w guest interrupt file AND s/w guest interrupt file (not
> supported yet) clear the corresponding clrienum or clrie[k] bit to avoid
> sending MSIs at all?

With s/w guest interrupt files, the MSIs of a vCPU using one are
legitimate and have to be received by Xen on its behalf, so the h/w
target[] will point at a file of Xen's with a real EIID then, not at
the dummy one. What's left for the dummy target is a vCPU which hasn't
been given a file yet, i.e. one which hasn't run yet, and a target[]
naming no vCPU at all.

Masking the h/w enable bit instead would be possible without the
guest noticing, as setie[] already reads back from the shadowed
regs.ie[] (that's how domaincfg.IE = 0 is handled), and it would keep
an edge interrupt pending rather than losing it. But the h/w bit would
then depend on the state of the target vCPU too, on the setie[],
domaincfg and target[] paths, and it would have to be restored when the
vCPU is given its file. I don't think it's worth complicating the logic
that much for such a small window, which a guest only hits by targeting
a vCPU it hasn't started yet, so I'd rather keep EIID 0: the MSI write
goes to Xen's own S-level file and is dropped by the IMSIC. If it turns
out to matter, this can be reworked later.

~ Oleksii

