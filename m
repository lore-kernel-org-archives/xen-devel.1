Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C69D606A31D
	for <xen-devel@archiver.kernel.org>; Sun, 13 Dec 2026 14:23:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=On/z+VrT
Received: from list by lists.xenproject.org with outflank-mailman.1528445.1712079 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xckTl-0004SJ-J5; Sun, 13 Dec 2026 14:23:09 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1528445.1712079; Sun, 13 Dec 2026 14:23:09 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xckTl-0004SC-GM; Sun, 13 Dec 2026 14:23:09 +0000
Received: by outflank-mailman (input) for mailman id 1528445;
 Sun, 13 Dec 2026 14:23:08 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <haseebashraf091@gmail.com>) id 1xckTk-0004S6-JX
 for xen-devel@lists.xenproject.org; Sun, 13 Dec 2026 14:23:08 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xckTj-00BRcI-Sq
 for xen-devel@lists.xenproject.org; Sun, 13 Dec 2026 15:23:07 +0100
Received: from [10.42.69.9] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <haseebashraf091@gmail.com>)
 id 6b1eaa32-e002-0a2a0a5209dd-0a2a4509b2c2-8
 for <xen-devel@lists.xenproject.org>; Sun, 13 Dec 2026 15:23:07 +0100
Received: from [209.85.214.182] (helo=mail-pl1-f182.google.com)
 by tlsNG-bad1c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <haseebashraf091@gmail.com>)
 id 6b1eaa4a-be1a-0a2a45090019-d155d6b6f15a-3
 for <xen-devel@lists.xenproject.org>; Sun, 13 Dec 2026 15:23:07 +0100
Received: by mail-pl1-f182.google.com with SMTP id
 d9443c01a7336-2f045b921caso14365105ad.3
 for <xen-devel@lists.xenproject.org>; Sun, 13 Dec 2026 06:23:07 -0800 (PST)
Received: from PKL-HASEEBA-LT.. ([223.123.13.152])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b8bf05aa10sm11904385a91.10.2026.12.13.06.22.57
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 13 Dec 2026 06:23:05 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=20260707 header.d=gmail.com header.i="@gmail.com" header.h="Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797171786; x=1797776586; darn=lists.xenproject.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/Ok3xLalEusQjXEIX2458DaA1RmLZU9CPgc6mVKRS5Q=;
        b=On/z+VrTfzGU4qEFS7nGVnyLy2j8wjBZn4ZEXAT58tANh7CsiltE3fCiAkFZ+eBKSr
         23AzO+zCh9ecP4/4ac99kKD6FqbZSbgD0oiK5TN3qqciZlJaq15wPGOvj1aPNfkHnxix
         TIK2MkMy8RbkXTLsLmtowSyoXep1ZQc3AbtBFdfiqtBlI2YLUH14JCUZx+mghLKLwBnQ
         ITHcVQa5D6+2kVVU0dcFmrRnHVK2zVf7uhwdgmbRDloZAuVHoUx9zvAOAJKXlZI00Bhq
         Q/UuLcY1oewJTbdVYWwgdMlz22gq9h8iW4WqVOtBOuhTZdWmBH9xDiIC9czoE7cqc94V
         KPgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797171786; x=1797776586;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/Ok3xLalEusQjXEIX2458DaA1RmLZU9CPgc6mVKRS5Q=;
        b=dzX3fN2ZUgBVcDMD7SGX/taf6kd1sLlxsEe6XPMOMesnlsTh4WSsO4ROfimEshtg1N
         oLFevSWshdqCnWoW6aje2btAKHrAX709D4pBbJ0qvSD966tFlJh1VEKEnxTH2cwDo5ib
         CE58CL0JaPLBPdkcox8mGqLajVLxlhiWwQlYSB0rNFJbcsYgmwIG9vJ3ydQbCjotDph/
         lZIFxyIkCKsgakv4cM+QWB9o5LShC8FTwzgsp5US3np+5CdEq2FE+/I0io7QoMFj002S
         jgNNE4eARMp7fB3QwFtafyRMuamQUprfr5b4fbqDphKE0AVROF0ZynDhqzk5nCczUqCw
         JFPA==
X-Gm-Message-State: AB4q+uH7LDXFsAmOKugw0h8XOZgywbRn8jF8uI7FaNldfrlY0wvs78cz
	H+rQq26RuT4d3RWfG0m6BPiS69BoOa449B7CRTefv0ESRWZY3GV1IxLItHtKKQ==
X-Gm-Gg: AZFdTZesjY6RJsQOYnR+PA6nV/Ctc1HeF/Gl89HiSNT1LWTHjJ74VWE75DHduhsHP0O
	O9tYGvulivi4iSnts8yCj9qLDEf673z0v/5Eug/DZbt3vHTc+P3Vem2ufU0lrUXKK3y6HqoFqDB
	nd4Q8hxSFZBuzuMf3oVuEDBimMw3BW86ic9BdVbudiBGtc1y50hU8R0svycMLxZNNrtI3IDQ4ay
	XmUFfOBpWJwtyWAeIi+/T8ctLG3KMvtt7AMk9+B+hrFvhHDS6FJ5l+xv3FBexYAET+2CXxTSxso
	fuTgJ4ytON+u9vlwneoHuMpj/VnVQAjSHmMokA4hc0GcR1pLO76xOuyQKyb7IeyApX9VabA8cLu
	aT+QKUH3whEoQJWi5V8E7JZUZ000WrXTteCMZYzCdpBXEasn25sIzDQRYGcmFYMV8dbVcCL3/R3
	xUs/ClQgefYUYnHU8OAYzB7M+iFGRNt5MIw7de5T/A4p17xs+hSnrl2bHH1plThLzAc9iQ+FD80
	0JIYZaePsQ74LgGfQPnR5AydXUDztTzWefEDJIgQcxwfLXy/58GcO12/YM53NUpauzN5w4+wFUF
	yYhfGSm5mw8kiHmZEW0kmBxjoYfSo0AqssrPhv9nCE2u4mWYs02AlSmbhP6rTLMKzJlncOIFh8/
	XUQwwZklZa3VNoEMslu/9Lu80H8bmNN2bXNOGX5w/BwM1VYjrEg==
X-Received: by 2002:a17:90b:1e51:b0:3b0:bc3c:3e7 with SMTP id 98e67ed59e1d1-3b8e9fd8976mr2913676a91.10.1797171785705;
        Sun, 13 Dec 2026 06:23:05 -0800 (PST)
From: Haseeb Ashraf <haseebashraf091@gmail.com>
To: xen-devel@lists.xenproject.org
Cc: Jan Beulich <jbeulich@suse.com>,
	Stefano Stabellini <sstabellini@kernel.org>,
	Haseeb Ashraf <haseeb.ashraf@siemens.com>,
	julien@xen.org,
	bertrand.marquis@arm.com,
	michal.orzel@amd.com,
	Volodymyr_Babchuk@epam.com,
	andrew.cooper3@citrix.com,
	anthony.perard@vates.tech,
	roger@xenproject.org,
	oleksii.kurochko@gmail.com,
	community.manager@xenproject.org,
	dpsmith@apertussolutions.com
Subject: Re: [XEN][PATCH v5 0/8] xen/arm: narrow stage-2 TLB invalidation and batch physmap updates
Date: Sun, 13 Dec 2026 19:22:50 +0500
Message-ID: <20261213142251.513516-1-haseebashraf091@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1795336377.git.haseebashraf091@gmail.com>
References: <cover.1795336377.git.haseebashraf091@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
X-purgate-ID: tlsNG-bad1c0/1797171787-3BAD0034-5EC67BC8/0/0
X-purgate-type: clean
X-purgate-size: 414
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Jan and Stefano,=0D
=0D
Sorry I couldn't reply earlier.=0D
=0D
Thank you both for taking the time to review the series and for your detail=
ed feedback. Stefano, thank you for accepting patches 1, 4 and 5.=0D
=0D
I have now sent v6, which addresses the feedback from both of you:=0D
https://lore.kernel.org/all/20261213141537.510757-1-haseebashraf091@gmail.c=
om/=0D
=0D
Best regards,=0D
Haseeb=0D

