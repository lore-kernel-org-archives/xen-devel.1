Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48CB4606A31D
	for <xen-devel@archiver.kernel.org>; Mon, 14 Dec 2026 03:50:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x672WnY4
Received: from list by lists.xenproject.org with outflank-mailman.1529313.1712214 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xcx4u-0005aj-Px; Mon, 14 Dec 2026 03:50:20 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1529313.1712214; Mon, 14 Dec 2026 03:50:20 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xcx4u-0005ac-NS; Mon, 14 Dec 2026 03:50:20 +0000
Received: by outflank-mailman (input) for mailman id 1529313;
 Mon, 14 Dec 2026 03:50:19 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <xakep.amatop@gmail.com>) id 1xcx4t-0005aU-MA
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 03:50:19 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xcx4s-00DMoh-Gj
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 04:50:18 +0100
Received: from [10.42.69.11] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <xakep.amatop@gmail.com>)
 id 6b1f66ac-8faa-0a2a0a5109dd-0a2a450bd3c6-34
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 04:50:18 +0100
Received: from [209.85.208.173] (helo=mail-lj1-f173.google.com)
 by tlsNG-42698a.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <xakep.amatop@gmail.com>)
 id 6b1f677a-b7e8-0a2a450b0019-d155d0adb5a8-3
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 04:50:18 +0100
Received: by mail-lj1-f173.google.com with SMTP id
 38308e7fff4ca-3b2069b8551so25859831fa.1
 for <xen-devel@lists.xenproject.org>; Sun, 13 Dec 2026 19:50:18 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=20260707 header.d=gmail.com header.i="@gmail.com" header.h="Content-Transfer-Encoding:Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:MIME-Version"
ARC-Seal: i=1; a=rsa-sha256; t=1797220218; cv=none;
        d=google.com; s=arc-20260327;
        b=pP3JLRtIpveEBx/fL0hkiJElBek1mQftEOXHxMovgajeXcbvoHw/A3k+uw3t3xBjm3
         QoE9AabtfTVaLffONijIvMI0rebmd4rrHNgjW+W0i7Fe+EbHB5pBtW/QULPq5ZBU7lma
         Xc9U/nUe/zTrN4AwW5PJdi1GtILwlgXmekKYX72+TJXUDjilhA0bI4EOAL6tPffKSIxS
         0Q1bLXgpNsQB36LbrEdWRkh8IKlgHGhvUIDQC+Jmx+bSy+vftAYGGNOElCIyXa8Hcb4D
         Wzq+T4nvGUpbN2Pai27ERPFsN7SlptT2YgU9PryrMfi7u1+XuRhaJQDF4uCLrclLmSkF
         Ai1g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=HL5v0Yymiz4oVnbhlA4/tNk0DBOPM248FCn+MuU4A4U=;
        fh=P+qXe+gJbAc4x0iIrQdVlLJmubNrviwBSZzs+BoFbGE=;
        b=kpnyeBpanvaeCEY9GAXf47vU2TH/4I+Eil/LFgk7mvqHv1ZxcjtN+O842eoCxTi+Yg
         jZzVIdeZjf/a1tG2q+Cx864PBV9DNyJd4XF9dNXpgvWXX3rtpK2JeKA3XtSOEpXzi36C
         ca5p2HitVDgzJ6+fdgUz0sX6E/BvC9/3Jh9KrkQ671wGzVkEaovEVOBX7h0YbOaOf7IQ
         lzCoiX2G1ETJ4+qy/VziY4eKv3aWP7Zj09iam8zPgv47zgrNCH4d21uqOZqXir0WL0IW
         qRrdZpOVwa0Ggho82IMpZpqbHk5h+yVqRqsV6xDzscPp3XMiF7XY0hjWv2fVJQzW+WvP
         HPxw==;
        darn=lists.xenproject.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797220218; x=1797825018; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HL5v0Yymiz4oVnbhlA4/tNk0DBOPM248FCn+MuU4A4U=;
        b=x672WnY4E2V3KAIuxW9k+zux86XHt/AB5ZuTfsX1IGa+LNVxHa0+pWNOblij0d4efw
         8bJwD0xcmMhpxQDHbf6iwjj0DUBd5cO5abjM+UBFmdGon/QmzewyNrTewfwsCkAp5CxI
         vZzGeHwSBYOhaav5cV8RoVMYYbHQLaMSJh3GclWm3fqcPc3y2n3Zw2DXSrD+EmYOdVNj
         KPFJ3NO4BIbTajqljiIwzSKrrLbSvG5QJr43biwTqUkKpHmcbaU4Nx/78HrqCqyGuQCL
         cPHfHaBsd752i870wENJ6Fy1cvl+kvTNuSOPYirWkgv93Y/PvNFmAuBfqRea4TXWvwU9
         rvEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797220218; x=1797825018;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HL5v0Yymiz4oVnbhlA4/tNk0DBOPM248FCn+MuU4A4U=;
        b=IEf6oPvmFadmBYre6BZEvRsjFdtl4McrN9vOU2vF7DmOhbSXho9oB/C4u1VqyEKoZE
         xK5XV40TsRjgUXhAkOT6tfyitsv0Qj9+CqJQ+AlMhCmxns9pc4daRpqY3DOlzb+NYX0u
         PuKSYRpfU4vnXGI33rK5PaoW0B36lEw6EbGcsM6MPeB48CBUso4+v85b4uoKTdKAxPsx
         0yJL/4Q0Zb24SkVY/+IDX0Mk66fFhduSGgq1BcUNDxHMTwD4yUr8nAGaqfJDKvrc3Twn
         iexOjZDzlD3hjOKDznHHZKSY1G3/kyI3UUmK/9VbOJyAA0P6JksBASMPCGks7TUKO7Ec
         iwxQ==
X-Gm-Message-State: AB4q+uHET83jR0ro4ffDKvJlX54XMrA5kT7kOpnDdpaVhE+64fsOAWXK
	Qf2oA28qDnw2zA7GcVj0Ykh0sVOM67Q25p7fibfGW4IokrEYb4YUwVmIJcjZy6jQynDqs3nOuWg
	THVmsx9URSQZZ1NIKVB/4sTPo4stRmeg=
X-Gm-Gg: AZFdTZdgM2tAZKIC3acqq0Y5EYjfcGOHPHRpHBTLGqDK5nAFrFmY5oihBnNymTtNqcr
	16+S5QI8q6eB6UPosd2Gs+xKFx3Qp3H1Mmm0mWKWSWWCFfzEqTJhMlBzUVWg1h7hTOOntYnRzce
	jBdFSwaDiN535AZG2FP6rv3wIVuzHLwU0Gzal4yzif8jMage4JjUgoUuVWIZ6Using81QW27Kyp
	rLuC7GJCWqHJucLLgZX+NBW5ZQ0H9F4Z3cUBNJd4oqI1e9HU3+VB4wDvoIahioOwCMR4S2NtuRe
	EQSZkU3w9XqXUFY/gkFYKXhMLKkYI6j1F+bLEKL7TXrC6LlIuCwG9EuRW/aRksfhkCgC8PBI5AM
	OFblt2W7svP/2I9wPXXyoA0K7F5Zvhli/WPltCT0pY3yP/zQCkWoJpuFRiwY/bg==
X-Received: by 2002:a2e:9a04:0:b0:3b0:2e7a:167a with SMTP id
 38308e7fff4ca-3b45989b6admr12326671fa.16.1797220217670; Sun, 13 Dec 2026
 19:50:17 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <cover.1793726692.git.milan_djokic@epam.com> <8b40ccc2707fbf02f3d6b1ba48db19c7467af321.1793726692.git.milan_djokic@epam.com>
In-Reply-To: <8b40ccc2707fbf02f3d6b1ba48db19c7467af321.1793726692.git.milan_djokic@epam.com>
From: Mykola Kvach <xakep.amatop@gmail.com>
Date: Mon, 14 Dec 2026 05:50:05 +0200
X-Gm-Features: Aa3M54qQbltiusrfd5c35gIA1NIi8LfT2yY2d17YrNghugpsDARTC4PaxuuY71s
Message-ID: <CAGeoDV8bA34=v7B1zW8mnk1bYes5SCQcbRUTrtbg=-t6fd8EEg@mail.gmail.com>
Subject: Re: [PATCH v5 02/22] xen/arm: smmuv3: Add support for stage-1 and
 nested stage translation
To: Milan Djokic <milan_djokic@epam.com>
Cc: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>, Rahul Singh <rahul.singh@arm.com>, 
	Bertrand Marquis <bertrand.marquis@arm.com>, Stefano Stabellini <sstabellini@kernel.org>, 
	Julien Grall <julien@xen.org>, Michal Orzel <michal.orzel@amd.com>, 
	Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-purgate-ID: tlsNG-42698a/1797220218-ABAD09EA-A453BD21/0/0
X-purgate-type: clean
X-purgate-size: 988
X-Spam-Status: No, score=-7.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Nov 3, 2026 at 8:22=E2=80=AFPM Milan Djokic <milan_djokic@epam.com>=
 wrote:
>
> From: Rahul Singh <rahul.singh@arm.com>
>
> Xen SMMUv3 driver only supports stage-2 translation. Add support for
> Stage-1 translation that is required to support nested stage
> translation.
>
> In true nested mode, both s1_cfg and s2_cfg will coexist.
> Let's remove the union. When nested stage translation is setup, both
> s1_cfg and s2_cfg are valid.
>
> We introduce a new smmu_domain abort field that will be set
> upon guest stage-1 configuration passing. If no guest stage-1
> config has been attached, it is ignored when writing the STE.
>
> arm_smmu_write_strtab_ent() is modified to write both stage
> fields in the STE and deal with the abort field.
>
> Signed-off-by: Rahul Singh <rahul.singh@arm.com>
> Signed-off-by: Milan Djokic <milan_djokic@epam.com>

With Stefano's fixes applied,

Acked-by: Mykola Kvach <mykola_kvach@epam.com>

Best regards,
Mykola

