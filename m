Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DD9A606A31F
	for <xen-devel@archiver.kernel.org>; Tue, 29 Dec 2026 08:55:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iwIfSvUz
Received: from list by lists.xenproject.org with outflank-mailman.1552033.1723737 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xiSzj-0006q7-6y; Tue, 29 Dec 2026 08:55:47 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1552033.1723737; Tue, 29 Dec 2026 08:55:47 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xiSzj-0006q0-4E; Tue, 29 Dec 2026 08:55:47 +0000
Received: by outflank-mailman (input) for mailman id 1552033;
 Tue, 29 Dec 2026 08:55:45 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <oleksii.kurochko@gmail.com>) id 1xiSzh-0006pe-By
 for xen-devel@lists.xenproject.org; Tue, 29 Dec 2026 08:55:45 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xiSzf-008FfY-M9
 for xen-devel@lists.xenproject.org; Tue, 29 Dec 2026 09:55:43 +0100
Received: from [10.42.69.8] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b337569-e002-0a2a0a5209dd-0a2a4508844a-38
 for <xen-devel@lists.xenproject.org>; Tue, 29 Dec 2026 09:55:43 +0100
Received: from [209.85.221.42] (helo=mail-wr1-f42.google.com)
 by tlsNG-c1860d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b33758f-f659-0a2a45080019-d155dd2abd43-3
 for <xen-devel@lists.xenproject.org>; Tue, 29 Dec 2026 09:55:43 +0100
Received: by mail-wr1-f42.google.com with SMTP id
 ffacd0b85a97d-4f1506ad89cso1790915f8f.1
 for <xen-devel@lists.xenproject.org>; Tue, 29 Dec 2026 00:55:43 -0800 (PST)
Received: from [192.168.1.6] (user-109-243-65-71.play-internet.pl.
 [109.243.65.71]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f135d086desm42787671f8f.32.2026.12.29.00.55.42
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 29 Dec 2026 00:55:42 -0800 (PST)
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
        d=gmail.com; s=20260707; t=1798534543; x=1799139343; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JSo5hyP0Karg20lSBw+R7qeDK2Jg7ypDge2elfsUkKw=;
        b=iwIfSvUzRSjB1pYZL/JZ+F2FxUPY43jSO+dR7+NhX5Ofrn5Sj6PeyinhvnZGlM8A1q
         SGV6jgSYyu1X+TyhyvKQyW8rFm5qXKBzpmV6VEgOM5XQyB71EK0glfpo0i2rRh/oxAyK
         TWgWc1xcDt2GMq5g1oYCLyfIEukQavr2QgEagw7nCjB+or4L7msJC2RkDBYERtdD4B+Q
         3uV+mC2Y7aijX6GiLIdQTkeWO7SDdzLMGPo/DMTdsRZhinz8cYuggV4fiK0KAWfKqZPM
         cMQSZ9gHnlFYUQSYydJgz11i/M8k01sb2XpakvbjeO/twNzjAwzZV4JpVKy3qCUaupG0
         lZig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798534543; x=1799139343;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JSo5hyP0Karg20lSBw+R7qeDK2Jg7ypDge2elfsUkKw=;
        b=ddSkNsutEDcbCbeQC97B7gNjNVr0Fp4ovQl75SN1CyCmnP80ilaeAlP4/RMTGVIyVS
         NG5kWzaSMq9zfrXuG1rYrrxMLCLn3tcHkKP39hZeoPx460AXbHj7oXN535DhKLKHnk9C
         1bjyjRb+gci0GCRmnw3WSySXuJK/KSfM2NzGJpwD0Q9aqvhQBAx8LZl5qwL+gilEoVB8
         Zg1Cnx+WC/QMpR6r20kAQeYT3Rv0HF4pHi2LCvOmD0KU54ksjGCw+HaTq9m0JQPDiB4M
         P3Pip4rW+/meroK9+VQmc4pRPRd6/PB7WN8REmEgoF/uoESlmhgSZd8fIDqXeLXUmn05
         VMFg==
X-Forwarded-Encrypted: i=1; AL+hErGQpsckFz2laAFMQzs2Jayz7AJESisE/nKBizKUidBYLrHurQvzosIyvLQHhvqiwciLSF7tMP6dS/s=@lists.xenproject.org
X-Gm-Message-State: AB4q+uFioxxfjTMsdwYJ6HNNm09i1zJYl+3SZlrKVLpSoOl3gVtED8B0
	5ww/M4SngJ9SLEct8sfG+Ll02rjRsy9rkINSy30xTDCD4txktwCVJ3UD
X-Gm-Gg: AZFdTZcJ0ufB/JmGajsRsTYyzb/7j+tHYykmxX7gXVoXP9fpY2d2OIfoe0mxJH9OHKw
	hwxPp6piwqwREGTGZ37hhAh5rlTN+4RX5fjjm5WkscVGRWrYkB84/2OX0n2bYV1eWOy0WmPK/Tq
	UWzcH5wF10c0ZPJrvBa+zH+JOYZAPv0W3Dda8xGgmKpk+S9N7Y5prep6GV0hx+4YcXOUQNetPsz
	TcOzzng24Z2yZ5GsNMcU0m958RRkEgAty+j1ts40st8lsRCpBQphdaVZLH1xU0rAmRrD5RDVD5I
	eyQczx+QW+gpCU70zFdS+iRJ3w6/jpTuB7eGC7qH9TQf9KFujz42pJeUSsQgS/gY9aXh0cXBYZ3
	BGTyW9qec4r/MU1VJVhJldi7wYA0MNi8VOoD6E0TmF2kUtMHJ0nZZmS34+fpCfUJP4FoxW0jsvV
	40ps8/1zup3LL7mQ7j01syeKrgYv/IdtI0W1Wg3FSlBZbk0k2Oq8rxOTj+BY1fCi/CIXreL5Xn/
	hKtE91LhI42A470NLSC1RRxaYoiHl9QxPi1nHnN3MRtzaVuJ1fjvhQtvG0/lTB0ek6Dsqo26bye
	ZM4dmS3MZTlLjRwHRoiCBOEQ1FSHkQa71TrJgqdSLY5hKmvs5L2vOcIQQ38CiWbsgcDBgOSoHhp
	Kkf6vCJPdL+XMIFKPVQKszSc=
X-Received: by 2002:a05:6000:29c8:b0:4f1:6ffa:1d0e with SMTP id ffacd0b85a97d-4f16ffa1d58mr2762538f8f.8.1798534543110;
        Tue, 29 Dec 2026 00:55:43 -0800 (PST)
Message-ID: <20b3d2d3-dd31-40d6-ab66-f8b3ce2d03ee@gmail.com>
Date: Tue, 29 Dec 2026 09:55:41 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/2] xen/riscv: drop CONFIG_QEMU_PLATFORM
To: Carlo Caione <ccaione@baylibre.com>, xen-devel@lists.xenproject.org
Cc: Alistair Francis <alistair.francis@wdc.com>,
 Baptiste Le Duc <baptiste.le-duc@vates.tech>,
 Connor Davis <connojdavis@gmail.com>,
 Andrew Cooper <andrew.cooper3@citrix.com>,
 Anthony PERARD <anthony.perard@vates.tech>,
 Michal Orzel <michal.orzel@amd.com>, Jan Beulich <jan@xenproject.org>,
 Julien Grall <julien@xen.org>, =?UTF-8?Q?Roger_Pau_Monn=C3=A9?=
 <roger.pau@amd.com>, Stefano Stabellini <sstabellini@kernel.org>,
 Doug Goldstein <cardoe@cardoe.com>
References: <20261229-riscv-dcache-zicbom-v1-0-cefa0632d2bf@baylibre.com>
 <20261229-riscv-dcache-zicbom-v1-2-cefa0632d2bf@baylibre.com>
Content-Language: en-US
From: Oleksii Kurochko <oleksii.kurochko@gmail.com>
In-Reply-To: <20261229-riscv-dcache-zicbom-v1-2-cefa0632d2bf@baylibre.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-purgate-ID: tlsNG-c1860d/1798534543-D755C87B-C87FA311/0/0
X-purgate-type: clean
X-purgate-size: 1169
X-Spam-Status: No, score=-14.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/29/26 9:38 AM, Carlo Caione wrote:
> It was introduced to allow the d-cache maintenance functions to be no-ops
> on QEMU only, and CI had to set it for Xen to build. Now that they are
> implemented nothing depends on it, on QEMU either.
> 
> Signed-off-by: Carlo Caione <ccaione@baylibre.com>
> ---
>   automation/gitlab-ci/build.yaml         | 1 -
>   xen/arch/riscv/Kconfig                  | 2 --
>   xen/arch/riscv/configs/tiny64_defconfig | 1 -
>   xen/arch/riscv/platforms/Kconfig        | 5 -----
>   4 files changed, 9 deletions(-)
> 
I am not 100 sure that it is a good idea to drop this config, I think it 
could be numerous ways where it is still useful to have it.

Even if the final decision will be still to drop it then it is needed to 
tell QEMU and Xen that Zicbom is mandatory. And to do so isn't the best 
one option as a platform could provide their own extension to work with 
d-cache maintenance so another one compilation and another thing where 
an extra abstraction will be needed to be introduced. So I think it 
would be better to have QEMU config to not introduce extra complications.

Thanks.

~ Oleksii

