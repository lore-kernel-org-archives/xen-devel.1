Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72887606A31D
	for <xen-devel@archiver.kernel.org>; Thu, 17 Dec 2026 14:14:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XYznhINV
Received: from list by lists.xenproject.org with outflank-mailman.1537382.1716956 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeCFM-0006gl-Dw; Thu, 17 Dec 2026 14:14:16 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1537382.1716956; Thu, 17 Dec 2026 14:14:16 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeCFM-0006gZ-8P; Thu, 17 Dec 2026 14:14:16 +0000
Received: by outflank-mailman (input) for mailman id 1537382;
 Thu, 17 Dec 2026 14:14:14 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <balaandeguefrancoislionnel@gmail.com>)
 id 1xeCFK-0006gP-Ik
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 14:14:14 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xeCFJ-009W3j-Vk
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 15:14:13 +0100
Received: from [10.42.69.8] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <balaandeguefrancoislionnel@gmail.com>)
 id 6b23ee0f-8faa-0a2a0a5109dd-0a2a4508d604-42
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 15:14:13 +0100
Received: from [209.85.218.43] (helo=mail-ej1-f43.google.com)
 by tlsNG-c1860d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <balaandeguefrancoislionnel@gmail.com>)
 id 6b23ee35-f659-0a2a45080019-d155da2bb44c-3
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 15:14:13 +0100
Received: by mail-ej1-f43.google.com with SMTP id
 a640c23a62f3a-c50aaad19fbso95872066b.0
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 06:14:13 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=20260707 header.d=gmail.com header.i="@gmail.com" header.h="Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:MIME-Version"
ARC-Seal: i=1; a=rsa-sha256; t=1797516853; cv=none;
        d=google.com; s=arc-20260327;
        b=eV6RKUrpDbIPpZYU3a10i+PL8vamsGLVHJckMq3DjaSxDibVukO117OaeqY3LlmAIZ
         THCOs3nweFRJHH2dPbStuIfArADQaGy9cMmWNv8Lo87HozYJqecVL7DbxCWwsGlln53i
         dWAyicAmkyh358FJHquJhK6DKxWQZyeDmDdHjBzfpyzS7PWLc8saSafpslst9U4FkMPw
         PlLRuaWcDZYvFMfBeqINeogSl1xaLTtj0WBUP9Oyq+7MKRRB1+kTsA9cgIgqpduA+1cw
         SDa1bM795gngfMzDtVXMa9WG35LZGxFjh3pvVhF5M1g4IdweaxYAhhTdIKzHxgOD5C7u
         fyDw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=5cFX7Kbo0+Or1UBZiJebyitdatqbEIAwu2BiGbzcKbc=;
        fh=WU3HsY45l8IoeuZptkB5i0FKT1rSu49KrMuKHU+Mfbc=;
        b=kR34eQ/0PJZDZtBweOeqLYPhogS8WjcmzuFiZaDWMjOq53mtibZY3tIYQMJnLe+cg7
         69v6s6cI7uMy9baYoq0h4pTfjNxTz09yu0Xk9EJfl4yuB7S/l+3BNLqCJfDRr3VNbZD7
         DVjAmC4thy46QBupWB/IhKykmqfLE88RJRHjmFNqpMHm/pO/YTRtqyNFT5MTb67PXcmF
         eUm1ezSv0XoKPSurkSNhtQaJRVMUi4/haecqsLloFg4b1eXmmtNHLS3UxXB2IYRi426D
         plAQbYomHtNzxkPYmOwrv46q3vk6I1A5ztMgSTaeQ37iX8N8HOUodSvDjwK44IxCFkrO
         mw6w==;
        darn=lists.xenproject.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797516853; x=1798121653; darn=lists.xenproject.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5cFX7Kbo0+Or1UBZiJebyitdatqbEIAwu2BiGbzcKbc=;
        b=XYznhINVj50zO5QiDCNcXodaNFe2rxUFJfFgBhJTVZPON4QQTgF7SfGy6qX2cgyQA/
         GPbryyF5u42Pm6meF7NyaFesDibtrita8jAXmwjcYQFuZpWjDZXJhetMsX8ALGsLGlvp
         h2sAf0LgQTv6WfgnN2HqkNWyd3tkhKKb5AI/I/LwoYePkTdBpnIeIblRL4E/VvsKEdEd
         omcOE+yB4iBtKSzY/u4XIrDPp5i+x0uRcLuxcUUorlKQQncIRhgHr7Q6Y6GRg9FFjV73
         bPAMieu4KMBegpgg4bG3z23FRQJEsY2MmDNxSXtOy7KmI0eElb1zOIC/U06jdm10n/ZJ
         eHXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797516853; x=1798121653;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=5cFX7Kbo0+Or1UBZiJebyitdatqbEIAwu2BiGbzcKbc=;
        b=sZNx75YCskvhu6gySra/bHAAMryNSY2If9b+8H0J6IyK9k3pviUmRPfLfsdHBVE7xB
         VdA+RXSxrlLmM7voETv0ETc1b0RewVE1UuuyoYl18+f4uHa2Jvnj/TUS9V5NXMckLyWN
         uK05675+kv2DVtFnZvls7k+0W9m5czUtTpXYJiMBvYn8/Pg0OZsePzH1uTF/8giYcDzd
         XrcAC00UI53K0gH4/OBvbwBdhSpiDAOrgvkwUtNUo7m/qJKQNve7yvxQtbBu1Pl/OwQn
         QeRkLyIWGeDjMOLu5PNAd1ZgFjN4Nmki5yDXhrUy4hUe5CR18Mx77zv9d7OMDVTeFnAM
         +SRw==
X-Gm-Message-State: AB4q+uGzoG4NNVCmumnGhjrO5RFiyiZ8CbOfY+WgIEBNvn7V+OU2sYN8
	Ifade1ABH/vRjcjHDt7nRcYqjNQ2xTcW9NAufT923ml0ODxFu7d1l6mAbtsgHHaV7C7qPEIsCjr
	vZl7JJsr792T5Ml7MlpLTy/2qbdJHJIgfLx3C
X-Gm-Gg: AZFdTZdBNVKwQK8/vqNtVFbHZwEElLbf13JrhrFLu33iARvGjU8FYwo6A0o2ApGC1FU
	JYVcxfE9N6s6YreaVNqn3E2YVU3kFrKM6W8QVTkqHoWoGxC7fUeyUEOXpbS/T05dipSf0k8tKtR
	XhKxHloJAbSO79nXpqvGlZfUuj/dV4tXrzkw04d/3Sd4KRWEy67gi1QaRk6Inhc1T2udXa3gYa8
	gmrwOjazZEFXFZKIcpd9rAbuNk8ZthvF686GusLewMEqtE49eWZWndweUBWEXdrtjmSHm02SB79
	hIaDifX9SA0ibQb7PCh5+kQh0VK7VLZu7y6znOfJv95a+Pw/x4R5dZ/t+lQBfx9F1z9a3AUF0ws
	+QJS0DClhdHjjuqiV/QCbxkRYgIpgiFaNg837hAzOFwQIBZ7zNGZWfYDhc8HqWedrwty9a4vOjU
	LnfsiS
X-Received: by 2002:a17:907:2d24:b0:c56:6eb3:e070 with SMTP id
 a640c23a62f3a-c56a36e8b71mr152504266b.19.1797516853155; Thu, 17 Dec 2026
 06:14:13 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261203105424.765145-1-balaandeguefrancoislionnel@gmail.com>
In-Reply-To: <20261203105424.765145-1-balaandeguefrancoislionnel@gmail.com>
From: =?UTF-8?Q?Bala_Andegue_Fran=C3=A7ois_Lionnel?= <balaandeguefrancoislionnel@gmail.com>
Date: Thu, 17 Dec 2026 15:13:59 +0100
X-Gm-Features: Aa3M54oOKsZ5G_pPyhxRvmTCqO657lRLaQ0xPBfabSradQWK5WLXQjnWNL3NCvQ
Message-ID: <CABqoPO7N5jQKGusczGj+=Y5CD46q6+sQq_DtpGwPWBv6LT8o+w@mail.gmail.com>
Subject: Re: [PATCH 0/2] tools/xl: fix parsing of llc_colors ranges
To: xen-devel@lists.xenproject.org
Cc: Anthony PERARD <anthony.perard@vates.tech>
Content-Type: text/plain; charset="UTF-8"
X-purgate-ID: tlsNG-c1860d/1797516853-D715E87B-28356188/0/0
X-purgate-type: clean
X-purgate-size: 268
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Anthony,

Gentle ping on this series, in case it got lost. It still applies to
current staging.

It also carries an Assisted-by: tag, which is no longer wanted. Could
you drop it when committing? I can also resend without it if you
prefer.

Thanks,
Bala

