Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F12EB606A325
	for <xen-devel@archiver.kernel.org>; Thu, 10 Dec 2026 14:40:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=smwtskQ6
Received: from list by lists.xenproject.org with outflank-mailman.1521743.1709302 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbfJL-0003xk-Pp; Thu, 10 Dec 2026 14:39:55 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1521743.1709302; Thu, 10 Dec 2026 14:39:55 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbfJL-0003xd-Ma; Thu, 10 Dec 2026 14:39:55 +0000
Received: by outflank-mailman (input) for mailman id 1521743;
 Thu, 10 Dec 2026 14:39:54 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92) id 1xbfJJ-0003xX-VL
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 14:39:54 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xbfJJ-0066fm-4b
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 15:39:53 +0100
Received: from [10.42.69.1] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b1ab9b8-8faa-0a2a0a5109dd-0a2a4501eb28-4
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 15:39:53 +0100
Received: from [209.85.208.47] (helo=mail-ed1-f47.google.com)
 by tlsNG-d62444.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b1ab9b8-5bcc-0a2a45010019-d155d02fe5b9-3
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 15:39:53 +0100
Received: by mail-ed1-f47.google.com with SMTP id
 4fb4d7f45d1cf-6b547d6c07bso922745a12.1
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 06:39:52 -0800 (PST)
Received: from [192.168.1.6] (user-109-243-65-71.play-internet.pl.
 [109.243.65.71]) by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6be66660a10sm1854235a12.26.2026.12.10.06.39.51
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 10 Dec 2026 06:39:52 -0800 (PST)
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
        d=gmail.com; s=20260707; t=1796913592; x=1797518392; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=csRpLJHBqEEUj5KCg2Boz+7QHaO7qETJX19h2vh51QU=;
        b=smwtskQ6M85egoCx2QP43tcSRUX516/KoDXGV58xhxtn5fzgBMkBZzITiNi0qTYOlb
         ybnW3NdDdscfD3GmNH3XeKTjeAuW15rX7NyMXQ5SFAKoFcSA+FRGv+46xekuBBmrRqWk
         wByNMPRchDksujablVF3iiTLtIwoY+jVvX3tKCjAGyLhnU15NVI4LS8bjseLoWJO6ESn
         cJz1yR5vp4E4y+L16/ZQBtNtfEkRTY1D0DBKyfQEJZzLobA6ucOYZlbjeWRwOcJMveyg
         0ZC1x8iaOnyVU2PydWHiY8HhGog60Ia4PR0pu5iBMKyQm02hg0xtj/eLpg1xtG9wiXLX
         /i5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796913592; x=1797518392;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=csRpLJHBqEEUj5KCg2Boz+7QHaO7qETJX19h2vh51QU=;
        b=cGJHGRUH4N3I2L2BtOgGFm7na7bC5e5ikDzFEzJ5jaEqkZdkbi3u6Q/XzivBgZwKpu
         8JtR8qH0Cwm6OvKEknr8yQXP2Is38kKl4L7fa5FvRhkDFocfXsBz8ArSsorMATNisycw
         xvpcB2kALn/5dpiFU6nuHANWTz2LQrj9fFtoX9etpRliNjGxqYNNqm3FJi41KPaTsEah
         PbTvrOgMnMiOTzaNaxk34jAtXzkl845ye3v7hj/4SGkFBNvT0UixSTUnWkXVKZDayMHs
         P2X5natLNjtJHd0Bd46haizjFj7v+sj6IWBYMgEStO4f2FvFDX9aOatT8knoGDli9y1J
         /fpg==
X-Forwarded-Encrypted: i=1; AL+hErHbAbsG378a7gkMKoOLh8aNQi8CKJgEmue4obeYrUVnC7rblI2A11tIC1W/4Jwj7sNrJEp77hvwYo0=@lists.xenproject.org
X-Gm-Message-State: AB4q+uFMDec79cs8wy5G4spY4JAnZ1YRW6pbvIehKGwNK2QBRWYoaAmJ
	3B0LyEfMYatfsx3qo4iWtQ7P2PSs8rQ/tYSkDfTQFmz3os7mX6FGeaeQ
X-Gm-Gg: AZFdTZcSBDTTK7xdtEkMaQG9BPdmev7yGuBeixJX4ZHkIe+QnzB7o8xYmZylSWVUkWW
	vZoI4HJrChDX0Q2FRCsXud2AOVKxpo363cdwBhZkelTWJNQXAd/9tF4L3Y9tOYgDbjEf0uJtKLA
	z3rj0sks2Kzr12TJQcvSAVsBwjWZXqAQka/am30sAqA++4hLuYzZxF6L3/2U8g78Rgr0a2T5aWB
	Yh8dvcwY0/cUcF0v+FTsgDvoBG4AAT1x1oE+wuvZnL4mkIQuXC/r8q7t1cvS6liwIoTGGJ5SBYJ
	xAp1JjSthvGZo20Wqhub8Pfl5CUO9xK3k5w56w7SVw2KDfXWctytERV1xWlBLNhMg4aSSo6tLUm
	TS9q/c5zUSwbu4yqdAJKZhp9tFtYs7D1FJNbKlCO9PqLJQD7s0vEJrv/cDqlJjAnL7x4zI4TgL3
	auvizjwUBp1eDB28bI1f3R3n8IyGLGVxMuECAywLm/s49T2qxeZMO73GYWvTTmk5AMP0M4RTnqM
	vGjew0a2p90fllshPA8a06AhVqI7tcOfj/weo3dcWsLq3OlEGHxv5GlbQG7CuNQzqmYM4DZkdDR
	g6n1rIxFPrYSqZ4slAD+dSyj+kttBYuqTtqfDVcp+CTVErcTz3+f53euyV9i1TM8AAk0Bn9VXHT
	pEraxhu6j4A1bkCEb0B82zz8=
X-Received: by 2002:a05:6402:2815:b0:6ba:3134:8f00 with SMTP id 4fb4d7f45d1cf-6be65fe3146mr4307944a12.22.1796913592338;
        Thu, 10 Dec 2026 06:39:52 -0800 (PST)
Message-ID: <0f5314e8-8c19-47ed-a5e4-646e587b6329@gmail.com>
Date: Thu, 10 Dec 2026 15:39:51 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/2] xen/riscv: let guests access the sstateen CSRs
To: Carlo Caione <ccaione@baylibre.com>, xen-devel@lists.xenproject.org
Cc: Alistair Francis <alistair.francis@wdc.com>,
 Baptiste Le Duc <baptiste.le-duc@vates.tech>,
 Connor Davis <connojdavis@gmail.com>,
 Andrew Cooper <andrew.cooper3@citrix.com>,
 Anthony PERARD <anthony.perard@vates.tech>,
 Michal Orzel <michal.orzel@amd.com>, Jan Beulich <jbeulich@suse.com>,
 Julien Grall <julien@xen.org>, =?UTF-8?Q?Roger_Pau_Monn=C3=A9?=
 <roger@xenproject.org>, Stefano Stabellini <sstabellini@kernel.org>
References: <20261210-riscv-guest-stateen-v1-0-dba5e7374985@baylibre.com>
 <20261210-riscv-guest-stateen-v1-2-dba5e7374985@baylibre.com>
Content-Language: en-US
From: Oleksii Kurochko <oleksii.kurochko@gmail.com>
In-Reply-To: <20261210-riscv-guest-stateen-v1-2-dba5e7374985@baylibre.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-d62444/1796913593-BEAD05FD-262C4EA1/10/73395122804
X-purgate-type: spam
X-purgate-size: 1423
X-Spam-Status: No, score=-4.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/10/26 10:56 AM, Carlo Caione wrote:
> Guests are told about Smstateen in "riscv,isa" whenever the host has it,
> yet bit 63 of the hstateen CSRs, which controls VS-mode access to the
> matching sstateen CSR, is never set. Any guest access to sstateen0-3
> hence raises a virtual instruction exception, delivered to the guest as
> an illegal instruction one: the guest can't use the only CSRs the
> extension provides it with.

Before doing a deep review, is there a concrete use case for allowing 
guests to access sstateen* registers?

sstateen0 primarily gates U/VU-mode access to user-level state like 
Zfinx (FCSR, bit 1) and Zcmt (JVT, bit 2). Since Z*inx and Zcmt support 
in guests is quite niche (and I haven't seen production boards or DTSes 
requiring this for guests), it might be premature to add guest support 
for sstateen*. All other bits looks like it will be a very rare case 
when guest will need such access.

Wouldn't it be cleaner to hide smstateen/ssstateen from the guest ISA 
array (riscv_isa_ext[]) until a real use case arises?

Let me know your thoughts. If the consensus is to keep this 
functionality, I’m happy to proceed with the full review.

I also checked Linux code how it is using s*tateen* and it seems like it 
is used only in the case of KVM and for this case we're pretty far to be 
able to have kind of nested virtualization.

~ Oleksii



