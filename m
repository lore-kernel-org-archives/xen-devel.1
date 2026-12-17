Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65C5A606A681
	for <xen-devel@archiver.kernel.org>; Thu, 17 Dec 2026 08:21:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hxmi4nTR
Received: from list by lists.xenproject.org with outflank-mailman.1536557.1716608 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xe6jy-0003Sr-5j; Thu, 17 Dec 2026 08:21:30 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1536557.1716608; Thu, 17 Dec 2026 08:21:30 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xe6jy-0003Sk-3D; Thu, 17 Dec 2026 08:21:30 +0000
Received: by outflank-mailman (input) for mailman id 1536557;
 Thu, 17 Dec 2026 08:21:29 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <oleksii.kurochko@gmail.com>) id 1xe6jx-0003SX-19
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 08:21:29 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xe6jw-0085JX-Ai
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 09:21:28 +0100
Received: from [10.42.69.2] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b239b81-e002-0a2a0a5209dd-0a2a4502b2ac-26
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 09:21:28 +0100
Received: from [209.85.218.50] (helo=mail-ej1-f50.google.com)
 by tlsNG-720697.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <oleksii.kurochko@gmail.com>)
 id 6b239b88-4900-0a2a45020019-d155da32e8e4-3
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 09:21:28 +0100
Received: by mail-ej1-f50.google.com with SMTP id
 a640c23a62f3a-c559e9bf774so68704966b.2
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 00:21:28 -0800 (PST)
Received: from [192.168.1.6] (user-109-243-65-71.play-internet.pl.
 [109.243.65.71]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c5670ef3dc9sm149259666b.74.2026.12.17.00.21.26
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 17 Dec 2026 00:21:27 -0800 (PST)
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
        d=gmail.com; s=20260707; t=1797495688; x=1798100488; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1pjcHC9kvQMEz68Tw/hcqaWveJfROfl5501H64omFu4=;
        b=hxmi4nTRh25Vogwqja4ZLwu2/QxeAdP9upu+Wi6WCBCRxIvBMLOjIczMG+TIF0snSs
         Rfp0AK0X9/8ZvhcFoB8rMoW0HWqexh8ZNrzeSHewCJ0xEHW+H4znG7IDJplhnzQ/cmK9
         RDDCwg7U48mMpGJJeVmezfau292c9OCShXeDdq9IpH9Wg5fG2P3TgWPGFH+OECdDDD0J
         VD2bXjPG94sOsGxOWYn41gOlvTJz1OzlIRfVhLctI+BwlP44n1+OpSjqpq8dXK5Q/zOG
         AAWhx1KLTw8XYE25kvkRbmrOkRmDFPKKDDVgpoamvTn+VDQ9ldz9F2/Hpn2c6+1b0tUr
         tjpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797495688; x=1798100488;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1pjcHC9kvQMEz68Tw/hcqaWveJfROfl5501H64omFu4=;
        b=Jink85eQESpRNzuOK0B4aknbCog3CqcrBZNx1fwwj91yzmEPWzM+HOv+GxQde9sKnS
         tmknokyyq7Fx47e4VWUt+oyUrSWyZ8mz+UcNJb4hDA1hKbstZhRCXbz9GJR2INuO9Zvj
         6q+U86y8d5nyIEJIL19D1dNFnqfnuHZr4b/zT/iFVCNFlGTFjdcWr6gcdBRkoLb7Imym
         d3uRdf2Fc2nXavdLXktyAi7nrnMJHzVujZ/TOrHyqkLDtVO7G9h8VQ57cuQCbeMdeu3h
         GRpslYbocfzM1p2a6xkD5JQYwkkykAapjUDsE6BK1/9u0xJ/Kvspt6NVDCFOBi3MS0iP
         zdmA==
X-Forwarded-Encrypted: i=1; AL+hErEIxc8rkTrem/lKK7Lc/FyuN9WWZrXSz+zBB71eIc7cy2Cb81unh0gve24bARgX7m/Wdtvmkd1TAxY=@lists.xenproject.org
X-Gm-Message-State: AB4q+uFQ42SvcwoUu5U1//BfVIBDzIAXdsysRaik5By4v7pWaTdB9Ct/
	h0bE/1tvp3fqv9mmxJWIsKRPTPEel4ABonGHpCwSlsqPAwXoJY37aKGT
X-Gm-Gg: AZFdTZfOltKR0o8fcDeUFEpsdbYPBJZ2WrA/BAbSMyiowygbqNyptBhpdiKEDO5vCDk
	2bDDlk3hihMG421GH8kcqy5CDwI/3E0n8gW8I+/ElcSosVUURqQcSXW9omQ7fKwX/y9ev0upEA3
	UaA3iJLL30mQ1W96VcTZnKSIHvQDEjgLH9SOvST7/D/suUpCM1vndoA6uT5mqz4GGsICm2oRgRg
	UzGp/ZLItdj8957cPMNJL61KNkWxKR8sSyAR2hLWLXntWxpRfF0/Rq0/l1uPBkXU4j4Zl4bBqoA
	1jTavn4WVneTiQxlEQk6sry65Dbu/uXwdA2PpL+l2FJv1TOawbi6tGGnuzNy9WKph77jiGFIWkx
	aXhmvAU/9Jg8/gntBwwEcIEP2J2O+5lr7vuH6m7jnMJ+umGo6vJxvg8SqBawqc88QiuH+ocpoq0
	GQt+lUnl1oDswYOgBWXUfU4Aix5L5ihRchDaCt/+xUaNye+zMg4Zt2KYL7lcvcAjOHayM8XGh6D
	GDec/1SMX18AMrOB2KHxiCZryu5PDIGNkLp8pzjRW7bTLhkJx4QyD8pseFZgVTj/DotLTbB6fR3
	3O5k5zoCsXU9QA4pFSKp5aQ595anjB8MngIZ//ZNYhRmEmX/u9LahtQwIzOSS7vETDBsFCMhaMO
	EnBveB2ax0wVy8FYFAwbfVCI=
X-Received: by 2002:a17:907:2d24:b0:c56:7fdc:e368 with SMTP id a640c23a62f3a-c56a356a0d0mr73930266b.13.1797495687341;
        Thu, 17 Dec 2026 00:21:27 -0800 (PST)
Message-ID: <ea4558b7-4299-4ca1-85bf-1fac14ca8411@gmail.com>
Date: Thu, 17 Dec 2026 09:21:26 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] xen/link: Merge .data.read_mostly section into .data
To: Andrew Cooper <andrew.cooper3@citrix.com>,
 Xen-devel <xen-devel@lists.xenproject.org>
Cc: Jan Beulich <jan@xenproject.org>, =?UTF-8?Q?Roger_Pau_Monn=C3=A9?=
 <roger@xenproject.org>, Teddy Astie <teddy.astie@vates.tech>,
 Stefano Stabellini <sstabellini@kernel.org>, Julien Grall <julien@xen.org>,
 Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>,
 Bertrand Marquis <bertrand.marquis@arm.com>,
 Michal Orzel <michal.orzel@amd.com>,
 Baptiste Le Duc <baptiste.le-duc@vates.tech>,
 Timothy Pearson <tpearson@raptorengineering.com>,
 Ross Lagerwall <ross.lagerwall@citrix.com>
References: <20261216184931.1827463-1-andrew.cooper3@citrix.com>
Content-Language: en-US
From: Oleksii Kurochko <oleksii.kurochko@gmail.com>
In-Reply-To: <20261216184931.1827463-1-andrew.cooper3@citrix.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-purgate-ID: tlsNG-720697/1797495688-3218A6C6-207CB1EF/0/0
X-purgate-type: clean
X-purgate-size: 1015
X-Spam-Status: No, score=-9.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/16/26 7:49 PM, Andrew Cooper wrote:
> The Microsoft UEFI Signing Requirements require all sections to be aligned per
> the SectionAlignment attribute.
> 
> Xen.efi on x86 currently selects SectionAlignment=2M but does not honour this
> for the .data.read_mostly section.  There's no good reason to have it separate
> from .data, so merge it to avoid needing to pad to 2M.  Follow suit in the
> other architectures.
> 
> Use an explicit ALIGN(SMP_CACHE_BYTES) in all architectures, as that's the
> minimum separation required to make .data.read_mostly function as intended.
> Some architectures do not have any objects in .data.page_aligned, so do not
> gain minimum separation as a side effect.
> 
> No functional change.
> 
> Link: https://techcommunity.microsoft.com/blog/hardware-dev-center/updated-microsoft-uefi-signing-requirements/1062916
> Signed-off-by: Andrew Cooper <andrew.cooper3@citrix.com>
LGTM:

Reviewed-by: Oleksii Kurochko <oleksii.kurochko@gmail.com>

~ Oleksii

