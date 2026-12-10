Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23419606A31D
	for <xen-devel@archiver.kernel.org>; Thu, 10 Dec 2026 15:42:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UC2wdk3F
Received: from list by lists.xenproject.org with outflank-mailman.1521814.1709357 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbgI5-0006Xy-Dc; Thu, 10 Dec 2026 15:42:41 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1521814.1709357; Thu, 10 Dec 2026 15:42:41 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbgI5-0006Xr-A7; Thu, 10 Dec 2026 15:42:41 +0000
Received: by outflank-mailman (input) for mailman id 1521814;
 Thu, 10 Dec 2026 15:42:40 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92) id 1xbgI4-0006WN-A6
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 15:42:40 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xbgI3-009J1l-N9
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 16:42:39 +0100
Received: from [10.42.69.9] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b1ac861-bab6-0a2a0a5309dd-0a2a45098a3a-42
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 16:42:39 +0100
Received: from [209.85.208.52] (helo=mail-ed1-f52.google.com)
 by tlsNG-bad1c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b1ac86f-be1a-0a2a45090019-d155d034a872-3
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 16:42:39 +0100
Received: by mail-ed1-f52.google.com with SMTP id
 4fb4d7f45d1cf-6b87a1a2babso2009318a12.0
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 07:42:39 -0800 (PST)
Received: from [192.168.1.6] (user-109-243-65-71.play-internet.pl.
 [109.243.65.71]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c5597c4e7a5sm198402866b.58.2026.12.10.07.42.38
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 10 Dec 2026 07:42:38 -0800 (PST)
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
        d=gmail.com; s=20260707; t=1796917359; x=1797522159; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wEVSEjc1EH2mmZgG1vHsjc1JuiDHi8AX6gVVuTI2R5Q=;
        b=UC2wdk3FtQGd2xNM35rtlRHQEqXgKfAL9Lcon9BEHNQSpHuV+3ibHzsNqQ4xCCtgI2
         1DYm9ile3jyu7AvEtYNEgCh92gB06NDkC0ICBr/nE++kbvr2BlWv0PUuNASHnZadBnsZ
         JIvCAGYgaFkisbgY+UTWttCMFErYaH7Qx5P67vV8pK1in/egHO3BGdHJgIf7YfAMZhvN
         GLb5DuVw33N4ewLrj5K9ChxdzzlrnUCQW2atRJzazbR4QFg6SKOtB25qyp7SKLmuYf25
         G944hci9Y4NjMZYnbGDWad+CQ3nvCW/RI2VTPmF4eGaE0rh2nSkwcGPiMA8n1K0LlhE5
         vrnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796917359; x=1797522159;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wEVSEjc1EH2mmZgG1vHsjc1JuiDHi8AX6gVVuTI2R5Q=;
        b=Gvc9AhT04qbHHJTJksBnHQ7A/FqUbfAj3vt6p2d4vVf7/9m4djkjz4JnRnm2sfSa49
         oY/x7CGP+j1jzgI3rXQ5TDdzcbYJkRhQ8/skqMAdmcSo9ncXtWQ7Lu0HU8WUl8x/mGxR
         cnBihnGQ0nXREmR25LxJ53J/QP64lMW3kVjBW7mTz8lho6uu6FWQX3eJclt92MPOlwtk
         FqGPvcaZQOcxVujlM655NIFFtb42sUw23S08JUWju0kVtvedfR2Gut7VcyYTv7JKb5Ml
         FUP117HSnpdqAlH0sWKr6WY88ttam+WOzmE57eYnIuY7XZ+UGONxCsu7dZo3zQSIfyhD
         UH4g==
X-Gm-Message-State: AB4q+uFUhIqXGvXGEy/mn/ev+OtxRS5dGI2wA4na1FUuWtGK4vnLWfcU
	/o6Lryf2czAWlyzQhje+r0XVjF9trJs970nem/UyM8N67YjlDuQZdyi0KARemQ==
X-Gm-Gg: AZFdTZch5hc22841Tuca/1k3/NptA45ca20W0sUN7eHPNqRjomKkhuYVaDZZTGLPW3V
	M6qQQlKbzi32UVfIN2X80sB81PTaBxtggiNoyQ36Hj2TjPAOpapR8cLfFqI2qjju8ZbtYLJgjaH
	md0INE4x64P8boGCw+ze2Kh4aPCbuLxMC2E62rAD3Rd2AlbBb86KHe2ThDaHPB6oysk6LFo+f/Q
	2z10MVFPPu1c17C35qQTZ3eyD0kAE7J5MB3YiIQV4o+siCRzQRX+cW4Oi0ldrTTslLqh+dcvv9e
	86RWRmWhXLOLGP25BY6zJe6y4cf3T3I3ODqkL2wy49AgDTtoMUoVO8Qf5bIrlTBlUecHyScrTOi
	ZP0w8BAYEAzhY1etu527oFQ3dX+DavXTBqoqAhh3ntm4DWUefQ8pgI5QygDDpo8rO+qMSLMNqYm
	oRhisd8Y8ncLFJxw3jKMVkScXQ2k6ZUEO1B0o8UEH9opoym5kCzYNn/X/DgFJAP9G/WAbgTHvWA
	Gvj13cZp2BOWF4KaIvqBaZJmtX6eCOBAueHFalqOpi0MUlqpbYbdg2T87TQRCuONA4P+POhl26C
	SedBD1Yp5DVGlnauXLW+yF5GxPzzqFW7DOCneM2+di0U7wSamA+nsTJrDz4f4TLiNbje80FBZCe
	fig==
X-Received: by 2002:a17:907:3e21:b0:c54:a163:d225 with SMTP id a640c23a62f3a-c55acbca6aemr216965266b.27.1796917359079;
        Thu, 10 Dec 2026 07:42:39 -0800 (PST)
Message-ID: <f0121654-6366-4f06-8622-9ac851fb622c@gmail.com>
Date: Thu, 10 Dec 2026 16:42:37 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 07/42] xen/riscv: introduce device-agnostic MMIO
 emulation dispatch
To: xen-devel@lists.xenproject.org
Cc: Romain Caritey <Romain.Caritey@microchip.com>,
 Alistair Francis <alistair.francis@wdc.com>,
 Connor Davis <connojdavis@gmail.com>,
 Andrew Cooper <andrew.cooper3@citrix.com>,
 Anthony PERARD <anthony.perard@vates.tech>,
 Michal Orzel <michal.orzel@amd.com>, Julien Grall <julien@xen.org>,
 =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>,
 Stefano Stabellini <sstabellini@kernel.org>,
 Baptiste Le Duc <baptiste.le-duc@vates.tech>, Jan Beulich <jbeulich@suse.com>
References: <cover.1794562488.git.oleksii.kurochko@gmail.com>
 <3fad8494f657cf24524befaff9d593c4fbeea515.1794562488.git.oleksii.kurochko@gmail.com>
 <1795797728.8631fc262581453bbf619ec5b2062170.1a21de2bb3d0004767@vates.tech>
 <41817f7c-a2cc-41ab-9fa0-406d80556947@suse.com>
Content-Language: en-US
From: Oleksii Kurochko <oleksii.kurochko@gmail.com>
In-Reply-To: <41817f7c-a2cc-41ab-9fa0-406d80556947@suse.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-purgate-ID: tlsNG-bad1c0/1796917359-3B2DC034-AC42E8BB/10/73395122804
X-purgate-type: spam
X-purgate-size: 1821
X-Spam-Status: No, score=-14.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/9/26 3:17 PM, Jan Beulich wrote:
> On 27.11.2026 17:42, Baptiste Le Duc wrote:
>>> [ ... 206 lines skipped ... ]
>>> --- /dev/null
>>> +++ b/xen/arch/riscv/mmio.c
>>> @@ -0,0 +1,205 @@
>>> +/* SPDX-License-Identifier: GPL-2.0-or-later */
>>> +
>>> +#include <xen/bsearch.h>
>>> +#include <xen/lib.h>
>>> +#include <xen/rwlock.h>
>>> +#include <xen/sched.h>
>>> +#include <xen/string.h>
>>> +#include <xen/xvmalloc.h>
>>> +
>>> +#include <asm/current.h>
>>> +#include <asm/mmio.h>
>>> +
>>> +#define MAX_IO_HANDLER  16
>> Nit: Only one blank is needed here.
>>> [ ... 70 lines skipped ... ]
>>> +/*
>>> + * Check alignment and dispatch a decoded MMIO access to a registered
>>> + * handler. On success (0), info->data holds the read value for loads.
>>> + *
>>> + * There is no "retry" outcome to handle: find_mmio_handler() returns a
>>> + * copy of the matching handler taken under vmmio->lock and the ops
>>> + * structures are never freed, so the lookup result cannot go stale
>>> + * between finding the handler and invoking it.
>>> + */
>> Nit: As do_mmio() is non-static, this comment would better live on its
>> prototype in asm/mmio.h.
>>> [ ... 45 lines skipped ... ]
>>> +    /*
>>> +     * The array is kept sorted by base address, so rather than appending and
>>> +     * re-sorting, find the slot the new region belongs to and shift the tail
>>> +     * up by one.
>>> +     */
>>> +    for ( i = vmmio->num_entries;
>>> +          i > 0 && handlers[i - 1].addr > addr;
>>> +          i-- )
>> Nit: This fits on a single line.
>>
>> Preferably with these adjusted:
>> Reviewed-by: Baptiste Le Duc <baptiste.le-duc@vates.tech>
> 
> Acked-by: Jan Beulich <jbeulich@suse.com>

I've applied all the Nits.

Thanks for R-by and Acked-by.

~ Oleksii


