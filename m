Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11861606A31D
	for <xen-devel@archiver.kernel.org>; Wed,  9 Dec 2026 13:20:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=W1WlgoB8
Received: from list by lists.xenproject.org with outflank-mailman.1519467.1707837 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbHb9-0003fi-T5; Wed, 09 Dec 2026 13:20:43 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1519467.1707837; Wed, 09 Dec 2026 13:20:43 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbHb9-0003fb-Pt; Wed, 09 Dec 2026 13:20:43 +0000
Received: by outflank-mailman (input) for mailman id 1519467;
 Wed, 09 Dec 2026 13:20:42 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@suse.com>) id 1xbHb8-0003fV-L0
 for xen-devel@lists.xenproject.org; Wed, 09 Dec 2026 13:20:42 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xbHb8-00HI8b-1i
 for xen-devel@lists.xenproject.org; Wed, 09 Dec 2026 14:20:42 +0100
Received: from [10.42.69.11] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b1955a0-e002-0a2a0a5209dd-0a2a450ba784-16
 for <xen-devel@lists.xenproject.org>; Wed, 09 Dec 2026 14:20:41 +0100
Received: from [209.85.221.47] (helo=mail-wr1-f47.google.com)
 by tlsNG-42698a.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b1955a9-b7e8-0a2a450b0019-d155dd2fc551-3
 for <xen-devel@lists.xenproject.org>; Wed, 09 Dec 2026 14:20:41 +0100
Received: by mail-wr1-f47.google.com with SMTP id
 ffacd0b85a97d-4c8fef0a906so683533f8f.1
 for <xen-devel@lists.xenproject.org>; Wed, 09 Dec 2026 05:20:41 -0800 (PST)
Received: from [10.156.60.236] (ip-037-024-206-209.um08.pools.vodafone-ip.de.
 [37.24.206.209]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e02df9eb39sm6135520f8f.36.2026.12.09.05.20.39
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 09 Dec 2026 05:20:40 -0800 (PST)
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
        d=suse.com; s=google; t=1796822441; x=1797427241; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kqoEKg910roW32an+OmWHtBG8jAow4LsoBBrqC/raD8=;
        b=W1WlgoB8fFqBttA1vb8m5ICaWVxDDdKUNWrqsk6BUtybfE7OzBJro7MAFsXWZfNBLa
         Hd4pCBqA6h5n3gJ/miGoOc3SEZtjFJM8Aey5Xit2x36XUnJqKm69mmH7tjdbg2JVORFR
         CDYKTgWFdfjkx/1pcSkV6iFTc1uSsRZ7fpDkONh5/M66YS10XkP73vlgStHQypHlxe8Y
         f0PwDatJjgS7I/98mWTzv6AQcJeWbTxA+kJ5kZ4mFoaDn5NnRnZrPb2LwF/F4Dz3ME8Y
         8ORWY4PynyrGhscCQ7EVck4Ypkjk7NMT6UPcmsQL0FElF3R5geJl1BemE6Lg6MoKeTgA
         wPvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796822441; x=1797427241;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kqoEKg910roW32an+OmWHtBG8jAow4LsoBBrqC/raD8=;
        b=OIjPTdWQXu1ZpKiyI+d/KM5Eu3XyE64XzYHnwhsEbjGM/vQpQArcxyteQbTQ7om8HK
         FPJhLFtQEe525/JkYZXrgaTxM94wPyXpHfqV0xzTDSREso+7LfhpwIY1PvD4KH9EbFJr
         GcvzBye+3WKKDhytZynw2QrKfp+qx/0t1+9DLuMcLwccw/tI7hFd+ZpvbBjFxq9VZTku
         UNrj2+ODrUI1T6Iec8028oTSPH7gkUlr8vwBzKutC8Eg3s3kKQn1W1tbjeCH4t7Lx0jL
         LQoL9v+uHllmPCN75QWftu3gSEwVPjT2bIDZkvJRgQRLHy5SZTZIePYuf9QQQbse6TQT
         O3hg==
X-Forwarded-Encrypted: i=1; AL+hErF8eI97h2HGerFy//ktlVW6e0dNHbY2VH7a5YxmbUFBEwJzuqZUzm8w5FsLV1/9TTJtDoXj4Z2XVvs=@lists.xenproject.org
X-Gm-Message-State: AB4q+uEpgMO2Nk63QDQuAzSQA6l2oY6ThRmfhpZF9E+sdeERNcoqRj0p
	/nBSiGVXdCrCLU+DdeVBBoncmSXYwVNOzbYMcNitTlQYHSlxjIrqpJiXHwDOhydBfc6DaMf363G
	T3PuYOg==
X-Gm-Gg: AZFdTZcN8rmR8/nz0zegL4mmN+Fv1TiydhM3yODBgo0hmpjtQjHobEpxStNrDRgafEb
	5ZjVV4UfUUTxiWM/LIXe/cZ7ZmcJRw5ja9W0xKIyjvTSLrL54s3Sw/IDyyygVytmZsZjXcbOVDV
	XFQjcckeRsSAdmBPsX/+fW/91hl3SU5+DT767qPmP2tRjN9d0dQ1UtbeCQKhdec02PmboFP2NcP
	3zsEv8/G8hyWgEQyYhgHcZSpMKJkCwpdh4B/esYg++M8hhDtc3l+3545KOoAeBMFbWgHXu7bWyY
	3hnNvDjjSl4dBSmiASRSQ2bMoRFMYSBbSguNAHyqeAXeSs4ZPAgNekOQRxcEIOhGsMiQa/7W3yR
	1u4LPWRzSgH45iG2hBQT3HaDnP6XvPccJtV004uxGlDI2laybkQQnycQYWTO9tGonbEDWbedjIK
	cUXZ76DZCmUcQDE0yZm0CXaQ0WL/XvOynrIr6zDsRQVsXD9OSsET7JGCmcnt0E70D2angHWf49A
	p8T3THwv/RKDA0re7Z6nEGKEBpL61tX6uO52iLlE27MNYNAn10KNsWaEFyRkXFRvmqeK3NlIgCH
	tSVpKJySusIMsKyeCKyVzglcJolHGeQ6XEsTtzXBGzujVmNhCecA8R4UrUwBTgup7cQVqmDwOU7
	PKjxD6VqUIIN1ZkQ=
X-Received: by 2002:a05:6000:4310:b0:4a6:bc53:2466 with SMTP id ffacd0b85a97d-4e0487985demr4717661f8f.16.1796822440537;
        Wed, 09 Dec 2026 05:20:40 -0800 (PST)
Message-ID: <152bc344-8db1-4ee2-a603-70235df2abf7@suse.com>
Date: Wed, 9 Dec 2026 14:20:39 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 2/3] vpci/msix: move msix region removal to msix.c
To: Mykyta Poturai <Mykyta_Poturai@epam.com>
Cc: Andrew Cooper <andrew.cooper3@citrix.com>,
 =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>,
 Teddy Astie <teddy.astie@vates.tech>,
 Anthony PERARD <anthony.perard@vates.tech>,
 "michal.orzel | Guest" <michal.orzel@amd.com>, Julien Grall
 <julien@xen.org>, Stefano Stabellini <sstabellini@kernel.org>,
 Jason Andryuk <jason.andryuk@amd.com>,
 "stewart.hildebrand | Guest" <stewart.hildebrand@amd.com>,
 "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
References: <20261208-b4-vpci-msix-common-v2-0-1521b1c28756@epam.com>
 <20261208-b4-vpci-msix-common-v2-2-1521b1c28756@epam.com>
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
In-Reply-To: <20261208-b4-vpci-msix-common-v2-2-1521b1c28756@epam.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-purgate-ID: tlsNG-42698a/1796822441-A9CC79EA-2F4CFDC5/0/0
X-purgate-type: clean
X-purgate-size: 1811
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 08.12.2026 09:20, Mykyta Poturai wrote:
> From: Stewart Hildebrand <stewart.hildebrand@amd.com>
> 
> This code won't be used on Arm.
> 
> Signed-off-by: Stewart Hildebrand <stewart.hildebrand@amd.com>
> Signed-off-by: Mykyta Poturai <mykyta_poturai@epam.com>

Just two nits; Roger will need to judge anyway:

> --- a/xen/drivers/vpci/msix.c
> +++ b/xen/drivers/vpci/msix.c
> @@ -590,6 +590,41 @@ static const struct hvm_mmio_ops vpci_msix_table_ops = {
>      .write = msix_write,
>  };
>  
> +int vpci_remove_msix_regions(const struct pci_dev *pdev)
> +{
> +    const struct vpci_msix *msix = pdev->vpci->msix;
> +    struct vpci_header *header = &pdev->vpci->header;
> +    unsigned int i, j;

These might be nice to move into their loop headers, and ...

> +    int rc;

... this could move ...

> +    /* Remove any MSIX regions if present. */
> +    for ( i = 0; msix && i < ARRAY_SIZE(msix->tables); i++ )
> +    {
> +        unsigned long start = PFN_DOWN(vmsix_table_addr(pdev->vpci, i));
> +        unsigned long end = PFN_DOWN(vmsix_table_addr(pdev->vpci, i) +
> +                                     vmsix_table_size(pdev->vpci, i) - 1);
> +
> +        for ( j = 0; j < ARRAY_SIZE(header->bars); j++ )
> +        {
> +            const struct vpci_bar *bar = &header->bars[j];
> +
> +            if ( rangeset_is_empty(bar->mem) )
> +                continue;
> +
> +            rc = rangeset_remove_range(bar->mem, start, end);
> +            if ( rc )
> +            {
> +                gprintk(XENLOG_WARNING,
> +                       "%pp: failed to remove MSIX table [%lx, %lx]: %d\n",
> +                        &pdev->sbdf, start, end, rc);
> +                return rc;
> +            }

... into the sole inner scope using it.

Jan

