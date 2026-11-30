Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62838606A320
	for <xen-devel@archiver.kernel.org>; Mon, 30 Nov 2026 13:17:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=k0VLHl+z
Received: from list by lists.xenproject.org with outflank-mailman.1507643.1700683 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xY1Fj-00016x-Qt; Mon, 30 Nov 2026 13:17:07 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1507643.1700683; Mon, 30 Nov 2026 13:17:07 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xY1Fj-00016q-Nz; Mon, 30 Nov 2026 13:17:07 +0000
Received: by outflank-mailman (input) for mailman id 1507643;
 Mon, 30 Nov 2026 13:17:06 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <alex.bennee@linaro.org>) id 1xY1Fh-00016i-Vn
 for xen-devel@lists.xenproject.org; Mon, 30 Nov 2026 13:17:06 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xY1Fh-004Op2-CE
 for xen-devel@lists.xenproject.org; Mon, 30 Nov 2026 14:17:05 +0100
Received: from [10.42.69.2] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <alex.bennee@linaro.org>)
 id 6b0d774a-bab6-0a2a0a5309dd-0a2a45028932-30
 for <xen-devel@lists.xenproject.org>; Mon, 30 Nov 2026 14:17:05 +0100
Received: from [209.85.128.50] (helo=mail-wm1-f50.google.com)
 by tlsNG-720697.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <alex.bennee@linaro.org>)
 id 6b0d7751-4900-0a2a45020019-d1558032cd26-3
 for <xen-devel@lists.xenproject.org>; Mon, 30 Nov 2026 14:17:05 +0100
Received: by mail-wm1-f50.google.com with SMTP id
 5b1f17b1804b1-4bb64ef5a14so99731365e9.1
 for <xen-devel@lists.xenproject.org>; Mon, 30 Nov 2026 05:17:05 -0800 (PST)
Received: from draig.lan ([185.124.0.158]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bba3d3679bsm209449825e9.2.2026.11.30.05.17.03
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 05:17:03 -0800 (PST)
Received: from draig (localhost [IPv6:::1])
 by draig.lan (Postfix) with ESMTP id 80CB15F88E;
 Mon, 30 Nov 2026 13:17:02 +0000 (GMT)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=google header.d=linaro.org header.i="@linaro.org" header.h="Content-Transfer-Encoding:Content-Type:MIME-Version:Message-ID:Date:User-Agent:References:In-Reply-To:Subject:Cc:To:From"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796044625; x=1796649425; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :user-agent:references:in-reply-to:subject:cc:to:from:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=m2ymVcNa+NJdeZijCBjVDeukeet/UiYN1QAW8+/UiOY=;
        b=k0VLHl+z91tTbWWv+sfwHo1aTWOCM/vx9z2GeMfEez/yPbToOyh8ms0zFXI9MWG4qT
         iPLvhJ2m8WjUHrJQZfFYjtHnX4u+wX3itmkhsU4pm73klu4xLksXEgzrQ+DcLmi8fCjh
         FnX7bXFB1Qw3OiNIhR0LTB8H48vt+Qrur1LHffgugllLxXoqskTYB/NG3ZbjYDsKrXlk
         MrA3po5g8f/cktcE2GVz71wJJL3rbyFeQMJRYwaMXwhZm58ZtlHPi9omSpz8ieu4nwuQ
         KfuXRwQJ2zpzg1G3yMsCeJvrsIBJHRZfOSfSsNBOQHDIMIRO/vFfUN7oNGSMYXaycri6
         tfsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796044625; x=1796649425;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :user-agent:references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=m2ymVcNa+NJdeZijCBjVDeukeet/UiYN1QAW8+/UiOY=;
        b=GdsbAjs8KJA/qhhjpXAks2z+u0bFcG3Agslnq120mLtfE1AkEpJhGbv8i7lGofoT+a
         1MHzHM6Rqn2fQq4QKCCcHRoMevpTryj7srKrdzF1FAVZeM1DpsLpQNlagL8qZ/wh7RL6
         ZF/Kby7WCwBSy3RCmPNsXIL8qdFo+WAZR3+hiUQg6PJAkEhchFKgLhnYtHs44VpUUOlf
         0hT1C8a9dLsY3dSP9VjxtAuBVh7U09NV7Mly9rjk8dZQUxEYNDTO2kKat97TCLiiNuwh
         eLSjErEaQyCcrVWW0lVg/YmJdm/L9KW8OyJuE2byhszIK8EJ06a9UaToYSE545HHnYs3
         cYtQ==
X-Forwarded-Encrypted: i=1; AL+hErFUp5yfFwhRngkpUQH5dLLZS4kV/J9411DfaoBVLaLsoM1zf2g0Rjs108rxbmeSk63C6VzT2x+GXA8=@lists.xenproject.org
X-Gm-Message-State: APuU4Z9qkgOFko0hHa1u2A2hiDTQHgBF0MF4n5obZlpPqGmcqrWQ1cv4
	MTmZFD2wciS4d9ip9TLCqmZJDPPZecpGWCqh6miXH5Fwt/cTprnK1/unUc1t92sRl1w=
X-Gm-Gg: AZFdTZcQfQrYlfbUpeyLXoPtYBnOlvQbkyDjrAfYiwUqYKb7jpoQijxlpLoNL/mQOcX
	Ojo/015XkYVe3t2DbY3RjYFkQVvAIMo/M/45x0TK/9zoVUncE+84XFzFlgWzh5EE5eKjifyDtW5
	q36Gm9lpd7BfWBbTgXWMYt6FB1JjUzxxSd2emjDGj/mRwF2IkbA/mQUKdAQFYZbf0ozEqZVJ8sw
	xEZxD6Er25hDcf9cWbNwRgwwtQrRad81dN3a9Im8Ju40WBMZ2KxSyE8WvjCXeb1Ss34AyJ8IyL5
	4d9J77tCgDVp0Y1xrjOCQ8qSlC4Qx5k0gb4u2svr3Y8Mr0phNXe0xTiTEw9CIHZaxiQVqa6UMTy
	mHhIg0hI7HLn/b3s8/0tSicv/QP/Mr7oRAEqPtAgzr3Za9QxSSAe2zrIVMjK8j9nqQ0rpONsDkd
	0ZsBhb9+XTByGw7RUnyTxTrn3WhRSbOGVAFoVS90AENMTqtgiJA2EsV7+zVypgUBYLNicNF/hnx
	jfWPLj5OHziY5jKfGKRrFFQLiUovnnivKHm/+1kEzj6eSVF3ze2mxvb6+tvyCr4+OdIXtkfnj6Q
	M+6yTj85ac0DvJPcdGryWf6+7m5g
X-Received: by 2002:a05:600c:46cc:b0:4bb:69b3:2b42 with SMTP id 5b1f17b1804b1-4bb888277b3mr713735365e9.16.1796044624662;
        Mon, 30 Nov 2026 05:17:04 -0800 (PST)
From: =?utf-8?Q?Alex_Benn=C3=A9e?= <alex.bennee@linaro.org>
To: David Woodhouse <dwmw2@infradead.org>
Cc: qemu-devel@nongnu.org,  xen-devel@lists.xenproject.org,
  kvm@vger.kernel.org,  Paolo Bonzini <pbonzini@redhat.com>,  Peter Maydell
 <peter.maydell@linaro.org>,  Paul Durrant <paul@xen.org>,  Stefano
 Stabellini <sstabellini@kernel.org>,  Anthony PERARD
 <anthony@xenproject.org>,  "Edgar E . Iglesias"
 <edgar.iglesias@gmail.com>,  "Michael S . Tsirkin" <mst@redhat.com>,
  Richard Henderson <richard.henderson@linaro.org>,  Marcelo Tosatti
 <mtosatti@redhat.com>,  =?utf-8?Q?Marc-Andr=C3=A9?= Lureau
 <marcandre.lureau@redhat.com>,
  Jason Wang <jasowangio@gmail.com>,  Hui Peng <benquike@gmail.com>,  Mark
 Syms <mark.syms@citrix.com>,  Feifan Qian <bea1e@proton.me>,  David
 Woodhouse <dwmw@amazon.co.uk>
Subject: Re: [PATCH v1 01/21] hw/xen: Fix partial request header handling in
 emulated XenStore
In-Reply-To: <20261124232247.23169-2-dwmw2@infradead.org> (David Woodhouse's
	message of "Tue, 24 Nov 2026 23:22:27 +0000")
References: <20261124232247.23169-1-dwmw2@infradead.org>
	<20261124232247.23169-2-dwmw2@infradead.org>
User-Agent: mu4e 1.14.5-pre2; emacs 30.1
Date: Mon, 30 Nov 2026 13:17:02 +0000
Message-ID: <87h5gy5ui9.fsf@draig.linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-purgate-ID: tlsNG-720697/1796044625-F03BB6C6-FE66859F/0/0
X-purgate-type: clean
X-purgate-size: 1335
X-Spam-Status: No, score=-20.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

David Woodhouse <dwmw2@infradead.org> writes:

> From: David Woodhouse <dwmw@amazon.co.uk>
>
> When a XenStore request header is only partially received, QEMU copies
> XENSTORE_HEADER_SIZE bytes instead of only the remaining header bytes.
>
> Fix the length calculation to copy only the missing part of the header.
>
> Closes: https://gitlab.com/qemu-project/qemu/-/work_items/3644

Should be Resolves:

> Fixes: f3341e7b915 ("hw/xen: Add basic ring handling to xenstore")
> Fixes: CVE-2026-61403
> Signed-off-by: David Woodhouse <dwmw@amazon.co.uk>
> ---
>  hw/i386/kvm/xen_xenstore.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/hw/i386/kvm/xen_xenstore.c b/hw/i386/kvm/xen_xenstore.c
> index 0dc0edf3bfd..7d6d6d5cbb7 100644
> --- a/hw/i386/kvm/xen_xenstore.c
> +++ b/hw/i386/kvm/xen_xenstore.c
> @@ -1218,7 +1218,7 @@ static unsigned int get_req(XenXenstoreState *s)
>=20=20
>      if (s->req_offset < XENSTORE_HEADER_SIZE) {
>          void *ptr =3D s->req_data + s->req_offset;
> -        unsigned int len =3D XENSTORE_HEADER_SIZE;
> +        unsigned int len =3D XENSTORE_HEADER_SIZE - s->req_offset;
>          unsigned int copylen =3D copy_from_ring(s, ptr, len);
>=20=20
>          copied +=3D copylen;

--=20
Alex Benn=C3=A9e
Virtualisation Tech Lead @ Linaro

