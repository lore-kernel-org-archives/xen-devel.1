Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A969606A329
	for <xen-devel@archiver.kernel.org>; Mon, 14 Dec 2026 09:30:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l1Dpb+Cc
Received: from list by lists.xenproject.org with outflank-mailman.1529698.1712464 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xd2OL-0002aT-E9; Mon, 14 Dec 2026 09:30:45 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1529698.1712464; Mon, 14 Dec 2026 09:30:45 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xd2OL-0002aM-BJ; Mon, 14 Dec 2026 09:30:45 +0000
Received: by outflank-mailman (input) for mailman id 1529698;
 Mon, 14 Dec 2026 09:30:44 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <xakep.amatop@gmail.com>) id 1xd2OJ-0002WK-Un
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 09:30:43 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xd2OH-00AnLv-Jd
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 10:30:41 +0100
Received: from [10.42.69.2] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <xakep.amatop@gmail.com>)
 id 6b1fb737-2eae-0a2a0a5409dd-0a2a45029d10-40
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 10:30:41 +0100
Received: from [209.85.208.182] (helo=mail-lj1-f182.google.com)
 by tlsNG-720697.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <xakep.amatop@gmail.com>)
 id 6b1fb741-4900-0a2a45020019-d155d0b6c4e0-3
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 10:30:41 +0100
Received: by mail-lj1-f182.google.com with SMTP id
 38308e7fff4ca-3b03082c3d9so31021121fa.0
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 01:30:41 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=20260707 header.d=gmail.com header.i="@gmail.com" header.h="Content-Transfer-Encoding:Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:MIME-Version"
ARC-Seal: i=1; a=rsa-sha256; t=1797240641; cv=none;
        d=google.com; s=arc-20260327;
        b=oLYaAdLPYMxg1yeWxT0uLLpTxnfNFw34OqF9Li4rXa1Mq7whhRgaqr07uROmQpnMf1
         PYgdwgFSLZgZrVzWByLNTiNZLsBYUsDGY7h9TbZrTctgJAgnLhXhAz9vCrRkQEUKuPJB
         1btkzGVVnDHYLAQcwGsBcSTDAb67RK3JzAWuYrne92Jvf4wn2FxahwwiDms5gb64nhYW
         DDMj6zEFYYst1RiH/9Qi2i9pkDRwR7LLFz+W4z2KAOrbgmNNPThHmMVbmlW9CE6kPku2
         nHyzRs0M3cKqJlGTaKm7ClPHDF2ZzPUVXcwjbi6v3Q9LGMDHhzSWj62ckhsaHCRnTnbp
         svlw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=hv1E9NWOUtvAp0JPkvDXYZIal4kgHSAvtLal3pyzHs8=;
        fh=L3Rg05An/YGjDHEreget+O4E5/dtpILVnpeqcNMs5Vs=;
        b=VRLUtfwe1a/VYmTToMnRl2ffNGEuMOlwsR8pwENdfS458ez4Gwkg7sw0Q4m749Pr6Y
         EO4JfDeFD+O77bIVsvqsxe60uQLudL8hcxHixkOePiazsPW3rl+qBqKRA8Of/+Oaz8zk
         vm58MBz4fSuw2DmFXpmcmlvYGn9uj3dqxR59RTx/LifOFAjKPYYaR0p8SiUcoabsNocc
         O0EddHLJH4FrW/ZBVzD8LmBkOEq7m8RMroD0rDQNH/LBgGpsvPFyw36aJeHPuNWzD9eD
         LR/p2SqSdkmUDWBj3LfGhJOpzKqrAwIKaeWT7hsY1y+kF+uqWRaj20KXR5W0FV5Pkh3x
         Jc1Q==;
        darn=lists.xenproject.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797240641; x=1797845441; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hv1E9NWOUtvAp0JPkvDXYZIal4kgHSAvtLal3pyzHs8=;
        b=l1Dpb+Cc6PHSjkViREr1e/ixuWW3P+uVs8/WfK06S9y+ZBfFhcOvylbWFjS6k4SeiO
         TPDfp5Djrzrzi0/C/dadQQSPRj7DLCfgkq0LiAJC6Tdxi8G/uRiudi9V6nIpxEQVZ67y
         WzRT3Uaw1ZSi5uGbE2oeEdHhhcEWpQ6sRmr9K8awr/+3B2YrxY7gCvYJ76p1vyN6Ia9S
         EOH8+hyG9GRqeGZombWZGirb13HlFc2uKZS9AGQ1T4+CKJ2n2ssoh+uak4mnJnKw7EPe
         g6ioFeY8ylsTjbhXkfN0K6R4V9TUJayT573rTuTJt1YsdTfSHw9+gn6PHdYvFDteT1SP
         9/Zw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797240641; x=1797845441;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hv1E9NWOUtvAp0JPkvDXYZIal4kgHSAvtLal3pyzHs8=;
        b=p4bd3w+K4GojUB8crSgWwO+KAsffEqUp5DwueqeyK0Ho1fbXiqLs4JoHhTI+3kZaol
         ZiE5y7AdvEamLeANN7bUrEucRuLiBIJPmvFgKHNpthbyLfcK9Syhzc0ZUqlFg9ARd6Th
         KVVQ5Eqtlyt/jSFnlAuixuIHNZhzGRFR4f6uHaiY+wNWsxDV9mIcu45SIF71o+jvsDCv
         jhvTRPP/wJSo0WegBxbHV5IUBnwZbpeGHd1Igg386Hl4p/bQpNRrWAPQbUR+ZmNfjcSL
         JWH5BLJwCeV0nsPGFYb9atAoPqlAeJn65ovY42QYS64FRt5/5ej7ZfkSlgrN7NBLqX8T
         JzVA==
X-Gm-Message-State: AB4q+uFWDRBgqaQ9dT/iruxKX5rUWC6ksJE6BvglpXM80kGo6FulxL8q
	hyoTus72738fh6T4LvZAj9Fn+Nd3jzpLkRdXPMjvQA4fFFbEpFVFAgWuU7BqV+JPxXiyWb1huDT
	0Bye6UWqKP/prtTE8fpyDMe7di0cok9U=
X-Gm-Gg: AZFdTZfDDhg23oZbNZbOiZvq3VBiL8lKxV/c+Cs4pO0Zw0nIUolzzgKNmMXNopO/v6Q
	bnBybn9EYO63a10IRVLnjYucZY245PjjnpzuZwoMRef5YXshns+5qsFGhUXBbnAy7OFsNBABRcN
	tdx7OnxXweZiuFD9PClXNVARX0rGMjxqI7zdkRATM1UgRq7ew7pfgjP3jsuuPlnT0JL22W0oMJt
	uGS6VUcopmEdqp0sa5oIB/3iFfLRfWBHCfmyxLkwsV9oCOnx6Fw3YpT1l86U4dgVbtqsp1OdpYX
	lISe8Yl+2jXNZPSh1VlSeCNi29N+acUOCgITx0pAwsGERC+HeAm/A1NF7YLXQ6qzRh7uSAhYNUn
	7QF1G2FxHerSDU1ji/aa3jIhdXQNBxCjtNHV9G8Y=
X-Received: by 2002:a05:6512:3f14:b0:5c3:4a63:c4ab with SMTP id
 2adb3069b0e04-5c515f7888dmr1352889e87.63.1797240640792; Mon, 14 Dec 2026
 01:30:40 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261214091715.2026622-1-oleksandr_tyshchenko@epam.com> <20261214091715.2026622-3-oleksandr_tyshchenko@epam.com>
In-Reply-To: <20261214091715.2026622-3-oleksandr_tyshchenko@epam.com>
From: Mykola Kvach <xakep.amatop@gmail.com>
Date: Mon, 14 Dec 2026 11:30:28 +0200
X-Gm-Features: Aa3M54oQCQbXWrSLKTYo45GC2aw82Z76UpABRycRuOIJgMsThD7CmcGa3QxUILw
Message-ID: <CAGeoDV9SdiJYmmSrps003uFQDoQTDStusmO7-uoSi4eWDdh9TA@mail.gmail.com>
Subject: Re: [PATCH 2/3] arm/pci: Return -ENODEV instead of NULL from pci_host_common_probe()
To: Oleksandr Tyshchenko <Oleksandr_Tyshchenko@epam.com>
Cc: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>, 
	Stefano Stabellini <sstabellini@kernel.org>, Julien Grall <julien@xen.org>, 
	Bertrand Marquis <bertrand.marquis@arm.com>, "michal.orzel | Guest" <michal.orzel@amd.com>, 
	Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-purgate-ID: tlsNG-720697/1797240641-F27956C6-6873C1E7/0/0
X-purgate-type: clean
X-purgate-size: 734
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 11:17=E2=80=AFAM Oleksandr Tyshchenko
<Oleksandr_Tyshchenko@epam.com> wrote:
>
> pci_host_common_probe() returns NULL for a node assigned to passthrough,
> while every other failure is an ERR_PTR(). Callers that check only
> IS_ERR(), such as dw_pcie_host_probe(), would dereference NULL. This is
> not reachable today, as device_init() filters such nodes out first.
>
> Return ERR_PTR(-ENODEV), as device_init() does for passthrough nodes.
> This also makes pci_host_generic_probe() and the ZynqMP probe return
> -ENODEV, not 0, for such a node; dt_pci_init() ignores both.
>
> Signed-off-by: Oleksandr Tyshchenko <oleksandr_tyshchenko@epam.com>

Acked-by: Mykola Kvach <mykola_kvach@epam.com>

