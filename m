Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1825606A31D
	for <xen-devel@archiver.kernel.org>; Mon, 14 Dec 2026 16:35:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ruqTaD/n
Received: from list by lists.xenproject.org with outflank-mailman.1530280.1712948 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xd915-0006CB-Cq; Mon, 14 Dec 2026 16:35:11 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1530280.1712948; Mon, 14 Dec 2026 16:35:11 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xd915-0006C4-AA; Mon, 14 Dec 2026 16:35:11 +0000
Received: by outflank-mailman (input) for mailman id 1530280;
 Mon, 14 Dec 2026 16:35:09 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <oleksii.kurochko@gmail.com>) id 1xd913-0006By-NI
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 16:35:09 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xd913-007d3a-0E
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 17:35:09 +0100
Received: from [10.42.69.10] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b201abc-bab6-0a2a0a5309dd-0a2a450a870e-2
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 17:35:08 +0100
Received: from [209.85.221.53] (helo=mail-wr1-f53.google.com)
 by tlsNG-4011c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b201abc-f2d2-0a2a450a0019-d155dd35e4b8-3
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 17:35:08 +0100
Received: by mail-wr1-f53.google.com with SMTP id
 ffacd0b85a97d-4a34ffd3e39so2328917f8f.0
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 08:35:08 -0800 (PST)
Received: from [192.168.1.6] (user-109-243-65-71.play-internet.pl.
 [109.243.65.71]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e64cc9cbc9sm11054938f8f.37.2026.12.14.08.35.07
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 14 Dec 2026 08:35:07 -0800 (PST)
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
        d=gmail.com; s=20260707; t=1797266108; x=1797870908; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vDUXqSakuWZ+bIFOd3tmW9sHrjwNM2/IFjnUqSs4i8Y=;
        b=ruqTaD/n4ULwRDRAvrmFhPGeZpf7DqlJNCv4C3HeMkVgf+hRq4epkTTxM690sNO9a4
         7N6FUyvuHAdRDEabgKEYXbadwk3f98ltMuyE9aFT4euOEYTBKzV2wj8JxuFfQnb/BIJ+
         ZrKgT9d3prScOX94XWXyju1qTYcE4NIZcUf7+Npg9+TRo/ZF6LlW+RdytPl9fgcoMwYZ
         VsPGzp/7eLu36C54hbhky8XrY6/IJdL4gyuXeAMSeCA3xPqDrm3a3ViFqSClPcHiNSlp
         okSOxkFyHg6oKkvTbmrfnuFBRLONXXLg1WZTC8tGpoWrYifrnUfjxcbr/h3xqMEFsa3b
         c4rA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797266108; x=1797870908;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vDUXqSakuWZ+bIFOd3tmW9sHrjwNM2/IFjnUqSs4i8Y=;
        b=FpuIaBnmO7yiAuqpY56oEU7Ez7r3sGxVse2+qAE1kCxTXdRThzeUFZO5IgqeiAGXtr
         M9eBrtSLqNh3fS7Ezf7KFj0fugS3JYcX7PEP4tg7DVOkAIM6s67Gf/o3NJPD64OJrJIW
         DLU2mY92eRDrGCaPdTWm+RGH3FfHZYMry6O2TnrICH6k2cPTNJ6Xhc6HHi6I//v37idX
         +gXs27mlezwNso4HFnKjP91t+1ftgluxs15uJhOVbSk6+1d1NdofeCQ7GLVYFyeVeL/o
         bfa2+nfGiDVQAUwihJ4U/f8OQ9BS8h/I+KIgR6KBMgSUjmE9bgii9Tn2b14eoWq1kVuX
         zqhA==
X-Gm-Message-State: AB4q+uHr0T2V8SBv0sA4ABd1vjnKO69d/ohfX2AC5nQIFVciMweJXZ0e
	R9wJN1vti/cyVs+73pus8a5SWuE415NEWMsPFWlzgUT92M1ZUGVs5dWL
X-Gm-Gg: AZFdTZdRdM0Zm10rpQFqiVHadkcsyASixxFqN/0rI5KJmaBGTgGvkJFhnETmQYgQDex
	CoB797L2sHn3YMd2IXXocNcb8EIBDHAMOCkTCOTD1wH0hlc/BoHbOyNiIb8zUkHcnaYMuO4C5PY
	CLpDpgsgTwt1Uz74mXf4VdCPwCqEDOWuLXwExXt5Cl6JxZDKvCiethf4cMqpRnBSZqmjB4UxyTn
	n82kZT83ABndo4h2ImwHJ1oKppqXuQM8uLrlraRA77fJxtoKxapsNiABftGzLIJtF8KjEEsW6aN
	v8yczqdW5xkH7LISeeg74qGJJidtd0aF50fChOuktERjCi9I4RXIEFN1FfPIRoMV0UO41s+JT+n
	LDltA7AJVH9KPRci5cpvBxs84nwKf7CvW2pj4tZLdA0PIH5rnW0DokARGDf+7Dc4PC2uj3aQgAK
	NwicQPF5bgiWFWMYvgXwXiY8vLvpKS83rXkgpvkk92FXiNdZ4iu4Ms5vy90M+Fa3uLxAZcv4G0j
	+xif+XQ1P5MalLmhbQjOhOtw50ubeBDtjN6EhAe+Py9QH9ql9VAHanURUS0THUEgRLCBEuvNH4o
	eL5ajSL7Kkqt1DQjO2cI1BbQJ6lgSPBE2mVMQxSa9feCWMzce/eGLralE+UsiKCh21g54T5YZlz
	ycw==
X-Received: by 2002:a05:6000:40cd:b0:4df:5f43:cdec with SMTP id ffacd0b85a97d-4e5590ce6camr11134918f8f.55.1797266108235;
        Mon, 14 Dec 2026 08:35:08 -0800 (PST)
Message-ID: <cd289a82-bbdd-4f50-a28a-e8d17407c564@gmail.com>
Date: Mon, 14 Dec 2026 17:35:06 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 21/42] xen/riscv: add guest load emulation for trapped
 MMIO accesses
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
 <21be4f2eb080dde50e18c4d1c948570bdd01e27a.1794562488.git.oleksii.kurochko@gmail.com>
 <1797258940.8631fc262581453bbf619ec5b2062170.1a274fb0f36000a182@vates.tech>
Content-Language: en-US
From: Oleksii Kurochko <oleksii.kurochko@gmail.com>
In-Reply-To: <1797258940.8631fc262581453bbf619ec5b2062170.1a274fb0f36000a182@vates.tech>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-purgate-ID: tlsNG-4011c0/1797266108-51AC4CFC-6F98AAE7/0/0
X-purgate-type: clean
X-purgate-size: 809
X-Spam-Status: No, score=-4.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/14/26 3:35 PM, Baptiste Le Duc wrote:
>> [ ... 111 lines skipped ... ]
>> +    /* A load into x0 discards its result. */
> I'm not sure to understand this comment, is it describing h/w behavior
> as x0 always read as zero?
> 

Yes, it's the architectural behaviour: x0 is hardwired to zero, so a
load into it still performs the access (which matters for MMIO, where
a read may have side effects), but its result is discarded. Skipping
the write also keeps regs->zero at 0, which guest_gpr() relies on when
x0 is a source operand. I'll reword the comment to say so:

     /*
      * Per the ISA, x0 always holds zero: a load into it still takes place,
      * but its result is discarded, and regs->zero has to stay 0.
      */

Is it clearer now? Better suggestions?

~ Oleksii

