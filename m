Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DE85606A32D
	for <xen-devel@archiver.kernel.org>; Mon, 30 Nov 2026 14:01:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=QIurF6GI
Received: from list by lists.xenproject.org with outflank-mailman.1507665.1700701 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xY1wQ-0000lS-7v; Mon, 30 Nov 2026 14:01:14 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1507665.1700701; Mon, 30 Nov 2026 14:01:14 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xY1wQ-0000lL-4q; Mon, 30 Nov 2026 14:01:14 +0000
Received: by outflank-mailman (input) for mailman id 1507665;
 Mon, 30 Nov 2026 14:01:13 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@suse.com>) id 1xY1wP-0000l9-Dx
 for xen-devel@lists.xenproject.org; Mon, 30 Nov 2026 14:01:13 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xY1wM-0018Gl-FQ
 for xen-devel@lists.xenproject.org; Mon, 30 Nov 2026 15:01:10 +0100
Received: from [10.42.69.10] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b0d81a4-bab6-0a2a0a5309dd-0a2a450acdda-14
 for <xen-devel@lists.xenproject.org>; Mon, 30 Nov 2026 15:01:10 +0100
Received: from [209.85.221.41] (helo=mail-wr1-f41.google.com)
 by tlsNG-4011c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@suse.com>)
 id 6b0d81a6-f2d2-0a2a450a0019-d155dd29f0cd-3
 for <xen-devel@lists.xenproject.org>; Mon, 30 Nov 2026 15:01:10 +0100
Received: by mail-wr1-f41.google.com with SMTP id
 ffacd0b85a97d-491971ac844so9140196f8f.2
 for <xen-devel@lists.xenproject.org>; Mon, 30 Nov 2026 06:01:10 -0800 (PST)
Received: from [10.156.60.236] (ip-037-024-206-209.um08.pools.vodafone-ip.de.
 [37.24.206.209]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4b8e564e39asm29070100f8f.57.2026.11.30.06.01.08
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 30 Nov 2026 06:01:09 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=google header.d=suse.com header.i="@suse.com" header.h="Content-Transfer-Encoding:Content-Type:Autocrypt:Content-Language:Cc:To:Subject:From:User-Agent:MIME-Version:Date:Message-ID"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796047270; x=1796652070; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:autocrypt:content-language
         :cc:to:subject:from:user-agent:mime-version:date:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=ZMwPsbPjlQrFO86hDIZNTpU+VhRWVDSGs2XlUWwk5Ek=;
        b=QIurF6GIHee5UdPqoBO5y+Yd/8dbC2PbZXS4WgrgUVy9R0bqohaONsHtKWts+cGLom
         o+A0CCpHZPuMO73GnwA68tG9Gb4U6wGS5B9CsGQaUiT6oSc27llHWuY3afwEejh4d+oH
         46sdHD+NOWsR4kM45daAuioraNCw9kvxEklAxqMkjFVU51beyfAE9lc5IOZmt7scSj+8
         WZ8aNUM2EY360UEmqRR17Eciya6X11C7vmnSFj6ZNF3e+Kpx6u++vzp4ms6IRkQ/WfKY
         pS03yFwQgBgXu0MT05X8Pirfi3+WEWooBg5+cxzjoFBz/bxYppP358sOlvoIWIBQw5ip
         p/yg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796047270; x=1796652070;
        h=content-transfer-encoding:content-type:autocrypt:content-language
         :cc:to:subject:from:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZMwPsbPjlQrFO86hDIZNTpU+VhRWVDSGs2XlUWwk5Ek=;
        b=Bd/G3V3bOPhvdq9ZUs0Me1KDaLmC6zgqqgRvmK5+EmOlQ+8v17A13Y7sANKHfpjMAX
         m440dA/hcrGNvfkbBxMUROicRizRcdbiAfMrqOgjXxz5vXpS8hDuGLfXtwEcp9OD2tnP
         r1df4o7xzZ3fqsK85BLG38eyVYn7hedF2QpgVA5+yn8r72z3hNmR/fS9UeNXbg7KAwUF
         sFJI6uMFmonoKhI+DIXjeEWuA6LulrJKzPdNJgtu7bvlQibug1jka+5hJq7Qhqdc5pWU
         9m5Dl0+sraPKF6VSUT04bjm9ziA97T/cqCrSlLpdvpxsKklLZxwxwqa3zHhOVXzPJsX4
         qVow==
X-Gm-Message-State: APuU4Z9UGH1cJ2/jVf47M/KOQAr0oBgsBu/US3wRLKsXxmcOeRS+aJwL
	2uJ+DvzZKN+RMkB9bv7ilk73nTYHGFPBnlUleVjqCkPlKhdP8soIUv1scIfJhB2HQiBkHzIv6hH
	T7GFaQA==
X-Gm-Gg: AZFdTZe58m6V/WqQ3Ojwz1AYdJUincV6SQmKYeYLeDVGJiHMcOurF9LrxIvqVDUhtEv
	70V6PysvNBhBfb7kL4UUGgZfGeI3CjFTNAX3mDbrZgU8JzRn6UowQbFdh/gSKrTf2yClPpXgVKy
	JTE1+2bQQbWymMtfdx7R1EyLPGzWSv1hu+LF9kNd+XIsNwDV0DlKR0mHAk/fh/VmXpso+9qwnwT
	Bpe8HsFCT6PSjwtheim/7ETYZwrUkM7nMbgzlDypr3BeTNDLQc6z0dSF/3rDaa/eAPlHQsXe7j/
	e4rWyN8pNrCjpa0fevSKr8RzNxpJtjG/yw2wZo9NVJtcwPhmOIZsSmOM1sCA/bGekfaH3Fql/ad
	qHzelghVbsOAiWqOEFLBi1uyusX12I0ObgR6xqhZJRnJUBeouPYEYYDuVAvwokUTcOXhVdwmzte
	gHhQ53zfW7kFdiZ1qfXmjmsqybfxiqoR+dCKccyZIxeUXqFSjcEJjKzoDMjfas8TkEMOHmRu+cU
	8Dryik7LiCcexkB5LJKO2oNGn4Eoek0KtypXJhjSJeC5sX83iLq/jq5gofRC9nWyZCKmjWytY33
	YJ18DDpwxMyqdE5JybMjs6XfQUkMT3zsSJyRjvYb2O8saJSWHT4jTE0rFzx5+fHJiifY0iOriBG
	uSCvD1FF5q4DPFska
X-Received: by 2002:a05:6000:990:b0:48f:bb86:cc03 with SMTP id ffacd0b85a97d-4abb0c5d686mr63355617f8f.11.1796047269622;
        Mon, 30 Nov 2026 06:01:09 -0800 (PST)
Message-ID: <d0b2e2cd-97f5-4881-a847-68304b28e5d2@suse.com>
Date: Mon, 30 Nov 2026 15:01:08 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Jan Beulich <jbeulich@suse.com>
Subject: Xen 4.22.1, 4.21.3, and 4.20.5, and more released
To: xen-announce@lists.xenproject.org
Cc: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
Content-Language: en-US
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-purgate-ID: tlsNG-4011c0/1796047270-5A7DACFC-3AC81A25/0/0
X-purgate-type: clean
X-purgate-size: 907
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_1 autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

All,

we're pleased to announce the release of further bug fixing Xen versions.

Xen 4.22.1 is available from its git repository
http://xenbits.xen.org/gitweb/?p=xen.git;a=shortlog;h=refs/heads/stable-4.22
(tag RELEASE-4.22.1) or from the XenProject download page
https://xenproject.org/resources/downloads/.

Xen 4.21.3 is available from its git repository
http://xenbits.xen.org/gitweb/?p=xen.git;a=shortlog;h=refs/heads/stable-4.21
(tag RELEASE-4.21.3) or from the XenProject download page
https://xenproject.org/resources/downloads/.

Xen 4.20.5 is available from its git repository
http://xenbits.xen.org/gitweb/?p=xen.git;a=shortlog;h=refs/heads/stable-4.20
(tag RELEASE-4.20.5) or from the XenProject download page
https://xenproject.org/resources/downloads/.

We recommend all users of the respective stable series to update to the
corresponding point releases.

Regards, Jan

