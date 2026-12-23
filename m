Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 189EB606A333
	for <xen-devel@archiver.kernel.org>; Wed, 23 Dec 2026 16:30:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NDG55Ew6
Received: from list by lists.xenproject.org with outflank-mailman.1546791.1721883 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgPE6-0006x6-0W; Wed, 23 Dec 2026 16:30:06 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1546791.1721883; Wed, 23 Dec 2026 16:30:05 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgPE5-0006wQ-Tw; Wed, 23 Dec 2026 16:30:05 +0000
Received: by outflank-mailman (input) for mailman id 1546791;
 Wed, 23 Dec 2026 16:30:04 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <oleksii.kurochko@gmail.com>) id 1xgPE4-0006g0-Dn
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 16:30:04 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xgPE3-002na1-N6
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 17:30:03 +0100
Received: from [10.42.69.12] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b2bf6e7-2eae-0a2a0a5409dd-0a2a450cea76-24
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 17:30:03 +0100
Received: from [209.85.167.43] (helo=mail-lf1-f43.google.com)
 by tlsNG-d25034.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b2bf70b-f479-0a2a450c0019-d155a72bc473-3
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 17:30:03 +0100
Received: by mail-lf1-f43.google.com with SMTP id
 2adb3069b0e04-5c56afafe3aso1629784e87.0
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 08:30:03 -0800 (PST)
Received: from [192.168.1.6] (user-109-243-65-71.play-internet.pl.
 [109.243.65.71]) by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c57ea0825csm2566676e87.49.2026.12.23.08.30.02
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 23 Dec 2026 08:30:02 -0800 (PST)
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
        d=gmail.com; s=20260707; t=1798043403; x=1798648203; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bpgf4OJa+V2udWFWYZ4zWcNS8wfzxkinMWXGMiQeJv4=;
        b=NDG55Ew654etQnUWrts9juEq1tblKRxauva5etAOP5g6Ym1TBlpgTSpH1wA9x1XxQz
         8TEljBpybLLXDwFO6wrU77MhWi8dtVZ7JkFkEJHBBhRS3NwyqeJfQEKY0Y1ML4loaWtB
         gPSfCcFLx3u4XtastJSobMEba/dXFDKWClrMV90doAxcytSvW2N4zKLlW7I9E+vljkud
         7/68IVogoFqdrtH2nYEgQj67dVuytRscsW+osPencWRJFkTm+jYjiJt126947tu1UzNQ
         XqEaf0Xa0OQ1v3ktxsaNJF58ASp/Kh7nBTV50o5zk8WRPhySK3x2tlDu13jDOI7vtOY2
         X3oA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798043403; x=1798648203;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bpgf4OJa+V2udWFWYZ4zWcNS8wfzxkinMWXGMiQeJv4=;
        b=rHdEXq8YRWL0YYTPHPpiypDiCQVaZhfRxrP4QQnKQlZjix5qZjfEYF9lZmlLugbfYF
         3TDmPj66UgLBkXUa8rZUHDaExnGkQiMArjebyuhQjqO4BZrI677Ib1wsMdC3vSlAAcz4
         J4JTMUZkWSqMDAQITMxE0Z1WYUOarqXbqIZqCd04FYVuPOoOS3+rVsumvhy12A/41bGC
         B4fIsQMQmYMyCW1xPzcV8HkNcr1tt5+PPwzWNC5IhKng6Ew0MSM6nK6KzebSkDkm1Zhm
         HU0oG+/Wv5ck+EVoa+eERFXRcXTrQN4sG2v1diD2Y06DnyPdhVhNfaOPKPg+nP/b5sRR
         JS7w==
X-Forwarded-Encrypted: i=1; AL+hErEY2jgz1XIDCDr7/g9/soxPU6hqzRK/6Z5z0Wf27nrzJycnEOJ0ZXxyRaZ/f2nIsUGsX1oGTYUhIfk=@lists.xenproject.org
X-Gm-Message-State: AB4q+uGemnhq827164Pahsf5tch3dSoBDkBN+d2DD6XxgDZ0zLEyeDGZ
	0am+H3lJALBjszJoH4zWq9aXIwrHT6Rs/PRe56oqs3S8lI6VpeKZJMNjE3NjRg==
X-Gm-Gg: AZFdTZe7aIv4ZkgqG1C8NaAItgSwgrl341OjoiUWjXES2xLKGZwRIE3bcFFfH5TYhDG
	sRCil7yyBrGdXkSf+U97PzlBLkKhPexF/5cwpdjUQuZzbbutNxHIsW1vufOh2yTEEDZDpBOE5Zb
	f+G91ZSPJ+PPueuOdvYqiIrwJczZfiiAMWRw1Y3mZ+Z0pNmo7xKpjtMRtAYwqFvDGJHUF8h4jKS
	lYM71+vcJ2Ff9newsesHjEAEpQQgY0JxIkmtKSDEhI638lD4qtILUNy85YU+qTiw7itx9u03zzA
	mIPmRpXxj0NVg0TKKEekd2XhahhCFNxRp5IRZ1t+S6JIfIGMJfMwf26ueEzs+RlWPxLOFh1l+9R
	qeIHUpnrQAu5y8pOqyFsknCFYcjxRMQdvp4+WA0iE4mZMyGuTT6vNqxGYwubX9ZGH9LiLwKVPYD
	rlFp3GQTMwKtT8nZwU+Yjk3P/+Bph3lA/my+iwp8tcn0WljXDujK4TgmHdR99IbIy9WEQ1LdCdQ
	Ch+sjxJqvIJfnY8PeeRgukIIcK9G6wV7NdlOOfe276d+QQAvEcS3wwCW3ZhDj5L7y6Iz+SW8/v9
	UXAq4MLGpL834M3OHpuMd9v+ANHJemVqz+iWr0tCIrkVjohXWpJJaY3WzAYSJL2K2vtEr+QR8zM
	enXBrFXdt9LePxjIH5cVzAU0=
X-Received: by 2002:a05:6512:10cf:b0:5c3:a1f4:ed9 with SMTP id 2adb3069b0e04-5c5a4013749mr1673288e87.55.1798043402751;
        Wed, 23 Dec 2026 08:30:02 -0800 (PST)
Message-ID: <4d5c6b59-07a0-4bbb-b64a-9521feb304ae@gmail.com>
Date: Wed, 23 Dec 2026 17:30:01 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] riscv/irq: Avoid double CSR write in local_irq_save()
To: Andrew Cooper <andrew.cooper3@citrix.com>,
 Xen-devel <xen-devel@lists.xenproject.org>
Cc: Baptiste Le Duc <baptiste.le-duc@vates.tech>
References: <20261223161115.167989-1-andrew.cooper3@citrix.com>
Content-Language: en-US
From: Oleksii Kurochko <oleksii.kurochko@gmail.com>
In-Reply-To: <20261223161115.167989-1-andrew.cooper3@citrix.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-purgate-ID: tlsNG-d25034/1798043403-76EDAA5B-70CBB298/0/0
X-purgate-type: clean
X-purgate-size: 838
X-Spam-Status: No, score=-9.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/23/26 5:11 PM, Andrew Cooper wrote:
> The C:
> 
>      unsigned long foo(void)
>      {
>          unsigned long fl;
>          local_irq_save(fl);
>          return fl;
>      }
> 
> compiles to:
> 
>      ffffffffc00029c0 <foo>:
>      ffffffffc00029c0:       10017573                csrrc   a0,sstatus,2
>      ffffffffc00029c4:       10017073                csrc    sstatus,2
>      ffffffffc00029c8:       8082                    ret
> 
> CSRRC already reads and clears SIE in CSR_STATUS.  There's no need to clear
> SIE a second time.

Nit: CSR_SSTATUS (CSR_STATUS is the Linux name).

> 
> Fixes: 137c08aa07d5 ("xen/riscv: introduce system.h")
> Signed-off-by: Andrew Cooper<andrew.cooper3@citrix.com>

LGTM:

Reviewed-by: Oleksii Kurochko<oleksii.kurochko@gmail.com>

Thanks.

~ Oleksii

