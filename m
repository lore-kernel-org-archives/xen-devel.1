Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49674606A31D
	for <xen-devel@archiver.kernel.org>; Thu, 10 Dec 2026 22:43:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=SQP2DsSF
Received: from list by lists.xenproject.org with outflank-mailman.1522951.1709918 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbmrS-0002PK-Se; Thu, 10 Dec 2026 22:43:38 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1522951.1709918; Thu, 10 Dec 2026 22:43:38 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbmrS-0002PD-Pl; Thu, 10 Dec 2026 22:43:38 +0000
Received: by outflank-mailman (input) for mailman id 1522951;
 Thu, 10 Dec 2026 22:43:37 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <ccaione@baylibre.com>) id 1xbmrR-0002P0-95
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 22:43:37 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xbmrO-004x7U-9c
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 23:43:34 +0100
Received: from [10.42.69.2] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <ccaione@baylibre.com>)
 id 6b1b2acd-2eae-0a2a0a5409dd-0a2a45028af6-38
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 23:43:33 +0100
Received: from [209.85.128.42] (helo=mail-wm1-f42.google.com)
 by tlsNG-720697.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <ccaione@baylibre.com>)
 id 6b1b2b15-4900-0a2a45020019-d155802aac3d-3
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 23:43:33 +0100
Received: by mail-wm1-f42.google.com with SMTP id
 5b1f17b1804b1-4bb72b44a97so906375e9.0
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 14:43:33 -0800 (PST)
Received: from macbook.tail959722.ts.net
 (host-95-246-144-141.retail.telecomitalia.it. [95.246.144.141])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e341f72807sm1195890f8f.30.2026.12.10.14.43.26
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 14:43:32 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=google header.d=baylibre.com header.i="@baylibre.com" header.h="In-Reply-To:Content-Disposition:Content-Type:MIME-Version:References:Message-ID:Subject:Cc:To:From:Date"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796942613; x=1797547413; darn=lists.xenproject.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=XSgMgjw3MmLnIYvut6dP438kf4VXVSnXd5qR+eDihaQ=;
        b=SQP2DsSFUAu9REgrLfbBFv/CTGN/0G9IrGlm6Mc/GejP0atR13KhiRlspOLxnO/Si2
         01FNU1N3Lxmm9zHXizNwRQeGTzO8JfGAL877AounEdeU6sbssJeBAGqqwarh1ddC15CL
         mmT50HdufgTTuXCHMZniLcK8aOF4XR+dG5KSGZc0wyOEsxDT0xIUNxJqHptYxRpC9pG+
         tUzMOvYYO8ngSwDfnKbYAiFV1L1Uu9VrG+gdMydoDRBA9TrgRUwtSqDVGVliVNZrISmb
         c9773xstDWe6yawl+fUh9OcxPhz5dbDUZv/qwH5+C8adNE39GmbqX914gpnIGbvn0sMM
         7xog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796942613; x=1797547413;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XSgMgjw3MmLnIYvut6dP438kf4VXVSnXd5qR+eDihaQ=;
        b=1aZxZksLEE1zF7A/zBAPag72R2Z93pd/4cNARJcud+JVFFkrL0uspg31ZJQ8Aa66az
         zrP5s9UQa99WpAUeADa+d5qHDjoYikJb8YUwE0d0QITw6hxCCPHyt75r0O0vpxH1vieD
         KQJhJHs940Mkh6T45sRxjWA8TpIrdxJSSKdMvZF6cLvgLw/XMWbJ6tAr8ddGruX0OggC
         Rs59RtJ5McaZGKSjGwFB2sM+DXZOejrkiDTXz/qh8mboubYtC3DB/FQlUOcDDOJdxdXO
         BNzmaNKWMBh9NBmd2Zlj2L8OqFq7gsYgroOTpvHBJciNyoXF1ICW+L8J5yOfSqHOUuvq
         vnQQ==
X-Gm-Message-State: APuU4Z/0IeCIOd37ocPa1JmJU6zvXvTErU2MGzey0WS76enSfgOUx6rV
	f6Gn2xuVrO1DSj9nQPKAtYYBfHstB0tdkuwVcsNbQfkCodERwMHJsNu+76DvniaH2g1WyHfMwlM
	N24pgcjQ=
X-Gm-Gg: AZFdTZdtfM3gr7CQBtfGQVK4DMUYaNlJO2QPUZp4PAHWjeg4O6cD6NXAyYGEg/QKU0h
	AcyQGczAQarXaBniHY6uQMLFW4DtdEekUs1em5k3N7pqI91hMIhIKBuHW4RCPcNN0XfxmPiUns1
	47sX72JKgLqo7CF7/pOGhBmqkRIfeKoNtxr8nq2J53lJNIYcRoFAnv0TMOe81Q52pnvbUbk2rT0
	RJPYcthO3YUOnSfkGbVHlR391OjLQUxvMNzBQIjEbYbdKzAT1toe/+k00ZjDtfgdz5byVDBkp5A
	APqJrg22wmIXS4rkmBK4RcCtGmR9WazIVqXeRMlylDQY1GH7Nq1ua1njgFXE+z4ywzHQsIFJcxT
	kQycbb/3T3DHBg6daiVPRpH1BQAoo5NemLK0kp2P23B/0mo/IZdlAnyBg30OxMqZMsyuqR5Y9Eu
	3nhiNH46baSoVbEozLlDvqXz4mLeqjkuCkoRpvujp4kv9iUD+lWrA7vxkXWeVY8ljnEbS7QR5Gq
	TKC3iDJ5sDygjTe7AbH9F0NS2zCzhrHiwideKiLvD1Hm0HLRbHYc5FBiBwakC59vw2JecoLZwt8
	dcrXjmjmc5cKnVHeuTiRGcLGP54U90sNJ1k+W+w4Qx8cj4J+DzK+frkalo8g9ocp19eauGXfhqo
	kIO9LnFCDw+aKEwnbeWrk7UxBrn/aIicBXUu+
X-Received: by 2002:a05:600c:4e47:b0:4bb:5d39:95fa with SMTP id 5b1f17b1804b1-4bc27a0d510mr12750895e9.12.1796942613286;
        Thu, 10 Dec 2026 14:43:33 -0800 (PST)
Date: Thu, 10 Dec 2026 23:43:26 +0100
From: Carlo Caione <ccaione@baylibre.com>
To: xen-devel@lists.xenproject.org
Cc: Alistair Francis <alistair.francis@wdc.com>, 
	Baptiste Le Duc <baptiste.le-duc@vates.tech>, Connor Davis <connojdavis@gmail.com>, 
	Oleksii Kurochko <oleksii.kurochko@gmail.com>, Andrew Cooper <andrew.cooper3@citrix.com>, 
	Anthony PERARD <anthony.perard@vates.tech>, Michal Orzel <michal.orzel@amd.com>, 
	Jan Beulich <jbeulich@suse.com>, Julien Grall <julien@xen.org>, 
	Roger Pau =?utf-8?B?TW9ubsOp?= <roger@xenproject.org>, Stefano Stabellini <sstabellini@kernel.org>, 
	xen-devel-owner@lists.xenproject.org
Subject: Re: [PATCH v2 0/2] xen/riscv: fix Smstateen handling for Xen and
 guests
Message-ID: <axsp8zy-0nEJEOFX@macbook.tail959722.ts.net>
References: <20261210-riscv-guest-stateen-v2-0-ed7e29414c6d@baylibre.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261210-riscv-guest-stateen-v2-0-ed7e29414c6d@baylibre.com>
X-purgate-ID: tlsNG-720697/1796942613-32D906C6-B4CB01AD/0/0
X-purgate-type: clean
X-purgate-size: 460
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 10, 2026 at 23:28:41 +0100, Carlo Caione wrote:
> Two problems with Smstateen, both visible on QEMU virt with
> -cpu rv64,smstateen=on:

Ok, just FYI mxtls.expurgate.net thinks that the patches in this series
are spam and it rejected those for xen-devel@lists.xenproject.org, no
idea why honestly.

I'll try to fix this somehow (any idea?) but for now this cover letter
is the only thing that went through the filter.

--
Carlo Caione

