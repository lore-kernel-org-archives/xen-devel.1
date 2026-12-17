Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81795606A31D
	for <xen-devel@archiver.kernel.org>; Thu, 17 Dec 2026 15:08:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wrSUEDdo
Received: from list by lists.xenproject.org with outflank-mailman.1537489.1717036 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeD5A-0004nW-Qv; Thu, 17 Dec 2026 15:07:48 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1537489.1717036; Thu, 17 Dec 2026 15:07:48 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeD5A-0004nP-OB; Thu, 17 Dec 2026 15:07:48 +0000
Received: by outflank-mailman (input) for mailman id 1537489;
 Thu, 17 Dec 2026 15:07:48 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <balaandeguefrancoislionnel@gmail.com>)
 id 1xeD5A-0004n3-1P
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 15:07:48 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xeD59-001DNC-2Y
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 16:07:47 +0100
Received: from [10.42.69.7] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <balaandeguefrancoislionnel@gmail.com>)
 id 6b23fabc-bab6-0a2a0a5309dd-0a2a4507a85c-34
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 16:07:47 +0100
Received: from [209.85.218.42] (helo=mail-ej1-f42.google.com)
 by tlsNG-ef75cf.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <balaandeguefrancoislionnel@gmail.com>)
 id 6b23fac2-b4ea-0a2a45070019-d155da2ab14f-3
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 16:07:47 +0100
Received: by mail-ej1-f42.google.com with SMTP id
 a640c23a62f3a-c567aacc198so151856266b.3
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 07:07:47 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=20260707 header.d=gmail.com header.i="@gmail.com" header.h="Content-Transfer-Encoding:Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:MIME-Version"
ARC-Seal: i=1; a=rsa-sha256; t=1797520066; cv=none;
        d=google.com; s=arc-20260327;
        b=UxBp13dnCyfUA56ZPYm/OBQR1nmmzpmoZdpNpQg5yGiZXJ0wY3BdLpn1aTc6BbNbET
         Yj2vpN3XBK/5qyTUcFMhxRDAyzritUSBZfFSFIzH+u6VSFiUbhGkEqmodCw9cCu9rCEF
         9h9xUmHDohH9tdBFVW9qNjw6o/7Druk3sakliPRbjMCiLezu74ReYOhOqvC4+TWosGLc
         g0aZx7pwK3x4cwvBeeHzY1OIc2YtzY7T+3uvW0en7Ozj7yM5SOKC8RjYiyff9a5I6J2f
         uYK2nwGQsKplx0kfCzn+lo/te8oBSIISpBeIWXG7Z7V0wIbcIFh7GUqMFVNHIF9cI1VM
         RuMQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=k5Z8FqzxYWhYDQQCFxBtUHYuLdw4lh8cWnKxDy/NRmw=;
        fh=av8QAbC7Q7m3XaY41Agi/ASWMUuzMzf0fZB834Aqoxw=;
        b=iHnTXAduBFYCp78dBo1y2kEFa0tzYMUoxVxe0NLBUDaInFHjuVYDjCHeIxZTaDsT1x
         gwnn+4COf3aZhxnxHU+e03kjdpcFP8digIRy/51GymcHLM7XaHw5IBW47xxv34aP1gSj
         qhFZHrGEzGe+QDCqxrODaO7/txDPnl5M2RSKhThkNXTKjN0J/izCIG6y+kuYYn21z1JX
         WMcHvp8J2SryDNR+CO/EUJS/5UGarsRX5Qn2aqlyECYSQGlUhkjLWeujqi8r3x8Uxtr5
         rjb1r6wrFtMzZB3Z25597biuw3ZZdOCDZpUqYGSq/KaZmokeZckxwThzeHh2RMqI0OwI
         19Zg==;
        darn=lists.xenproject.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797520066; x=1798124866; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=k5Z8FqzxYWhYDQQCFxBtUHYuLdw4lh8cWnKxDy/NRmw=;
        b=wrSUEDdoCtWnevYevb3uOViBc49S3EoyHQW3NObt0kO1gaGMKrvjyGAsejsVcXUs5M
         fNN8I5jokWoSWYHz0ktwD8M1veN2c3HtJfnVqGyEeLUt65my1G8BiFZDtOvuMHLJ3Gpj
         U6QTQP0wBdhfaoeEKmmKeSKAghwK6ys+Y2mRhY0SIsSlElsztDri/K3kM51FOJPaEH6I
         pcenFMmrTzviwyzoz11F2UAm9bGEbDeXV7+WXPU3Jm10zAj5zuew2BuDOSHNvV4P+pgF
         /STNEPEs32Wt7aUymWGkr/5rcPYg73+aBwrqPuIA30frxgLV8s0koBwc2Dfyhp7Sv5wT
         z31A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797520066; x=1798124866;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=k5Z8FqzxYWhYDQQCFxBtUHYuLdw4lh8cWnKxDy/NRmw=;
        b=E0H17UrH5FTo17xrDSLmGJoYSEW9GnZRpjop5wfYewL0mAfFU2x7P4eTwXgl0Zzakg
         hJF8V5lBrKyY5n+dwFENoOCmD294Pof+g9OO7P8HkGBVnrQDyK9w+vL81jxBGiLlF9M/
         IEUxHivMn7SSiAHPmmV7tt2oz6s/MhuTlqAUNq1u43ixBsYJBNxQwK2T3g6hrZOUjIdY
         N5OGtGdL8qHir8zTJrkHSzlh9MI7a8k2KW4NbAU7EZDR0xOW33maXvm8ykan0zZEJJul
         8GJUugUefsd0NnPGas4sMxFORrdMD8YJIG1zy9byqBHn239nfUV/KZnEJNNQ/W7Enqea
         Yy6g==
X-Forwarded-Encrypted: i=1; AL+hErFzRNTj4F3l7wsS3+JI2pB7GusKX8tnmJFDlYsyeU/rGYfDrIbIZZc1uCwu4tKAVz+eQEXUAnP2T3w=@lists.xenproject.org
X-Gm-Message-State: AB4q+uGFSGqmWnbkfglzLTf6zAUB8SmCcrXIyHtAW/pdrVrBkamHZwmK
	66vdGtd8JmF/2ekCPj1ZaC95n1tZPVwgUvlH/Gz8FzsA/a6f9zhrqPfCfsgd7ZszT+ay1CisOHp
	mNyIR6cgJcCKzAXa/+Aa3KRTBGcKnlto=
X-Gm-Gg: AZFdTZdhGljviVbWwOFDywArIlgeJMj7OEIrkrdWiZD78WiNNYTZyw0HBMESGOysGaO
	+pFWD87VD+dwiHtgIf1TJCEuqJhF5c1M0Zj2x46gAtbg1/JcfcGZr0F/Ts5tjsTlu/1hqP/wJF1
	yuyO52Nptm5dYJXcOIS8n79WqzK9daXBIvfk17XwPFx+19E34BLOhxp41ul5f4Ob6+BuUY5KvBH
	ngrtj3Y7uG8vSp+lXIDJ1M5QQrNlRPHMi2V6BzC/iALVZaIWBW/dFv1X09H+WOuzorxS08BD5rt
	HF/NGRMLniVaFacEj43FJySi4XXi7KywGF7NjK0UyRHJ+fSlaANGOe5fi0RZB4hQc6eUbdToqcW
	WipBD48nJmPXku/nxLGrjFeodViXYUaazQB00tgzqLN3RNQ/X8HJuPIRGHg==
X-Received: by 2002:a17:907:3ccb:b0:c51:249f:7331 with SMTP id
 a640c23a62f3a-c56a3288a1amr152996266b.1.1797520066346; Thu, 17 Dec 2026
 07:07:46 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <1797511883.8631fc262581453bbf619ec5b2062170.1a2840eab4a000b29b@vates.tech>
 <a92b40ab-6e3f-4f86-ba7b-eb83e8ab76e7@citrix.com> <1797517500.8631fc262581453bbf619ec5b2062170.1a284645fb2000b29b@vates.tech>
In-Reply-To: <1797517500.8631fc262581453bbf619ec5b2062170.1a284645fb2000b29b@vates.tech>
From: =?UTF-8?Q?Bala_Andegue_Fran=C3=A7ois_Lionnel?= <balaandeguefrancoislionnel@gmail.com>
Date: Thu, 17 Dec 2026 16:07:35 +0100
X-Gm-Features: Aa3M54qJPBChA0FaEY_cc7Rmu9AJb-jqvR4v8NZNga30_-C5f0QA9fynILt-KOI
Message-ID: <CABqoPO49nfVqdOyOptArRKQdin8ki4AcUaDpvNkTXzOFWhqMBA@mail.gmail.com>
Subject: Re: [PATCH v2 00/12] x86: Reorder CPU policy against max_vcpus + FPU improvements
To: Teddy Astie <teddy.astie@vates.tech>
Cc: Andrew Cooper <andrew.cooper3@citrix.com>, xen-devel@lists.xenproject.org, 
	Jan Beulich <jan@xenproject.org>, =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger.pau@amd.com>, 
	Anthony PERARD <anthony.perard@vates.tech>, Juergen Gross <jgross@suse.com>, 
	Oleksii Kurochko <oleksii.kurochko@gmail.com>, 
	Community Manager <community.manager@xenproject.org>, Michal Orzel <michal.orzel@amd.com>, 
	Julien Grall <julien@xen.org>, Stefano Stabellini <sstabellini@kernel.org>, 
	Tamas K Lengyel <tamas@tklengyel.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-purgate-ID: tlsNG-ef75cf/1797520067-346CAAE4-E933BABB/0/0
X-purgate-type: clean
X-purgate-size: 1111
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 17/12/2026 13:17 UTC, Andrew Cooper wrote:
> One stupid question (and realising it only after looking at patch 11).
> We will want something to backport.  Does this suffice to fix the
> Unikraft issue:

Yes, it does for the CPUID issue. I tested your cpuid.c change on top
of staging (c6e99f52654e), debug build, nested under QEMU/KVM with
-cpu host on an Intel i7-7820HQ, with a Unikraft PVH guest:

- without the change, the guest stops on the assertion on the XSAVE
  area size in ectx.c (in my earlier runs, CPUID leaf 0xd reported 0
  in EBX);
- with the change, it boots, prints "Hello world!" and shuts down
  cleanly.

I didn't print EBX in this run, so I only checked the guest's
behaviour.

The guest doesn't include the Unikraft fix from PR #2020. That one is
about Unikraft itself: on a CPU with XSAVE but without AVX, it never
enables SSE in XCR0. With the fix, the guest also boots with your
change. I'm not aware of anything else remaining on the Unikraft side
for this.

Tested-by: Bala Andegue Fran=C3=A7ois Lionnel <balaandeguefrancoislionnel@g=
mail.com>

Bala

