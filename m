Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D058606A31D
	for <xen-devel@archiver.kernel.org>; Wed,  9 Dec 2026 11:22:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lv1Tr+RQ
Received: from list by lists.xenproject.org with outflank-mailman.1519295.1707707 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbFkC-0008U2-DD; Wed, 09 Dec 2026 11:21:56 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1519295.1707707; Wed, 09 Dec 2026 11:21:56 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbFkC-0008Tu-8r; Wed, 09 Dec 2026 11:21:56 +0000
Received: by outflank-mailman (input) for mailman id 1519295;
 Wed, 09 Dec 2026 11:21:55 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92) id 1xbFkB-0008To-OW
 for xen-devel@lists.xenproject.org; Wed, 09 Dec 2026 11:21:55 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xbFkA-00Gyab-U4
 for xen-devel@lists.xenproject.org; Wed, 09 Dec 2026 12:21:54 +0100
Received: from [10.42.69.8] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b1939cc-e002-0a2a0a5209dd-0a2a45088d04-18
 for <xen-devel@lists.xenproject.org>; Wed, 09 Dec 2026 12:21:54 +0100
Received: from [209.85.218.53] (helo=mail-ej1-f53.google.com)
 by tlsNG-c1860d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b1939d2-f659-0a2a45080019-d155da35bc62-3
 for <xen-devel@lists.xenproject.org>; Wed, 09 Dec 2026 12:21:54 +0100
Received: by mail-ej1-f53.google.com with SMTP id
 a640c23a62f3a-c55725f83eeso95257566b.0
 for <xen-devel@lists.xenproject.org>; Wed, 09 Dec 2026 03:21:54 -0800 (PST)
Received: from [192.168.1.6] (user-109-243-65-71.play-internet.pl.
 [109.243.65.71]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c5597c51eb9sm69106066b.62.2026.12.09.03.21.53
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 09 Dec 2026 03:21:54 -0800 (PST)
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
        d=gmail.com; s=20260707; t=1796815314; x=1797420114; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Fy6HqHwWYHXHKzIMApdQFjVbUEuMWBCPf1fFZjEPUHU=;
        b=lv1Tr+RQEfGL2XhMQKYTqZQ3vOWhZ0gFxVe5O2NTZAJOlUkxrl8ShcvxJ8RNIVtwaV
         SAwB0vu9ueeL9QDJwb95n2xDzxnYwrhEMTNSZQF4lvbOVouiOSFxu0sHpMrGkbh7JGDH
         B/+XF+4scHogHah6T+VSxsTDpsKvvzMMX5UVdWb9mXz+PMC4b6UcKl00Sp2pYN3aA/oI
         UrCHaYyZrl7oYfo0RTeham23EUa7YjJMgKoRyENGKg4gNdJrYVa7txSE2A2/8TyJV5kB
         b5rQ333p8weqmtHbBrog3G6HOD/MPEE5eFus9ckt1QdTwiFCK6sSZzIbPBoyn67TIX0+
         +aQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796815314; x=1797420114;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Fy6HqHwWYHXHKzIMApdQFjVbUEuMWBCPf1fFZjEPUHU=;
        b=jhGovFoGl0bIFrJRGoPNZuWHrusBfjYhcIY6bOwmf7c9Zo1MHLFGIlGMf/zY6MEyJU
         wHHhJH0ig7Kapydpe9SVQaMjH9KGSMV0bGk0+cyLB6WZHDYIbppg+ICPUiGoi6bjU5k8
         TFyy+kTYFGji7f1Gjjq4Mba2OBOq12trqZhv7qu8Pq/X/aJpBHIn89Soxpozamr5n7ql
         uoPLnjwrBIKvugvRbIC0jztjm+X/kXZUG1Yx0jTTC0gs1YWKs8WyB95bf10AhF3AuYDr
         mLFN4oO50++QMNHNMHna5By6hDD5AXjSt1ysskaIlknNzFrm3Vg3v50REHGKMKP0oqYJ
         8Xhw==
X-Gm-Message-State: AB4q+uGaQwUjqkZ1v85MxuB4Ik5zOohGtYoGunPiZ3D14LZ3PFrSGc2O
	g+BwfQ+HbiwdqYRsnR8drKiDH/aquZFJoVKHa1+wuEAIvaLzwmUt1iNJ
X-Gm-Gg: AZFdTZcQg2JLrpCEj7Mt01cpfbXB5AHdIIIN2hjJppZtEN/qbK0t5e8A8u4jC29ERAY
	6f8JMLwyB/jblH7+CfsVsShJZeuP0pjW5izyS1Wjgd9niJLgXCGXyHgx3lG+hMDL/IOlL7BWI9/
	ySExrF+TCCi49M609/L/98zbxum8r3+8OzUVBq71olnHBw4ApzvArjE0nzXmNO1Gx6Yxa95gv0k
	kXhdNAJlQMhqf9kOQircdCmARnacXG2ZsLol01UPKIWHexOUObomy3+LrtVeAbNmQQxRMDKpcl3
	7UrvZXZ8sa2qAgJTZPDdSucWFIghEQbxWRJmz7J/AYstTTh3cbixYz5essJVmawh9kJDuqfl1Hk
	XC8ghizppre41fywz3QDCwK4LUX4yQvnk4YYR1YpV2L4ikHn5KxbZ8pZ7GkoTLM06wa60OsfUGu
	DFPwglDQHVWucBbYrpfSWGNn5w9iMzQuYPWMpsIzu/ebHcGT1pU8elMzKppOF3oUir6+qNSgPyC
	6aVprQ4/hNWrZ2crOznQqig0noOlikQzEamgHc+mgP+CC3d+M4wsgwFsx5CzrMJ8TNRHcunXRbP
	vUIUpQ5RzBk9h4ZOyAs+TVubkrgOQ2nAXquqB+35W1Iz9fQsJe0MVq0AT1innZkZKS8EIJSCusZ
	lXHhblACrFPGDKMKyoexhedc=
X-Received: by 2002:a17:906:a894:b0:c55:455d:18d1 with SMTP id a640c23a62f3a-c55961d110dmr148340966b.35.1796815314353;
        Wed, 09 Dec 2026 03:21:54 -0800 (PST)
Message-ID: <0dab5fe1-27dc-462b-9fb3-312142fa1e13@gmail.com>
Date: Wed, 9 Dec 2026 12:21:53 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] xen/riscv: look up exception table entries by faulting
 address
To: Baptiste Le Duc <baptiste.le-duc@vates.tech>
Cc: xen-devel@lists.xenproject.org, Bruno Verachten <gounthar@gmail.com>,
 Alistair Francis <alistair.francis@wdc.com>,
 Connor Davis <connojdavis@gmail.com>,
 Andrew Cooper <andrew.cooper3@citrix.com>,
 Anthony PERARD <anthony.perard@vates.tech>,
 Michal Orzel <michal.orzel@amd.com>, Jan Beulich <jbeulich@suse.com>,
 Julien Grall <julien@xen.org>, =?UTF-8?Q?Roger_Pau_Monn=C3=A9?=
 <roger@xenproject.org>, Stefano Stabellini <sstabellini@kernel.org>
References: <20261203165520.163545-1-oleksii.kurochko@gmail.com>
 <1796381323.8631fc262581453bbf619ec5b2062170.1a240abaf230003875@vates.tech>
 <66ec9720-8959-44ec-98b7-4f1d644ff560@gmail.com>
 <1796740021.8631fc262581453bbf619ec5b2062170.1a2560cfb7a000ad91@vates.tech>
Content-Language: en-US
From: Oleksii Kurochko <oleksii.kurochko@gmail.com>
In-Reply-To: <1796740021.8631fc262581453bbf619ec5b2062170.1a2560cfb7a000ad91@vates.tech>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-purgate-ID: tlsNG-c1860d/1796815314-D6D4087B-533DDB83/10/73395122804
X-purgate-type: spam
X-purgate-size: 428
X-Spam-Status: No, score=-4.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/8/26 3:26 PM, Baptiste Le Duc wrote:
> On 2026-12-08 09:28 +0100, Oleksii Kurochko wrote:
>> [ ... 29 lines skipped ... ]
>> I will add:
>>    Co-authored-by: Oleksii Kurochko <oleksii.kurochko@gmail.com>
> I think the common way in Xen to do it (according to previous
> patches) is with a Co-developed-by instead of Co-authored-by.
> 

Oh, right, I think I just confused the things.

Thanks.

~ Oleksii

