Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B43E606A323
	for <xen-devel@archiver.kernel.org>; Wed,  2 Dec 2026 08:00:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=bxwsUDk2
Received: from list by lists.xenproject.org with outflank-mailman.1509523.1702136 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYfGA-00088s-DJ; Wed, 02 Dec 2026 08:00:14 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1509523.1702136; Wed, 02 Dec 2026 08:00:14 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYfGA-00088l-AX; Wed, 02 Dec 2026 08:00:14 +0000
Received: by outflank-mailman (input) for mailman id 1509523;
 Wed, 02 Dec 2026 08:00:13 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@suse.com>) id 1xYfG9-00088f-79
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 08:00:13 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xYfG7-007fe5-VL
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 09:00:11 +0100
Received: from [10.42.69.9] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b0fd009-2eae-0a2a0a5409dd-0a2a45099cd6-28
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 09:00:11 +0100
Received: from [209.85.128.47] (helo=mail-wm1-f47.google.com)
 by tlsNG-bad1c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b0fd00b-be1a-0a2a45090019-d155802fc88c-3
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 09:00:11 +0100
Received: by mail-wm1-f47.google.com with SMTP id
 5b1f17b1804b1-4bbd2c5931bso10634825e9.2
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 00:00:11 -0800 (PST)
Received: from [10.156.60.236] (ip-037-024-206-209.um08.pools.vodafone-ip.de.
 [37.24.206.209]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb8849e598sm1095499795e9.8.2026.12.02.00.00.07
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 02 Dec 2026 00:00:08 -0800 (PST)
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
        d=suse.com; s=google; t=1796198411; x=1796803211; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uTDliQMfdsI0CRiOgIlOvERm2i43lXnucd0/2Knw8Mw=;
        b=bxwsUDk2DOVvCUvAHqG6CW8JRDDOOzP4u0ODb8eBYxTgnsReIgMMj7nLTXjzw2X7ak
         kjfyUN2WvRX9I4q8tHUC2HczNHfn3XS9Z2+TcNsc8a850ciha85tb40S4z3udIbYivvS
         st0jQ3UesZ0TwTmYdby/F4cEX+YzWrrXw7/P+99eYVhxOpGAezB7fGONTcncPFOgZLCa
         bTngVQLn1HReP2bziPpUqAqaOlJVX9SKx4UHk+w7l3fL6eAm000WWGUcNL2etr+OecjS
         0Kj5N3Y1hgwcMHd2oG5evaySmON7thg0ga3nn6SR0HuxAC1joWDPvMMFVr+YZ0sV4dka
         M5Pw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796198411; x=1796803211;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uTDliQMfdsI0CRiOgIlOvERm2i43lXnucd0/2Knw8Mw=;
        b=EbFFYza8d2VdYh6kSCqdHWttvSP13Fpt8NpEox+H3k8jItytQalRjiecrM7LXTXD4Y
         4nWaJYtnRgbK5OiAqVInyjvV0HURvHBQCzowy3H/kO6aw6134fB2AHXQs500Spo5b4da
         CZuIm1C4mvHb86LsLLZmMsWgH1Myvyw4rIcRC8r1G/EJ/N5iQrzv3QCKChv6wXr6bEkC
         PJW/+Taqd9tHMkmenksufWKvYma5OMfAjdgjK/pCV6hqsFh60WvYgkMvPPOph5mf8s8H
         K4lqpslrKZ/67QnV07xh+eCb1YqIDhsJ/kBm526GcUEzjmp3sT6JRN9WDvCqlOz2uOVm
         yOIQ==
X-Forwarded-Encrypted: i=1; AL+hErHVvIZv35a1wXhAeBbHVngxwDIyY141Pe2zCZPDAI3BkcwKpVtfsBx6orO67HPSnkxvBbfAQT9OiNI=@lists.xenproject.org
X-Gm-Message-State: APuU4Z9G+FOchMSzmzHahCqr9aT0UJVqimMKkOD7q1dEEcHnlzvj1T+r
	ECS8EWmUZiJgDVhZYYEpMy31p9F+gBXVWIO4eSPY+SkWtIEw/RbmX5sNVneWcPBtKg==
X-Gm-Gg: AZFdTZc6EErfcoK4tsLnBnCt/TXLEKIZkV6oPLmVbzYUAFlhfKDajZRhWNmsVuHv/2k
	xP13pfdSHKI++zvu527QS9yPeiQRze58Hr4I06TJNVkEF0h6Z/fMR94kmV/BR78T91UP1d9zeQt
	bMR8Y36Iw+a/wT6lBAboxDbwl21qlksmE6SRL2RDw/THkK/2fYsXYBi1yPjZKPr4DWQ5yCxp++3
	dmvIxMgGFeEieqnhZcBioXg9kzDBzmOji8YQGtHEjx0kaF5yRl7mUorRP0RA+854w9Uz39vZ5ie
	pYng9NnCByUXFXrRXlL/CMd7H28Q3IY0SLDfTtGnmjUDR+T7PPzW/U7loYq+NBDxvoulvVzZwvf
	jiNnDlBm+5fv4kMwte85Qq3At8cxtcXwsENoM6WZP9DPTUIfQwVZOlCcDX81urhEGY8PSyQ8ciU
	dRfw0nNqOsGTGRwJsbQcrglWt9GdCTvtf9qfMybkN2W/sWzRVYtk6yVAYOtsqkx57LmrREcmeV0
	ic2ZN5b6/T1qy2KXIOq9dTaU9jmxwNbhIpa6uti9SMcisyNX6Uy+wyrd9jRXyzhx8KQ4ouPawDq
	yDsLITueABuHNpvw0rIjiX89obeAv3zIh3xKU+26US4nyDBakhI0ce2XT1B9uE8+OJWUZimAPrZ
	+dnKEZJO+DBfpcoHdprBDRezNgks4MrRJ0vATIQ==
X-Received: by 2002:a05:600c:674f:b0:4bb:7e4e:de69 with SMTP id 5b1f17b1804b1-4bb88814c37mr746175035e9.20.1796198408562;
        Wed, 02 Dec 2026 00:00:08 -0800 (PST)
Message-ID: <4de2ad8f-9c0f-4dd8-ada1-10e1f70bab96@suse.com>
Date: Wed, 2 Dec 2026 09:00:07 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v1 3/3] vpci/msix: move common msix code to common file
To: Mykyta Poturai <Mykyta_Poturai@epam.com>
Cc: Stewart Hildebrand <stewart.hildebrand@amd.com>,
 =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>,
 "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
References: <cover.1793012250.git.mykyta_poturai@epam.com>
 <ea1ffe0c0494e326685491810999a24469c3ffa2.1793012250.git.mykyta_poturai@epam.com>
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
In-Reply-To: <ea1ffe0c0494e326685491810999a24469c3ffa2.1793012250.git.mykyta_poturai@epam.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-purgate-ID: tlsNG-bad1c0/1796198411-FC411034-68A5775D/0/0
X-purgate-type: clean
X-purgate-size: 1076
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 26.10.2026 13:28, Mykyta Poturai wrote:
> From: Stewart Hildebrand <stewart.hildebrand@amd.com>
> 
> vPCI MSI-X code dealing with intercepting the MSI-X tables and PBA won't
> be used on Arm. Moving this code would result in a large diffstat, so
> instead we move the common code to a common msix file to achieve a
> smaller diffstat.
> 
> Signed-off-by: Stewart Hildebrand <stewart.hildebrand@amd.com>
> Signed-off-by: Mykyta Poturai <mykyta_poturai@epam.com>
> ---
>  xen/drivers/vpci/Makefile      |   6 +-
>  xen/drivers/vpci/msix.c        | 160 +-------------------------
>  xen/drivers/vpci/msix_common.c | 202 +++++++++++++++++++++++++++++++++
>  xen/include/xen/vpci.h         |   5 +
>  4 files changed, 215 insertions(+), 158 deletions(-)
>  create mode 100644 xen/drivers/vpci/msix_common.c

First, if it wasn't said already: New files want to prefer dashes over
underscores in their names. And then I'm not convinced of this split
anyway. Can't we have a CONFIG_* to control what parts of msix.c are
(to be) included in Arm builds?

Jan

