Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47E6C606A31D
	for <xen-devel@archiver.kernel.org>; Wed,  9 Dec 2026 05:25:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PuuRxgWv
Received: from list by lists.xenproject.org with outflank-mailman.1518873.1707472 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbAAn-000526-1F; Wed, 09 Dec 2026 05:25:01 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1518873.1707472; Wed, 09 Dec 2026 05:25:01 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbAAm-00051x-Tn; Wed, 09 Dec 2026 05:25:00 +0000
Received: by outflank-mailman (input) for mailman id 1518873;
 Wed, 09 Dec 2026 03:58:12 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <magnus.sandin@gmail.com>) id 1xb8om-0001RD-DN
 for xen-devel@lists.xenproject.org; Wed, 09 Dec 2026 03:58:12 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xb8oj-00E0F2-9W
 for xen-devel@lists.xenproject.org; Wed, 09 Dec 2026 04:58:09 +0100
Received: from [10.42.69.12] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <magnus.sandin@gmail.com>)
 id 6b18d177-e002-0a2a0a5209dd-0a2a450ca12a-44
 for <xen-devel@lists.xenproject.org>; Wed, 09 Dec 2026 04:58:09 +0100
Received: from [209.85.222.54] (helo=mail-ua1-f54.google.com)
 by tlsNG-d25034.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <magnus.sandin@gmail.com>)
 id 6b18d1d0-f479-0a2a450c0019-d155de36e50f-3
 for <xen-devel@lists.xenproject.org>; Wed, 09 Dec 2026 04:58:08 +0100
Received: by mail-ua1-f54.google.com with SMTP id
 a1e0cc1a2514c-9a0f2916d29so134714241.1
 for <xen-devel@lists.xenproject.org>; Tue, 08 Dec 2026 19:58:08 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=20260707 header.d=gmail.com header.i="@gmail.com" header.h="Content-Type:Cc:To:Subject:Message-ID:Date:From:MIME-Version"
ARC-Seal: i=1; a=rsa-sha256; t=1796788687; cv=none;
        d=google.com; s=arc-20260327;
        b=pAa/79bYgac+1cZL8xLoby9JJDJqRtRcYJPHqNgEYKZTi0hFS2GZzylcGn/Kdf0LXE
         xAHYTKfO2X8FkIDKyM2orkxAd5jOVHYhT9ApwuYVV/7AalsCsqwAeV4JFo+gFxkBNT0H
         EaIgG4TMNzELPeB0PmtEV8QWvw9qPH/NsDgMsxenXFEsZuH7JN8N/TnwOuEz6BI5MUTM
         ErWQDBazduTCeu8qTykdkEaKG7cYsr9Vttn0XRsZDLXFx9uSy6mkm/ygzqz11DO3wk5O
         3o/+wdeh+uG8ERoFnzp8fnIkyN9scl5oGBXRF+SmbY//drAe9SWRpVOnFI/iFVjEh6WN
         Kzbw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=w0cYQDe2fzvXiAkA4bgZcU9aHl7GtaF3V/8kZturA+g=;
        fh=hCWCT35+O/jMcbnBQtSz3dZUp44nEhH9wV/2mHPBsog=;
        b=nSnNeMNXwzkhEq7+jMcB7bVuJ/RDL6aAmP0fpNPxCLo1N1AfzWH3fQuepfeuc8sZ1i
         n28dDEJVbAE2uehJSEkj8jmwXC8qP6FyxneEsQh5KshsZr0Yjya+apwaJEnIxl+B21V5
         LPZ32+RLk8xXCdL4clWy0oEyp11z97qHoHIaqPzek/vtNLPpak0gnMRxEAUlxeyjZXnt
         RdV9si5tp0mef1hw7HliPCZ900EGjuY/q+Bk390ZMD53YizedbzJ9NwW+cNDKE5dj0jM
         q388sGERL1mlzyvvyYJ6uJKzYtBG4x2pI4QqH562XB+lBypBQHTgVS91Fecj4yaaslVo
         AMyQ==;
        darn=lists.xenproject.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796788687; x=1797393487; darn=lists.xenproject.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=w0cYQDe2fzvXiAkA4bgZcU9aHl7GtaF3V/8kZturA+g=;
        b=PuuRxgWvvsWjUhF2cQZJzhdBjybSQcGLC4vS0cfSiYAmZ2Y9D2AyOJjLHY5f/FbrAV
         OSonpfsZqCdhX1BekwqpIhggNORGhH5McKm/OYqEa8QiJK6mQXqHNTp5bDU+LH/p07hx
         OvTqHgLeKhzQP1Bk7hO2m6FNVdoRXqCGHCVdJal3vuc8f6R9G+wHjw4bVm/g7yh0w00p
         vtyfel66gp2RpgD8j4ZKQTzWrI/jrGn0JRlc1mh8vu2/WqvlUp5MAY5WVp+aTOiiIO/E
         EdI4wlK58wKFKpLrnmYA1iLEFFx66Bz7vSNi4KKDIWDUjTqRAZ252m8efFImVH/iX+Gz
         e8rQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796788687; x=1797393487;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=w0cYQDe2fzvXiAkA4bgZcU9aHl7GtaF3V/8kZturA+g=;
        b=eP8gBpTxMi1+/Du977w9DIohh7IsLZgCpvc6HHLl75CkSUvsv9xxqD+sr54siy1ky5
         dDrZxoYvU6ukcf1/wLtmYhP04udf0Zos+lnd4Q9ThtMaDuA1SSv+kyd0yrj+kwOR64GV
         8juqm5EczRvm2X6yqg/UU0xs91CxAXhFXtwFfhCo/aEfQJcByTr9Jk6sPKxigTma4zAu
         TEGXXOC7fvV9SZV9t5Q/yEoqHeI6rV7C2p3xESKv/kMozth7uEAkWde/CfkGhZfGywNR
         v/DeH/nn1KbIrM8IxxsqZ/+1V0zU9JK/4DFc7aWG8h4ut1omQoRkVLuCSEVMNhjDzLQ4
         SoDg==
X-Gm-Message-State: AB4q+uHIadw7inHvWe6vwI0AP1/yI82J3yUxNBqpNab+eZG5Qpqo66n8
	FgXrtLlE/9lkcqjXgd9LaCoAvwP2nZH2rHO7lmhBsWmgZGzzLcFdIbNXmpvLLr7jtnhhaqe7H5H
	pHcwZ7opyoMhGGpTPzEfmnv52nwtxK2pqxTzCayV/dQ==
X-Gm-Gg: AZFdTZfHbnB4X3z11FW1tU8sNw1noTKZDQ67NVZQDd/DPy5VB5XJz0uK45nCfU6qTi5
	emeoyxeIDhUhZTRWzmz0A186oAyiiAK9ozkueXrK7E2LbzEhJQqy1Kcf73hdPBa6Mec7qsL1OtA
	OhNgHg9uClaKL5Zeip8VirqyzKjjir7c+hckMy5XuREOkuwvj8JLZ0KABZjG+e0ViKAXZqp6I4s
	2g5qhx88oV4cfOrbcn0FB2eNTX97kZ0lxoafkS+5ifbRpl07mJhqw88gEC4AThPzdVqP2gAAzWR
	lmANmpYcYqmhDjKqDqHbA08XjBqGj5uzIe68393iquDIff0uQhUCCBUm0x8qyU09/5rkBcUtboZ
	tiWuyE156ok4XILc+yS5IlUWEYtspWyXhnl41
X-Received: by 2002:a05:6102:6042:b0:7cc:2cef:b341 with SMTP id
 ada2fe7eead31-7db48ae3101mr514798137.4.1796788687316; Tue, 08 Dec 2026
 19:58:07 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Magnus Sandin <magnus.sandin@gmail.com>
Date: Wed, 9 Dec 2026 10:57:56 +0700
X-Gm-Features: Aa3M54qhDRLizvQTCDpIPAr6okFYgFHWnkP9UiTjdGFaehY1nPC9Qid4sbEG5v0
Message-ID: <CAP1LPR6VwGfpbbd72FFG2k8p5zxGJXQNMGt2TR-GBfaa9QEr0Q@mail.gmail.com>
Subject: xen/xenbus: PV frontend lost at boot by a false "state reset
 occurred" (pcifront)
To: xen-devel@lists.xenproject.org
Cc: jgross@suse.com, marmarek@invisiblethingslab.com
Content-Type: multipart/alternative; boundary="00000000000071ae1706622b778c"
X-purgate-ID: tlsNG-d25034/1796788689-51339A5B-739421E7/0/0
X-purgate-type: clean
X-purgate-size: 8916
X-Spam-Status: No, score=0.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--00000000000071ae1706622b778c
Content-Type: text/plain; charset="UTF-8"

Hello,

a PV domU with a PCI device passed through (xen-pciback in dom0,
xen-pcifront in the guest) loses the device at some boots. The guest
logs:

  pcifront pci-0: xenbus: state reset occurred (xenstore state 1, local
state 3, xenstore backend 0, local backend 0), reconnecting
  pcifront pci-0: 22 freeing event channel 17

After that the guest has no PCI device (lspci is empty) and pcifront
is not probed again. "xl pci-list" in dom0 still lists the device. The
same guest with the same config boots fine at other times.

Setup:

- dom0: Alpine Linux 3.25, Xen 4.22.1, kernel 7.3.8-0-lts
- guest: PV, Alpine Linux 3.25, kernels 7.3.7-1-lts and 7.3.8-0-lts,
  used as a network driver domain
- pci = [ '06:00.0,permissive=1' ]  (Intel I225-V)
- The message has the format of b143433180ad ("xen/xenbus: log more
  information when device state got reset"). That commit and
  c76cbf348c7 from the same series are both in v7.3.

What I think happens:

This is from reading the code at v7.4-rc6, not from a test.
xenbus_probe.c and xenbus_client.c are identical in v7.3. No reset by
the tools is involved. It looks like a race between the driver's probe
and xenwatch, which has been there since e2dcf9065536 ("xen/xenbus:
better handle backend crash", v7.0):

1. pcifront_publish_info() commits its transaction (pci-op-ref,
   event-channel, magic) under device/pci/0. That fires the frontend
   watch on "device", and xenwatch calls xenbus_dev_changed().

2. xenbus_dev_changed() reads the state from xenstore which is still 1.

3. It then reads backend-id (xenbus_read_unsigned(), one more
   xenstore round trip).

4. Meanwhile the probing thread runs
   xenbus_switch_state(XenbusStateInitialised):
   __xenbus_switch_state() commits state 3 and after that sets
   dev->state = 3.

5. xenwatch now evaluates

       state == XenbusStateInitialising &&
       (state != dev->state || ...)

   with state = 1 from step 2 and dev->state = 3 from step 4. It
   prints "state reset occurred", sets dev->vanished and calls
   device_unregister().

6. xenbus_probe_node() reads the state again, finds 3 and returns
   ("Device is not new, so ignore it"). With vanished set nothing
   writes the state any more, so the frontend stays at 3 in xenstore
   and the device never comes back.

The values in the message fit this: xenstore state 1, local state 3,
and both backend ids equal, so it is not the otherend_id case that
c76cbf348c7 fixed.

talk_to_blkback() in blkfront has the same order (transaction, then
xenbus_switch_state(XenbusStateInitialised)), so I don't think this
is specific to pcifront. However, I have only seen it there.

The same two lines, with no PCI device afterwards, are in Marek's mail
to xen-devel of 4 May 2026, the cover letter of "[PATCH v4 00/13]
Changes for several CI improvements" (test
kbl-pci-pv-x86_64-gcc-debug on linux-next 20260504).

An idea, untested:

Read dev->state before the state from xenstore in
xenbus_dev_changed(). dev->state only changes after the commit, so a
local state other than Initialising together with a later xenstore
state Initialising would then mean a real reset. I may be missing
cases, for example a frontend that switches back to Initialising
itself (netfront).

A side note:

"22 freeing event channel 17" looks like a double close in
free_pdev(): unbind_from_irqhandler() closes the event channel, and
xenbus_free_evtchn() on the same port then returns -EINVAL.

My workaround for now:

In dom0, with the guest running:

  xl pci-detach GUEST 06:00.0     (fails: "Backend ... not ready")
  xenstore-rm /local/domain/0/backend/pci/DOMID
  xenstore-rm /local/domain/DOMID/device/pci
  xl pci-attach GUEST '06:00.0,permissive=1'

The device then appears in the guest. Without the two xenstore-rm,
both the detach and the attach fail with "not ready".

Regards,
Magnus Sandin

--00000000000071ae1706622b778c
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Hello,<br><br>a PV domU with a PCI device passed through (=
xen-pciback in dom0,<br>xen-pcifront in the guest) loses the device at some=
 boots. The guest<br>logs:<br><br>=C2=A0 pcifront pci-0: xenbus: state rese=
t occurred (xenstore state 1, local state 3, xenstore backend 0, local back=
end 0), reconnecting<br>=C2=A0 pcifront pci-0: 22 freeing event channel 17<=
br><br>After that the guest has no PCI device (lspci is empty) and pcifront=
<br>is not probed again. &quot;xl pci-list&quot; in dom0 still lists the de=
vice. The<br>same guest with the same config boots fine at other times.<br>=
<br>Setup:<br><br>- dom0: Alpine Linux 3.25, Xen 4.22.1, kernel 7.3.8-0-lts=
<br>- guest: PV, Alpine Linux 3.25, kernels 7.3.7-1-lts and 7.3.8-0-lts,<br=
>=C2=A0 used as a network driver domain<br>- pci =3D [ &#39;06:00.0,permiss=
ive=3D1&#39; ] =C2=A0(Intel I225-V)<br>- The message has the format of b143=
433180ad (&quot;xen/xenbus: log more<br>=C2=A0 information when device stat=
e got reset&quot;). That commit and<br>=C2=A0 c76cbf348c7 from the same ser=
ies are both in v7.3.<br><br>What I think happens:<br><br>This is from read=
ing the code at v7.4-rc6, not from a test.<br>xenbus_probe.c and xenbus_cli=
ent.c are identical in v7.3. No reset by<br>the tools is involved. It looks=
 like a race between the driver&#39;s probe<br>and xenwatch, which has been=
 there since e2dcf9065536 (&quot;xen/xenbus:<br>better handle backend crash=
&quot;, v7.0):<br><br>1. pcifront_publish_info() commits its transaction (p=
ci-op-ref,<br>=C2=A0 =C2=A0event-channel, magic) under device/pci/0. That f=
ires the frontend<br>=C2=A0 =C2=A0watch on &quot;device&quot;, and xenwatch=
 calls xenbus_dev_changed().<br><br>2. xenbus_dev_changed() reads the state=
 from xenstore which is still 1.<br><br>3. It then reads backend-id (xenbus=
_read_unsigned(), one more<br>=C2=A0 =C2=A0xenstore round trip).<br><br>4. =
Meanwhile the probing thread runs<br>=C2=A0 =C2=A0xenbus_switch_state(Xenbu=
sStateInitialised):<br>=C2=A0 =C2=A0__xenbus_switch_state() commits state 3=
 and after that sets<br>=C2=A0 =C2=A0dev-&gt;state =3D 3.<br><br>5. xenwatc=
h now evaluates<br><br>=C2=A0 =C2=A0 =C2=A0 =C2=A0state =3D=3D XenbusStateI=
nitialising &amp;&amp;<br>=C2=A0 =C2=A0 =C2=A0 =C2=A0(state !=3D dev-&gt;st=
ate || ...)<br><br>=C2=A0 =C2=A0with state =3D 1 from step 2 and dev-&gt;st=
ate =3D 3 from step 4. It<br>=C2=A0 =C2=A0prints &quot;state reset occurred=
&quot;, sets dev-&gt;vanished and calls<br>=C2=A0 =C2=A0device_unregister()=
.<br><br>6. xenbus_probe_node() reads the state again, finds 3 and returns<=
br>=C2=A0 =C2=A0(&quot;Device is not new, so ignore it&quot;). With vanishe=
d set nothing<br>=C2=A0 =C2=A0writes the state any more, so the frontend st=
ays at 3 in xenstore<br>=C2=A0 =C2=A0and the device never comes back.<br><b=
r>The values in the message fit this: xenstore state 1, local state 3,<br>a=
nd both backend ids equal, so it is not the otherend_id case that<br>c76cbf=
348c7 fixed.<br><br>talk_to_blkback() in blkfront has the same order (trans=
action, then<br>xenbus_switch_state(XenbusStateInitialised)), so I don&#39;=
t think this<br>is specific to pcifront. However, I have only seen it there=
.<br><br>The same two lines, with no PCI device afterwards, are in Marek&#3=
9;s mail<br>to xen-devel of 4 May 2026, the cover letter of &quot;[PATCH v4=
 00/13]<br>Changes for several CI improvements&quot; (test<br>kbl-pci-pv-x8=
6_64-gcc-debug on linux-next 20260504).<br><br>An idea, untested:<br><br>Re=
ad dev-&gt;state before the state from xenstore in<br>xenbus_dev_changed().=
 dev-&gt;state only changes after the commit, so a<br>local state other tha=
n Initialising together with a later xenstore<br>state Initialising would t=
hen mean a real reset. I may be missing<br>cases, for example a frontend th=
at switches back to Initialising<br>itself (netfront).<br><br>A side note:<=
br><br>&quot;22 freeing event channel 17&quot; looks like a double close in=
<br>free_pdev(): unbind_from_irqhandler() closes the event channel, and<br>=
xenbus_free_evtchn() on the same port then returns -EINVAL.<br><br>My worka=
round for now:<br><br>In dom0, with the guest running:<br><br>=C2=A0 xl pci=
-detach GUEST 06:00.0 =C2=A0 =C2=A0 (fails: &quot;Backend ... not ready&quo=
t;)<br>=C2=A0 xenstore-rm /local/domain/0/backend/pci/DOMID<br>=C2=A0 xenst=
ore-rm /local/domain/DOMID/device/pci<br>=C2=A0 xl pci-attach GUEST &#39;06=
:00.0,permissive=3D1&#39;<br><br>The device then appears in the guest. With=
out the two xenstore-rm,<br>both the detach and the attach fail with &quot;=
not ready&quot;.<br><br>Regards,<br>Magnus Sandin</div>

--00000000000071ae1706622b778c--

