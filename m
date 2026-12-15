Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1095A606A31F
	for <xen-devel@archiver.kernel.org>; Tue, 15 Dec 2026 07:07:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aZjbGzS9
Received: from list by lists.xenproject.org with outflank-mailman.1531413.1713870 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdMcT-00074X-IL; Tue, 15 Dec 2026 07:06:41 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1531413.1713870; Tue, 15 Dec 2026 07:06:41 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdMcT-00074O-DU; Tue, 15 Dec 2026 07:06:41 +0000
Received: by outflank-mailman (input) for mailman id 1531413;
 Tue, 15 Dec 2026 07:06:40 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <xakep.amatop@gmail.com>) id 1xdMcS-00074I-Po
 for xen-devel@lists.xenproject.org; Tue, 15 Dec 2026 07:06:40 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xdMcR-00Dvlo-Uk
 for xen-devel@lists.xenproject.org; Tue, 15 Dec 2026 08:06:39 +0100
Received: from [10.42.69.6] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <xakep.amatop@gmail.com>)
 id 6b20e6f9-bab6-0a2a0a5309dd-0a2a4506cb1c-32
 for <xen-devel@lists.xenproject.org>; Tue, 15 Dec 2026 08:06:39 +0100
Received: from [209.85.208.174] (helo=mail-lj1-f174.google.com)
 by tlsNG-16d1c6.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <xakep.amatop@gmail.com>)
 id 6b20e6ff-195a-0a2a45060019-d155d0aedc8a-3
 for <xen-devel@lists.xenproject.org>; Tue, 15 Dec 2026 08:06:39 +0100
Received: by mail-lj1-f174.google.com with SMTP id
 38308e7fff4ca-3b02ef6d489so4574731fa.0
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 23:06:39 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=20260707 header.d=gmail.com header.i="@gmail.com" header.h="Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:MIME-Version"
ARC-Seal: i=1; a=rsa-sha256; t=1797318399; cv=none;
        d=google.com; s=arc-20260327;
        b=cyA6waLJFe19kaeiHSJez2cXviUFQ5nw4AZgn0+LHpmZt14Nnf2w8D1WpfX3pOnx5s
         5WtADnVM8JaBzH3ULPc2l8UQe23FPg2AC48Al98/GhXW8US//gxaSTRBMimCYbeyUYR4
         q8RGoulPZx/Oni/C6YORGasZIAE4YosgIBOMtTvpOt9STdK55kgCm2LxtVgPgHxaJUg8
         T/KoVz1oRJEj58BZhHNvAq9kTdKthcWpgehfKPk+TpPH0N3PhJsmvlOeD7P464XicL9l
         ykUdQggIYMZpLBEErL5pfY20JBSnn6pEWEo0loEma0Wdgw/pI6AZgg0UQBAld8jR6R51
         NKXw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=3gMYZFhciawP/mEoUeoajjLIo/IB4bWpIYjIqa7a4m4=;
        fh=uS4mHMliXAghaYYH7t8VSaUQLoiFMINtH3x9rsW5eMM=;
        b=Ftnn8EIr/QfMT1PF6O0gLpLR/UGghR1Om1YXTCxgDxIkPTX/yZ+zS4R7YjR/KCkf4z
         unYzkmLb4b9pBjBDZhMZMb5StqxmNPaEA/6Mj9vb1OENfHt/4/ih8TTQrdsiU46/LtF6
         C9UrATw0w1qlQXHpmhoa0CsNWQ84xhuA4ZyKV0bfeAegXh8rCSDy7MVHFDaW9YpJTMVe
         1mTpzqxe32hwg2km0ElZSu2teXbjLUCh6NUi4ui5EdhThX8hFEESW02Bz85JUUnz30rv
         gMgUbgRwDVLz5R4InUhD1+9NFBQR0affVjdL7iGhF6tYCP4cC+toUDFt+U4FreJY9oly
         Lbog==;
        darn=lists.xenproject.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797318399; x=1797923199; darn=lists.xenproject.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3gMYZFhciawP/mEoUeoajjLIo/IB4bWpIYjIqa7a4m4=;
        b=aZjbGzS97uweGjYw2KrSzLkeCCs+iQNllFS7Q/JP0LAuh5+s4baT4IuieAGKaBC9EI
         tuagkpnqJfI7C45JWi6WgttLKtb5u3EVy2XD8tqfLl61ng56Af2r5ahpFrig71JfhyWK
         g77nmXOpdw4mZd+/sQhzSH16HfYHN7O98+B3wJ261Xa+btvcenCvbIt6YGj9dXRDcmRe
         YiPVfNEn6oG7moksPOaUzlXsq9Xcqw6s0Zf9i8AY65PdwYcplfq0aZA7QpsqSQegLcCz
         HxTz9KJyoI2N+ezYqgev4zhHPVV5I01JOx2Vv56sU7JHtdU6A3KDDYohjm1g0q5XcggA
         U9DA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797318399; x=1797923199;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=3gMYZFhciawP/mEoUeoajjLIo/IB4bWpIYjIqa7a4m4=;
        b=pXNEf/yR8xNWp5a8HPIboXJwMU3AkfAdCEF87ME0jiuqjuhoVDRuYBiDjKYJWaz3Pv
         mYlpMMb2LAfWFpXjghoqYGp7lyVsy5qlQm2KspPRSvSQXp0Jg1mDXDVvHF72XOWnhTP6
         AzdXSqTezOwq5LMiP/b7eQHxZaNQmr9kLp1r5aAm29SnRq1gJh6pgYacKl5erw8S+Nb/
         hHg2a9Ek3S3pgnK957PBdgisLV4O/ikH3aKVdULMJu3isHZgJgyKAcY22Xvh9pIGmep0
         uUQceOkbqx5L9sSLzJP205VZ5o9A/kFzABJ9LWOG5CNPALOrplTgkvN0r2UGkLJUgZOy
         G9tg==
X-Gm-Message-State: AB4q+uFHziNXOh3AopOwQArNyvD563JG3woEnmEN/WAhLG7ZPd/9lYKf
	r/CSH7BeUuoD7YzmtAqvwyffFzD13XGPOYH8mGPLBkxn9RQsK6AD17L2mfPBb32dte/KVEVWuZI
	Q/lVL5nUmGCA1merdg2TqqYHqJhm8/00=
X-Gm-Gg: AZFdTZf4XWeGuoUgI4owUtMH8HV8yBViRiYz1+JDC545aro74etvI7644z1vr6/wqeY
	mLHf1EN+e1ogxzSs4D/W2Z33RB1KlSnYQVCyLVuDTaIkGnLiHYpNCfPBoFQ/3OdD5F0Gr8FtrMP
	nqmjZxYjwKa/0CXNfLFFAXbc5omGwTPiQWHWAMaGT1t505/kmK2CiOrkFqKSpOosMUpKMU+a9Jo
	niSYemiEKt33rHZTTUhrFoXOS//YhRs+jbtlo3xEo4qbtIt4S6n22sWFEGE9/OBmYAWKcZQUAwj
	2yF6pBaHau22wHWgHk0U9lnpi3nG9/7n0GfSDgKGD+pHg4+sdXf7fFw9hpseLWUU+swPSTKRNA+
	1P3qcmkK+qzqWCXd4Pb8wLayrlhdGA0g0JvLVvgDg6wIeXNS5mHOF7bJwC4AX076hX6FsbvOhkQ
	==
X-Received: by 2002:a05:6512:3e12:b0:5bf:ce20:57e8 with SMTP id
 2adb3069b0e04-5c5189788d7mr2197345e87.40.1797318398979; Mon, 14 Dec 2026
 23:06:38 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <cover.1793726692.git.milan_djokic@epam.com> <9a738e6cf9c913131239a2518cda3fa9b3b3f53f.1793726692.git.milan_djokic@epam.com>
 <CAGeoDV_RoA8k+igtwQKa_rerCcLup21Qb2thm0SFx_6f9hxP0A@mail.gmail.com>
In-Reply-To: <CAGeoDV_RoA8k+igtwQKa_rerCcLup21Qb2thm0SFx_6f9hxP0A@mail.gmail.com>
From: Mykola Kvach <xakep.amatop@gmail.com>
Date: Tue, 15 Dec 2026 09:06:26 +0200
X-Gm-Features: Aa3M54rIJ7krnTGvdGn19FxcjHw1HLLhueC7mRbliQg2HplWFnnYv_Ff5apV_SA
Message-ID: <CAGeoDV8sb8zbb7gtpEYn4PmEuDXZxou+=bOai9+vhwt8BO0HVA@mail.gmail.com>
Subject: Re: [PATCH v5 01/22] xen/arm: smmuv3: Maintain a SID->device structure
To: Milan Djokic <milan_djokic@epam.com>
Cc: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>, 
	Jean-Philippe Brucker <jean-philippe@linaro.org>, Bertrand Marquis <bertrand.marquis@arm.com>, 
	Rahul Singh <rahul.singh@arm.com>, Stefano Stabellini <sstabellini@kernel.org>, 
	Julien Grall <julien@xen.org>, Michal Orzel <michal.orzel@amd.com>, 
	Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>, Joerg Roedel <jroedel@suse.de>, 
	Nicolin Chen <nicolinc@nvidia.com>, Will Deacon <will@kernel.org>
Content-Type: text/plain; charset="UTF-8"
X-purgate-ID: tlsNG-16d1c6/1797318399-F6C7777B-B225E525/0/0
X-purgate-type: clean
X-purgate-size: 1006
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> > diff --git a/xen/drivers/passthrough/arm/smmu-v3.h b/xen/drivers/passthrough/arm/smmu-v3.h
> > index ab07366294..ab1f29f6c7 100644
> > --- a/xen/drivers/passthrough/arm/smmu-v3.h
> > +++ b/xen/drivers/passthrough/arm/smmu-v3.h
> > @@ -639,6 +639,15 @@ struct arm_smmu_device {
> >         struct tasklet          evtq_irq_tasklet;
> >         struct tasklet          priq_irq_tasklet;
> >         struct tasklet          combined_irq_tasklet;
> > +
> > +       struct rb_root          streams;
>
> Could you please include <xen/rbtree.h> in this header?
>
> Without it, patch 07 fails to build with CONFIG_NEW_VGIC=y
> when vsmmu-v3.c includes smmu-v3.h.
>
> With this change and Stefano's fix applied,
>
> Acked-by: Mykola Kvach <mykola_kvach@epam.com>

I used the wrong tag by mistake.

Milan, could you please replace my Acked-by tags with Reviewed-by
tags on this and the subsequent patches where I provided an Acked-by?

Sorry for the confusion.

Best regards,
Mykola

