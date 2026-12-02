Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2901E606A31A
	for <xen-devel@archiver.kernel.org>; Wed,  2 Dec 2026 08:19:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=gPs6wBgt
Received: from list by lists.xenproject.org with outflank-mailman.1509574.1702191 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYfYH-000585-2e; Wed, 02 Dec 2026 08:18:57 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1509574.1702191; Wed, 02 Dec 2026 08:18:57 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYfYG-00057y-VT; Wed, 02 Dec 2026 08:18:56 +0000
Received: by outflank-mailman (input) for mailman id 1509574;
 Wed, 02 Dec 2026 08:18:55 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@suse.com>) id 1xYfYF-00057s-If
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 08:18:55 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xYfYE-007kuC-Ne
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 09:18:54 +0100
Received: from [10.42.69.3] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b0fd45f-2eae-0a2a0a5409dd-0a2a4503e7e0-28
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 09:18:54 +0100
Received: from [209.85.128.52] (helo=mail-wm1-f52.google.com)
 by tlsNG-33051d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b0fd46e-fae8-0a2a45030019-d1558034c0c6-3
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 09:18:54 +0100
Received: by mail-wm1-f52.google.com with SMTP id
 5b1f17b1804b1-4a5b2be99a8so98476135e9.2
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 00:18:54 -0800 (PST)
Received: from [10.156.60.236] (ip-037-024-206-209.um08.pools.vodafone-ip.de.
 [37.24.206.209]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bba3d3679bsm269765115e9.2.2026.12.02.00.18.53
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 02 Dec 2026 00:18:53 -0800 (PST)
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
        d=suse.com; s=google; t=1796199534; x=1796804334; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vnYRviVOwpMR7USpewR7w5n9AQj+nGcPGL81Yfrb5z0=;
        b=gPs6wBgtKG+FHnrnwIhb05/CQ5Aquy48R6sASqYnN2ECDAgIYdyopbRNH8TmuMQPhD
         xuNsS6ps+ZYaqIq4zZ3mgAaGqAA8If2SasWqIM5TF+UkpofuCfy8NmX4+5O5/yQMIxp/
         xwM/Qiixggan96m1Rmz1L2RRFDUNNcEfV++knkfMLhNYglRzuXiR02mn9o7ZFb5YQFps
         Kd2+tNmBSy9JFvi1OcvLozFeBkJUf5zMTwje5eYCnRwf0l9V8vxUI+Q7QIJrEqgDsLWH
         KKlUE+nAQq5se1JTolx+E0SK1H1/frxNKmD7HKYSfGyZ7iybkn0OCTlVctQhjLGpa1yA
         XSIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796199534; x=1796804334;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vnYRviVOwpMR7USpewR7w5n9AQj+nGcPGL81Yfrb5z0=;
        b=H3njSkt1yzhYNXo1neRnod5Y8VYo11K2IveBdiXj2SfUvoOLsFvi3/WHVhd7Ih4phl
         x3dRPg6cuH+5rGHXRWtLSn7BhHZ10SzMpSyrcjRfKmoIl9oFvY0iQKjcZuxTUiZrs3tu
         H6cIlTw2WaZxdGon5+HkKmCvBrxqGEVhLHZGOInouHcYicG+Ui/jD23vgSI51cUwrZu0
         iGzamRFRiCc55zDQe/KogOiFZqKjEM+slPQ9P2/rXylqFEOhJrim943RRE64nVFNbKki
         8GA+7fpOqfwjipqi1tDlUgYqm6a6+oHUhCN5dEof6LvzXCesWaVyx6vhyhqHTurKGIHH
         6w0w==
X-Forwarded-Encrypted: i=1; AL+hErFJMt4yQ++KU2J1vBBmxjYFRqjnzja+RRqQ5DqcZiMzHraBqfMxrkgQchafS3ZTZn6/ShsbDEag88w=@lists.xenproject.org
X-Gm-Message-State: APuU4Z8fxsU9YV771kEIShMI6sOPgtSHrvF3YYv2t4PHiJpTVEOtkZ/O
	re2VMFk3JPDb97i8MfBcpqx3CjVBaE8QXV+ypMgCHG16Q1qvNGI0aBT6Ras+/uWaCQ==
X-Gm-Gg: AZFdTZeK6WEWn3RxkjFggp5JirAavzzwDEnC2lrrtWHMz/FN9aUnSeWdUpcyD3Teq9g
	QFn7423cEruG+CK19YhLkEW0kLfuataiQRJKuT/6jiopQqyKkjgy2S8Ezw2wCXn8zkJ3Fr5RQBq
	qdlmkH+EKoaBldojhu+g2qsp9ClnWvfZDEpaqqyAZXzCuI3MHG3+XSNCjAePgqJRncX3C+BczY8
	iftZgJAja9O/OMpQACf2StNYq+muzV8XwEziHadUxkgs+wgpjB+yqBc9rPx2rkogflwCG7KEjrv
	QbYoDsX6og9ybNYYjrgJE8DicvPkxdXsKgt+nXWq2+UU/bxdOCs2KcaeElUo4xz2b5jnAqxSSCp
	N7SqWVedFBWLIsguCWZvTjchL+fOM88P0D5Xl08W5rGcmYIo9YASKG0umM/ik3ZuNCBg4/vdw2u
	1Dvzn0ug+8emhSknTqoIN8DPbH6PgPDEJJYRaLiny6A+BhuCgJhjUWbcuB8T48zG1INJMunUVtW
	AYPpfAsKEANBH+nV6w1i03aS28GE4/4dtvRhbVeelpAGDBvXjwALHFVb2aM3R15/RviiKDtekzb
	LkJNUJRure25BSY+Ee7cwP/vnm/sxjikS5C4RGdfrgrCs6dfExkwIVVH9UTOzG9p73OKlR5vwsv
	3uE4glMpGv1CXyRo=
X-Received: by 2002:a05:600c:5395:b0:4a3:5a98:c279 with SMTP id 5b1f17b1804b1-4bb8880e599mr773147805e9.8.1796199533974;
        Wed, 02 Dec 2026 00:18:53 -0800 (PST)
Message-ID: <0b2c709b-f22a-4065-992c-d99499ec7122@suse.com>
Date: Wed, 2 Dec 2026 09:18:52 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 5/7] x86/kexec: Implement new EFI load type
To: Kevin Lampis <kevin.lampis@citrix.com>
Cc: andrew.cooper3@citrix.com, roger@xenproject.org, teddy.astie@vates.tech,
 ross.lagerwall@citrix.com, xen-devel@lists.xenproject.org
References: <20261026092017.3880869-1-kevin.lampis@citrix.com>
 <20261026092017.3880869-6-kevin.lampis@citrix.com>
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
In-Reply-To: <20261026092017.3880869-6-kevin.lampis@citrix.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-purgate-ID: tlsNG-33051d/1796199534-6C6DE4E9-BCB0014B/0/0
X-purgate-type: clean
X-purgate-size: 1047
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 26.10.2026 10:20, Kevin Lampis wrote:
> --- a/tools/libs/ctrl/xc_kexec.c
> +++ b/tools/libs/ctrl/xc_kexec.c
> @@ -88,7 +88,7 @@ int xc_kexec_load(xc_interface *xch, uint8_t type, uint16_t arch,
>  
>      load->type = type;
>      load->arch = arch;
> -    load->entry_maddr = entry_maddr;
> +    load->p.entry_maddr = entry_maddr;
>      load->nr_segments = nr_segments;
>      set_xen_guest_handle(load->segments.h, segments);

As can be seen from the need for this adjustment, ...

> @@ -167,7 +170,12 @@ typedef struct xen_kexec_load {
>          XEN_GUEST_HANDLE(xen_kexec_segment_t) h;
>          uint64_t _pad;
>      } segments;
> -    uint64_t entry_maddr; /* image entry point machine address. */
> +
> +    /* Image entry point machine address or parameters in case of EFI. */
> +    union {
> +        uint64_t entry_maddr;
> +        uint64_t parameters;
> +    } p;
>  } xen_kexec_load_t;
>  DEFINE_XEN_GUEST_HANDLE(xen_kexec_load_t);

... this is a (build) breaking change to a public header.

Jan

