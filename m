Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08DCB606A31A
	for <xen-devel@archiver.kernel.org>; Sun, 27 Dec 2026 13:07:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=karunya.edu.in header.i=@karunya.edu.in header.a=rsa-sha256 header.s=google header.b=UKbiNEhn
Received: from list by lists.xenproject.org with outflank-mailman.1550049.1723137 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xhnxb-0002Kj-Mz; Sun, 27 Dec 2026 13:06:51 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1550049.1723137; Sun, 27 Dec 2026 13:06:51 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xhnxb-0002Kb-JH; Sun, 27 Dec 2026 13:06:51 +0000
Received: by outflank-mailman (input) for mailman id 1550049;
 Fri, 25 Dec 2026 17:09:41 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jayeshv@karunya.edu.in>) id 1xh8nV-00053s-EF
 for xen-devel@lists.xenproject.org; Fri, 25 Dec 2026 17:09:41 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xh8nU-0010Se-MY
 for xen-devel@lists.xenproject.org; Fri, 25 Dec 2026 18:09:40 +0100
Received: from [10.42.69.4] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jayeshv@karunya.edu.in>)
 id 6b2ea2f3-2eae-0a2a0a5409dd-0a2a4504de92-42
 for <xen-devel@lists.xenproject.org>; Fri, 25 Dec 2026 18:09:40 +0100
Received: from [209.85.210.54] (helo=mail-ot1-f54.google.com)
 by tlsNG-ebf023.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jayeshv@karunya.edu.in>)
 id 6b2ea353-b57f-0a2a45040019-d155d236e8f2-3
 for <xen-devel@lists.xenproject.org>; Fri, 25 Dec 2026 18:09:40 +0100
Received: by mail-ot1-f54.google.com with SMTP id
 46e09a7af769-86667bee4d4so2091183a34.2
 for <xen-devel@lists.xenproject.org>; Fri, 25 Dec 2026 09:09:40 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=google header.d=karunya.edu.in header.i="@karunya.edu.in" header.h="Content-Type:Cc:To:Subject:Message-ID:Date:From:MIME-Version"
ARC-Seal: i=1; a=rsa-sha256; t=1798218579; cv=none;
        d=google.com; s=arc-20260327;
        b=P+gL73DJ2ASPfoz/6F7GjQWFTB1EyP/a7YDfAGS2r+dqYL9g5RKZ2/MhsAmo8v3vXx
         oHEv83jMJsvdMQJghzUULldYfEtEfmycNM4y2HHlrGm4CoVEi9MrskGb6ejf21m2a+I7
         zL1n40iFe5aKxQ8fHnTIMd0bPKJN9bp+1jBrj7u6bR7xisUjcIJBKVMI5yjFpx/iSiB/
         qvbc6DzVpsTZPB+I4wYrrNiUGJ1uRliiPxTEi5Zr1OFNpUGUTKs5J9BrPDEvGnJqWpGX
         DauuXCZr1RWCV669WogGblEah/moSQV5sL5MnAQRyr2PBdS4ML1KiBfnojmj7nZVyE8M
         IEPw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=5ABN1gHd0zGtIqNzsV9KSSO/l6Y8GDcNEoLBiSEXUcM=;
        fh=r1zvbekKjPd6doWufh4O7h9WzyOTH97Dpv1xL4K6cB0=;
        b=BXLwTSMw6rU8earZiBp/nQdKmmsRSveEWdkOrRkTZcLBx/YeLxTI+3padfFnvOXdXo
         HPSXlCRvMc0IAn4SDYDQ6pipT3hHHiKdpxRmioVpLiOmXJt660N/qzInxr6uy4xryWXv
         uATH/DtC+ZyTQtI3iDGAm0qqiGfgI8L6IRcRBhr7n7oONru7R2Hr8kE4KAFQIwyUmVxP
         pN7aQAzrACDUvLRkmz20r1V3uJxNN4Iy1arjqKW6IW6szkUljNwFgPI293Hn8pOV/oZT
         GC1xnxx4rbzXd55yMQ17bfh2GBZIKYgzCTg65V/kS/2hCHDkPWA27YqmazONHCop2PpP
         mS7A==;
        darn=lists.xenproject.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=karunya.edu.in; s=google; t=1798218579; x=1798823379; darn=lists.xenproject.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5ABN1gHd0zGtIqNzsV9KSSO/l6Y8GDcNEoLBiSEXUcM=;
        b=UKbiNEhnXxy8plIPqp51NLYg8XESEtSFhaCHdoMXFjVA4WO21VnVfD4DBwAMpv/AtC
         XdHop5hZYR2FtbC0opdnn/PxbDpb/4ty3L7kUlIu6uPnCJJ6brmzocx9EV9A7udVMP6W
         QkLsdps5dO4uaWQEKJPhvWFuNLPL0ftm0jdQU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798218579; x=1798823379;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=5ABN1gHd0zGtIqNzsV9KSSO/l6Y8GDcNEoLBiSEXUcM=;
        b=hor0dQOQSt1lsV8hLN6eh4PrDK7AbKJ2jGMz99uCBH273OQ68ZVyD9et++Xz+s0wgQ
         PDEVIorMGotdclG1+iuiti0H0nE9FdFBH19d5dxBElkDqf+cAlZahcj7ttIALHGLDqOM
         4pnU0kWSMSXVtt7ZSneALn0QnkaqcDapPozMeg7Pluz6WYBLkUabJOfrQu/ISwZnTGcA
         1ktb0OV6t3403WtdmBYp5FKesHpasfkB1/Png5zn02g0X0IHcM1koLZBRAyZOB2dz/aO
         hK/8reEqa3P/AtGiaAHo/i8Zscwc+a7KqgbKQpSbcxrOnrXMMFvGWzAzglpx6sZQnlkg
         /8XQ==
X-Gm-Message-State: AB4q+uGElu3/qajHwdGNO19x5VvooDAcDiQRbiJNhvLHpBkv/DrzUzDV
	KgiQ3BComahZMv497BNgDow+MWb2gHMjqln5rVO31gGVXuR9GWXM0GNR6fD0wcymZhRsTp5HXu0
	YJs8cNPifziDz/svSwXqmyezt19u7szNvt/HDTNFFl7L+UmYNYG+mv/dBwXE=
X-Gm-Gg: AZFdTZd3zJZzBMX8NPMoGVS7h7FfFn0re4FDdFnvutAvF/P23I9rfbZCF4eTzV5YcR8
	Y/nDORlEX9Ym1D37QvYzvNX/yjVCXArWsb4ZO4ursHO8et93mpbrg2kZIxHfibBXlXw5sBpTV9m
	dQmg9iaDqTB2UzF2UBayfj3Nk5FoO9E189UZORJgejyT0KDYiGUbBDzGLdrVuH9B1XSkTn4a+Tm
	cPL5zfcRPYPnxuFi/sKg1b6n8P5PdHYbjLPC7SkYOC5o79fWFvWX3Woy3OLOfjR/82nArCphRht
	HzKFIj28NyK+k9ELbqD/cDt14WCQzROlEaBmp/vUoTHUFbSRAQaEYsi9NCwfzd1C/KQU1j2/DRT
	c4o56xLcvMiXHjquy1ST5GMAXSryOL9koeZ4bMQJFQIEXgUejL9EMrxKKK9KFlcZazxdtC7ixX6
	8Izp76ZV06EFgeBA==
X-Received: by 2002:a05:6808:1b12:b0:4b9:e65b:8c2c with SMTP id
 5614622812f47-5899dcc8e39mr11614519b6e.26.1798218578286; Fri, 25 Dec 2026
 09:09:38 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: JAYESH V URK24CO2018 <jayeshv@karunya.edu.in>
Date: Fri, 25 Dec 2026 22:39:27 +0530
X-Gm-Features: Aa3M54oXYDSgrN8bdPaAknM3rllbiJsNyxt3xFQcA3dJ07i35piSqGk1579Z7XM
Message-ID: <CAN2dBo31KDQrwi8rFfQQg7TxjKeposTAjD8pNi0Hvr9MX4nsAA@mail.gmail.com>
Subject: [PATCH] x86/passthrough: validate PCI device and INTx bounds in pt_irq_{create,destroy}_bind
To: xen-devel@lists.xenproject.org
Cc: jan@xenproject.org, roger.pau@amd.com
Content-Type: multipart/alternative; boundary="000000000000966d0e06637863a2"
X-purgate-ID: tlsNG-ebf023/1798218580-51ED6B50-7B0310C3/0/0
X-purgate-type: clean
X-purgate-size: 5877
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--000000000000966d0e06637863a2
Content-Type: text/plain; charset="UTF-8"

pt_irq_create_bind() and pt_irq_destroy_bind() previously accepted
device >= 32 or intx >= 4 on PT_IRQ_TYPE_PCI / PT_IRQ_TYPE_MSI_TRANSLATE
binds when hvm_irq_dpci is set. While hvm_pci_intx_gsi() and
hvm_pci_intx_link() mask their outputs, __hvm_pci_intx_{assert,deassert}()
only guard the pci_intx.i bitmap access with an ASSERT, leaving release
builds exposed to out-of-bounds bit operations.

Reject out-of-range device/intx values with -EINVAL before allocating or
indexing state on both bind and unbind paths.

Signed-off-by: jayesh v <jayeshv@karunya.edu.in>
---
 xen/drivers/passthrough/x86/hvm.c | 19 +++++++++++++++++--
 1 file changed, 17 insertions(+), 2 deletions(-)

diff --git a/xen/drivers/passthrough/x86/hvm.c
b/xen/drivers/passthrough/x86/hvm.c
index 21a04f4d4b..bc0f2a0efd 100644
--- a/xen/drivers/passthrough/x86/hvm.c
+++ b/xen/drivers/passthrough/x86/hvm.c
@@ -436,6 +436,13 @@ int pt_irq_create_bind(
         {
             unsigned int link;

+            if ( pt_irq_bind->u.pci.device >= 32 ||
+                 pt_irq_bind->u.pci.intx >= 4 )
+            {
+                write_unlock(&d->event_lock);
+                return -EINVAL;
+            }
+
             digl = xmalloc(struct dev_intx_gsi_link);
             girq = xmalloc(struct hvm_girq_dpci_mapping);

@@ -644,11 +651,19 @@ int pt_irq_destroy_bind(
         unsigned int bus = pt_irq_bind->u.pci.bus;
         unsigned int device = pt_irq_bind->u.pci.device;
         unsigned int intx = pt_irq_bind->u.pci.intx;
-        unsigned int guest_gsi = hvm_pci_intx_gsi(device, intx);
-        unsigned int link = hvm_pci_intx_link(device, intx);
+        unsigned int guest_gsi, link;
         struct hvm_girq_dpci_mapping *girq;
         struct dev_intx_gsi_link *digl, *tmp;

+        if ( device >= 32 || intx >= 4 )
+        {
+            write_unlock(&d->event_lock);
+            return -EINVAL;
+        }
+
+        guest_gsi = hvm_pci_intx_gsi(device, intx);
+        link = hvm_pci_intx_link(device, intx);
+
         list_for_each_entry ( girq, &hvm_irq_dpci->girq[guest_gsi], list )
         {
             if ( girq->bus         == bus &&
--
2.43.0

--000000000000966d0e06637863a2
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">pt_irq_create_bind() and pt_irq_destroy_bind() previously =
accepted<br>device &gt;=3D 32 or intx &gt;=3D 4 on PT_IRQ_TYPE_PCI / PT_IRQ=
_TYPE_MSI_TRANSLATE<br>binds when hvm_irq_dpci is set. While hvm_pci_intx_g=
si() and<br>hvm_pci_intx_link() mask their outputs, __hvm_pci_intx_{assert,=
deassert}()<br>only guard the pci_intx.i bitmap access with an ASSERT, leav=
ing release<br>builds exposed to out-of-bounds bit operations.<br><br>Rejec=
t out-of-range device/intx values with -EINVAL before allocating or<br>inde=
xing state on both bind and unbind paths.<br><br>Signed-off-by: jayesh v &l=
t;<a href=3D"mailto:jayeshv@karunya.edu.in">jayeshv@karunya.edu.in</a>&gt;<=
br>---<br>=C2=A0xen/drivers/passthrough/x86/hvm.c | 19 +++++++++++++++++--<=
br>=C2=A01 file changed, 17 insertions(+), 2 deletions(-)<br><br>diff --git=
 a/xen/drivers/passthrough/x86/hvm.c b/xen/drivers/passthrough/x86/hvm.c<br=
>index 21a04f4d4b..bc0f2a0efd 100644<br>--- a/xen/drivers/passthrough/x86/h=
vm.c<br>+++ b/xen/drivers/passthrough/x86/hvm.c<br>@@ -436,6 +436,13 @@ int=
 pt_irq_create_bind(<br>=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>=C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0unsigned int link;<br><br>+ =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if ( pt_irq_bind-&gt;u.pci.device &gt;=3D=
 32 ||<br>+ =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 pt_irq_=
bind-&gt;u.pci.intx &gt;=3D 4 )<br>+ =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0{<br>+ =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0write_unlo=
ck(&amp;d-&gt;event_lock);<br>+ =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0return -EINVAL;<br>+ =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
}<br>+<br>=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0digl =3D xmalloc(=
struct dev_intx_gsi_link);<br>=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0girq =3D xmalloc(struct hvm_girq_dpci_mapping);<br><br>@@ -644,11 +651,1=
9 @@ int pt_irq_destroy_bind(<br>=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0unsigned=
 int bus =3D pt_irq_bind-&gt;u.pci.bus;<br>=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0unsigned int device =3D pt_irq_bind-&gt;u.pci.device;<br>=C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0unsigned int intx =3D pt_irq_bind-&gt;u.pci.intx;<br>- =
=C2=A0 =C2=A0 =C2=A0 =C2=A0unsigned int guest_gsi =3D hvm_pci_intx_gsi(devi=
ce, intx);<br>- =C2=A0 =C2=A0 =C2=A0 =C2=A0unsigned int link =3D hvm_pci_in=
tx_link(device, intx);<br>+ =C2=A0 =C2=A0 =C2=A0 =C2=A0unsigned int guest_g=
si, link;<br>=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0struct hvm_girq_dpci_mapping=
 *girq;<br>=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0struct dev_intx_gsi_link *digl=
, *tmp;<br><br>+ =C2=A0 =C2=A0 =C2=A0 =C2=A0if ( device &gt;=3D 32 || intx =
&gt;=3D 4 )<br>+ =C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>+ =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0write_unlock(&amp;d-&gt;event_lock);<br>+ =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0return -EINVAL;<br>+ =C2=A0 =C2=A0 =C2=A0 =C2=A0=
}<br>+<br>+ =C2=A0 =C2=A0 =C2=A0 =C2=A0guest_gsi =3D hvm_pci_intx_gsi(devic=
e, intx);<br>+ =C2=A0 =C2=A0 =C2=A0 =C2=A0link =3D hvm_pci_intx_link(device=
, intx);<br>+<br>=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0list_for_each_entry ( gi=
rq, &amp;hvm_irq_dpci-&gt;girq[guest_gsi], list )<br>=C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0{<br>=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if ( girq=
-&gt;bus =C2=A0 =C2=A0 =C2=A0 =C2=A0 =3D=3D bus &amp;&amp;<br>--<br>2.43.0<=
/div>

--000000000000966d0e06637863a2--

