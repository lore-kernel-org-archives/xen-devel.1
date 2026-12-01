Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8104D606A33B
	for <xen-devel@archiver.kernel.org>; Tue,  1 Dec 2026 05:48:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Zo3bQU1U
Received: from list by lists.xenproject.org with outflank-mailman.1508203.1701156 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYGih-0004ba-4s; Tue, 01 Dec 2026 05:48:03 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1508203.1701156; Tue, 01 Dec 2026 05:48:03 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYGih-0004bS-1j; Tue, 01 Dec 2026 05:48:03 +0000
Received: by outflank-mailman (input) for mailman id 1508203;
 Tue, 01 Dec 2026 03:58:27 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <bmeng.cn@gmail.com>) id 1xYF0d-0007Dm-Qh
 for xen-devel@lists.xenproject.org; Tue, 01 Dec 2026 03:58:27 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xYF0c-004hTO-PN
 for xen-devel@lists.xenproject.org; Tue, 01 Dec 2026 04:58:26 +0100
Received: from [10.42.69.2] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <bmeng.cn@gmail.com>)
 id 6b0e45c1-8faa-0a2a0a5109dd-0a2a4502904c-22
 for <xen-devel@lists.xenproject.org>; Tue, 01 Dec 2026 04:58:26 +0100
Received: from [74.125.224.44] (helo=mail-yx1-f44.google.com)
 by tlsNG-720697.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <bmeng.cn@gmail.com>)
 id 6b0e45e1-4900-0a2a45020019-4a7de02ca4ea-3
 for <xen-devel@lists.xenproject.org>; Tue, 01 Dec 2026 04:58:26 +0100
Received: by mail-yx1-f44.google.com with SMTP id
 956f58d0204a3-67da7d18f2fso12750448d50.0
 for <xen-devel@lists.xenproject.org>; Mon, 30 Nov 2026 19:58:26 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=20260707 header.d=gmail.com header.i="@gmail.com" header.h="Content-Transfer-Encoding:Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:MIME-Version"
ARC-Seal: i=1; a=rsa-sha256; t=1796097505; cv=none;
        d=google.com; s=arc-20260327;
        b=qTDtRiq3W/7yUkfFZWq1rhd9OWf97wqKwe45o2LWp9Oq7AxPguC4pKSTJ273XFSv7r
         uXLOL7Ps54YPikefMcK4DrOHr0n0VM1CsQlrK4q9IhvVkSmflg0QZsFiflZ4UCGO+JzL
         VOvi9L2T7PHH3Ppfjk677yNH1AMln7MMBa6WdvUIU1+S6ijFtgJvu47raJemZU/8A4Nw
         arV/Z2iHRFsfbGwQ/cNV0o2pvZJJZ7J827akZb43NanCUjkMNr+ktM1Kk4mulSoljHuX
         d4uP3XBMeEEs86hM2i+xvYg0lqFbp/pAQ3wYOHrzYEhIGbHDDJXg1HWkncGYpEMGOZPb
         0iKg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=2PdE3zcL2oBN0eQqDoZ+pkIPt27AHGhqNtWuAHBkh/s=;
        fh=bD98CvoSTLRERae5B/mK+g7Y/RenCvK6tQZDA/8hnd8=;
        b=hTGhsQuPANvw4P/B7YxTFtuUVZFR2oU3Xrlmkq21jWpM1QdkzBAO6omEdkfTTkMEOQ
         ADCA2tUy1zyJRPZEFSu1O56kykQvUuZ5xULdM2DOe0EJBUhETXkiMhhdj6eH0yXqXF/p
         stQOKD7jc3s4CCLYoDY8+SOddggIVrA1gPXUcUZyh1sJIOOXrkSmuZP7GTtA/+6AOwAr
         3MfYFIf+myvJyiD44x5t+1AS4ldjlNxUGg6ov0SZhrBPdx6WeKudnP40NAwvSMZzsiq3
         SRIkFmJTo887qnex3V+KdA8Vfr1nS+WDEOHyE/+iZShGxruRRZzoOIT9XHp5WWePbAZ3
         8syg==;
        darn=lists.xenproject.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796097505; x=1796702305; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2PdE3zcL2oBN0eQqDoZ+pkIPt27AHGhqNtWuAHBkh/s=;
        b=Zo3bQU1U8be7IpWuDe8FFigw/yTXJjksUXXSUbqmr8XlZVdasNc1e1pVBx0e7N4CfB
         jsEF7LSBRg2T8SXSHdTUaNJUAzYF60fLWa9yjGsH/ih/PKGYAJI6qdQr3hStaLct+IM6
         ELzwP3LSjAhZxkTN/yGtU4coKnMBYc4gPCENit6kaNB8UCVQv0p+dnihYnRwA4XEUiAc
         V0YvpB2xtQo8WHWvUY7E9OspfCMFLbAT+q/4/e4O5NOX4u67hceBiP5Si4GGBxY/u1BQ
         qG7FrsSrMt2XGDl14JICJ5zbV/4+U29dDqoPM1rmyVDDJI+ISULiSAFNy7spu23UE8kK
         pigg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796097505; x=1796702305;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2PdE3zcL2oBN0eQqDoZ+pkIPt27AHGhqNtWuAHBkh/s=;
        b=mxZmg2txf1c3x78gn++3ElproIUSpCVkKa5fuDGsp6ur60eWwBnoLz2rAXT1A8Adjl
         f8HJcBZYmNqp1orevvEgDZL8WvxowBRQUePbNNREjQVoDwOpz8JL5djK9AlVX/KQIA69
         b20JuOz/xKzr7wnki1cTz1WRHolsuFzA155rJ1VbMbM8XNbdkOMuVyEIA0nh5YKBrnNJ
         5ZVkLuV3TQgkewoWgv7eSjz7S5sZ73qg+9eqYbBbSKtQ6x53qQtxa6iEu4EIRK2G19VV
         +3XYgByycvrCcqx0XPyurwc+HHS+OBG/yLN6x1iK9G5zbXomUHYP6Y+J2aAs5R22TA3a
         06qA==
X-Forwarded-Encrypted: i=1; AL+hErFpOJBHPATJfyvKIPUWKwY6bE9bEI9qVN8o8kd33GWzMCtFLx5NfoAKT6RsX7VGYiU7o7XU3IgkrHg=@lists.xenproject.org
X-Gm-Message-State: APuU4Z9e8tlLEBs0GeabfSCVMAWoKeVo58+MouNu5C3RMnYvExew6czi
	e6Y+UJL2JZjSnHkcyaFGYXHHN5J50N2x+wsj+xOBGJPw1GK/AudYlIUPZozRRTN8Eu6nRZoCD2C
	KBKiFBCZWtforalGcZtQ5YT2kdkYE8Xk=
X-Gm-Gg: AZFdTZcwm2gz0yXbLVKZeqcpEyvgPw/Cnns3GMPbUDCjDdL8pkL+u3wHFtdyzdg6HKD
	JuTBso0bA513X2ippY3vmXuH5eQCph6pl2ltSwTnwonEPQ5d7KAqdsMtSBJTfqeZDWWQUuE4oKJ
	3H72/v4hPWZKakzpXGtMoEffuB7HPYIhuYNQ6pKFwLU/9MyuccAvNXJZKTVqNg3/N6V8iYBM9jS
	uTBFVls3Vn5+3GAKhOOR0iSQP1S9WuJ70SGprYgr8A+OvWDxWuw5TYwKGZXHWTIG59NS8pZI5Fg
	6y6m4Ld1MH07eDfjxT+sdSaTf4f0jImsJcSL/xtTY3lF4iTuvMM7lsF6pJ8CEd2sSNEvUfqBMm0
	/gBMKWhMTDL6nOxC9ALgm4QMeg7bUEtmzVEM7P+vmbJuRoylUBxw1gfBbHQG04OMWcnY=
X-Received: by 2002:a53:b604:0:b0:67d:af5f:44aa with SMTP id
 956f58d0204a3-67df44b0b20mr8731162d50.42.1796097505152; Mon, 30 Nov 2026
 19:58:25 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261129-xen-platform-resettable-v1-1-6648ec2f0660@gmail.com>
In-Reply-To: <20261129-xen-platform-resettable-v1-1-6648ec2f0660@gmail.com>
From: Bin Meng <bmeng.cn@gmail.com>
Date: Tue, 1 Dec 2026 11:58:14 +0800
X-Gm-Features: Aa3M54od9KCBkgQpwMCSikbV1YzRECutRyoH3EQrzx_5GDUQ_PBSHrnUzv_8V7I
Message-ID: <CAEUhbmW5W9nuPC0U0XK5ZRhPjAO6df9-B9k=F6TY9LG3D2UuzQ@mail.gmail.com>
Subject: Re: [PATCH] hw/i386/xen/xen_platform: Convert to Resettable interface
To: =?UTF-8?Q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Cc: qemu-devel@nongnu.org, Stefano Stabellini <sstabellini@kernel.org>, 
	Anthony PERARD <anthony@xenproject.org>, "Edgar E. Iglesias" <edgar.iglesias@gmail.com>, 
	"Michael S. Tsirkin" <mst@redhat.com>, Paolo Bonzini <pbonzini@redhat.com>, 
	Richard Henderson <richard.henderson@linaro.org>, xen-devel@lists.xenproject.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-purgate-ID: tlsNG-720697/1796097506-3238B6C6-7A168632/0/0
X-purgate-type: clean
X-purgate-size: 561
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Nov 29, 2026 at 4:40=E2=80=AFPM Oscar Alejandro S=C3=A1nchez Lucero
<aleszlucero@gmail.com> wrote:
>
> Replace the deprecated device_class_set_legacy_reset() with the three-pha=
se ResettableClass interface by setting phases.hold directly, as TYPE_PCI_D=
EVICE does not implement a parent reset method.
>
> Signed-off-by: Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com=
>
> ---
>  hw/i386/xen/xen_platform.c | 7 ++++---
>  1 file changed, 4 insertions(+), 3 deletions(-)
>

Reviewed-by: Bin Meng <bin.meng@processmission.com>

