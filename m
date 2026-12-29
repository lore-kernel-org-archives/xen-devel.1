Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64C9C606A31F
	for <xen-devel@archiver.kernel.org>; Tue, 29 Dec 2026 08:48:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b3g1LkXP
Received: from list by lists.xenproject.org with outflank-mailman.1552029.1723728 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xiSss-0005HJ-Hq; Tue, 29 Dec 2026 08:48:42 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1552029.1723728; Tue, 29 Dec 2026 08:48:42 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xiSss-0005HC-Eq; Tue, 29 Dec 2026 08:48:42 +0000
Received: by outflank-mailman (input) for mailman id 1552029;
 Tue, 29 Dec 2026 08:48:40 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <oleksii.kurochko@gmail.com>) id 1xiSsq-0005H6-PH
 for xen-devel@lists.xenproject.org; Tue, 29 Dec 2026 08:48:40 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xiSsp-009Qws-N7
 for xen-devel@lists.xenproject.org; Tue, 29 Dec 2026 09:48:39 +0100
Received: from [10.42.69.4] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b3373dd-e002-0a2a0a5209dd-0a2a4504bfd2-48
 for <xen-devel@lists.xenproject.org>; Tue, 29 Dec 2026 09:48:39 +0100
Received: from [209.85.221.46] (helo=mail-wr1-f46.google.com)
 by tlsNG-ebf023.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b3373e6-b57f-0a2a45040019-d155dd2eacf7-3
 for <xen-devel@lists.xenproject.org>; Tue, 29 Dec 2026 09:48:39 +0100
Received: by mail-wr1-f46.google.com with SMTP id
 ffacd0b85a97d-4eff3b8cf92so3376012f8f.0
 for <xen-devel@lists.xenproject.org>; Tue, 29 Dec 2026 00:48:38 -0800 (PST)
Received: from [192.168.1.6] (user-109-243-65-71.play-internet.pl.
 [109.243.65.71]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4efe6eb15bbsm56461222f8f.42.2026.12.29.00.48.37
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 29 Dec 2026 00:48:37 -0800 (PST)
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
        d=gmail.com; s=20260707; t=1798534118; x=1799138918; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=O07O0NF+LhxZNXv5kGNlgmCei/BwYHaGNCe2GAT6ygY=;
        b=b3g1LkXPtj1IQVa3WLiBHY2ev+x45eXma45uNMwOIco8SkrHiSlpMksE441GjRsjFA
         O09/7qDTy2b2iZFxURT5NNJRvMEm7rB1RoUBM3SKXKO/5xe8eORtexgpR5wcQ/3z2ziE
         c8/o7qcyS0n7RggsRIlDWi5kr6vHHN8aA1/9lWv1MCwiD9qQ6cz6+kq+Z/LHmRPrVrSA
         kxmdh1r71Qei2EHqpGF9lE6pNqgX5X+BcdXUUwxEH2avR64Yais0Md06SRPfxmmSrnJO
         3zrEUetjs0dAzoJpiwYHogLq9DvxhwfFhTsbNP3vHHtcP4xsYE6t0YxgnnvTsGfQP4k0
         My7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798534118; x=1799138918;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=O07O0NF+LhxZNXv5kGNlgmCei/BwYHaGNCe2GAT6ygY=;
        b=cdLPXf56vy5gX0d7i6+DU4qLULWpJ5DgpqAqELRAfJ6qui63//6V1DD33+f8OedsPh
         grt7quItDBUnQQzUfmVcqOnOWiSUlWEt6H+ShsAENC0rnL/3E43PPiO6Nf5c/xZ6pzhU
         8LIhYaYX93pUSFJRsqUQK6JK5Z3tvZt/uMSAKWvwWMawXMgu8GN6dLjOIcpFjlUjMTst
         m1psm6fNxVJO8crkfeAF7LtsTydGkBwCuxHP7FKjvi0gPrLQbJGjTuaL0bwSELmHAa2c
         VqUF7kjKLBUEi5k5NSMzWtKc1CJZjT9n5wjkdyLf3IGXNiLFg+0qLPRRI+0NnQT927f1
         WR5w==
X-Gm-Message-State: AB4q+uF9WLdts1cz972vLbA7ae+EInl5I0+hPOyd8gBeJN/VHJgzp7hE
	I55xcmbSis9HIVA8Wti7PkiuwiX0nSB+WprB1IA7Xi0i+G/QQJNjVmWB
X-Gm-Gg: AZFdTZeo+QDWmB0EqgTuRdkcO1Keu7RvY4hHFU97fUmpWAVvWzrMpMjyvrxpDwA4kGb
	CFxu34mg5a6XDg7ma0hCPAjlx8oJs50vPL2k9zY2n2n7UV4kpeqPQqi3uKIigzi5MmsvAZmgKci
	6gtkSXd0NP+6r0DTb0tqMiNF9WZSbymYZ5CpQa1f6yATyM8JSLZdDaVW6Y+IRdVzGW43DJBnU5i
	atFgN2gA30PEEuxC3uSR9b4sccJE9TQZMKlSL1a6eQD1oHXwHD2/ZvNhlbN68CpI6ef6ukALkqW
	8T/Yqjnq9iM/RVaSZJOn/54LWuUttXYu1phZIbPk2FWsV2ISJWPSP68LvDjpPUQnb7bMwG2jxvh
	kpoXt58EaVIBLWgP5CdEXLe+/YrqwFy9mwRf27YoZga5J6/mniodTszVoXQOBQIaM1Dj73KCs/I
	hxzfUy/jxHtKhCLNxf+DAo6SHTgoU4w6CLCMVXDVLZoPUR1YV00ZCMCdmWPrPVSjbEuaraj4dnH
	5AdMtyTodAEah71sieXKoqz7b36Ff7mnYOHHPe1Hkph0o5woIAnigsPS4k9uKmwGOVCvWIA0vci
	eFdeBZdxH0t7udIwSo0kpMV7rJSpzyTo3k3XGvlviygjdcDJDiZOf44o4VQd5Eg3zmg+mNs6Rfi
	k0putyv5F/s35lxEuCIoSffY=
X-Received: by 2002:a05:6000:186f:b0:4f1:5b9e:9270 with SMTP id ffacd0b85a97d-4f15b9e9a49mr19521014f8f.13.1798534118256;
        Tue, 29 Dec 2026 00:48:38 -0800 (PST)
Message-ID: <d0614453-fac0-40cf-976d-d85d2f509856@gmail.com>
Date: Tue, 29 Dec 2026 09:48:36 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] xen/riscv: default riscv,num-guest-ids to riscv,num-ids
To: Baptiste Le Duc <baptiste.le-duc@vates.tech>
Cc: xen-devel@lists.xenproject.org,
 Alistair Francis <alistair.francis@wdc.com>,
 Connor Davis <connojdavis@gmail.com>,
 Andrew Cooper <andrew.cooper3@citrix.com>,
 Anthony PERARD <anthony.perard@vates.tech>,
 Michal Orzel <michal.orzel@amd.com>, Jan Beulich <jan@xenproject.org>,
 Julien Grall <julien@xen.org>, =?UTF-8?Q?Roger_Pau_Monn=C3=A9?=
 <roger.pau@amd.com>, Stefano Stabellini <sstabellini@kernel.org>
References: <20261223114315.65308-1-oleksii.kurochko@gmail.com>
 <1798238303.8631fc262581453bbf619ec5b2062170.1a2af5af39d0005097@vates.tech>
Content-Language: en-US
From: Oleksii Kurochko <oleksii.kurochko@gmail.com>
In-Reply-To: <1798238303.8631fc262581453bbf619ec5b2062170.1a2af5af39d0005097@vates.tech>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-purgate-ID: tlsNG-ebf023/1798534119-C1AD0B50-9502CB50/0/0
X-purgate-type: clean
X-purgate-size: 1206
X-Spam-Status: No, score=-9.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/25/26 11:38 PM, Baptiste Le Duc wrote:
>> [ ... 35 lines skipped ... ]
>> @@ -345,6 +340,16 @@ static int __init imsic_parse_node(const struct dt_device_node *node,
>>           return -ENOENT;
>>       }
>>   
>> +    /*
>> +     * A guest interrupt file implements as many identities as
>> +     * riscv,num-guest-ids says, or as many as the S-file does if it is
>> +     * absent.
>> +     */
>> +    if ( !dt_property_read_u32(node, "riscv,num-guest-ids", &tmp) )
>> +        tmp = imsic_cfg.nr_ids;
> 
> I think we should add a
> BUILD_BUG_ON(GUEST_IMSIC_MAX_MSIS > IMSIC_MAX_ID), as guest_num_msis
> correctness relies on that.

Good point: riscv,num-guest-ids isn't range-checked, so
GUEST_IMSIC_MAX_MSIS is the only upper bound on it. But the lower bound 
is missing too: with e.g. riscv,num-guest-ids = <10> the guest would get
riscv,num-ids = <10>, while the binding requires at least 63.

So in v2 I'd rather check that the value is in [IMSIC_MIN_ID, 
IMSIC_MAX_ID], as is already done for riscv,num-ids. As min() can then 
only lower a value which is already <= IMSIC_MAX_ID, the BUILD_BUG_ON() 
isn't needed anymore.

Thanks for the review!

~ Oleksii

