Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 647DA606A31D
	for <xen-devel@archiver.kernel.org>; Mon, 14 Dec 2026 04:55:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SENrJqGD
Received: from list by lists.xenproject.org with outflank-mailman.1529383.1712259 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xcy5t-0007jG-3i; Mon, 14 Dec 2026 04:55:25 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1529383.1712259; Mon, 14 Dec 2026 04:55:25 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xcy5t-0007j9-0P; Mon, 14 Dec 2026 04:55:25 +0000
Received: by outflank-mailman (input) for mailman id 1529383;
 Mon, 14 Dec 2026 04:55:24 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <xakep.amatop@gmail.com>) id 1xcy5s-0007j3-Op
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 04:55:24 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xcy5s-009t73-5h
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 05:55:24 +0100
Received: from [10.42.69.8] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <xakep.amatop@gmail.com>)
 id 6b1f7688-2eae-0a2a0a5409dd-0a2a4508c2c2-14
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 05:55:24 +0100
Received: from [209.85.208.171] (helo=mail-lj1-f171.google.com)
 by tlsNG-c1860d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <xakep.amatop@gmail.com>)
 id 6b1f76bb-f659-0a2a45080019-d155d0abd99b-3
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 05:55:24 +0100
Received: by mail-lj1-f171.google.com with SMTP id
 38308e7fff4ca-3ae5ab4fcdcso27094791fa.3
 for <xen-devel@lists.xenproject.org>; Sun, 13 Dec 2026 20:55:24 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=20260707 header.d=gmail.com header.i="@gmail.com" header.h="Content-Transfer-Encoding:Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:MIME-Version"
ARC-Seal: i=1; a=rsa-sha256; t=1797224123; cv=none;
        d=google.com; s=arc-20260327;
        b=D0Qz+RGFUpMKMB+ZoIzAYSBhzprFY+nguL52sXwvfI8BzZ/OaDOv/CBbTIFe+bYHBv
         q6Xw+M7iI/ndtwifjb7N3iHIJWIKVXSr/jGJStFr1k0dstoWqAi1zaqw0PDClt5azt7a
         h9b8sX5O/DhVnMUvKC1JgxYjqxvfj5rytJ0FejXpOA2ioNlXoWov2K9xgMZ1tfZ3LuCB
         ctrGsHddg8l+2L3bzLtOYN5d30EhM5qJmzngNt7u2Giq7ISJRONh8+84lyApxsrVC+4B
         BEPr1VsBg1oCBfGCNVOtUnzo8l0MOLO30axvhmsybKE92NRaQxL0n87vWbn6w/Wc/CyW
         Henw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=fzZz+6fDLY2W6PTDcfXbCgitbl+LlsPMPBzh28bL5mM=;
        fh=6pMbbTGpm5rrWA/NxVE01a0q+6c0iYKVBK7jrrrLx1Q=;
        b=qJSqLJzXa6U69aPPVVKEQGZV6svTp3FDnRxaO7fZ+oJshjx2IRUIAquK+yLwvqadvR
         yOvhWPq+OqbSMKsOuiMx/8PCDk1Z+uBfqLTmD0YUv2h22ei52vHpnHh+V0Lg6twcXZoZ
         z8yA1WmvZL7H2554fpUVbjsA+DmnLdgoO0BCosdcm04rVuFIDr1eG1goLGRR5iVotkaa
         l7NkwBridhMGoZK6jWZkVItor9FD4m+kl/w1d74NCAGB+JP8OKYD0Nn7SKQAal8lN9yA
         t/fabVNS5y45vdh5eceQNOVxkPKUX3oJ62RzTB5g5mLHPb+pHfX/MDp45EbFHOdjBrhE
         kJ+g==;
        darn=lists.xenproject.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797224123; x=1797828923; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fzZz+6fDLY2W6PTDcfXbCgitbl+LlsPMPBzh28bL5mM=;
        b=SENrJqGDpOZTumVm9yGUwdP1L+l2j7iUzb8MRGZOf4nMmE+nxP1xXHkVGkRREHweWK
         mLmhXCwLADpfMJXQ7Vi0AwS5632z9DL9Uv0hAK0u8ABH2bohUx1oC/MgD42GhgQzaC7g
         39yHX5pzxmaOibNI0cW7gJlfa1B+Sy6bMdOQJj50IWjiZHzixiMZJQ8kwoXaidHHf/Y+
         pi62hoCI+H2F5EgAE+2CYXIqaM5g49kGDeWFjeUEinf8bF1jA/dliaCAqvhTQBOvki13
         cH7jKC2FOgiE089zULPDg5wle6Vyil6wDQZgjeie3NuuTr0Q434BKV1ftW+SNqkXuvm9
         eBFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797224123; x=1797828923;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fzZz+6fDLY2W6PTDcfXbCgitbl+LlsPMPBzh28bL5mM=;
        b=bjw6/h/ncTvZzmJg25+Uo94Y4C69ONaMQYM3HxXX5ShLjWu8Ab+hM+PR8MJI/4veHV
         yBrT9xslys0ZzBQhNxRV9h/7s6905DZZROGmxpo59SbLNvKsw/tXzTnVxFzsVmNg0lEk
         5fXB3inA3NRcd3aC0SMJtj9K9mzF8ue4v8SfPL89cPxZKL+ubiBkgX9/vId7gv9ehitt
         H7yJxqn6Mx9Medkqtzf7xny/pXfVwUxcv6GDQ/5ukDT5wXrHqgqwHeTjbAnvNH7jrN9h
         r4UMiaQn2r4pHDT6ZHFYta6QkeYFTKUrwZSFd7V37mH1u690IqwWVg83kFitfuR0vAvc
         VCVQ==
X-Gm-Message-State: AB4q+uGHQIkNeoGAEYbpot7ivVt3cxa9fNKfvE7wrZ4frGPlgOShiWzm
	kMrv3JYSTM4fx7y8kuaZuISr7/zgclUwf3QJwPXG/3wo8vvDnRaet40g75GahdOWZJu216qoa8f
	l473AIW+WzcDZrvVQpud9Q71UTX4RXFNCpayVDgY=
X-Gm-Gg: AZFdTZcDRj5IzS9BeT+/gzZ4kyEcGCmC4vDG7FwFqhShi9MFCJzeHZEjavFBNrDR/wD
	X2CTUcJlv3BUlBku2PovPeal4ZE6oZJiiNKrBR/YyvGh1ewg29lDAZUx5iMhj5JztHMD3UXTMhe
	qtwYpdAnuiYQFCWLQmnHz+I95vn5ri0Y8oU00JnYRBX6dhqW5RUxIPCPLIgWC4Lw+9x0BENFKTv
	SuzTAt2gWw3pRqBKtiEvwmW0LXzF7zFeWwScGHg2+jmeLK3B2aZntgL3SkuUuli7KOY6mjjcMri
	gtrN+8Bmb0vs/uxbO9BGRxaTeSo5fJbeI3YAbRItxgaABw/Vc9bu4/Loq+dES09CGcxD/e8ssBm
	g6Lmob8HbIEe0HiBBTpRMbL5QnHbGKak0GaIgMK0UOVxGKw75lk5XrkypRIxp
X-Received: by 2002:a2e:bc02:0:b0:3ae:700c:62c4 with SMTP id
 38308e7fff4ca-3b4c1ab9bc2mr11854891fa.9.1797224123280; Sun, 13 Dec 2026
 20:55:23 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <cover.1793726692.git.milan_djokic@epam.com> <6a25a02d52ad58d406200ebbe9aa17ca0e997104.1793726692.git.milan_djokic@epam.com>
In-Reply-To: <6a25a02d52ad58d406200ebbe9aa17ca0e997104.1793726692.git.milan_djokic@epam.com>
From: Mykola Kvach <xakep.amatop@gmail.com>
Date: Mon, 14 Dec 2026 06:55:12 +0200
X-Gm-Features: Aa3M54r0Kl7rHPSUJFzzjtQkvcZ1y-aCib8QRaXoXEzTwAB_EmiWpsh_AxbXzLk
Message-ID: <CAGeoDV8YB_ONVBaSktAP4YZR7RokvJPL3Uv4NXT=M9VbOGzsOw@mail.gmail.com>
Subject: Re: [PATCH v5 07/22] xen/arm: smmuv3: Extend HW features detection
 and apply errata
To: Milan Djokic <milan_djokic@epam.com>
Cc: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>, 
	Stefano Stabellini <sstabellini@kernel.org>, Julien Grall <julien@xen.org>, 
	Bertrand Marquis <bertrand.marquis@arm.com>, Michal Orzel <michal.orzel@amd.com>, 
	Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>, Rahul Singh <rahul.singh@arm.com>, 
	Robin Murphy <robin.murphy@arm.com>, Will Deacon <will@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-purgate-ID: tlsNG-c1860d/1797224124-CC37587B-03D9EB6D/0/0
X-purgate-type: clean
X-purgate-size: 1388
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Nov 3, 2026 at 8:13=E2=80=AFPM Milan Djokic <milan_djokic@epam.com>=
 wrote:
>
> Backport Linux commits 4bbd63eb685b and fd86b5944215, adapted to the
> Xen SMMUv3 implementation, applying errata workarounds to prevent
> nesting on MMU-600 and MMU-700 products.
>
> Detect IOMMU hardware features and store them in the IOMMU host list
> for each probed SMMUv3 device, allowing the emulated IOMMU to advertise
> features supported by the physical IOMMU.
>
> Linux commits:
>
>   4bbd63eb685b ("iommu/arm-smmu-v3: Work around MMU-600 erratum 1076982")
>   fd86b5944215 ("iommu/arm-smmu-v3: Add explicit feature for nesting")
>
> Link: https://lore.kernel.org/all/08adbe3d01024d8382a478325f73b56851f76e4=
9.1683731256.git.robin.murphy@arm.com/
> Link: https://lore.kernel.org/all/136c3f4a3a84cc14a5a1978ace57dfd3ed67b68=
8.1683731256.git.robin.murphy@arm.com/
> Origin: git://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git =
4bbd63eb685b
> Origin: git://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git =
fd86b5944215
>
> Signed-off-by: Robin Murphy <robin.murphy@arm.com>
> Signed-off-by: Will Deacon <will@kernel.org>
> Signed-off-by: Rahul Singh <rahul.singh@arm.com>
> Signed-off-by: Milan Djokic <milan_djokic@epam.com>

With Stefano's fixes applied:

Acked-by: Mykola Kvach <mykola_kvach@epam.com>

Best regards,
Mykola

