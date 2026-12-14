Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 960D5606A334
	for <xen-devel@archiver.kernel.org>; Mon, 14 Dec 2026 09:30:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Cb7sCKzY
Received: from list by lists.xenproject.org with outflank-mailman.1529694.1712455 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xd2Nx-0002Cd-6z; Mon, 14 Dec 2026 09:30:21 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1529694.1712455; Mon, 14 Dec 2026 09:30:21 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xd2Nx-0002CW-4F; Mon, 14 Dec 2026 09:30:21 +0000
Received: by outflank-mailman (input) for mailman id 1529694;
 Mon, 14 Dec 2026 09:30:20 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <xakep.amatop@gmail.com>) id 1xd2Nv-0002CQ-W4
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 09:30:19 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xd2Nu-00GcSZ-SG
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 10:30:18 +0100
Received: from [10.42.69.4] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <xakep.amatop@gmail.com>)
 id 6b1fb727-2eae-0a2a0a5409dd-0a2a4504b18e-36
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 10:30:18 +0100
Received: from [209.85.167.47] (helo=mail-lf1-f47.google.com)
 by tlsNG-ebf023.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <xakep.amatop@gmail.com>)
 id 6b1fb72a-b57f-0a2a45040019-d155a72fb85a-3
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 10:30:18 +0100
Received: by mail-lf1-f47.google.com with SMTP id
 2adb3069b0e04-5c51c54a17eso1014635e87.2
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 01:30:18 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=20260707 header.d=gmail.com header.i="@gmail.com" header.h="Content-Transfer-Encoding:Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:MIME-Version"
ARC-Seal: i=1; a=rsa-sha256; t=1797240618; cv=none;
        d=google.com; s=arc-20260327;
        b=j7VW3JQ1mbdUyyPMDHw+i1Jd/kI69v+UTsc2HECHO81PvARmH0CxywckVriDYROMr8
         sw5uK4XNoAg9Hw4C6uZfC2pmW7MnDy74lC9JHbGNBXKtQXL9tN4x5vb9zQQihQmupwHt
         PwOJjZ9FTP71zX0VEUG/x8ejpRIH5l/+iB4TWRL7cU4Kz7nTkfOmm9xudmaQv4+QFsTl
         DapFi4+Va+3/VgV6B9fGjkoI5EgwkvNGvZYyUY4dbhaKYQK+Ea2flEfUHTIPcCXHtzJI
         /qIyuFJO5ZWTfQFTR+ctZ9r3rWB7XMiKZ6XBcIu2MUJFTl1JX30xowOCU2xaftFWlqcW
         hpgA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=JiWp29R2SB29oeFXMWGmaj1qcavy1s9CTFx2cEktTX8=;
        fh=L3Rg05An/YGjDHEreget+O4E5/dtpILVnpeqcNMs5Vs=;
        b=o4oVaEaxgv/EX6sRGDsje/2yzGIeQ/GQRGQ97JysVRdcpYpnVoGbzq7jpze+BMZiVv
         tA/+XuwhHgqBfSbPofD33phbUTSvaWLUIcAjgsU8ZDk5b96lnyApUS90zxqVwpJyxsQj
         XdiQdAWwlR5PRvKvulMRb3DF9A5hTfjD5Ug7oKm+w8MXm47GpEfhqzBylYCGRMA1x9gK
         PKfpfDQYFK6F5fX2mTKvPwVa8dyi1z9AcLP47+0d/9bt/81iEHr2YxD/Am4iLdMmQPKD
         TVduvAwn4xAT1CVgldljRYVEbAAbNoi4MwmNZT07ngwjgtXh1KgcPlFh4fNZD1LLGq8b
         FtWg==;
        darn=lists.xenproject.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797240618; x=1797845418; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=JiWp29R2SB29oeFXMWGmaj1qcavy1s9CTFx2cEktTX8=;
        b=Cb7sCKzYP/j+XlgCEMv7Fy8Dc275pzSQK+PkIrXmmSRoLH4ndWcO/M8+6ao6OFv2xo
         mQ9miWIU8jc2vpZ2OT1Gk2PyZlhktamZWbNgq5zIBjiiP4wY49SspknMpiNqOVUftS05
         abJ2/2eyWjPYmy+duqHVGcNhFFE+Nr6KbxR6sP/H5R8QEgpwol8gfabrJn5Ata4dIppd
         awKQsxoWVzUvcgRcwMYpVe/nz8DHbnm0tg6AlLeW6ymBVCE/pHhRHG+Q11tlpNzARJbW
         yagTyKeEp4Xp0APmLAoUSZLp3I+46mtkmRrmjltEG1JvlcjXUjflGWuqRE0JP6LslJv6
         4KPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797240618; x=1797845418;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JiWp29R2SB29oeFXMWGmaj1qcavy1s9CTFx2cEktTX8=;
        b=l5HwOpyFMa0TqU8XJvs4CkyPp0OpxCzMXLgmiUB4xRIRCmASYC5EQh4wgkPNv6rHtB
         WmzW5UltxBZqVFmH6623zKXtLxIruFQmkku7QlcnLyLL9hPsjDBY1BCMM3njfCv1RB7i
         09mlsQKl0JY3tmwxIbxQbtwzV176nmlBpC4c2RZaLa2O2oJQTRJcEWAL813+/5olvjnS
         kTX1oGpz4mYFKd6x+LLnR38L17JFpfAuX3G/vrPYZnb6KrMVQQVCf6B5AUWJ7RPkPV+Y
         S5HXjWaxiBwhuxFDqJlTUcbZnQs5Nklx0Ani6z+OhB0COTrdbEk+NkRCq/Y3y4LiP/Ho
         KUfQ==
X-Gm-Message-State: AB4q+uGxpkW7ovf73YJSLjM6LWeCTju2M/83Aas0PK2LDd2vqljhpBYl
	eGLeZaBR0zaYvj6HaFDgxnKzQlNVREDmUfROi9BXs8JL6F/eRp7ghQaKk20M/BXZC2KXefejplv
	ESS53oT/mD2pfG4SLYPXV/0fkG6v4pRk=
X-Gm-Gg: AZFdTZdxYNdyiOatU8ZDUZqaJZYjCQsAC2Kc+0TxFCl1SKe+vq9LK7ZXJ2WEtiEsb8p
	27WbadVKrkr2hMlvc6k2smK607TducNDcUv2XfCeecUbzal4ZyupHNq+Tn2P2wpqsnOfE56i8bp
	fe1f7OEVctjeSB6bMeGoTSf5YfSGGIrZy1e6cy17OO7BHcfXEmHr4Tcal8mS1RzMBZajG7zahvU
	4TX5e5z+pqfnlEcnlUu7U/4opC2oMa2y/MXs01Ke4D4nNST4TZwa4D+oRG1oQ0JvATlS+H3vx28
	Z9/9JorMeEdtgM31Ikm/a/FTle4029nVspk4pkfgxJmPnEHZZRacLukeO3sEf4bLUIBiUWOm0za
	rWrjE8pNE4iJ7ucjkbLYQeNd58CqXCqptHbQBhC4=
X-Received: by 2002:a05:6512:32d5:b0:5c3:a1b3:ccb with SMTP id
 2adb3069b0e04-5c515f57116mr1431140e87.15.1797240617524; Mon, 14 Dec 2026
 01:30:17 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261214091715.2026622-1-oleksandr_tyshchenko@epam.com> <20261214091715.2026622-2-oleksandr_tyshchenko@epam.com>
In-Reply-To: <20261214091715.2026622-2-oleksandr_tyshchenko@epam.com>
From: Mykola Kvach <xakep.amatop@gmail.com>
Date: Mon, 14 Dec 2026 11:30:04 +0200
X-Gm-Features: Aa3M54p22P1inU4ATlwDvtfx6jwTNPDyD2fFkMDqdQyFVNc8hQdxXG2y73GPltU
Message-ID: <CAGeoDV-sHCXECDOy2cmx79eRrtG9B9CkD+FM=PJv1Mk06BDnSg@mail.gmail.com>
Subject: Re: [PATCH 1/3] arm/pci-designware: Return negative errno on ioremap failure
To: Oleksandr Tyshchenko <Oleksandr_Tyshchenko@epam.com>
Cc: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>, 
	Stefano Stabellini <sstabellini@kernel.org>, Julien Grall <julien@xen.org>, 
	Bertrand Marquis <bertrand.marquis@arm.com>, "michal.orzel | Guest" <michal.orzel@amd.com>, 
	Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-purgate-ID: tlsNG-ebf023/1797240618-502E4B50-92AA5F0F/0/0
X-purgate-type: clean
X-purgate-size: 456
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 11:27=E2=80=AFAM Oleksandr Tyshchenko
<Oleksandr_Tyshchenko@epam.com> wrote:
>
> ERR_PTR(ENXIO) is not recognised by IS_ERR(), so callers treat the
> failure as a valid bridge pointer. Return ERR_PTR(-ENXIO) instead.
>
> Fixes: d3d36bb494a6 ("xen/arm: add support for R-Car Gen4 PCI host contro=
ller")
> Signed-off-by: Oleksandr Tyshchenko <oleksandr_tyshchenko@epam.com>

Acked-by: Mykola Kvach <mykola_kvach@epam.com>

