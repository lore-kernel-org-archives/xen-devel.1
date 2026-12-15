Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33F4F606A321
	for <xen-devel@archiver.kernel.org>; Tue, 15 Dec 2026 07:55:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=AdSzUqAR
Received: from list by lists.xenproject.org with outflank-mailman.1531459.1713923 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdNNM-00084W-WC; Tue, 15 Dec 2026 07:55:08 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1531459.1713923; Tue, 15 Dec 2026 07:55:08 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdNNM-00084P-Sy; Tue, 15 Dec 2026 07:55:08 +0000
Received: by outflank-mailman (input) for mailman id 1531459;
 Tue, 15 Dec 2026 07:55:07 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@suse.com>) id 1xdNNL-00084F-KI
 for xen-devel@lists.xenproject.org; Tue, 15 Dec 2026 07:55:07 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xdNNL-00FL7t-0r
 for xen-devel@lists.xenproject.org; Tue, 15 Dec 2026 08:55:07 +0100
Received: from [10.42.69.11] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b20f25a-e002-0a2a0a5209dd-0a2a450b9c04-2
 for <xen-devel@lists.xenproject.org>; Tue, 15 Dec 2026 08:55:06 +0100
Received: from [209.85.221.45] (helo=mail-wr1-f45.google.com)
 by tlsNG-42698a.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b20f25a-b7e8-0a2a450b0019-d155dd2de43f-3
 for <xen-devel@lists.xenproject.org>; Tue, 15 Dec 2026 08:55:06 +0100
Received: by mail-wr1-f45.google.com with SMTP id
 ffacd0b85a97d-4a34ffd3e39so239717f8f.0
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 23:55:06 -0800 (PST)
Received: from [10.156.60.236] (ip-037-024-206-209.um08.pools.vodafone-ip.de.
 [37.24.206.209]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e95edc69f4sm1903259f8f.34.2026.12.14.23.55.04
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 14 Dec 2026 23:55:04 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=google header.d=suse.com header.i="@suse.com" header.h="Content-Transfer-Encoding:Content-Type:In-Reply-To:Autocrypt:From:Content-Language:References:Cc:To:Subject:User-Agent:MIME-Version:Date:Message-ID"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797321306; x=1797926106; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pCexTuI3y4A2WxTPsX+vRn7gx6fJdnv0oMCBaqTGDes=;
        b=AdSzUqAR6q4EYCICPm7Og8CswOc8WLiF9MJJ5hnkTH5YSVkzKPi0UmWnlOX9mT0Azv
         dJ1iLZiPhesiKnuXSHK4IogD6AnVqolI+CPkkUZuLcFoGWUPX0m63KaNQdtSO8KS8PUp
         2287Sm9lDGr5jyLjU/lCo07hOXAUiLQ71yeMawZRVO7hEQft8hAd25X0U+zdd7coOH8h
         8PLoxmY/43cB/UT6bmnOtEJQMeErKmaEkRXRSCylZnNukmaT4KXzEHF2uF3NBOev0pm2
         HfEypPNG6Zk222DtxBBMrHdlEim3CIbaIIYdVILzqo3cqHWeJQ6K7UV/Ait7XKbiQNs7
         LMQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797321306; x=1797926106;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pCexTuI3y4A2WxTPsX+vRn7gx6fJdnv0oMCBaqTGDes=;
        b=Zg0QSmcacao0aGa04ykla3xy6n3RXzfL39EUulfiKkaGEPF0GCNEBz1txCM9xdDxsT
         xOTujt9dohHVkfGvUEVGyiHkHIDZ3efPYB3FnC4/UkDLGVA/tUvQ+RfQIe5kMRzqlv7P
         b4onGW00GU8etrC8+2QAGcw7wylO30EQkMh9fYhE91fVol0G2mWA9P7I9XTHz5AP/wMc
         aH2hTrgIaJzseEh1J9z8ZWJC8/M/DfS4pAG12g+hY78LmPt3Z6fYGBIK+SwNV3FEvrAo
         FyykOTFd9y9VqMCKu7fh+1iYkVXc9Gj8iqGBwRtNFsjb85ZDHQbMc/hJrcsvStrAtxeJ
         nMlA==
X-Forwarded-Encrypted: i=1; AL+hErERBfQd7kdFGlK4UNCU3zEmIrKyihokj1LzObH8i97Eeat9ETRzuUA42UthWDuia21i7t0lGu40kBI=@lists.xenproject.org
X-Gm-Message-State: AB4q+uFRJ1sDSgbIg4j+xA+G43lGC+18LDnMhWUumkqD8XRDQeF548R4
	piDf+/dcwyMuVzZcyafMuRxqQpiuhnSXVvKmx4DxEtcu4VHRXaCRijuASr8g+wrqQw==
X-Gm-Gg: AZFdTZerkKl/MsbShYt/r7QPevpAkkKSMzAkTvEXV7EAF0qUnxPOKo1QbeMGvG8gdCv
	YRXHUqAhK/nAGgVKPIrPyIzznNvhW4mbzapQLy0lBnZlPwSoqOmdCwswijA2X1mid3MfE7eq1jo
	rECk9UNlT2Xq/qaqXnLqzrzjhWOAL7c8EMmC825kNaAaaOyyF+9VdwftmM8M0xSLlatq4UXpWhB
	wtL8GWkC2OaJbY9tea9W4iNxO0vy4D3DcTgKOxpANuTJ+F0Fg9UdHVM+fJ1WOKj5kLE6vXJ3s6h
	dAe9rJii551pPP+FMLARbmtOEK9PuaVbPXogj7jQcfOIS6CJ8T3IWShtcNX358jbRO4m94rq3Pn
	u7ZOHyijLQn/htRq/jPWwUV0KTb4EX5m1W7555GeVykEXLpbFZKOTPPiXaJQIWSHCQu0a+1fmqP
	sha+NaPBpJy728dD4eyCXHbyZzKbDwlm5SnLyARQBPVa+YuyMzq/DuAoMM4Q+dqR8j8qQWsmQi4
	GJQBLuAuxHqY14T4eZEbfdcR9UoxkqWsqIQIMEbx0NSUXMkIhtrIslW6o049oE37F9meiQotYcv
	2FPPxelTaGG82JjyfnxyJ1jbVDCcx62EPEIxfZaGt/jeLnQRTCGHQg0bxdLpPjWlc5uymth/HhN
	qkFx/m9wFeThudMVzYp0viSp0LshG/RWpjIUjbFk=
X-Received: by 2002:a05:6000:178d:b0:488:88ec:59c3 with SMTP id ffacd0b85a97d-4e557c7f295mr13292925f8f.14.1797321304920;
        Mon, 14 Dec 2026 23:55:04 -0800 (PST)
Message-ID: <7e773253-fa96-45ca-9765-64e6d1245bad@suse.com>
Date: Tue, 15 Dec 2026 08:55:03 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 05/21] eclair: set the STD.macident limit
To: Dmytro Prokopchuk1 <dmytro_prokopchuk1@epam.com>,
 Nicola Vetrini <nicola.vetrini@bugseng.com>
Cc: Doug Goldstein <cardoe@cardoe.com>,
 Stefano Stabellini <sstabellini@kernel.org>,
 Baptiste Le Duc <baptiste.le-duc@vates.tech>,
 Andrew Cooper <andrew.cooper3@citrix.com>,
 Anthony PERARD <anthony.perard@vates.tech>,
 "michal.orzel | Guest" <michal.orzel@amd.com>,
 Jan Beulich <jan@xenproject.org>, Julien Grall <julien@xen.org>,
 =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger.pau@amd.com>,
 "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
References: <cover.1797276215.git.dmytro_prokopchuk1@epam.com>
 <1e035e95fe5fc2d042bcb4a372f125e65fadd3d3.1797276215.git.dmytro_prokopchuk1@epam.com>
Content-Language: en-US
From: Jan Beulich <jbeulich@suse.com>
Autocrypt: addr=jbeulich@suse.com; keydata=
 xsDiBFk3nEQRBADAEaSw6zC/EJkiwGPXbWtPxl2xCdSoeepS07jW8UgcHNurfHvUzogEq5xk
 hu507c3BarVjyWCJOylMNR98Yd8VqD9UfmX0Hb8/BrA+Hl6/DB/eqGptrf4BSRwcZQM32aZK
 7Pj2XbGWIUrZrd70x1eAP9QE3P79Y2oLrsCgbZJfEwCgvz9JjGmQqQkRiTVzlZVCJYcyGGsD
 /0tbFCzD2h20ahe8rC1gbb3K3qk+LpBtvjBu1RY9drYk0NymiGbJWZgab6t1jM7sk2vuf0Py
 O9Hf9XBmK0uE9IgMaiCpc32XV9oASz6UJebwkX+zF2jG5I1BfnO9g7KlotcA/v5ClMjgo6Gl
 MDY4HxoSRu3i1cqqSDtVlt+AOVBJBACrZcnHAUSuCXBPy0jOlBhxPqRWv6ND4c9PH1xjQ3NP
 nxJuMBS8rnNg22uyfAgmBKNLpLgAGVRMZGaGoJObGf72s6TeIqKJo/LtggAS9qAUiuKVnygo
 3wjfkS9A3DRO+SpU7JqWdsveeIQyeyEJ/8PTowmSQLakF+3fote9ybzd880fSmFuIEJldWxp
 Y2ggPGpiZXVsaWNoQHN1c2UuY29tPsJgBBMRAgAgBQJZN5xEAhsDBgsJCAcDAgQVAggDBBYC
 AwECHgECF4AACgkQoDSui/t3IH4J+wCfQ5jHdEjCRHj23O/5ttg9r9OIruwAn3103WUITZee
 e7Sbg12UgcQ5lv7SzsFNBFk3nEQQCACCuTjCjFOUdi5Nm244F+78kLghRcin/awv+IrTcIWF
 hUpSs1Y91iQQ7KItirz5uwCPlwejSJDQJLIS+QtJHaXDXeV6NI0Uef1hP20+y8qydDiVkv6l
 IreXjTb7DvksRgJNvCkWtYnlS3mYvQ9NzS9PhyALWbXnH6sIJd2O9lKS1Mrfq+y0IXCP10eS
 FFGg+Av3IQeFatkJAyju0PPthyTqxSI4lZYuJVPknzgaeuJv/2NccrPvmeDg6Coe7ZIeQ8Yj
 t0ARxu2xytAkkLCel1Lz1WLmwLstV30g80nkgZf/wr+/BXJW/oIvRlonUkxv+IbBM3dX2OV8
 AmRv1ySWPTP7AAMFB/9PQK/VtlNUJvg8GXj9ootzrteGfVZVVT4XBJkfwBcpC/XcPzldjv+3
 HYudvpdNK3lLujXeA5fLOH+Z/G9WBc5pFVSMocI71I8bT8lIAzreg0WvkWg5V2WZsUMlnDL9
 mpwIGFhlbM3gfDMs7MPMu8YQRFVdUvtSpaAs8OFfGQ0ia3LGZcjA6Ik2+xcqscEJzNH+qh8V
 m5jjp28yZgaqTaRbg3M/+MTbMpicpZuqF4rnB0AQD12/3BNWDR6bmh+EkYSMcEIpQmBM51qM
 EKYTQGybRCjpnKHGOxG0rfFY1085mBDZCH5Kx0cl0HVJuQKC+dV2ZY5AqjcKwAxpE75MLFkr
 wkkEGBECAAkFAlk3nEQCGwwACgkQoDSui/t3IH7nnwCfcJWUDUFKdCsBH/E5d+0ZnMQi+G0A
 nAuWpQkjM1ASeQwSHEeAWPgskBQL
In-Reply-To: <1e035e95fe5fc2d042bcb4a372f125e65fadd3d3.1797276215.git.dmytro_prokopchuk1@epam.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-purgate-ID: tlsNG-42698a/1797321306-AAEDE9EA-F30239B1/0/0
X-purgate-type: clean
X-purgate-size: 307
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_1 autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 14.12.2026 21:04, Dmytro Prokopchuk1 wrote:
> From: Nicola Vetrini <nicola.vetrini@bugseng.com>
> 
> Give ARM64 and x86_64 an 8192 limit on macros defined in one
> translation unit, and document it. This replaces the placeholder
> STD.ppifnest entry.

What is the choice of 8k based upon?

Jan

