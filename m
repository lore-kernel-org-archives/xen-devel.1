Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5F12606A31F
	for <xen-devel@archiver.kernel.org>; Wed, 30 Dec 2026 14:59:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qxlokYHY
Received: from list by lists.xenproject.org with outflank-mailman.1552681.1724197 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xiv9F-0000Ls-3o; Wed, 30 Dec 2026 14:59:29 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1552681.1724197; Wed, 30 Dec 2026 14:59:29 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xiv9E-0000Ll-Vk; Wed, 30 Dec 2026 14:59:28 +0000
Received: by outflank-mailman (input) for mailman id 1552681;
 Wed, 30 Dec 2026 14:59:28 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <oleksii.kurochko@gmail.com>) id 1xiv9E-0000Le-Dv
 for xen-devel@lists.xenproject.org; Wed, 30 Dec 2026 14:59:28 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xiv9D-00CqKE-FW
 for xen-devel@lists.xenproject.org; Wed, 30 Dec 2026 15:59:27 +0100
Received: from [10.42.69.8] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b351c26-e002-0a2a0a5209dd-0a2a4508cf2a-32
 for <xen-devel@lists.xenproject.org>; Wed, 30 Dec 2026 15:59:27 +0100
Received: from [209.85.128.41] (helo=mail-wm1-f41.google.com)
 by tlsNG-c1860d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b351c4f-f659-0a2a45080019-d1558029d0f9-3
 for <xen-devel@lists.xenproject.org>; Wed, 30 Dec 2026 15:59:27 +0100
Received: by mail-wm1-f41.google.com with SMTP id
 5b1f17b1804b1-4ba013938d7so62391335e9.2
 for <xen-devel@lists.xenproject.org>; Wed, 30 Dec 2026 06:59:27 -0800 (PST)
Received: from [192.168.1.6] (user-109-243-65-71.play-internet.pl.
 [109.243.65.71]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdae2a5171sm1054695855e9.2.2026.12.30.06.59.25
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 30 Dec 2026 06:59:26 -0800 (PST)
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
        d=gmail.com; s=20260707; t=1798642767; x=1799247567; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Lx4+E6w8dwwnARrXptXCwZxn6Lbq8bz1D4nmNVgwl7U=;
        b=qxlokYHY3KNlT8pBW2dUlpItVB1ti/Us/DzhFMPwNAxJyy3qlt783j0oFk7zFxd+MX
         kfV6DGc1Of+wNflCOyvTN42V1L67r3ERsPKKtkgo1/MOTAXW5KXWMRHLllBjmPl+W4aj
         WVgz+VRbhDcfRVIHa+/wxrnsqRRpjKY/czmHWotgWmS3RwrKCsvd+U3YbEDLX4TDy73/
         gdq14okcB7aJWTs2gP+Xj4nxzw9u8dHnDrz0PgnXpiiAnaRY5ZlR2Yqydx40YhH35GeK
         5MwW5OzsD64o2Q9JPB6rswRIeZzLsMR5QJJA0WAAWO0hBhBDCzWdgO/52zrQvR9xswSo
         iJhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798642767; x=1799247567;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Lx4+E6w8dwwnARrXptXCwZxn6Lbq8bz1D4nmNVgwl7U=;
        b=IVlXUN5XpCNk037qYTPdnNikwZmG1Mi5U6vXervqSxHP0Xzsh2SAG5hqJK8yeDB+Mx
         OKKCqRajvcpjYoDZqapzrHcyCBw8mxeACVAwwgBL2xg5dCGERZFNmyUtaBj5kWRN1uYq
         eJaDf/jLdBeke2rvlhMNeN/gjs6TIPmJoeG/cABDUaGSrGYZ7822NfIIJTYEQ/2LGPEM
         ZrQuHUsC5l8CcUkAxY2dx8hd/wOeRyvqudT4NsF4Syiu/UqNB/QvP6IBalrON/YyVSKZ
         kgrlOw+K2JTqcYYtx691P7K8H1n0hMBoUca0BFHeXsVPbzna769WBFUr8mhV4jzvlxJ8
         ljbw==
X-Gm-Message-State: AB4q+uFrnFBE+COiNL53UDOLrc0oG7Gl1R8gMsensNfZ4NYM92GeYNnl
	lR+sYcst+20LIdyPk1x+9/9h62CBQcQsXkAVdbFWbx2ld7tbVk0zu7G9
X-Gm-Gg: AZFdTZexHrhtj7P3j5s3+7HmYTZmy3IP1HD2F0N/F+RLAspNDoGGiS1CxSzDt06XS3a
	atJDV1ubiTr3ZEkMUDr0ztZlmvClIuNZjBBx99RMglxgIbceq62e9NNoXei7CgZR66wA3us+jNU
	hQQz3kVKhN6G7Ow90mBh7Hb/cN+TsKEsBQMMmKytQNIBB4V02TeQ8HU8v5U2U2uqUZEr9Ur99UN
	I01/c3YOcW5xrU07CI/xiMsTdOmWMci/DRnu34INheuE8wnBvDK43hoh959Z9a9df40UN/1EnkH
	ydGhjT5clD5Ai3Q8iIhE5401l7dN7C9I552sPJWrbAK4NsryqwJ/+3Ysj6wrcNnhaKFrS38FqP4
	7RcjdmH+0Q7ubcFnQHi3bOo9Ez04F4QH9Q+Agp3Z15pA7Em7IC7nJIg7leh3EIwypgViNO/dBkO
	4jvSEA1nCHi2U6jA/w1jPcKIg7b/O6idw+UUlOuj43WC+7+k64bqixcaRS/P2eflfrAy5tvKx7r
	s+N8uZKm2/BizAHePeDn60zC8wNkAX9OkRLf4NWSQJgd1opda6TaZKmlQzn2Lsd1PGFEdxJjyYI
	Mq6S0mDJaw2WE0It8tiF0xsWgslRHtyJdI/zydlOUcRxO6mpGubeSdzbp22L3+b48aPGP2UcBE2
	oNTMBYpdMMHbres/CDybPbPzU
X-Received: by 2002:a05:600c:8b74:b0:4bc:2d6b:66d2 with SMTP id 5b1f17b1804b1-4bdcf8914demr394181985e9.11.1798642766732;
        Wed, 30 Dec 2026 06:59:26 -0800 (PST)
Message-ID: <9ffb9dd3-2e98-4379-bb43-fbdfeb1571b8@gmail.com>
Date: Wed, 30 Dec 2026 15:59:25 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 0/2] xen/riscv: fix IMSIC identity counts taken from
 the DT
To: Baptiste Le Duc <baptiste.le-duc@vates.tech>
Cc: xen-devel@lists.xenproject.org,
 Alistair Francis <alistair.francis@wdc.com>,
 Connor Davis <connojdavis@gmail.com>,
 Andrew Cooper <andrew.cooper3@citrix.com>,
 Anthony PERARD <anthony.perard@vates.tech>,
 Michal Orzel <michal.orzel@amd.com>, Jan Beulich <jan@xenproject.org>,
 Julien Grall <julien@xen.org>, =?UTF-8?Q?Roger_Pau_Monn=C3=A9?=
 <roger.pau@amd.com>, Stefano Stabellini <sstabellini@kernel.org>
References: <cover.1798539673.git.oleksii.kurochko@gmail.com>
 <1798633127.8631fc262581453bbf619ec5b2062170.1a2c6e37ecb0008dff@vates.tech>
 <ebe812b8-0288-4829-a646-7143e205226c@gmail.com>
 <1798641933.8631fc262581453bbf619ec5b2062170.1a2c769db750008dff@vates.tech>
Content-Language: en-US
From: Oleksii Kurochko <oleksii.kurochko@gmail.com>
In-Reply-To: <1798641933.8631fc262581453bbf619ec5b2062170.1a2c769db750008dff@vates.tech>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-c1860d/1798642767-D694287B-A8164209/0/0
X-purgate-type: clean
X-purgate-size: 3132
X-Spam-Status: No, score=-14.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/30/26 3:45 PM, Baptiste Le Duc wrote:
> 
> On 12/30/26 3:32 PM, Oleksii Kurochko wrote:>
>  >
>  > On 12/30/26 1:18 PM, Baptiste Le Duc wrote:
>  >> Hi Oleksii,
>  >>
>  >> Thanks for the series!
>  >>
>  >> I'm okay with the fixes, but patch 2 rewrites the check that patch 1 
> has
>  >> just introduced. I think it would read better the other way around:
>  >
>  > And with such order it is introduced part which is just immediately
>  > removed in the next the patch 2. So more or less the same.
> 
> No it isn't. In the first patch I just moved the part that parse
> num-guest-ids below nr-ids to have nr-ids stuff groups so it is why you 
> thought I introduced something new. However, I agree this move could be 
> dropped and done in patch 2 like that :

Feel free to send v3 in this case.

> 
>  From 9e5f5534e3274c46a46436af875281a4de3a926c Mon Sep 17 00:00:00 2001
> From: Oleksii Kurochko <oleksii.kurochko@gmail.com>
> Date: Wed, 30 Dec 2026 11:44:34 +0100
> Subject: [PATCH 1/2] xen/riscv: check that riscv,num-ids is 64 * n - 1
> 
> According to the AIA spec, the number of identities an interrupt file
> implements is one less than a multiple of 64, from 63 to 2047. Only the
> range of riscv,num-ids is checked though, so a host IMSIC node with e.g.
> 100 there is accepted, although no such interrupt file can exist.
> 
> Introduce imsic_nr_ids_valid(), which checks both the range and the form of
> the number, and use it to reject such a node.
> 
> Fixes: c9bd8b322ecb ("xen/riscv: imsic_init() implementation")
> Signed-off-by: Oleksii Kurochko <oleksii.kurochko@gmail.com>
> [Baptiste: leave the riscv,num-guest-ids check to a separate patch]
> Signed-off-by: Baptiste Le Duc <baptiste.le-duc@vates.tech>
> ---
>   xen/arch/riscv/imsic.c | 13 +++++++++++--
>   1 file changed, 11 insertions(+), 2 deletions(-)
> 
> diff --git a/xen/arch/riscv/imsic.c b/xen/arch/riscv/imsic.c
> index 6cac912858..688c54d295 100644
> --- a/xen/arch/riscv/imsic.c
> +++ b/xen/arch/riscv/imsic.c
> @@ -204,6 +204,16 @@ static int __init imsic_get_parent_hartid(const 
> struct dt_device_node *node,
>       return res;
>   }
> 
> +/*
> + * According to the AIA spec, the number of identities an interrupt file
> + * implements is one less than a multiple of 64, from 63 to 2047.
> + */
> +static bool __init imsic_nr_ids_valid(unsigned int nr_ids)
> +{
> +    return (nr_ids >= IMSIC_MIN_ID) && (nr_ids <= IMSIC_MAX_ID) &&
> +           !((nr_ids + 1) % 64);
> +}
> +
>   /*
>    * Parses IMSIC DT node.
>    *
> @@ -337,8 +347,7 @@ static int __init imsic_parse_node(const struct 
> dt_device_node *node,
>       else
>           guest_num_msis = GUEST_IMSIC_MAX_MSIS;
> 
> -    if ( (imsic_cfg.nr_ids < IMSIC_MIN_ID) ||
> -         (imsic_cfg.nr_ids > IMSIC_MAX_ID) )
> +    if ( !imsic_nr_ids_valid(imsic_cfg.nr_ids) )
>       {
>           printk(XENLOG_ERR "%s: invalid number of interrupt identities\n",
>                  node->name);

Thanks.

~ Oleksii

