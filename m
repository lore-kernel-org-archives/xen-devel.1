Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0955606A32F
	for <xen-devel@archiver.kernel.org>; Mon, 14 Dec 2026 09:31:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nZ2SnrRP
Received: from list by lists.xenproject.org with outflank-mailman.1529706.1712473 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xd2Ol-000331-Kt; Mon, 14 Dec 2026 09:31:11 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1529706.1712473; Mon, 14 Dec 2026 09:31:11 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xd2Ol-00032u-Hp; Mon, 14 Dec 2026 09:31:11 +0000
Received: by outflank-mailman (input) for mailman id 1529706;
 Mon, 14 Dec 2026 09:31:10 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <xakep.amatop@gmail.com>) id 1xd2Ok-00032b-CZ
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 09:31:10 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xd2Oj-00ELhS-Hh
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 10:31:09 +0100
Received: from [10.42.69.8] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <xakep.amatop@gmail.com>)
 id 6b1fb758-bab6-0a2a0a5309dd-0a2a4508ad14-26
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 10:31:09 +0100
Received: from [209.85.208.172] (helo=mail-lj1-f172.google.com)
 by tlsNG-c1860d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <xakep.amatop@gmail.com>)
 id 6b1fb75d-f659-0a2a45080019-d155d0acad75-3
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 10:31:09 +0100
Received: by mail-lj1-f172.google.com with SMTP id
 38308e7fff4ca-3b00573377eso21254181fa.1
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 01:31:09 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=20260707 header.d=gmail.com header.i="@gmail.com" header.h="Content-Transfer-Encoding:Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:MIME-Version"
ARC-Seal: i=1; a=rsa-sha256; t=1797240669; cv=none;
        d=google.com; s=arc-20260327;
        b=mOd+IP+nxz+oq0hJZgux47YC5kAAFR/Ch60AO09IL6KVt2c1ogRP+cCfcrBHUdM9ZN
         FkHUppZ3t4yxlhC5DAhg8oe+L2jVMT3W8Fin/XXA/+6JK0vTPjhARj7Zml9IqVamuKPL
         zh9Vpbt26SlVJHIfqcYA1RzeFqZ2c2FqFF8xBOWywz6WOHDoa95aNwnfubh3l+WJoidi
         LkzK9GtIPXgOzBIOJXpPejUnajqTxpgAVvI8DFEB6srBlTbfxrubArK6FbmMODgJyhit
         skav27TXj0gR927Keif6myQl4y0l2dyyjkB78pts2HcRmn4GV/JKe5gm3EjEXM9CT+qe
         XtfQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=1OopuznsMdIDazjHyf7ripZ8N/LENSVs2v6Yazd4vzE=;
        fh=L3Rg05An/YGjDHEreget+O4E5/dtpILVnpeqcNMs5Vs=;
        b=Paw8wzdtFLKmkorc/5w/3PPE8qp22T5KE6lwlbBJZRScmYTR0lBPCa1Z1RAz/Li/2q
         SC2kvCGR1z9dBOj6bRBH/fyzHKjv/GQHyI6G5VKP8dld99L0ewLoiJe3TgZgzFe1vua0
         ofxN0VWW9FPIYOVGYjl8RuBn8aOHbPn54gJ3Xw54n9YzSUEsP/H1LHzYfoZQwbMpevW+
         sAEbuK2n7p2Xk8b9sIHiQ7rPPCVyXLEN1xu2lbN5Mu/TKXL0aObjMITtqmD9CBbbryd6
         HHBQn4zDnxIRD0dqEXjZU+5EnKLnPH8rbmnCSoP9YFIMw4KbNm8BBKCi6bYXRqWPE9ge
         ka1g==;
        darn=lists.xenproject.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797240669; x=1797845469; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1OopuznsMdIDazjHyf7ripZ8N/LENSVs2v6Yazd4vzE=;
        b=nZ2SnrRPLtXAezTe5wve1EZ/Eg5JiC1PN/m6Hfir2Ko5Q5lrOPHsP++YCjmYTohizJ
         KBpnXACR2Tvy+TDqL3SiR5Gl1m7UrYwRYSCq68bZwurcSi/xxqDCHIeKCEcUH2ISrfNL
         kMr4n1gbQTzasUBEPkOmF+lz0GrtzE4PBCZlRuhc5xErPIp50dr/DrYX3h4pk0JZQlU8
         lwTWK5AvUKi1GQ/yh7CYKtEO+/uFUr/Ob6JZ/IqpfamIzrFNWt5wZyzIyEyOh++9iQmJ
         fLB91ZBl0kecJZmyN6rtLVvOV/OS66iLsuKAWhnbua2usdKL9pImBfn8I6VmUVhqD5v2
         adAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797240669; x=1797845469;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1OopuznsMdIDazjHyf7ripZ8N/LENSVs2v6Yazd4vzE=;
        b=nW4Fr6ufnCBfEZiFXHGU5K0+WdrVS5xhGcnftNBLZDCUSwigPUWwSpUX841zzYmYNV
         doaSuX2Asqhdpv51cLPXZ7EjpQDD5CvOt4RXuPGZG+X0d2aLbLSq/2CnTRmtjZFp+0H8
         Hvm+xE9DbKBJ8A0+GWiRjTwT/pNbRd7DENTA8MEK0CUVslahosr470tz9HMluBIiXupE
         CzOpHHp9YkrDLbDFwTfZQ8dquGwRC97KMbCRHMpcmGg6mcu4rIPUDgQPEd26nb8kOyAB
         /8MTCTGfG68GXalYP4t9DQ1r6Ul3OVxJWz77cXBSJrr9eAcdL0puBgkpfq7BU3sGxZO/
         5GhQ==
X-Gm-Message-State: AB4q+uH+65MAk8gFYOHc/sXTS08pLYfKBufgdIzlzY6RhjiwLifJKU/s
	DDtRr6nXNuRoecDBnRuExV4z/OgNGet5vuYXvg+UEllRy3rH/fxofQeZOHKpHIpNXziA8M7rnPx
	GVetqbme34orw8ek3LeXR+QSimMcoHzU=
X-Gm-Gg: AZFdTZfWzzAalSLtGYfx+53wgj9WsawVNAqKVmpmTqvaTCcWy0t5MV+elJioFE7vIaK
	WTgUczJg1eVZHJSVPEtAhYp5YhIeSSWd020uVLglBZ/r9QDnl0GUdYG65cnDPrLFEuqbyc+uHEJ
	1E7BbXVYy0AKFBVLqQXP4zHUCTWjqjizx60gqVFjaFohAYJ6Zo+Lesp00WeR+Bqpwcatxn9U+VP
	tN9oskfGAmavEaDJ1OF4sapEGKU/eUIbY6cqbpQwN4Zp6DXHOj7WbBv7P2Qtv+XW7Sqxz3HbC8K
	jDarlQRxjECyC0yoZAUNIIW/jwLZbxJhS6j6IelNv+IUm9UJbEC+XjCmyM7ofoQApPHwQr7t1G9
	mLSA/paGsbwSjBRlazKLJbkbf/gCrVCYyN6EH+s4=
X-Received: by 2002:a2e:a917:0:b0:3b0:4272:9201 with SMTP id
 38308e7fff4ca-3b4596a9460mr14618411fa.7.1797240668744; Mon, 14 Dec 2026
 01:31:08 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261214091715.2026622-1-oleksandr_tyshchenko@epam.com> <20261214091715.2026622-4-oleksandr_tyshchenko@epam.com>
In-Reply-To: <20261214091715.2026622-4-oleksandr_tyshchenko@epam.com>
From: Mykola Kvach <xakep.amatop@gmail.com>
Date: Mon, 14 Dec 2026 11:30:57 +0200
X-Gm-Features: Aa3M54pPpQGZwQgSyPMwqxzvSzIFkuWMwO3byeC4snM2-yfnWUXtTI7XZTfjNCE
Message-ID: <CAGeoDV94wcWcQuZzSdDPbUDugGuJnO+uYnGSn=+avEHrSOkXjA@mail.gmail.com>
Subject: Re: [PATCH 3/3] arm/pci: Unmap root ECAM window on child init failure
To: Oleksandr Tyshchenko <Oleksandr_Tyshchenko@epam.com>
Cc: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>, 
	Stefano Stabellini <sstabellini@kernel.org>, Julien Grall <julien@xen.org>, 
	Bertrand Marquis <bertrand.marquis@arm.com>, "michal.orzel | Guest" <michal.orzel@amd.com>, 
	Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-purgate-ID: tlsNG-c1860d/1797240669-CE94287B-4E673380/0/0
X-purgate-type: clean
X-purgate-size: 537
X-Spam-Status: No, score=-7.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 11:17=E2=80=AFAM Oleksandr Tyshchenko
<Oleksandr_Tyshchenko@epam.com> wrote:
>
> If gen_pci_init() fails for the child window, it frees that window
> itself. pci_host_common_probe() then releases the already mapped root
> window with xfree(), which leaks the ioremap.
>
> Use pci_ecam_free(), which also unmaps it.
>
> Fixes: fe4ca5630b1f ("xen/arm: add support for PCI child bus")
> Signed-off-by: Oleksandr Tyshchenko <oleksandr_tyshchenko@epam.com>

Acked-by: Mykola Kvach <mykola_kvach@epam.com>

