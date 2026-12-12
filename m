Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0ABD0606A31A
	for <xen-devel@archiver.kernel.org>; Sat, 12 Dec 2026 21:13:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=NkaOQTfo
Received: from list by lists.xenproject.org with outflank-mailman.1527274.1711990 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xcUOr-0004Gf-NK; Sat, 12 Dec 2026 21:13:01 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1527274.1711990; Sat, 12 Dec 2026 21:13:01 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xcUOr-0004GY-Jm; Sat, 12 Dec 2026 21:13:01 +0000
Received: by outflank-mailman (input) for mailman id 1527274;
 Sat, 12 Dec 2026 21:13:00 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <uugzozefng@proton.me>) id 1xcUOq-0004GQ-6i
 for xen-devel@lists.xenproject.org; Sat, 12 Dec 2026 21:13:00 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xcUOp-00FUp8-K8
 for xen-devel@lists.xenproject.org; Sat, 12 Dec 2026 22:12:59 +0100
Received: from [10.42.69.10] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <uugzozefng@proton.me>)
 id 6b1db8b0-2eae-0a2a0a5409dd-0a2a450ac166-22
 for <xen-devel@lists.xenproject.org>; Sat, 12 Dec 2026 22:12:59 +0100
Received: from [79.135.106.102] (helo=mail-106102.protonmail.ch)
 by tlsNG-4011c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <uugzozefng@proton.me>)
 id 6b1db8db-f2d2-0a2a450a0019-4f876a6697d9-3
 for <xen-devel@lists.xenproject.org>; Sat, 12 Dec 2026 22:12:59 +0100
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
	s=protonmail2; t=1797109978; x=1797369178;
	bh=eUkCHzqeVnkcyhncqQ3x3Hl4l8ot7QLSXGl9Inn6PAg=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=NkaOQTfoZt/D2RI1gPfrPIzktj6TI/aHTQkhTppktBBu1Hsrd5lRQQb/M747PbHDb
	 fFH/6Jglv8ztSbd4ogA5SpcSAwFrPhcs+Pk24ZFU/oGE68zc/Wujgzr8poq6HyZBQG
	 xSizl6/gBIJtHm0L2qe3NMfuSm3hGSBgz6NafyVybxoUoUlHr+X3VhrL/agfuJ6QUK
	 iYSGKhjUx9mNTahH4Dv5w1rzVXJV6YeXfrrTsBlF9pm9t7NFriCys7eFAIi9ZfvvTU
	 2VDKqcd7SsBW2+pMv5tL4aUUpo6W9mo2/jKAMneHGu5k+9QeXLIGV2aoN1m3GdQ/9u
	 y7b8/vuwuAV7Q==
Date: Sat, 12 Dec 2026 21:12:53 +0000
To: Juergen Gross <jgross@suse.com>, Stefano Stabellini <sstabellini@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
From: faycalbaklouti <uugzozefng@proton.me>
Cc: security@xenproject.org, Oleksandr Tyshchenko <oleksandr_tyshchenko@epam.com>, Jan Beulich <jbeulich@suse.com>, xen-devel@lists.xenproject.org, netdev@vger.kernel.org
Subject: [RFC PATCH net] xen-netfront: do not read RX responses twice
Message-ID: <179710996930.3733725.12311529091625463099@proton.me>
Feedback-ID: 238960084:user:proton
X-Pm-Message-ID: 259797993fcfffb3ea5bfabfabe10b632b878b99
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-purgate-ID: tlsNG-4011c0/1797109979-512C8CFC-18F40AA8/0/0
X-purgate-type: clean
X-purgate-size: 4417
X-Spam-Status: No, score=-21.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

xennet_get_responses() copies each RX response from the shared ring
and checks that offset + status fits in the granted page. For every
slot after the first, xennet_fill_frags() then copies the response
from the ring again and builds the fragment from that second copy,
which was never checked.

A backend that changes the response between the two reads makes the
frontend build an skb fragment that runs past the end of the granted
RX page.

Record the checked offset and size in the slot's fragment in
xennet_get_responses() and use them in xennet_fill_frags().

Fixes: 8446066bf8c1 ("xen/netfront: read response from backend only once")
---
No Signed-off-by: I post under a pseudonym, and the DCO asks for a known
identity. If the change looks right, could a maintainer take it over and
sign it off under their own name? The patch was written with AI
assistance.

security@xenproject.org is in Cc because a backend domain (such as an
untrusted network VM) can make the frontend kernel build a fragment
past its granted page. The report is public; there is no embargo.

Tested on Qubes OS 4.3.2 (Xen 4.19.6, bare metal) with two PVH guests
on the same kernel: a backend guest running xen-netback and a frontend
guest that uses it as its network VM. A test module in the backend
guest played the compromised backend: right after xen-netback published
a multi-slot RX packet, it rewrote the continuation slot in the shared
ring to offset 4000, status 3000. A read-only kprobe on
gro_receive_skb() in the frontend checked every received fragment for
offset + size > PAGE_SIZE. Load: five rounds of 240 pings of 6000
bytes plus a 100 MiB HTTP download.

  kernel          slots rewritten  fragments checked  past the page
  c7e6e95444f8    11790            21319              27
  + this patch     9084            19994               0

Frontend on c7e6e95444f8:

  nf_rx_probe: OOB hit #1 frag[1/2] off=3D4000 size=3D3000 (off+size=3D7000=
 > PAGE_SIZE=3D4096) skb_len=3D7082 data_len=3D6840

A normal-use run (pings up to 8000 bytes, a 100 MiB download checked
with sha256, both guests restarted, vif unbind/bind) gave the same
results with and without the patch, with no BUG or WARNING lines. The
patched test kernel also carried a xen-netback fix and five Xen driver
fixes in other files. XDP was not enabled. What the kernel does with
the bytes past the page afterwards (a leak back to the backend, or a
write past the page) was not tested. Commands, test modules and
full logs:
https://github.com/faycalbaklouti/qubes-os-security-lab/blob/4fe0a3bc3df385=
6fb6c3dc7231a92c7d4e8aef1a/proofs/linux__xen-net__e2e-2026-12-12/xen-netfro=
nt-1/README.md

The patch is against c7e6e95444f8 and applies as is to current net,
net-next and Linus' master.

 drivers/net/xen-netfront.c | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/drivers/net/xen-netfront.c b/drivers/net/xen-netfront.c
index b82b3bdb2fb3..9a5984d0493b 100644
--- a/drivers/net/xen-netfront.c
+++ b/drivers/net/xen-netfront.c
@@ -1100,6 +1100,9 @@ static int xennet_get_responses(struct netfront_queue=
 *queue,
 =09=09}
 =09=09rcu_read_unlock();
=20
+=09=09/* xennet_fill_frags() uses these, not a new copy of the slot */
+=09=09skb_frag_off_set(&skb_shinfo(skb)->frags[0], rx->offset);
+=09=09skb_frag_size_set(&skb_shinfo(skb)->frags[0], rx->status);
 =09=09__skb_queue_tail(list, skb);
=20
 next:
@@ -1169,10 +1172,9 @@ static int xennet_fill_frags(struct netfront_queue *=
queue,
 =09struct sk_buff *nskb;
=20
 =09while ((nskb =3D __skb_dequeue(list))) {
-=09=09struct xen_netif_rx_response rx;
 =09=09skb_frag_t *nfrag =3D &skb_shinfo(nskb)->frags[0];
=20
-=09=09RING_COPY_RESPONSE(&queue->rx, ++cons, &rx);
+=09=09cons++;
=20
 =09=09if (skb_shinfo(skb)->nr_frags =3D=3D MAX_SKB_FRAGS) {
 =09=09=09unsigned int pull_to =3D NETFRONT_SKB_CB(skb)->pull_to;
@@ -1188,8 +1190,8 @@ static int xennet_fill_frags(struct netfront_queue *q=
ueue,
 =09=09}
=20
 =09=09skb_add_rx_frag(skb, skb_shinfo(skb)->nr_frags,
-=09=09=09=09skb_frag_page(nfrag),
-=09=09=09=09rx.offset, rx.status, PAGE_SIZE);
+=09=09=09=09skb_frag_page(nfrag), skb_frag_off(nfrag),
+=09=09=09=09skb_frag_size(nfrag), PAGE_SIZE);
=20
 =09=09skb_shinfo(nskb)->nr_frags =3D 0;
 =09=09kfree_skb(nskb);

base-commit: c7e6e95444f8ce006354c276220cbcf1948d086a


