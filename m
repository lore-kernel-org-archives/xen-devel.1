Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A5D6606A31A
	for <xen-devel@archiver.kernel.org>; Fri, 11 Dec 2026 20:45:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=wz7khsgvwfb7pnpnrya5njkgbi.protonmail2 header.b=MMvVxAq3
Received: from list by lists.xenproject.org with outflank-mailman.1524889.1710989 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xc7UI-0007Cv-Qb; Fri, 11 Dec 2026 20:45:06 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1524889.1710989; Fri, 11 Dec 2026 20:45:06 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xc7UI-0007Co-N7; Fri, 11 Dec 2026 20:45:06 +0000
Received: by outflank-mailman (input) for mailman id 1524889;
 Fri, 11 Dec 2026 20:45:05 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <uugzozefng@proton.me>) id 1xc7UH-00078t-1w
 for xen-devel@lists.xenproject.org; Fri, 11 Dec 2026 20:45:05 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xc7UG-004V2K-Cn
 for xen-devel@lists.xenproject.org; Fri, 11 Dec 2026 21:45:04 +0100
Received: from [10.42.69.11] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <uugzozefng@proton.me>)
 id 6b1c6095-e002-0a2a0a5209dd-0a2a450be0b6-36
 for <xen-devel@lists.xenproject.org>; Fri, 11 Dec 2026 21:45:04 +0100
Received: from [79.135.106.98] (helo=mail-10698.protonmail.ch)
 by tlsNG-42698a.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <uugzozefng@proton.me>)
 id 6b1c60d0-b7e8-0a2a450b0019-4f876a62397d-3
 for <xen-devel@lists.xenproject.org>; Fri, 11 Dec 2026 21:45:04 +0100
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=wz7khsgvwfb7pnpnrya5njkgbi.protonmail2 header.d=proton.me header.i="@proton.me" header.h="Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:Feedback-ID"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=wz7khsgvwfb7pnpnrya5njkgbi.protonmail2; t=1797021902;
	x=1797281102; bh=ibG7fzfd9UwGeVNBSOZ6z7XyzLcnRxCFtDxk/XY8olQ=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=MMvVxAq3wfNGyLfjGtx9X4Q9gbnkgW8KqLDhsj6E0vmktJ8mL3YttDKWW69LqMu8x
	 8oxwYVpF1Tvttamc5J0/FbZ5oLgzg61vvRcUmu67zA1g83cCoy3r1ULAn/6rU0bmLK
	 9N04kYe3TQ6sa2kkStyVFlixB9TIZMRP1NhRhmqG6jRdYQlfn/XYUlHMVmE3AAWMJk
	 6igiUHavt1fsZ8xd8npXp/rjjbirfdLqUgGow4zUemUkyQGVKMfVLH7I2oz0xIymcS
	 ESsaBKMwy4PegI1hr4yPaA9065DAnp26UcmzX2Tdrefj98oECLouhvQGFWc5PCu27Y
	 Bh1oBEt9/8swQ==
Date: Fri, 11 Dec 2026 20:44:57 +0000
To: Juergen Gross <jgross@suse.com>, Stefano Stabellini <sstabellini@kernel.org>
From: faycalbaklouti <uugzozefng@proton.me>
Cc: Oleksandr Tyshchenko <oleksandr_tyshchenko@epam.com>, "Borislav Petkov (AMD)" <bp@alien8.de>, Andrew Cooper <andrew.cooper3@citrix.com>, "Ahmed S. Darwish" <darwi@linutronix.de>, Marco Crivellari <marco.crivellari@suse.com>, Rahul Singh <rahul.singh@arm.com>, Viresh Kumar <viresh.kumar@linaro.org>, xen-devel@lists.xenproject.org
Subject: [RFC PATCH 2/2] xen/evtchn: add IOCTL_EVTCHN_STATUS ioctl
Message-ID: <179702185684.2145175.13195335692769596181@proton.me>
In-Reply-To: <179702185684.2145175.6463388890604751600@proton.me>
References: <179702185684.2145175.6463388890604751600@proton.me>
Feedback-ID: 238960084:user:proton
X-Pm-Message-ID: e71414706ab76bdec6288444147d1ee717b47cdf
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-purgate-ID: tlsNG-42698a/1797021904-A94C39EA-BD092682/0/0
X-purgate-type: clean
X-purgate-size: 4351
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Userspace vchan peers need to check whether a local event channel port
has transitioned from EVTCHNSTAT_unbound to EVTCHNSTAT_interdomain (or
EVTCHNSTAT_closed) and whether a peer domain still exists during
connection setup. Today that requires issuing EVTCHNOP_status through
/dev/xen/privcmd, which in turn forces guest VMs to expose
/dev/xen/privcmd and boot with xen_privcmd.unrestricted.

Add IOCTL_EVTCHN_STATUS on /dev/xen/evtchn with two scoped queries under
u->bind_mutex:

- When dom =3D=3D DOMID_SELF, allow querying EVTCHNOP_status only for a por=
t
  bound to the caller's file descriptor.
- When dom < DOMID_FIRST_RESERVED and port =3D=3D ~0U (respecting
  u->restrict_domid), probe EVTCHNOP_status with port ~0U: Xen returns
  -ESRCH if the target domain does not exist and -EINVAL (mapped to
  status =3D EVTCHNSTAT_closed, rc =3D 0) if the domain is alive, before an=
y
  XSM foreign-port check.

Validate dom < DOMID_FIRST_RESERVED on the 32-bit ioctl field before
assigning to 16-bit domid_t so high-bit values such as 0x17ff0 cannot
truncate to DOMID_SELF.

Prepared with an AI coding assistant.
---
Not signed off: I contribute anonymously, and the kernel requires a
known identity for Signed-off-by. If the change is useful, please take
it over under your own name (see the cover letter).
This patch and email were prepared with an AI coding assistant.

 drivers/xen/evtchn.c      | 48 +++++++++++++++++++++++++++++++++++++++
 include/uapi/xen/evtchn.h | 13 +++++++++++
 2 files changed, 61 insertions(+)

diff --git a/drivers/xen/evtchn.c b/drivers/xen/evtchn.c
index 457fa3a3ccdf..dce2d335ef18 100644
--- a/drivers/xen/evtchn.c
+++ b/drivers/xen/evtchn.c
@@ -58,6 +58,8 @@
 #include <xen/evtchn.h>
 #include <xen/xen-ops.h>
 #include <asm/xen/hypervisor.h>
+#include <asm/xen/hypercall.h>
+#include <xen/interface/event_channel.h>
=20
 struct per_user_data {
 =09struct mutex bind_mutex; /* serialize bind/unbind operations */
@@ -568,6 +570,52 @@ static long evtchn_ioctl(struct file *file,
 =09=09break;
 =09}
=20
+=09case IOCTL_EVTCHN_STATUS: {
+=09=09struct ioctl_evtchn_status st;
+=09=09struct evtchn_status evst =3D { 0 };
+
+=09=09rc =3D -EFAULT;
+=09=09if (copy_from_user(&st, uarg, sizeof(st)))
+=09=09=09break;
+
+=09=09if (st.dom =3D=3D DOMID_SELF) {
+=09=09=09rc =3D -ENOTCONN;
+=09=09=09if (!find_evtchn(u, st.port))
+=09=09=09=09break;
+=09=09=09evst.dom =3D DOMID_SELF;
+=09=09=09evst.port =3D st.port;
+=09=09=09rc =3D HYPERVISOR_event_channel_op(EVTCHNOP_status,
+=09=09=09=09=09=09=09 &evst);
+=09=09=09if (rc !=3D 0)
+=09=09=09=09break;
+=09=09=09st.status =3D evst.status;
+=09=09} else {
+=09=09=09rc =3D -EINVAL;
+=09=09=09if (st.dom >=3D DOMID_FIRST_RESERVED || st.port !=3D ~0U)
+=09=09=09=09break;
+=09=09=09rc =3D -EACCES;
+=09=09=09if (u->restrict_domid !=3D UNRESTRICTED_DOMID &&
+=09=09=09    u->restrict_domid !=3D st.dom)
+=09=09=09=09break;
+=09=09=09evst.dom =3D st.dom;
+=09=09=09evst.port =3D ~0U;
+=09=09=09rc =3D HYPERVISOR_event_channel_op(EVTCHNOP_status,
+=09=09=09=09=09=09=09 &evst);
+=09=09=09if (rc =3D=3D -EINVAL) {
+=09=09=09=09st.status =3D EVTCHNSTAT_closed;
+=09=09=09=09rc =3D 0;
+=09=09=09} else {
+=09=09=09=09if (rc !=3D 0)
+=09=09=09=09=09break;
+=09=09=09=09st.status =3D evst.status;
+=09=09=09}
+=09=09}
+
+=09=09if (copy_to_user(uarg, &st, sizeof(st)))
+=09=09=09rc =3D -EFAULT;
+=09=09break;
+=09}
+
 =09case IOCTL_EVTCHN_NOTIFY: {
 =09=09struct ioctl_evtchn_notify notify;
 =09=09struct user_evtchn *evtchn;
diff --git a/include/uapi/xen/evtchn.h b/include/uapi/xen/evtchn.h
index aef2b75f3413..bd6632f534b8 100644
--- a/include/uapi/xen/evtchn.h
+++ b/include/uapi/xen/evtchn.h
@@ -110,4 +110,17 @@ struct ioctl_evtchn_bind {
 =09unsigned int port;
 };
=20
+/*
+ * Query Xen event-channel status for @port bound to this file descriptor
+ * when @dom =3D=3D DOMID_SELF, or check whether @dom exists when
+ * @dom !=3D DOMID_SELF and @port =3D=3D ~0U.
+ */
+#define IOCTL_EVTCHN_STATUS=09=09=09=09\
+=09_IOC(_IOC_READ | _IOC_WRITE, 'E', 8, sizeof(struct ioctl_evtchn_status)=
)
+struct ioctl_evtchn_status {
+=09unsigned int dom;
+=09unsigned int port;
+=09unsigned int status;
+};
+
 #endif /* __LINUX_PUBLIC_EVTCHN_H__ */
--=20
2.43.0



