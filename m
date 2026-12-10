Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD91F606A690
	for <xen-devel@archiver.kernel.org>; Thu, 10 Dec 2026 08:55:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=okQj8sxx
Received: from list by lists.xenproject.org with outflank-mailman.1520962.1708490 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbZwI-00038H-2u; Thu, 10 Dec 2026 08:55:46 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1520962.1708490; Thu, 10 Dec 2026 08:55:46 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbZwI-00038A-08; Thu, 10 Dec 2026 08:55:46 +0000
Received: by outflank-mailman (input) for mailman id 1520962;
 Thu, 10 Dec 2026 08:55:44 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <mkdugi@gmail.com>) id 1xbZwG-00037l-4O
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 08:55:44 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xbZwF-002EQs-8S
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 09:55:43 +0100
Received: from [10.42.69.7] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <mkdugi@gmail.com>)
 id 6b1a68f8-e002-0a2a0a5209dd-0a2a4507c2ca-36
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 09:55:43 +0100
Received: from [209.85.208.47] (helo=mail-ed1-f47.google.com)
 by tlsNG-ef75cf.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <mkdugi@gmail.com>)
 id 6b1a690f-b4ea-0a2a45070019-d155d02fec9d-3
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 09:55:43 +0100
Received: by mail-ed1-f47.google.com with SMTP id
 4fb4d7f45d1cf-6ba12b00c76so440309a12.0
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 00:55:43 -0800 (PST)
Received: from dell5420.lan (55-189-124-188.rev.pro-internet.pl.
 [188.124.189.55]) by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6be666410aesm1485623a12.14.2026.12.10.00.55.40
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 00:55:41 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=20260707 header.d=gmail.com header.i="@gmail.com" header.h="MIME-Version:User-Agent:Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Date:Cc:To:From:Subject:Message-ID"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796892943; x=1797497743; darn=lists.xenproject.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=7ac6afFD5n+80bxeXR66OZaGpMJsXCOT4EkdY393+FE=;
        b=okQj8sxxJfEf53HIeiDT0eMwML2/ECLu85lEh7a9wr4BpFzP/AlNQzwCjgdUkn9WEN
         ifv0crLJ3aQE5bFFjyIu42SuPbiPM/edBLO3rtWlrsdTPXH33OVxFdPEaYxFW1mbpYCy
         PeY4gkWOiGI4bx5rc+vgVGyUJ2S3zCQuKp1wlP6aub69i73h/DAuDxn+Y6AomS4nvaxL
         SPWO8pAcxpT/L01oMax2mwxUozWWdxHmzCRAVk2Enkk8HpEyTW1euDhlIPNXSQZLUEg4
         6Wc3KkJZ8z6VRUZ3LbaQeOMOFE3tmoKjiub6eJcUhLQzDEQDw1SNxr7/mmpnYiFc+yxf
         GbQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796892943; x=1797497743;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7ac6afFD5n+80bxeXR66OZaGpMJsXCOT4EkdY393+FE=;
        b=LUAQl2Pf1dRKTpJ/kCXIzYre5lJqgScFIsP3qjoWGbpf0qjsN6BaUX6rPOn0bGgabZ
         P6u5WMXLt7TqdRqAFGoXOwfN3Ii6hQzqes2rDjya5Cn+lOy3La3hyJmNGkkbf/5R8EBF
         XLUTQxNn51pxlD9pRya3xiPbiZsKCFsBJg9Fofgw0nJOnsv6Jg+676HkiQIZCiJVciZk
         qhhKsLbKYgX1TDnmDrlfMr7NcDl4g8dnsTqA5k2ffVctjLjaCXuq4AcypkliMxZcnUwP
         ch4eO975qgbI/A/xwr84eJLUK1qomss9faqHCx4hmAvkWrNmfGsX340PaxDsYHNtgMBt
         /drg==
X-Gm-Message-State: AB4q+uHXsFDiObImSGJbL4jcjr/UHOE3t2p/mRA8gjpUVP9W98mxLMKU
	Oeh3U9NINNxZlKIEfWhq43VPsnkziUuMHYyw3eSJnPYbFW2EzXU0HrZM
X-Gm-Gg: AZFdTZdvv+y8gLPy+H8W2q3tzNQAwC5MFWwJ/ihuJdIE5VYySyKuaUQRQK4P1ikOH2j
	gU+AH58kkefudMnWB5I3J0EfeP0zVue4q4ey24FFMGxEhVNL7LmN+R2J24cV4tUf6EkXQcnfY3V
	KU8LSXzuJZ3Ngoviql+Bt8prfzbg+voeIdbh9l2eLf6f6jmqCfYlUnEwTDPCTxW/8ie+HHKnnfr
	p3wk66a4GYOd03u2BIQsQpc2tJSnVA711ybt7p4SlJsSxJEgRXaK01Ea1vKLUuVTEnYnShE4c7s
	cvLeOiN7UF1dEKKnFqNOeYnWrTyGkfDyIzo3OKK807VMNUvSRP8Ru/IoTym6rKnjirAe+fVd71Q
	f/DFHkAnNOWEGkMKQ6wQicE8VRzibrl+lSwyPjxqckBq7TkWqbdTQyUfwkxZUhmEINSCAGcw1ax
	kXxldtrLsU5pzs4eV+HsYKVGH227MBdTY4FD+Xur1SdxLRubshmog9Ux/ZSthz5XAQ4snHgRijq
	1OVf0R1NQH/a7dEhc1dGaGFSvPipZC1VQEynSS1Q2Hn37Z4hn1WYO5wYRDi05GaXLvgnpvryWC2
	H/cDCi4Hm9akjK0/ak1IW6bqIZ83lNViRAG1A7UoNXHx2v8wQ5erjO1v9CuEwj0=
X-Received: by 2002:a05:6402:1d4f:b0:6b5:8695:f838 with SMTP id 4fb4d7f45d1cf-6be65fbba33mr2758369a12.39.1796892942299;
        Thu, 10 Dec 2026 00:55:42 -0800 (PST)
Message-ID: <5a8f31c8c18849da0bdacdb47a44fc215850bfcd.camel@gmail.com>
Subject: Re: [BUG] x86/mce: host panic - BUG() in mc_ec2type() on AMD Zen 3
 (Ryzen 9 5950X) during non-fatal MCA polling
From: "mkdugi@gmail.com" <mkdugi@gmail.com>
To: Jan Beulich <jbeulich@suse.com>
Cc: xen-devel@lists.xenproject.org
Date: Thu, 10 Dec 2026 09:55:39 +0100
In-Reply-To: <110998ae-4f74-424b-9eb5-cb31e0c3276f@suse.com>
References: <5d71cf7a46db8c567566719e367d051a2feef42c.camel@gmail.com>
	 <110998ae-4f74-424b-9eb5-cb31e0c3276f@suse.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-9 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-purgate-ID: tlsNG-ef75cf/1796892943-350CDAE4-6CD18228/0/0
X-purgate-type: clean
X-purgate-size: 631
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

W=C2=A0dniu czw, 10.12.2026 o=C2=A0godzinie 09=E2=88=B614=E2=80=89+0100, u=
=C5=BCytkownik Jan Beulich
napisa=C5=82:
> On 10.12.2026 08:49, mkdugi@gmail.com=C2=A0wrote:
> > I am seeing repeated host panics on an AMD Ryzen 9 5950X host. The
> > panic is triggered by the BUG() in mc_ec2type()
> > (xen/arch/x86/cpu/mcheck/mce_amd.c)
> > while the periodic non-fatal MCA poll (amd_nonfatal.c,
> > mce_amd_checkregs) finds an uncorrected error in one of the MCA
> > banks.
>=20
> Right - see the thread rooted at
> https://lists.xen.org/archives/html/xen-devel/2026-10/msg01346.html.
>=20
> Jan

Thank You!

Marian

