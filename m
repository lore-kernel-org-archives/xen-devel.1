Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B702606A31C
	for <xen-devel@archiver.kernel.org>; Mon, 30 Nov 2026 12:04:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H1UXSZCq
Received: from list by lists.xenproject.org with outflank-mailman.1507589.1700629 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xY07U-0001yH-MB; Mon, 30 Nov 2026 12:04:32 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1507589.1700629; Mon, 30 Nov 2026 12:04:32 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xY07U-0001yA-JI; Mon, 30 Nov 2026 12:04:32 +0000
Received: by outflank-mailman (input) for mailman id 1507589;
 Mon, 30 Nov 2026 12:04:31 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <xadimgnik@gmail.com>) id 1xY07S-0001y4-Ud
 for xen-devel@lists.xenproject.org; Mon, 30 Nov 2026 12:04:31 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xY07S-003y8q-Ax
 for xen-devel@lists.xenproject.org; Mon, 30 Nov 2026 13:04:30 +0100
Received: from [10.42.69.8] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <xadimgnik@gmail.com>)
 id 6b0d664d-8faa-0a2a0a5109dd-0a2a4508bd1a-4
 for <xen-devel@lists.xenproject.org>; Mon, 30 Nov 2026 13:04:30 +0100
Received: from [209.85.128.48] (helo=mail-wm1-f48.google.com)
 by tlsNG-c1860d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <xadimgnik@gmail.com>)
 id 6b0d664e-f659-0a2a45080019-d1558030d9f2-3
 for <xen-devel@lists.xenproject.org>; Mon, 30 Nov 2026 13:04:30 +0100
Received: by mail-wm1-f48.google.com with SMTP id
 5b1f17b1804b1-4bb64ef5a00so84876025e9.3
 for <xen-devel@lists.xenproject.org>; Mon, 30 Nov 2026 04:04:30 -0800 (PST)
Received: from ?IPV6:2a00:23c7:df82:3001:8e3:52db:f145:4055?
 ([2a00:23c7:df82:3001:8e3:52db:f145:4055])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb8538b3a7sm1032693985e9.3.2026.11.30.04.04.28
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 30 Nov 2026 04:04:28 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=20260707 header.d=gmail.com header.i="@gmail.com" header.h="Content-Transfer-Encoding:Content-Type:In-Reply-To:Content-Language:References:Cc:To:Subject:User-Agent:MIME-Version:Date:Message-ID:From"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796040270; x=1796645070; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:user-agent:mime-version:date:message-id
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=HHX7I+Jdx/AiXZ/XkzyNPqHcyD47PmjXcu6xv5y1/Z4=;
        b=H1UXSZCqegBjNvobpc9RRGabt96G/kurPvIthyz5hHRpGicNXEORA/8coDWtSFcqbp
         GUkxeIM/iEKw7RMVH1X8zeAlUhbzrz1u1L8B6o+yvGKpAToM6iNK8dipN1wq0ISt0RiB
         POxTno8JYWYqKz1ET3DzrEutH6bGKeW5Q5WhCOMQ/VSHkMYgg2UY6NONdg7b3sJrdDov
         TufydBt5dNYDw49bq3Qq/2cJWNx8u/mRrcQNkbRWzQuhN0ZyMVkyYqj8evZjJRSZA9/T
         dh623HiKysVD4VfCwBFFXO8gpunL2J31u4F0qXEBF+c14CVo0t8d+V5JibVJuAibj9AF
         P26w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796040270; x=1796645070;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:user-agent:mime-version:date:message-id
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=HHX7I+Jdx/AiXZ/XkzyNPqHcyD47PmjXcu6xv5y1/Z4=;
        b=X3H8QAFsoxAQNLZubwcAPRYqlkdRYU1t3VtHpRzv+MIH5gGAowHNwed87wg7r6RFep
         HDqrSe0AB/dUVRxRb01j9zpTZFQf902TK1hITu//GZOGn0lNRd3Gz7EaG/72dEfdTUHz
         uqrmw0VO2rRgd+TXDBOf6sVLnwqF/YAeWyGrDGtPM3qabDSwh+ljagXwMNqsswS5FuwK
         jAQTWb1Ku611nW04tBq3335iye+IeszdKGj3G52pYtkdSCsEPiCgi/e0pNTOCYbncitf
         n9Vchh9qX3qaaJ7Zix1NEMQznKDzl3/yU92wbIcfbGqbvrbkORqJbSf85QkB+5m0Gjo5
         0NxA==
X-Gm-Message-State: APuU4Z8sVmU5tgv7F2g3YrX+xiU7haTN5Na5bLEfltrMKMBoxMA/EZ0T
	IyXKTH7tEKAg5bxEc9CXo1feITAF4ula+6ty/6rrq8HPVRCbGjsPw6Wn
X-Gm-Gg: AZFdTZe/erGpKZOB9Nnj9ayQFjnnD31VnxVLUo23K4ic3o/lY3axXOV9ujrPdL3SKDM
	2843ja5Iej5g5owgRZtk6Ee/5VNQPKuaLl2Dwt9OYh/OBzB9qiKDoSPLo7l5nbzhMnuMfJB+L/U
	nKwWYR5tl4LHu5osrsU66fltIXI5bn4CGYUSgmiMk9R72H6tWctY37WPjH99Bbxlg5wJKK41dB0
	QWkenALq2uSwmE6ldQtjlMV17D1DHVcXdcI596PfUECt4oEH70ls8wcw8V5N53PDz+q7kxaeJQx
	cBprJZotGxoFlMuRO2yPz81d/iEI9yP13/IjGlsP24ygaOuFi9Z+boaKAeZ4aN59sbWjycw2YHX
	dFqCHgsIexi87J8Dzgs27da7Mj2e4yKX1kwY8jcWZEPajDR7sqMJm9ELZdPKCSQudc8mjbLcAsf
	UyZnp0cQcEwz2gUPr2gayp7z1UOZZ4uu7KI/w7+ypeBcu0s5Sjj2d7vY4ApBdt5uwmqmm7Y73dw
	5z09t+/ueZknmt4bdsGCQAGv9nJ6iuOJyRlF22nMa7vGLadDONBZwC6wwCy3EPqEwqnaxYgkUny
	Ee/e/y7bfhjwr4n3ZHgPhsriW0tai1RCLA0YawfPvCCQSuWG+2JvTgM4ZwPgJ6sQc2OatSsELij
	tFzgyF65L4thY
X-Received: by 2002:a05:600c:828e:b0:4a1:cd83:b23e with SMTP id 5b1f17b1804b1-4bb88786ddemr612526455e9.0.1796040269444;
        Mon, 30 Nov 2026 04:04:29 -0800 (PST)
From: Paul Durrant <xadimgnik@gmail.com>
X-Google-Original-From: Paul Durrant <paul@xen.org>
Message-ID: <2cb0d0c8-602e-4c4a-bf12-ca61797b34e4@xen.org>
Date: Mon, 30 Nov 2026 12:04:27 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v1 08/21] hw/i386/kvm/xen_evtchn: Fix off-by-one in
 do_remove_pci_vector()
To: David Woodhouse <dwmw2@infradead.org>, Paul Durrant
 <xadimgnik@gmail.com>, qemu-devel@nongnu.org
Cc: xen-devel@lists.xenproject.org, kvm@vger.kernel.org,
 Paolo Bonzini <pbonzini@redhat.com>, Peter Maydell
 <peter.maydell@linaro.org>, Stefano Stabellini <sstabellini@kernel.org>,
 Anthony PERARD <anthony@xenproject.org>,
 "Edgar E . Iglesias" <edgar.iglesias@gmail.com>,
 "Michael S . Tsirkin" <mst@redhat.com>,
 Richard Henderson <richard.henderson@linaro.org>,
 Marcelo Tosatti <mtosatti@redhat.com>,
 =?UTF-8?Q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>,
 Jason Wang <jasowangio@gmail.com>, Hui Peng <benquike@gmail.com>,
 Mark Syms <mark.syms@citrix.com>, Feifan Qian <bea1e@proton.me>
References: <20261124232247.23169-1-dwmw2@infradead.org>
 <20261124232247.23169-9-dwmw2@infradead.org>
 <8e8fa5ae-f30a-4e38-8aa8-cd46e3b4ca31@xen.org>
 <51d6301de00d83468af889fd4eda0e9cadf23ec4.camel@infradead.org>
 <7bdf9aad-dea6-4073-97eb-1c5d2535c9ae@xen.org>
Content-Language: en-US
In-Reply-To: <7bdf9aad-dea6-4073-97eb-1c5d2535c9ae@xen.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-c1860d/1796040270-CCF4F87B-998D35D1/0/0
X-purgate-type: clean
X-purgate-size: 1276
X-Spam-Status: No, score=-9.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 25/11/2026 13:31, Paul Durrant wrote:
> On 25/11/2026 05:03, David Woodhouse wrote:
>> On Wed, 2026-11-25 at 11:16 +0000, Paul Durrant wrote:
>>>
>>> I guess I'm missing a subtlety here, but the test only fires if pirq is
>>> a multiple of 64... so why is advancing to the next word by adding 64
>>> not correct?
>>
>> You're missing the same subtlety that I missed when I wrote it in the
>> first place: the loop *itself* does pirq++ every time, so when we do
>> 'pirq += 64; continue;' we end up adding *65*.
>>
>>      for (pirq = 0; pirq < s->nr_pirqs; pirq++) {
>>          /*
>>           * We could be cleverer here, but it isn't really a fast 
>> path, and
>>           * this trivial optimisation is enough to let us skip the big 
>> gap
>>           * in the middle a bit quicker (in terms of both loop 
>> iterations,
>>           * and cache lines).
>>           */
>>          if (!(pirq & 63) && !(pirq_inuse_word(s, pirq))) {
>>              pirq += 63;
>>              continue;
>>          }
> 
Given that (in off-thread discussion) this seems to be the least-worst 
way to fix this...

Reviewed-by: Paul Durrant <paul@xen.org>

