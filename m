Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2CDA606A32D
	for <xen-devel@archiver.kernel.org>; Fri, 18 Dec 2026 14:36:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=oegbhLV1
Received: from list by lists.xenproject.org with outflank-mailman.1540321.1718059 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeZ4M-0000JZ-NQ; Fri, 18 Dec 2026 14:36:26 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1540321.1718059; Fri, 18 Dec 2026 14:36:26 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeZ4M-0000JS-KR; Fri, 18 Dec 2026 14:36:26 +0000
Received: by outflank-mailman (input) for mailman id 1540321;
 Fri, 18 Dec 2026 14:36:24 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a289951d20000b203@swg.vates.tech>)
 id 1xeZ4K-0000JL-Td
 for xen-devel@lists.xenproject.org; Fri, 18 Dec 2026 14:36:24 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xeZ4K-00AMLD-AR
 for xen-devel@lists.xenproject.org; Fri, 18 Dec 2026 15:36:24 +0100
Received: from [10.42.69.1] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a289951d20000b203@swg.vates.tech>)
 id 6b2544c0-8faa-0a2a0a5109dd-0a2a4501debe-38
 for <xen-devel@lists.xenproject.org>; Fri, 18 Dec 2026 15:36:24 +0100
Received: from [185.255.28.18] (helo=prod-mta-13.swg-srv.net)
 by tlsNG-d62444.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a289951d20000b203@swg.vates.tech>)
 id 6b2544e7-5bcc-0a2a45010019-b9ff1c12ae73-3
 for <xen-devel@lists.xenproject.org>; Fri, 18 Dec 2026 15:36:24 +0100
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id
 1a289951d20000b203.001 for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Fri, 18 Dec 2026 14:36:20 +0000
Received: from tyee.home (lfbn-idf1-1-1082-132.w82-125.abo.wanadoo.fr
 [82.125.185.132]) (Authenticated sender: emmanuel.varagnat)
 by mail2.vates.fr (Postfix) with ESMTPSA id CC4B39201DA;
 Fri, 18 Dec 2026 14:36:19 +0000 (UTC)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=selector1 header.d=vates.tech header.i="@vates.tech" header.h="From:Subject:Date:Message-ID:To:Cc:MIME-Version:Content-Type:Feedback-ID"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vates.tech;
 q=dns/txt; s=selector1; bh=71n1IkGgVrfC570LysATcT2fs8GYigjjU2KClMiMIjs=;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:feedback-id;
 b=oegbhLV1LB3Ogp1kSlO8Ar9UAkFgMP3kYJD1eI9F+UQErpZkgcnTA1WH8S/57w9n6fZfjUIto
 z0wcz5ZJ80w4V3OIUdbreIATsD6Ub6ufGSUXwhEe203mV5yfwT8l/F3KuA6pQX8C0s7iplhF0ki
 P5KAvhWRy9+OEFQtIeV+kFfe2KJdMOZWPm5cp8MZq/qwDu98D1mZ5q+FG1xMHf9IH2TSBFwVzn0
 FRLgMmizBiNYubhg+IRFegCqp2pSqEv9Nd+NsCh86ksOcdAmtAh7Ha3AjI5bO2LJ7oGP+AspkEZ
 qM6P0ZPgKQHQ1VzXjl/FwuLKl/0X39rKAeg5D8zPV9fQ==
X-Zone-Loop: 9c74c8dece6884e3d257bfd391d77ba4e58f868dc4b4
x-campaign-type: default
x-transaction-id: 56cff52b-a68f-457f-a214-4640043573b0
x-swg-uid: 01-98f68e35-c40a-4e8f-9a57-fc416d21e477
X-Mailer: Sweego
Message-ID:
 <1797604580.8631fc262581453bbf619ec5b2062170.1a289951d20000b203@vates.tech>
x-swg-bid: 1797604580.8631fc262581453bbf619ec5b2062170.1a289951d20000b203
Feedback-ID: default:8631fc262581453bbf619ec5b2062170:Sweego
x-campaign-id: default
x-client-id: 8631fc262581453bbf619ec5b2062170
From: Emmanuel Varagnat <emmanuel.varagnat@vates.tech>
To: xen-devel@lists.xenproject.org
Cc: Emmanuel Varagnat <emmanuel.varagnat@vates.tech>
Subject: [PATCH] rombios: fix the LBA CHS geometry of large disks
Date: Fri, 18 Dec 2026 15:36:17 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-BM-Disclaimer: Yes
Content-Type: multipart/alternative; boundary="-=Part.167.f89134a0c8577fa8.1a289951a52.5e89016efc811ef4=-"
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1797604579923
X-purgate-ID: tlsNG-d62444/1797604584-BCEE25FD-3D44785D/0/0
X-purgate-type: clean
X-purgate-size: 2664
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

---=Part.167.f89134a0c8577fa8.1a289951a52.5e89016efc811ef4=-
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

An HVM guest booting with ROMBIOS from a disk of exactly 2 TiB
(2^32 =3D 4294967296 sectors of 512 bytes) fails with:

    Boot from Hard Disk failed: could not read the boot disk

The same disk with one sector less (2^32 - 1 sectors) boots=2E

With LBA translation, ata_detect() computes the logical CHS geometry of
an ATA disk in two steps that can both give 0 cylinders=2E A disk cannot
have 0 cylinders: int13_harddisk() checks every CHS address against the
logical geometry, and rejects all of them as "parameters out of range",
before any ATA command:

- the sector count of an LBA48 disk is a 48-bit value (IDENTIFY words
  100-103), but the geometry is computed from its low 32 bits only=2E
  A disk of exactly 2^32 sectors gets the geometry of 0 sectors, LCHS
  0/16/63=2E With DEBUG_ROMBIOS:

    ata0-0: PCHS=3D16383/16/63 translation=3Dlba LCHS=3D0/16/63
    int13_harddisk: function 02, parameters out of range 0000/0000/0001!

- the cylinder count is computed in a 16-bit variable=2E A disk of
  65536 x 255 x 63 =3D 1052835840 sectors (502 GiB), or a multiple of it,
  also gets 0 cylinders and fails to boot the same way=2E

The Bochs BIOS, where this code comes from, still has the bug=2E SeaBIOS,
which started from the Bochs BIOS, fixed it in commit 1bb3b5c2
("Add full support for drives with more that 2<<32 sectors")=2E Take the
same approach: give a disk of more than 63 x 255 x 1024 sectors the
biggest geometry, LCHS 1024/255/63, before the computation=2E

Signed-off-by: Emmanuel Varagnat <emmanuel=2Evaragnat@vates=2Etech>
---
 tools/firmware/rombios/rombios=2Ec | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/tools/firmware/rombios/rombios=2Ec b/tools/firmware/rombios/r=
ombios=2Ec
index 5cda22785f=2E=2E149c59fe8e 100644
--- a/tools/firmware/rombios/rombios=2Ec
+++ b/tools/firmware/rombios/rombios=2Ec
@@ -2737,6 +2737,11 @@ void ata_detect( )
           break;
         case ATA_TRANSLATION_LBA:
           spt =3D 63;
+          if (sectors_high || sectors_low > 63L * 255 * 1024) {
+            heads =3D 255;
+            cylinders =3D 1024;
+            break;
+          }
           sectors_low /=3D 63;
           heads =3D sectors_low / 1024;
           if (heads>128) heads =3D 255;
--=20
2=2E53=2E0



-- 
Emmanuel Varagnat | Vates Hypervisor & Kernel Developer

XCP-ng & Xen =
Orchestra - Vates solutions

web: https://vates=2Etech
---=Part.167.f89134a0c8577fa8.1a289951a52.5e89016efc811ef4=---

