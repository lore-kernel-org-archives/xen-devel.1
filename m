Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 078B0606A31A
	for <xen-devel@archiver.kernel.org>; Sat, 12 Dec 2026 21:12:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=MkLsTNqT
Received: from list by lists.xenproject.org with outflank-mailman.1527267.1711980 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xcUNr-0003ow-F0; Sat, 12 Dec 2026 21:11:59 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1527267.1711980; Sat, 12 Dec 2026 21:11:59 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xcUNr-0003op-Bl; Sat, 12 Dec 2026 21:11:59 +0000
Received: by outflank-mailman (input) for mailman id 1527267;
 Sat, 12 Dec 2026 21:11:57 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <uugzozefng@proton.me>) id 1xcUNp-0003oj-PP
 for xen-devel@lists.xenproject.org; Sat, 12 Dec 2026 21:11:57 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xcUNp-009kwl-6S
 for xen-devel@lists.xenproject.org; Sat, 12 Dec 2026 22:11:57 +0100
Received: from [10.42.69.5] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <uugzozefng@proton.me>)
 id 6b1db76b-8faa-0a2a0a5109dd-0a2a4505d9b8-40
 for <xen-devel@lists.xenproject.org>; Sat, 12 Dec 2026 22:11:57 +0100
Received: from [185.70.43.25] (helo=mail-4325.protonmail.ch)
 by tlsNG-c201ff.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <uugzozefng@proton.me>)
 id 6b1db89c-4cb1-0a2a45050019-b9462b19b117-3
 for <xen-devel@lists.xenproject.org>; Sat, 12 Dec 2026 22:11:57 +0100
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=protonmail2 header.d=proton.me header.i="@proton.me" header.h="Date:To:From:Cc:Subject:Message-ID:Feedback-ID"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1797109915; x=1797369115;
	bh=CBwIplgiTwrJWDhf9UrcFCCQmhej8tF7gAhH/ejYf9s=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=MkLsTNqTEV8NR8Bk7Av4+A+N0NaILdAK1dhDAeML4L55JLPJ7J4nzJme8p9b1EcfX
	 T9ieiHcNlRf6luPmTBIIvKz1b6NBbKQ7R1KV2xdRZZkRcgluZFJpNCelEj32iQU21K
	 dEuvuMfz66lfNdqzxLZevzeALVZk1nImS6VwvlAaWHv19ZaxXxQUPxHzLNNoH6sT4N
	 I9BDV8MvCz3Qg+HF5768z/NvtI8XyYJn2DdnRm1P0lKFd/ZBRuCL75FabLBXxf28sC
	 zn/09WekomkiH9zr1jvkjcXfxtVn10r0h8sDx5Y7+0hiWTw+BbGBjx2trsnOD9d+2Z
	 QUAJ4QBRtcsfQ==
Date: Sat, 12 Dec 2026 21:11:50 +0000
To: Wei Liu <wei.liu@kernel.org>, Paul Durrant <paul@xen.org>, Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
From: faycalbaklouti <uugzozefng@proton.me>
Cc: security@xenproject.org, Juergen Gross <jgross@suse.com>, xen-devel@lists.xenproject.org, netdev@vger.kernel.org
Subject: [RFC PATCH net] xen-netback: check the control ring producer index
Message-ID: <179710989817.3733247.18008165618947494723@proton.me>
Feedback-ID: 238960084:user:proton
X-Pm-Message-ID: 11ce1a6d70a56a76a25829d4915847054e17b160
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-purgate-ID: tlsNG-c201ff/1797109917-738BE2A1-BE1767B7/0/0
X-purgate-type: clean
X-purgate-size: 4723
X-Spam-Status: No, score=-21.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

xenvif_ctrl_action() takes req_prod from the shared control ring and
handles requests until req_cons reaches it. Unlike the TX ring,
nothing checks that req_prod is within one ring size of the responses
already produced. With a single event, a frontend can set req_prod
billions of requests ahead and keep the backend's control interrupt
thread busy handling bogus requests until it gets there.

Reject such a producer index with RING_REQUEST_PROD_OVERFLOW() and do
not send the late EOI, so the control event channel of that frontend
stays masked until it reconnects.

Fixes: 4e15ee2cb46f ("xen-netback: add control ring boilerplate")
---
No Signed-off-by: I post under a pseudonym, and the DCO asks for a known
identity. If the change looks right, could a maintainer take it over and
sign it off under their own name? The patch was written with AI
assistance.

security@xenproject.org is in Cc because an unprivileged frontend
guest can make the backend domain burn CPU this way. The report is
public; there is no embargo.

Tested on Qubes OS 4.3.2 (Xen 4.19.6, bare metal) with xen-netback in a
PVH network guest (2 vCPUs) and a frontend guest, both on the same
kernel. Linux xen-netfront has no control ring, so a test module in the
frontend guest set one up (ctrl-ring-ref, event-channel-ctrl) and the
vif was reconnected. One valid SET_HASH_ALGORITHM request got status 0
on both kernels. Then the module set req_prod to req_cons + N and sent
one event:

  kernel        N           requests handled  ctrl irq thread CPU
  c7e6e95444f8  100000000   100000000         under 1 s
  c7e6e95444f8  4294000000  4294000000        26.3 s (29 s wall)
  + this patch  either      0                 0

The control irq thread runs at SCHED_FIFO priority 50. With the patch:

  vif vif-1939-0 vif1939.0: Impossible number of control requests: req_prod=
 4294000001, req_cons 1

Pings through the backend kept working during the 26 s loop (slowest
reply 1.3 ms) and after the rejection on both kernels, so this run
shows CPU time burnt in the backend, not a network outage. A frontend
can repeat it with every new event. A normal-use run (pings up to
8000 bytes, a 100 MiB download checked with sha256, both guests
restarted, vif unbind/bind) gave the same results with and without the
patch, with no BUG or WARNING lines. The patched test kernel also
carried a xen-netfront fix and five Xen driver fixes in other files.
Not tested: a real Windows frontend that uses the control ring after
the change, and reconnecting a frontend whose control event channel
was left masked. Commands, test modules and full logs:
https://github.com/faycalbaklouti/qubes-os-security-lab/blob/4fe0a3bc3df385=
6fb6c3dc7231a92c7d4e8aef1a/proofs/linux__xen-net__e2e-2026-12-12/xen-netbac=
k-1/README.md

The patch is against c7e6e95444f8 and applies as is to current net,
net-next and Linus' master.

 drivers/net/xen-netback/netback.c | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/drivers/net/xen-netback/netback.c b/drivers/net/xen-netback/ne=
tback.c
index 380245f3ef79..a141aa2937d5 100644
--- a/drivers/net/xen-netback/netback.c
+++ b/drivers/net/xen-netback/netback.c
@@ -1701,7 +1701,7 @@ static void process_ctrl_request(struct xenvif *vif,
 =09push_ctrl_response(vif);
 }
=20
-static void xenvif_ctrl_action(struct xenvif *vif)
+static int xenvif_ctrl_action(struct xenvif *vif)
 {
 =09for (;;) {
 =09=09RING_IDX req_prod, req_cons;
@@ -1715,6 +1715,13 @@ static void xenvif_ctrl_action(struct xenvif *vif)
 =09=09if (req_cons =3D=3D req_prod)
 =09=09=09break;
=20
+=09=09if (RING_REQUEST_PROD_OVERFLOW(&vif->ctrl, req_prod)) {
+=09=09=09netdev_err(vif->dev,
+=09=09=09=09   "Impossible number of control requests: req_prod %u, req_co=
ns %u\n",
+=09=09=09=09   req_prod, req_cons);
+=09=09=09return -EINVAL;
+=09=09}
+
 =09=09while (req_cons !=3D req_prod) {
 =09=09=09struct xen_netif_ctrl_request req;
=20
@@ -1727,6 +1734,8 @@ static void xenvif_ctrl_action(struct xenvif *vif)
 =09=09vif->ctrl.req_cons =3D req_cons;
 =09=09vif->ctrl.sring->req_event =3D req_cons + 1;
 =09}
+
+=09return 0;
 }
=20
 static bool xenvif_ctrl_work_todo(struct xenvif *vif)
@@ -1743,7 +1752,9 @@ irqreturn_t xenvif_ctrl_irq_fn(int irq, void *data)
 =09unsigned int eoi_flag =3D XEN_EOI_FLAG_SPURIOUS;
=20
 =09while (xenvif_ctrl_work_todo(vif)) {
-=09=09xenvif_ctrl_action(vif);
+=09=09/* No EOI for a broken frontend: its event channel stays masked. */
+=09=09if (xenvif_ctrl_action(vif))
+=09=09=09return IRQ_HANDLED;
 =09=09eoi_flag =3D 0;
 =09}
=20

base-commit: c7e6e95444f8ce006354c276220cbcf1948d086a


