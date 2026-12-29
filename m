Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5D9C606A330
	for <xen-devel@archiver.kernel.org>; Tue, 29 Dec 2026 10:34:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QP8m+z8Q
Received: from list by lists.xenproject.org with outflank-mailman.1552055.1723772 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xiUX8-0004jw-Nt; Tue, 29 Dec 2026 10:34:22 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1552055.1723772; Tue, 29 Dec 2026 10:34:22 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xiUX8-0004jp-LI; Tue, 29 Dec 2026 10:34:22 +0000
Received: by outflank-mailman (input) for mailman id 1552055;
 Tue, 29 Dec 2026 10:34:21 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <oleksii.kurochko@gmail.com>) id 1xiUX7-0004jj-AU
 for xen-devel@lists.xenproject.org; Tue, 29 Dec 2026 10:34:21 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xiUX6-000J0y-Nj
 for xen-devel@lists.xenproject.org; Tue, 29 Dec 2026 11:34:20 +0100
Received: from [10.42.69.1] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b338ca2-02d0-0a2a0a5309dd-0a2a4501b61a-10
 for <xen-devel@lists.xenproject.org>; Tue, 29 Dec 2026 11:34:20 +0100
Received: from [209.85.221.45] (helo=mail-wr1-f45.google.com)
 by tlsNG-d62444.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b338cac-5bcc-0a2a45010019-d155dd2dd874-3
 for <xen-devel@lists.xenproject.org>; Tue, 29 Dec 2026 11:34:20 +0100
Received: by mail-wr1-f45.google.com with SMTP id
 ffacd0b85a97d-4f157907a7dso1788793f8f.2
 for <xen-devel@lists.xenproject.org>; Tue, 29 Dec 2026 02:34:20 -0800 (PST)
Received: from [192.168.1.6] (user-109-243-65-71.play-internet.pl.
 [109.243.65.71]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4eff8187493sm47573610f8f.33.2026.12.29.02.34.19
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 29 Dec 2026 02:34:19 -0800 (PST)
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
        d=gmail.com; s=20260707; t=1798540460; x=1799145260; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=znfgBLLtLyVOG+ANa4PfX36rVQgjgG02V4IoFU3TO4w=;
        b=QP8m+z8Q20E668M5OveSH9U4nWayh1QyleFB8mjYpU0Hqr/PfnOfRMGB5JThs2VDgP
         p3X2ke6SZuhAJByTBhcXhg2T5KmU+j9J504llnkpntkbtV/3i2Jg1qZ8cTrmVlV9Jyvo
         9J9hORXC1+hefaAMkuvIYX2Pn7L8r5ys/7vOdVEcwCGJL+tVAnnkJQBwlIEPDPAOiCPY
         T9sycDQkkeOBq7bPot+//SU5p/qzB7fnxiK4KY1efPreOra6YXZ+0uO4vN1n/qY9bFYt
         jNvdwO52ltzTXrBKE+yI5nROyQsZPAs1YY92EucldXwkCDal66I0DU9egn+oyVA3RsLu
         TewQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798540460; x=1799145260;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=znfgBLLtLyVOG+ANa4PfX36rVQgjgG02V4IoFU3TO4w=;
        b=XdUg+g8o7BHPkygy8DBiMbuhefd8bW8hTouTCqM2eer6SVOuUmXxpyJ4a1l69pfZfd
         2EpfUpozD2WC/XD6JeaCqjiBTgaUXvwGn8sBGl/wYABXWx8oVLc9mhK/HEOKUShShQsB
         SQZ4ShMSWJMdUWuqevzXcVq06f8o3lMjrtFeBPe9huL2/C1mDhPz+du69oMrVJvguXiJ
         cKeG7mTBjv1QjBRnk6/wxNzWzBROYW8Rw6Szvq9miZaBUcEMfNdUCOLciAuieJvWssWH
         01ylDVLNu932eqoVqOu4Iou2jAQJ9fucqKVzb6b8YL6NhNRFnxaNeNo4o4eYLXkf+rvS
         8NGA==
X-Gm-Message-State: AB4q+uFd6SXTY9njoCp9PZWb7pxpSuJY33At9TF9A88Yoktfi5/BFqpa
	RusxkHz2/468uDYs9gu3BMhA2/T3t4GdgOpkjapPCl4P9ApSSGg5trKV
X-Gm-Gg: AZFdTZdPeWn2CuNWhTe1DmPA+cEar0It5K+X52fJYJHR+KIXcbnJJVLynQxTRaflC55
	I6Is5QGj+wPNYiqnlv4GD6oV2Fif/kJm5wss/lV/t0m6QBRR9lU0iTUrwRO35iFmoNRpCkKfBg+
	C6eWufnLlP1SuyvHaR60hmmaopVSUMFRS3eKJjxIoLrqi6G+Fjr6hJXVeC0VZvQrGOTfQM3yyM5
	xYSDvykG5erwShcVPZOLLkzFZxhw/c3/IuZXBQjCRXWiVHN2qNnwLPEEqXbjhWLR/Lh3UfWowuj
	oPz8febpGhAqI0YJRrHVekVydiTud6is2Mw/wsteehX9oC5s0LIp91jh7PMN5kw0cpR9rymFP2P
	ZiyahO7FTXBuxrKMXDGwrVmTc5lMVPa00jqsc5ui0VhGS1cdWzWByy9HsE6e4+RR031a2ppiUeG
	OBEJtQsEIjiIT6zguPYG2jgguRwu/O7D1IoIIo1pbKPFiaRzwSf+FahslvZxCFIm/mCkwcl5V+S
	ZZNfTahMggHuQnnAWT+xk7NW3xvpyPrO3uFGqpoe3MStGmzDt9xsJZoMwsXZmdZlLcSwWDZ3foS
	FC/j3E/iFYaah+uffR3NjtAVpIin6V9qSfXjCKF/3hk+/pt9X2/EZHG/n6CATUwqGY2qBvhUAA3
	yvm7g2ZLjLFQTnwg3y2iZmh4v4TI3FyWlNJrZ0hIrRiFb
X-Received: by 2002:a05:6000:40de:b0:4ef:d98b:c09b with SMTP id ffacd0b85a97d-4f00e0e0ac6mr33969439f8f.40.1798540460013;
        Tue, 29 Dec 2026 02:34:20 -0800 (PST)
Message-ID: <904da44c-406c-4212-bfcf-8006e25f90ce@gmail.com>
Date: Tue, 29 Dec 2026 11:34:18 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 01/39] xen/riscv: don't advertise IDC structures in the
 vAPLIC DT node
To: Baptiste Le Duc <baptiste.le-duc@vates.tech>
Cc: xen-devel@lists.xenproject.org,
 Alistair Francis <alistair.francis@wdc.com>,
 Connor Davis <connojdavis@gmail.com>,
 Andrew Cooper <andrew.cooper3@citrix.com>,
 Anthony PERARD <anthony.perard@vates.tech>,
 Michal Orzel <michal.orzel@amd.com>, Jan Beulich <jan@xenproject.org>,
 Julien Grall <julien@xen.org>, =?UTF-8?Q?Roger_Pau_Monn=C3=A9?=
 <roger.pau@amd.com>, Stefano Stabellini <sstabellini@kernel.org>
References: <cover.1798106449.git.oleksii.kurochko@gmail.com>
 <cf3ceb7499c6a4ae9c606d3aa60d30a327c7c55b.1798106449.git.oleksii.kurochko@gmail.com>
 <1798466666.8631fc262581453bbf619ec5b2062170.1a2bcf7817d0005ffa@vates.tech>
Content-Language: en-US
From: Oleksii Kurochko <oleksii.kurochko@gmail.com>
In-Reply-To: <1798466666.8631fc262581453bbf619ec5b2062170.1a2bcf7817d0005ffa@vates.tech>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-purgate-ID: tlsNG-d62444/1798540460-BE4D75FD-82BB18A0/0/0
X-purgate-type: clean
X-purgate-size: 1954
X-Spam-Status: No, score=-9.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/28/26 3:04 PM, Baptiste Le Duc wrote:
>> vaplic_make_domu_dt_node() sizes the reg property of the guest's APLIC
>> node as APLIC_SIZE(d->max_vcpus), i.e. with an IDC structure per vCPU.
>> IDC structures are used only in direct delivery mode, which vAPLIC in't
>> planned to be supported: it is to emulate MSI delivery mode only, so the
> Typo: which vAPLIC isn't planned to support.
> 
>> interrupt domain of a guest holds none, and the region the guest is told
>> about is larger than the one there is.
>>
>> Advertise APLIC_SIZE(0), the domain control region alone, and rename
>> the parameter of APLIC_SIZE() to nr_idcs, as it is the number of IDC
>> structures rather than of CPUs. Drop the BUILD_BUG_ON() checking that
>> the size fits in a cell, as APLIC_SIZE(0) is a constant.
>>
>> Fixes: 3ecc6da8d633 ("xen/riscv: create APLIC DT node for guest domains")
>> Signed-off-by: Oleksii Kurochko <oleksii.kurochko@gmail.com>
> Nit: overall reword suggestion:
> 
>      vaplic_make_domu_dt_node() sizes the reg property of the guest's APLIC
>      node as APLIC_SIZE(d->max_vcpus), i.e. with one IDC structure per vCPU.
>      IDC structures are used only in direct delivery mode, whereas vAPLIC
>      emulates only MSI delivery mode and isn't planned to support direct mode.
>      The guest's interrupt domain therefore has no IDC structures, and the
>      region advertised to the guest is larger than the one actually emulated.
> 
>      Advertise only the domain control region, i.e. APLIC_SIZE(0). Rename the
>      parameter of APLIC_SIZE() to nr_idcs, as it counts IDC structures, not
>      vCPUs. Drop the BUILD_BUG_ON() checking that the size fits in a cell, as
>      APLIC_SIZE(0) is a small constant which always does.

I will take that into account in v6.

> 
> Except that, it lgtm. Thanks!
> Reviewed-by: Baptiste Le Duc <baptiste.le-duc@vates.tech>
> 

Thanks a lot.

~ Oleksii


