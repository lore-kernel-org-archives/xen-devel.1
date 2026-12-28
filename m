Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E93D606A31F
	for <xen-devel@archiver.kernel.org>; Mon, 28 Dec 2026 12:37:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aol.com header.i=@aol.com header.a=rsa-sha256 header.s=a2048 header.b=f56YI79j
Received: from list by lists.xenproject.org with outflank-mailman.1551719.1723491 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xi9yi-0002ZG-Lg; Mon, 28 Dec 2026 12:37:28 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1551719.1723491; Mon, 28 Dec 2026 12:37:28 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xi9yi-0002Z9-IX; Mon, 28 Dec 2026 12:37:28 +0000
Received: by outflank-mailman (input) for mailman id 1551719;
 Mon, 28 Dec 2026 12:37:27 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@aol.com>) id 1xi9yh-0002Z3-I7
 for xen-devel@lists.xenproject.org; Mon, 28 Dec 2026 12:37:27 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xi9yg-0072lV-BE
 for xen-devel@lists.xenproject.org; Mon, 28 Dec 2026 13:37:26 +0100
Received: from [10.42.69.6] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b325801-e002-0a2a0a5209dd-0a2a4506cbf6-2
 for <xen-devel@lists.xenproject.org>; Mon, 28 Dec 2026 13:37:25 +0100
Received: from [74.6.128.32] (helo=sonic304-9.consmr.mail.bf2.yahoo.com)
 by tlsNG-16d1c6.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b325804-3eaf-0a2a45060019-4a06802098fb-3
 for <xen-devel@lists.xenproject.org>; Mon, 28 Dec 2026 13:37:25 +0100
Received: from sonic.gate.mail.ne1.yahoo.com by
 sonic304.consmr.mail.bf2.yahoo.com with HTTP; Mon, 28 Dec 2026 12:37:24 +0000
Received: by hermes--production-ir2-7c4859dc89-5jcb7 (Yahoo Inc. Hermes SMTP
 Server) with ESMTPA ID 5a7016a86879259b32148845a581bb6f; 
 Mon, 28 Dec 2026 12:37:19 +0000 (UTC)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=a2048 header.d=aol.com header.i="@aol.com" header.h="Date:To:From:Subject:Content-Type:References"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=aol.com; s=a2048;
 t=1798461444; bh=RvT21O1D5lcM6MxswdWU4ziNd0w9rR4QeQiaNj4G4CU=;
 h=Date:To:From:Subject:Content-Type:References:From:Subject:Reply-To:Content-Type;
 b=f56YI79jzQTQMhI/AxdMfhjpio/4wQirNz1hE16ewnIyTo9GKvIGldmnWLQBAyu2KvRTpXclVq9
 NT3DJQDbpzXpM/a6HUJT1+fH1fNiHpMQ2yo3UD3bWFAnD4TR50+aESmXQCtmzUGMwYdlIpz1yGPlB
 lpwuXttgB2+KiNSgAa6NGb8T3q/Sh0S/ulhHgujodZReaiTmROMH+D9jtkNAMUfYY8mW1U3/HG02s
 s99U+tO2d1oNfCiD53XJTjZqwRy7xBsc4nYDGj1MS/mrfhw7sYVrtiB+n00B6uONLnGMu2IFMrHns
 h1QqSvyXgURnwqssZ+DTvIBjTnddhnymC+ug==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1798461444; bh=FD8DOfuzqIL5b5uaX8iqLZtjBQFWu8rsBXcduO1sM3/=;
 h=X-Sonic-MF:Date:To:From:Subject:From:Subject; b=Ai6Z2XTLD6/sYsu3xXkimrLT0Ml
 DsYdku30eYJPD3sxm3zq7KSjan80jY3BVnts6ONkWh/3R8U/Uyf9OyucqKfSGzHO8mM7+VJ1A++kz
 KKsRY1/hx/iTZiyxZjVy5fF/cwBZE2FFEXUi2H21IYE9SffdL/uRtf+02nYqHNz+2iEye8Vf/O2TD
 FgFoeZs2MutCGcq4XlplocYpODqEdi+Ip487B+nbayVHnPkGRvbNx5C0w1sLPuc6/Eq0HNZky2qXt
 /ui+kSSnt4l3tZKJEoQKJw/nGvxyEWcjna6zy2iCUkyd7RtnIZc0d2Mh1TZMeiKTPtxrLlA4WFaXr
 8CRibDQ==
X-YMail-OSG: MKngBoIVM1nXIg5TSkGPTlP5qS53vSG8A.rJvtVHIKLEj7JG745dJ4fCYc4qQAB
 tFOu0lpdmvflznRhEJFFF8Oyir6_FpA.Q4qLIgzbQQ2n47zQCTUCPuf1VBt0nVYgz.QGg9hxZfyt
 M.kGS5x8JPdlVMd3dZAvCL4AbmPAjzAYGte_w30hXfJ7P1qVLb3TfNVRgxjX96pLyWG9jv5ciHTP
 RenUbbgDbSoxMBbj12w8KL05cUDPCltUC2dn2a8XJJoaD0LqJ7BslFfm0a..xIL8RtiVjZoO8Z3g
 xyq7jhAhwL6SgmHa91hEiNA1nMT4IZ5_.R818BtBVbZpuvowww40FMlKBp4sRxNaFALqJVUY4HQB
 4YIoYxTQQnOjOcoNRbrvEdrjj0jfYqSJr.A.BUw5jPnMTciDCXgdiV9rHKNOSDVHbDpzXShNUpZM
 Ced1xKrZpwhb4g7eiKpT5YJ63ci7mhGr6Krq55JlNXzcuOse80XRwD.BulbZyc2fu1ojEdXnLa7k
 qc9zde80dRuRQ8qRne91r3fhY4_eYTg24w8pGHyWiozkpAPdweBuIkbwDdTyGVYWuUneM3_OCz9X
 vR5KWIWFbkdxC.UAABzBmrkC.OGONKVxjyPXpvTVaA6EOUujsTP4NoTY8jVURlQnQcI9wR7ahBi4
 LezxShX8xcILQCbuvj6juLgkp7F6.Sydjf_gskHi_jDmIpw21juKDi7mAH_n0leqTzj5NknsH4Ix
 TzGnxCfddcD.wnZMZjQ8A06umWZMrtCg5j.SyXKPtSFycUI7_9oydg0myDDT7KNBoMtBSKdGKyU0
 iBqDZzDjak2xY1qoF50mIZ1RTZ8CJiJasO70mwlRQH8slAgpxREW31yVQH4SxIzvWy5GWzNS3OaK
 Z3al5_Uc9VojkXCBSnFzbh7y9hWlBAmvcuKn3ofCW9cX9AEAA.9QN8HeCPplo_jYcsZaDqznh_zF
 dFiObCw0wnTo2NRCFuqFWXHvtPxmTmUz7fXRotU3nmUR8xBwo3nICyCsliy..1n5qoRM4JsV4LAH
 oyAQADky5qn5NtnreddVH0xxa2Sf2rXZcfy87XvuqozErKOQfvKiViChOulsFycNvgDK4qqxYPIB
 lMEWr03IAq2NpBzrh4DHPjGfSjnJ6PbYHThd3BaA8Y_GQ48HkSk_bJlV4.B_z.dNuhW0D.ysTX95
 CjYuCWLnzGgftSnVPRVoDoXz9CCYPNDsBNMSWwF2neCukzIMe5DjPhrHp9Ek72n8FmBuQKZKM6v1
 wwvlGDuS_sEWo1WHR3Xj5apwC0ruKTjcRsJC3ZH0e1ob7EhFwxXZkbSA6RegyEUE54yyRC_7GLRA
 b1m0UFzfe_JL0714DL_zDeC3zy2e5nd220sg9LHd8qkhUW5D7BU7MM7Y6DaS04ADiqLLPiOquaXx
 F0TRFsoYTtXRO0fJ80cHnjUvpjnmle9dq61te7HIDMVHf01XwJ_xoKifa8dqOQj9t1y2aGJ2pX1_
 ioNEHGHlwDbkYTV66SHSccQ45BJ7SdCYuw4qLmyUo7yRev7LZ2sMwdYFQC6J9oc_vy7RQNJLe5fW
 CzpE37q6MyjywDAo4t_NMXvHFtaI0sq2QC1DzEY6lN2gz8oKFQbDqMnqedUMOsoRTtHrytCu2SOt
 Qw5ph0a_QPkQDpa..hnUU3LtfqEyeL7JFWYl2AdtfRTlFOig2JaOKtzUBpNP5lHsE.vNY6awO2WI
 0sfYRkvaUCHlcdIa3QT1tJ.WK5XIA5JTXUFGL6IN1Hj4a1xGdCcVNjyWAvOdhMKls9QyfEzBepeR
 rCgCJtbrTJqTPhroIeedpEWak.qAHx9GFDg029Q8ZfV47LnpV.kraNlb6JJg1DVB.7KrWU.AQ0Wo
 LKRMsfX9.DmtDIBE7x1lmw3tzZdVOSg9Srt.RPKz_9faQS2UyzhAX33R5hQn1S3TF.iknrQ2pDaX
 sQ9pg2KqK0vZ.ERMk50JgfWsEUlO1sK900X52AUKkfp2XSJdlzOznSMy_vfCMgZdEVHksmGQB2BV
 HP1F7_o6SvXizihON6LctBBQlz2NaJc3p5S4Ocp11UI0I2.gXVH1lvSL_8_lTIHtcrz1NgrmNzC5
 zOvlN9mEu3xux08o.HDOjRnNc92Rqu6EKFtnOVk6H7xE96XKHY7NXFD4ALHSCMtuQNRvXqTxZ3WH
 Jp_RtpxiE8hckIlxLDJeQtVe5SgHcEnxjRLgjF5U4N9CxXVOm.JXHBl5Pz7KRNhzs3AqiRbkQpo0
 PjZaqb_zv8nxhOBD58XU8FARXFVTD3mpJ_Xy8OCqYbrcC
X-Sonic-MF: <jbeulich@aol.com>
X-Sonic-ID: 66f69ae6-2785-4e8a-9570-6a7e6beceb3f
Message-ID: <0aa894bc-2411-40e2-ab5b-0858e2bc79ff@aol.com>
Date: Mon, 28 Dec 2026 13:37:17 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Content-Language: en-US
To: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
From: Jan Beulich <jbeulich@aol.com>
Subject: [PATCH for-4.22] update CHANGELOG.md for
 VCPUOP_register_{vcpu_time,runstate}_phys_area
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
References: <0aa894bc-2411-40e2-ab5b-0858e2bc79ff.ref@aol.com>
X-Mailer: WebService/1.1.27227 mail.backend.jedi.jws.acl:role.jedi.acl.token.atz.jws.hermes.aol
X-purgate-ID: tlsNG-16d1c6/1798461445-FCF46099-BE20BD13/0/0
X-purgate-type: clean
X-purgate-size: 1135
X-Spam-Status: No, score=-14.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Record the behavioral change from XSA-552 here as well.

Take the opportunity and also update the original release's URL.

Amends: a00279bc19a8 ("xen: restrict registration of guest physical areas to the current vCPU")
Signed-off-by: Jan Beulich <jan@xenproject.org>
---
I have respective patches also queued for 4.21 and 4.20; I won't
post them separately unless explicitly asked to.

--- a/CHANGELOG.md
+++ b/CHANGELOG.md
@@ -4,7 +4,13 @@ The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/)
 
 The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/)
 
-## [4.22.0](https://xenbits.xenproject.org/gitweb/?p=xen.git;a=shortlog;h=staging) - 2026-07-30
+## [4.22.2](https://xenbits.xenproject.org/gitweb/?p=xen.git;a=shortlog;h=RELEASE-4.22.2)
+
+### Changed
+ - VCPUOP_register_{vcpu_time,runstate}_phys_area is no longer allowed against
+   remote vCPUs.
+
+## [4.22.0](https://xenbits.xenproject.org/gitweb/?p=xen.git;a=shortlog;h=RELEASE-4.22.0) - 2026-07-30
 
 ### Changed
  - Users of XEN_DOMCTL_createdomain/xc_domain_create() must now pass DOMID_ANY

