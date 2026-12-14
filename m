Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99D48606A327
	for <xen-devel@archiver.kernel.org>; Mon, 14 Dec 2026 10:51:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SM9aXZhK
Received: from list by lists.xenproject.org with outflank-mailman.1529821.1712633 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xd3eM-0001R6-JI; Mon, 14 Dec 2026 10:51:22 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1529821.1712633; Mon, 14 Dec 2026 10:51:22 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xd3eM-0001Qz-Fg; Mon, 14 Dec 2026 10:51:22 +0000
Received: by outflank-mailman (input) for mailman id 1529821;
 Mon, 14 Dec 2026 10:51:20 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <balaandeguefrancoislionnel@gmail.com>)
 id 1xd3eK-0001Qr-RX
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 10:51:20 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xd3eK-00GwqY-8F
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 11:51:20 +0100
Received: from [10.42.69.9] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <balaandeguefrancoislionnel@gmail.com>)
 id 6b1fca27-8faa-0a2a0a5109dd-0a2a45098246-6
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 11:51:20 +0100
Received: from [209.85.218.45] (helo=mail-ej1-f45.google.com)
 by tlsNG-bad1c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <balaandeguefrancoislionnel@gmail.com>)
 id 6b1fca28-be1a-0a2a45090019-d155da2da926-3
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 11:51:20 +0100
Received: by mail-ej1-f45.google.com with SMTP id
 a640c23a62f3a-c5578d07096so408030966b.1
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 02:51:20 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=20260707 header.d=gmail.com header.i="@gmail.com" header.h="Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:MIME-Version"
ARC-Seal: i=1; a=rsa-sha256; t=1797245480; cv=none;
        d=google.com; s=arc-20260327;
        b=D3wXbN6pZ3ru5tmLZ8/l6z68VuKQVIxKtyjAgVaJU8P8dhdzaMJeROBofPUjMWIqan
         ue1kiVxiWKE9rJ0bMMebeELDWAj9gWXpnYz4BKuMrm1rHaFsTvu5EUFyMFfSPhKj9QAl
         Fauz7RBHy5Xbxo1LSGUEHiYfNeBGoUuAM9b0YIZvZKjKK5lonBLUqtruktq/btE9qej/
         +DtnsJ8wjbbMSuIYDgd60llo1C13SzR02T2GLlg3ejoJEy0JmIytxSJQzqcKKbvar2fk
         1OjofS4IfhchgB74g296QEK0YYwlach9YdisI+KteiKoNsP7ak+v4yzTc6n0foCBkvmT
         A4gQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=C9OpFQMacH4pXC0sqBDVifN6U/3Cs1hJUX3iy28sPuw=;
        fh=OnBsSA+IXqHb4Z94z4T0Wn2slNl6xEyInbaFk+NTonA=;
        b=BGbS4Co1jA8HxBsHmUnc6fZLKGnlDgS+LgCgFgbWOFx3BAuoe2vYjNVu1/NMd8I3+J
         I/NtozDpSQVHAnk63ou/EAO5Xb051vwwBVBG2cfcgBfUpTBLElU//MweFEX+uS61NpLW
         u0HBWSl8cZv/xqIi3aE9SG/GZAULyM4fQ/oAefYGdXjm7ah3jV1w7XbYXKMYf1Jcf4Yd
         D0qA0Tff8nwh53stKuHcj0xKN0GguktqRNiYX6gFl3UGzFlZ1JZWU+nglihsFG6xojt1
         5lVnT7qAnM/59MadYCk1LD/9bOtFqFEQu6xLHB+BYO+XorF56X+ZLPdEJjXplXPUCWtP
         fmpQ==;
        darn=lists.xenproject.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797245480; x=1797850280; darn=lists.xenproject.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=C9OpFQMacH4pXC0sqBDVifN6U/3Cs1hJUX3iy28sPuw=;
        b=SM9aXZhK1m6ph/iCamTS7RD0lVasTBNWFc08OCTFJtf3AhczmTQZa39K93SAnIwc9s
         ISsTgVetCx9zF/nTcV5rTnrZ3coRo50O3nqmEGLQiFrqWDGz+jPsUUae0kr7LpxqoQWN
         StdKAcA5OzZPSung8hoip42ueTFRHT3UrttviODfOSdM2911u6BgefuCUcohOYpWOUzb
         Kiyom9ESCpwSLkwHb6zQbfDMiNFjb2MOPwvHiYiu3t4pf1yRM2ROosuPCqWul1LNcH2c
         zGXSeT8TlJBVrgyVHxIx1DZsZ0bQnJoZgK+MT8VHBbdDgu2y6O4jR4KdSWnFXWKSHpxf
         XIVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797245480; x=1797850280;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=C9OpFQMacH4pXC0sqBDVifN6U/3Cs1hJUX3iy28sPuw=;
        b=wGE21zQS41ZXevj6w/Rzv8b2I8G8yNQuap+xjuOd/CUOaa0q1jW028xWWM5qYtYBIv
         XnHy/raF0WTbc4/a9jhOpbI+wHI0c+Izx1jnLMXhaPvKwWJI+rxVuN+IBncFO0U8q9rT
         P6dxn5YIWvDoy2uexDGHJT0ULruBYsxskalJzrh3N6Ub34mzet2FT5xaWj3TTymQ/CN4
         Ys/8h+/819Eesrm5fZkbIyGM9eZ7Tq5IQPKNvy23kj+xMyBDoujk8PDMl/oVwBkVyHUq
         E/Y2cDp3PT6Y0MEzTny6cvw5eQjM21FgmJ6Ee/f5FCbTb0GvwoHcAhXxAgEkpSjYaTBq
         aVdQ==
X-Forwarded-Encrypted: i=1; AL+hErEWbuRtGyoW16iZXLm6Pkg5ZeIdvGLrcG+mjCC6oRMeSQL1nQ3c+6HFqPC4dOYpkYBY+HbMlnGEQxU=@lists.xenproject.org
X-Gm-Message-State: AB4q+uEwD8F7fGqtJi+aqxx5eJXDDdR4HlxvLHFdB96SauutB8iNk0GB
	odMBVUtYU+IzUsjMp5kZZ0EA3Fd4/DYnVD6FW6CRu9QgYyeS9OXBUHysSYk8vtF+o1atrCJ2EEx
	+qBtxVrg9abJw9rG4VIouLaRolsty5NfEEuAf
X-Gm-Gg: AZFdTZfhvM4zCZO+TuqpKGHq9DoTssioejOmWtev8QWIzgNzAGnoMDzYEMTXfIENsVz
	l7a6bHOTWNW2u43Arwi3+Ch+n3wlkZlmP047iJa9MCcf+bVupC+ARqMPzuNEbzYVpO+ecjgvMoF
	gfNMecy3c61+33l2qAr1qBNtq9mDOXejul3XYLpvkINrPXbD4djkHQLRb0cDCYJZiMr5SHtYLgi
	yJFObtb8pEft92MzXPOG99Zww4YXQ8NpD+tThU6E3kvtbV2EyuIP82thGw0kVqTS9WNDoBvOCwu
	GGPa22uGprCCgNu7R5YveomeVhCLQHyF7nk3d9A91WQHG9MQ6Nu/Np5xEN1LVofI8yGR8Qd7re3
	GroMV6M/h2BF6GqRf6gC/ysbPkfXKL3eKrr4W
X-Received: by 2002:a17:907:c649:20b0:c52:6be9:86fc with SMTP id
 a640c23a62f3a-c55e97aaefbmr267752066b.32.1797245479620; Mon, 14 Dec 2026
 02:51:19 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261127222049.128481-1-balaandeguefrancoislionnel@gmail.com>
 <20261203043613.238744-1-stephen.cheng@citrix.com> <CABqoPO4rgbLpfdEXsXBHMTOWh_noeSqRq5tQibW_gGi-UKAPHA@mail.gmail.com>
In-Reply-To: <CABqoPO4rgbLpfdEXsXBHMTOWh_noeSqRq5tQibW_gGi-UKAPHA@mail.gmail.com>
From: =?UTF-8?Q?Bala_Andegue_Fran=C3=A7ois_Lionnel?= <balaandeguefrancoislionnel@gmail.com>
Date: Mon, 14 Dec 2026 11:51:08 +0100
X-Gm-Features: Aa3M54q4lvRgdqgtGwh2jpPajUZdVyUMVuIZOwkjbIMG83NglZe93hTk3TREKug
Message-ID: <CABqoPO4vUdYr-wqa_HD2j5Zsm42TmnL5D==9pOVD8nuEwBA2UQ@mail.gmail.com>
Subject: Re: [PATCH] tools/xenconsoled: fix detection of sscanf() failure in xs_gather()
To: Stephen Cheng <stephen.cheng@citrix.com>
Cc: anthony.perard@vates.tech, xen-devel@lists.xenproject.org
Content-Type: text/plain; charset="UTF-8"
X-purgate-ID: tlsNG-bad1c0/1797245480-BE6DA034-F1F48993/0/0
X-purgate-type: clean
X-purgate-size: 308
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Anthony,

Gentle ping on this patch, in case it got lost. It has a Reviewed-by
from Stephen Cheng and still applies to current staging.

It also carries an Assisted-by: tag, which is no longer wanted. Could
you drop it when committing? I can also resend without it if you
prefer.

Thanks,
Bala

