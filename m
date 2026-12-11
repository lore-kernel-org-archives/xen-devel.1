Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79FF6606A327
	for <xen-devel@archiver.kernel.org>; Fri, 11 Dec 2026 20:45:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=NDSLW2Nl
Received: from list by lists.xenproject.org with outflank-mailman.1524885.1710979 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xc7U4-0006lb-JB; Fri, 11 Dec 2026 20:44:52 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1524885.1710979; Fri, 11 Dec 2026 20:44:52 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xc7U4-0006lS-GY; Fri, 11 Dec 2026 20:44:52 +0000
Received: by outflank-mailman (input) for mailman id 1524885;
 Fri, 11 Dec 2026 20:44:51 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <uugzozefng@proton.me>) id 1xc7U2-0006kR-WF
 for xen-devel@lists.xenproject.org; Fri, 11 Dec 2026 20:44:51 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xc7U1-004V2K-QG
 for xen-devel@lists.xenproject.org; Fri, 11 Dec 2026 21:44:49 +0100
Received: from [10.42.69.11] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <uugzozefng@proton.me>)
 id 6b1c6095-e002-0a2a0a5209dd-0a2a450be0b6-30
 for <xen-devel@lists.xenproject.org>; Fri, 11 Dec 2026 21:44:49 +0100
Received: from [79.135.106.96] (helo=mail-10696.protonmail.ch)
 by tlsNG-42698a.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <uugzozefng@proton.me>)
 id 6b1c60c1-b7e8-0a2a450b0019-4f876a609cff-3
 for <xen-devel@lists.xenproject.org>; Fri, 11 Dec 2026 21:44:49 +0100
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=protonmail2 header.d=proton.me header.i="@proton.me" header.h="Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:Feedback-ID"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1797021887; x=1797281087;
	bh=qxvAZBlwp84wZYTVIUplZP7zBDXVKbBYObDzUBmLTaE=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=NDSLW2NloPKJ1sOxBZuklm4k81p6Cek0taHhbEGCMl/6AnKUAXvXAUdvWeO7JFqBh
	 eAgXAQ08WCCfyrgPn8T7hn/MV2QXiGT8s9M3yjVPHoyS32rTqYMdlPxxHnTJz/zpr+
	 a3InVGv1zN31wJ8vLPgBadgKDyy+j2yILUMPf+7+UvFfwLyATe2BKzAf0v5PryS6XA
	 ex+U9kyiqUY5c0Wh98cR+ZVs7d68xK84N5GOE8osv+uVhGSwiTbOOnsYmUoGuyuZYK
	 ImAXhUAvZ8K9r6sUVNQUGN4qNnXW6hGnVr6D9CqyIFnSF+K0eYpmvkn3kX9YZVDhRi
	 /qGYiNuYA7yEw==
Date: Fri, 11 Dec 2026 20:44:40 +0000
To: Juergen Gross <jgross@suse.com>, Stefano Stabellini <sstabellini@kernel.org>
From: faycalbaklouti <uugzozefng@proton.me>
Cc: Oleksandr Tyshchenko <oleksandr_tyshchenko@epam.com>, "Borislav Petkov (AMD)" <bp@alien8.de>, Andrew Cooper <andrew.cooper3@citrix.com>, "Ahmed S. Darwish" <darwi@linutronix.de>, Marco Crivellari <marco.crivellari@suse.com>, Rahul Singh <rahul.singh@arm.com>, Viresh Kumar <viresh.kumar@linaro.org>, xen-devel@lists.xenproject.org
Subject: [RFC PATCH 1/2] xen/evtchn: restrict IOCTL_EVTCHN_BIND_STATIC and fix static refcount
Message-ID: <179702185684.2145175.8736203703555524123@proton.me>
In-Reply-To: <179702185684.2145175.6463388890604751600@proton.me>
References: <179702185684.2145175.6463388890604751600@proton.me>
Feedback-ID: 238960084:user:proton
X-Pm-Message-ID: d69ed6b7802f1fbe2b3b14c590568799b6225557
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-purgate-ID: tlsNG-42698a/1797021889-A90CD9EA-6ED96B73/0/0
X-purgate-type: clean
X-purgate-size: 4295
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When /dev/xen/evtchn is accessible to unprivileged userspace (for
example mode 0660 for vchan daemons), any opener can issue
IOCTL_EVTCHN_BIND_STATIC on an active in-kernel event channel port such
as xenbus or a VIRQ:

1. bind_evtchn_to_irq_chip() warns on info->type !=3D IRQT_EVTCHN or
   info->refcnt < 0, but still returns info->irq instead of an error.
2. request_irq(..., IRQF_SHARED, ...) then fails with -EBUSY against the
   non-shared kernel IRQ handler, and the error path in
   bind_evtchn_to_irqhandler_chip() calls unbind_from_irq(), closing and
   freeing the live kernel event channel.
3. If two file descriptors legitimately share a static event channel via
   IOCTL_EVTCHN_BIND_STATIC, bind_evtchn_to_irq_chip() increments
   info->refcnt to 2, and evtchn_make_refcounted() then triggers
   WARN_ON(info->refcnt !=3D -1) and resets info->refcnt back to 1.

Require CAP_SYS_ADMIN and an unrestricted file descriptor for
IOCTL_EVTCHN_BIND_STATIC, return -EINVAL/-EBUSY from
bind_evtchn_to_irq_chip() instead of returning a non-shareable kernel
IRQ, and preserve existing positive refcounts under
irq_mapping_update_lock in evtchn_make_refcounted().

Found and fixed with an AI coding assistant.

Fixes: 58f6259b7a08 ("xen/evtchn: Introduce new IOCTL to bind static evtchn=
")
Fixes: 9e90e58c11b7 ("xen: evtchn: Allow shared registration of IRQ handers=
")
---
Not signed off: I contribute anonymously, and the kernel requires a
known identity for Signed-off-by. If the change is useful, please take
it over under your own name (see the cover letter).
This patch and email were prepared with an AI coding assistant.

 drivers/xen/events/events_base.c | 33 +++++++++++++++++++++++++-------
 drivers/xen/evtchn.c             |  9 +++++++++
 2 files changed, 35 insertions(+), 7 deletions(-)

diff --git a/drivers/xen/events/events_base.c b/drivers/xen/events/events_b=
ase.c
index a442e596d461..5539f17f656d 100644
--- a/drivers/xen/events/events_base.c
+++ b/drivers/xen/events/events_base.c
@@ -1227,9 +1227,15 @@ static int bind_evtchn_to_irq_chip(evtchn_port_t evt=
chn, struct irq_chip *chip,
 =09=09 * bind the channel.
 =09=09 */
 =09=09bind_evtchn_to_cpu(info, 0, false);
-=09} else if (!WARN_ON(info->type !=3D IRQT_EVTCHN)) {
-=09=09if (shared && !WARN_ON(info->refcnt < 0))
-=09=09=09info->refcnt++;
+=09} else if (WARN_ON(info->type !=3D IRQT_EVTCHN)) {
+=09=09ret =3D -EINVAL;
+=09=09goto out;
+=09} else if (shared) {
+=09=09if (WARN_ON(info->refcnt <=3D 0) || info->refcnt =3D=3D SHRT_MAX) {
+=09=09=09ret =3D -EBUSY;
+=09=09=09goto out;
+=09=09}
+=09=09info->refcnt++;
 =09}
=20
 =09ret =3D info->irq;
@@ -1587,17 +1593,30 @@ EXPORT_SYMBOL_GPL(xen_set_irq_priority);
=20
 int evtchn_make_refcounted(evtchn_port_t evtchn, bool is_static)
 {
-=09struct irq_info *info =3D evtchn_to_info(evtchn);
+=09struct irq_info *info;
+=09int err =3D 0;
=20
-=09if (!info)
-=09=09return -ENOENT;
+=09mutex_lock(&irq_mapping_update_lock);
+
+=09info =3D evtchn_to_info(evtchn);
+=09if (!info) {
+=09=09err =3D -ENOENT;
+=09=09goto out;
+=09}
+
+=09if (is_static && info->refcnt > 0) {
+=09=09info->is_static =3D true;
+=09=09goto out;
+=09}
=20
 =09WARN_ON(info->refcnt !=3D -1);
=20
 =09info->refcnt =3D 1;
 =09info->is_static =3D is_static;
=20
-=09return 0;
+out:
+=09mutex_unlock(&irq_mapping_update_lock);
+=09return err;
 }
 EXPORT_SYMBOL_GPL(evtchn_make_refcounted);
=20
diff --git a/drivers/xen/evtchn.c b/drivers/xen/evtchn.c
index b7665bf2774c..457fa3a3ccdf 100644
--- a/drivers/xen/evtchn.c
+++ b/drivers/xen/evtchn.c
@@ -48,6 +48,7 @@
 #include <linux/irq.h>
 #include <linux/init.h>
 #include <linux/mutex.h>
+#include <linux/capability.h>
 #include <linux/cpu.h>
 #include <linux/mm.h>
 #include <linux/vmalloc.h>
@@ -546,6 +547,14 @@ static long evtchn_ioctl(struct file *file,
 =09=09struct ioctl_evtchn_bind bind;
 =09=09struct user_evtchn *evtchn;
=20
+=09=09rc =3D -EPERM;
+=09=09if (!capable(CAP_SYS_ADMIN))
+=09=09=09break;
+
+=09=09rc =3D -EACCES;
+=09=09if (u->restrict_domid !=3D UNRESTRICTED_DOMID)
+=09=09=09break;
+
 =09=09rc =3D -EFAULT;
 =09=09if (copy_from_user(&bind, uarg, sizeof(bind)))
 =09=09=09break;
--=20
2.43.0



