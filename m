Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75C3C606A31D
	for <xen-devel@archiver.kernel.org>; Tue, 15 Dec 2026 07:54:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=PjidbwK+
Received: from list by lists.xenproject.org with outflank-mailman.1531449.1713913 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdNMV-0007Ms-Nz; Tue, 15 Dec 2026 07:54:15 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1531449.1713913; Tue, 15 Dec 2026 07:54:15 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdNMV-0007Mk-LF; Tue, 15 Dec 2026 07:54:15 +0000
Received: by outflank-mailman (input) for mailman id 1531449;
 Tue, 15 Dec 2026 07:54:14 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@suse.com>) id 1xdNMU-0007LZ-Iz
 for xen-devel@lists.xenproject.org; Tue, 15 Dec 2026 07:54:14 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xdNMT-00G4FA-WD
 for xen-devel@lists.xenproject.org; Tue, 15 Dec 2026 08:54:14 +0100
Received: from [10.42.69.5] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b20f1f6-2eae-0a2a0a5409dd-0a2a45059bd0-38
 for <xen-devel@lists.xenproject.org>; Tue, 15 Dec 2026 08:54:13 +0100
Received: from [209.85.221.54] (helo=mail-wr1-f54.google.com)
 by tlsNG-c201ff.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b20f224-4cb1-0a2a45050019-d155dd36b555-3
 for <xen-devel@lists.xenproject.org>; Tue, 15 Dec 2026 08:54:13 +0100
Received: by mail-wr1-f54.google.com with SMTP id
 ffacd0b85a97d-4c84abcb549so340934f8f.1
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 23:54:13 -0800 (PST)
Received: from [10.156.60.236] (ip-037-024-206-209.um08.pools.vodafone-ip.de.
 [37.24.206.209]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e95f2952fcsm1740968f8f.49.2026.12.14.23.54.11
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 14 Dec 2026 23:54:12 -0800 (PST)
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
        d=suse.com; s=google; t=1797321252; x=1797926052; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2Ob5Aej0NCcWx5q35eE0XWglU0dfVEPXwZKAO5AJ+kw=;
        b=PjidbwK+8JHAEn6kgU8RKwEQAbTXdGTlw7nh7GGUUmRWHVax7Fla+4PF8TxFZ6dV3x
         HhCch6i6rULBkWszO9O8wGzdZIjwmDEMIEfcadolwddnz1jU7U2NiYiI43RBHnw8W/zn
         4yG88LZe/HULFQgJhffeeqODYFqFnw+PEfIJEijWoMVXIGAUEU5LEDwZ14qyvl7ANqW9
         Kre+2tWDj8tYcackftFQBoTaG2PlXWxt0RWL/KdK58DkSWB4dUxNQLdk13HDY68J1zFt
         A3y5DhmBPrU3aVQTzYnkQmk0pi8iqnZ3Tb/q1x5/3CdQebQvtQUs0i4VunNVZe9u48oL
         sjjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797321252; x=1797926052;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2Ob5Aej0NCcWx5q35eE0XWglU0dfVEPXwZKAO5AJ+kw=;
        b=ENEfdPKxo+n6m2gQb26JIB6dJuS+B70cJ5kxkbX/LUJSgjkdrQ7iH9ci4TTrUPgjEN
         JgjkIxQCzspaWqPJNBaIYdEXmhsHKGaaWCY/aZBFyVhzAghI3twS6d4hH7Q0I6YVmLQA
         XvnJZikhOkOoIdFfypEdSODlMGUQgyWAUGqBkU2HAPltWZCZ6wzIC+0UqS4FfmmpHf0Y
         4OLF+rgy3+Hkp1S2W1QryA4srZfN3UdeEImn/LNqM76x2acCVlLktVlToqATl07r/6O0
         pbWeTPiwlJ7pUIXGnYOjuuygVzT3ayAAyhFxC7ykLHjkprDPgI8GLu6hq1O3SrwwV7rj
         Mt/w==
X-Forwarded-Encrypted: i=1; AL+hErEBKWeGM4xWolqLTSf4fTwF+teZz1gmp4x39EKQ9koCZZ1ofQsVrg/Sv1FOm0WVID4pXIfuK8sUlZM=@lists.xenproject.org
X-Gm-Message-State: AB4q+uHQhGIlB9sWVAdlXpOT4GEX8LJ2v26PflF48JDm7OzIvzNEYSJG
	+xGDJX5psq7/DXix5N4KPnjcSZn0iWPIH224XZmcEFMi8gWTkzG4/KVSCz8swrf3pg==
X-Gm-Gg: AZFdTZexhcXnKlmaFtzqS689VJrCp/Vs9dVb2d79xGs0Y1c9vcMRcqw7qF2EeIAZPmW
	PDZ20Lw/h3WxpQnLWXmglNE4tF/5UmYvI2WsvMK0zGPN9Rfj262Wbi7UWV2im3fU2ve4jcmSs2n
	JwUOuIYOOBJMYX/YL00xi+qknE6K+v3XKMfFbNZNccSbnXyLk8/EDQveiHYSyA/uNCRp2U61xtb
	6wbTVQHzPsRcySKPQSN/uVu5DA/u6BuHzhr71gDVROUWfwxHpXwEvvxCd9WONP4il9x0pjg+FZ9
	WlVXItGahTsl+DZWhF3b9lDqqD/4VZ4u8qbWXjdE0wadXkFado9Pjt8lrllMRs3tjnLHVFPTTs3
	3PU0tRfBhoU5TPQ6LzuyrHhY3canugm5XhNsCbPQ4CNYGTrHDLZb179tNhXm7DRbkqUTLQ1kUnd
	1WYCXJG61yd7MBY6WEiXkP02ZJBfrfR4ushanNSjx5YxlCPjrWTL80EuwRrLE41MaB3r08qQG8d
	zciwge+bkqINjuV+Ii/1YrDUb3MzUGACSzlkSDWJQp6Dk7BRsX3Naopm78CV+sW9BNznlOjsWgB
	4wzt+VMABbTu0w8xnQeOJRyLa9rLye4DIV12ijNuqE15nTHHGC0wl75yaHHqUuLhoRHmu6khpDm
	3++sOX91fe+JSNd0sHo6JDkXRq8i9bjJPYJLmsQ==
X-Received: by 2002:a5d:5f4e:0:b0:493:f3f2:2241 with SMTP id ffacd0b85a97d-4e9243ab307mr1817386f8f.23.1797321252558;
        Mon, 14 Dec 2026 23:54:12 -0800 (PST)
Message-ID: <7826109a-1a54-4dd6-8e90-65d9f6715178@suse.com>
Date: Tue, 15 Dec 2026 08:54:10 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH 00/21] eclair: switch the analysis to version 3.15.0
To: Dmytro Prokopchuk1 <dmytro_prokopchuk1@epam.com>
Cc: Doug Goldstein <cardoe@cardoe.com>,
 Stefano Stabellini <sstabellini@kernel.org>,
 Baptiste Le Duc <baptiste.le-duc@vates.tech>,
 Nicola Vetrini <nicola.vetrini@bugseng.com>,
 Andrew Cooper <andrew.cooper3@citrix.com>,
 Anthony PERARD <anthony.perard@vates.tech>,
 "michal.orzel | Guest" <michal.orzel@amd.com>,
 Jan Beulich <jan@xenproject.org>, Julien Grall <julien@xen.org>,
 =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger.pau@amd.com>,
 Bertrand Marquis <bertrand.marquis@arm.com>,
 Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>,
 Dario Faggioli <dfaggioli@suse.com>, Juergen Gross <jgross@suse.com>,
 George Dunlap <gwd@xenproject.org>, Teddy Astie <teddy.astie@vates.tech>,
 Tim Deegan <tim@xen.org>, Jason Andryuk <jason.andryuk@amd.com>,
 "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
References: <cover.1797276215.git.dmytro_prokopchuk1@epam.com>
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
In-Reply-To: <cover.1797276215.git.dmytro_prokopchuk1@epam.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-purgate-ID: tlsNG-c201ff/1797321253-F7ABF2A1-FC6D949A/0/0
X-purgate-type: clean
X-purgate-size: 367
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_1 autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 14.12.2026 21:04, Dmytro Prokopchuk1 wrote:
> This series is used to switch to ECLAIR 3.15.0.
> 
> Patch 1 selects the eclair:3.15.0 container for the analysis jobs.
> 
> Patches 2 to 6 carry the configuration updates from Nicola Vetrini
> that 3.15.0 requires.

Can these really be separate? I.e. do things work this way at every patch
boundary?

Jan

