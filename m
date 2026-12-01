Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24FE0606A31A
	for <xen-devel@archiver.kernel.org>; Tue,  1 Dec 2026 09:09:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=iPHt4jPW
Received: from list by lists.xenproject.org with outflank-mailman.1508353.1701264 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYJrh-0003sZ-Qo; Tue, 01 Dec 2026 09:09:33 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1508353.1701264; Tue, 01 Dec 2026 09:09:33 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYJrh-0003sS-NJ; Tue, 01 Dec 2026 09:09:33 +0000
Received: by outflank-mailman (input) for mailman id 1508353;
 Tue, 01 Dec 2026 09:09:32 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <thuth@redhat.com>) id 1xYJrg-0003sF-AG
 for xen-devel@lists.xenproject.org; Tue, 01 Dec 2026 09:09:32 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xYJrf-008Q9L-Eu
 for xen-devel@lists.xenproject.org; Tue, 01 Dec 2026 10:09:31 +0100
Received: from [10.42.69.5] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <thuth@redhat.com>)
 id 6b0e8ec4-bab6-0a2a0a5309dd-0a2a45058148-42
 for <xen-devel@lists.xenproject.org>; Tue, 01 Dec 2026 10:09:31 +0100
Received: from [170.10.129.124] (helo=us-smtp-delivery-124.mimecast.com)
 by tlsNG-c201ff.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <thuth@redhat.com>)
 id 6b0e8ec9-4cb1-0a2a45050019-aa0a817c82c5-3
 for <xen-devel@lists.xenproject.org>; Tue, 01 Dec 2026 10:09:31 +0100
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com
 [209.85.128.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-623-rcj4m7YHMdOxW7TaFBBuNw-1; Tue, 1 Dec 2026 09:09:28 +0000
Received: by mail-wm1-f71.google.com with SMTP id
 5b1f17b1804b1-4a204ac318aso54553485e9.2
 for <xen-devel@lists.xenproject.org>; Tue, 01 Dec 2026 01:09:27 -0800 (PST)
Received: from [192.168.0.9] ([47.64.113.95]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb853a12acsm1014547565e9.8.2026.12.01.01.09.24
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 01 Dec 2026 01:09:25 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=mimecast20190719 header.d=redhat.com header.i="@redhat.com" header.h="From:Subject:Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:In-Reply-To:References:Autocrypt"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796116169;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
	bh=ZjfjAK8nN44GzZVCJf73KHEhyXHZBN7woggwUu744Ik=;
	b=iPHt4jPWiv3ZenlfEUqJt88itKtYFfo8jCzOK3laYEMBILlguL2Xn2ezltlgP9dAu7TPj1
	wp/+qmsYfcd4FGMWQkFWhIwwLNANbUFwWDtP9sbu/MVcGgRYiY99PXmYkB86Wcx4ttYl96
	XwYfznI8LtGqjy7g/6eg1nnsEBIN7GM=
X-MC-Rep: binary re single
X-MC-Unique: rcj4m7YHMdOxW7TaFBBuNw-1
X-Mimecast-MFC-AGG-ID: rcj4m7YHMdOxW7TaFBBuNw_1796116167
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796116167; x=1796720967;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZjfjAK8nN44GzZVCJf73KHEhyXHZBN7woggwUu744Ik=;
        b=0f52/eic0HbMCCT+pwhp0xJmExekjgGH2Ms9e7vEPkPhIbyFEXoXz7xqp96GDDP3YV
         OEH31XsSrJLXymejQYygcAIQyrf3Rlgka9cnd7bzpnWpJkzmZjeyuQHCHNnHMTNZnMNx
         LshxZ08Uft9UJCtBP58pidR0U2iJc2lCfObmJvo0xdws9fzLXp1tATxCLNfHXQPbaOo3
         u7LEOvQ5S5Rrrnkd2q1MDZv3vbxgiomKcr5VYdPqRn++avabztdujevEsFssU1fPbF/f
         +MgyJKxu6sUjHc0OBqgwaWzmgEkysdCHNNR4JH9jjIcOqOiC7zMtGVKqo4CUt6vXDuEb
         LDEA==
X-Forwarded-Encrypted: i=1; AL+hErG6D4lJ421aBbbw7aw0VJQX8fG2kR7PehCZYoB7OYKRWR6pR4Ijxvpxm83O3Hv29ZM5UFdHgFKn1D8=@lists.xenproject.org
X-Gm-Message-State: APuU4Z+v+CiXJv6UcLvlj/TiNWOtNmDjG7AsfOZrVOYADhyj1jcXt/Vy
	NsoVYucdNb5afVB+iVJQtJG5oy8SkaaQar3Gm4qJ6TjIxaYo1U3CDFbK8nuI/+xWNPogTz9O2Ll
	OlNhgh7zQpq0IQ086ujj+/OsvxCZIhkANsCZu1t5/W8Ps94nZzhz18UNXwRI/OkZq9Zia
X-Gm-Gg: AZFdTZdTWeAfsiL8mFR7T7aCU2w2UPsA8WLhilM8HgPCALsEkGwQZH3v4Dzv/rFd0z3
	aXgb03EKQbQxZXbvyjzoWxEa3iM46PYYG+ccqIA7alu+RcNsK/p4A6Xg/feJgRzZHTAOgkE8Bqy
	sj2JtwTXBVv9Ziq+58g5nfn/rXxnDH7PUuo1D1V6M8ciJKNwuGX6wCxqD4HCO68XrBCA0IMfz5d
	643p4l5oS5piPAZR9y1l0wRRIl+OSZvfGfBdZe46mnlzypHjbIDv8msQESEE81TuYDs5WfiUP1Q
	miqTOQXG0MZUiTkPfdnuFMJv1Nqhi7AiVJTEy/7SpQ78ryfba6Sfv85Ei2OGVgIDdO3ssUpwU8u
	h9eN7wSNXIxkPgQqb+x0guVp+5D37EO4riXB3bwi/5JI=
X-Received: by 2002:a05:600c:828e:b0:4a1:cd83:b23e with SMTP id 5b1f17b1804b1-4bb88786ddemr661716125e9.0.1796116166816;
        Tue, 01 Dec 2026 01:09:26 -0800 (PST)
X-Received: by 2002:a05:600c:828e:b0:4a1:cd83:b23e with SMTP id 5b1f17b1804b1-4bb88786ddemr661715865e9.0.1796116166439;
        Tue, 01 Dec 2026 01:09:26 -0800 (PST)
Message-ID: <9b4aaf96-958a-486d-b9f6-c4c5531c8e4b@redhat.com>
Date: Tue, 1 Dec 2026 10:09:24 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: Can xenfv-4.2 be removed nowadays?
To: Stefano Stabellini <sstabellini@kernel.org>
Cc: QEMU Developers <qemu-devel@nongnu.org>,
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>,
 Anthony PERARD <anthony@xenproject.org>,
 "Daniel P. Berrange" <berrange@redhat.com>, xen-devel@lists.xenproject.org,
 Paolo Bonzini <pbonzini@redhat.com>, "Michael S. Tsirkin" <mst@redhat.com>
References: <7b691889-f9a9-48bd-b671-af3f44cb97a7@redhat.com>
 <9649c8f9-0eec-a812-85d6-f858f5ac11b8@kernel.org>
From: Thomas Huth <thuth@redhat.com>
Autocrypt: addr=thuth@redhat.com; keydata=
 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
In-Reply-To: <9649c8f9-0eec-a812-85d6-f858f5ac11b8@kernel.org>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: RvIjHpfiz5FzXIF7hAM2GKiO0zqNLzHWIcFwtG9bMtw_1796116167
X-Mimecast-Originator: redhat.com
Content-Language: en-US
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-purgate-ID: tlsNG-c201ff/1796116171-732B32A1-12DB6659/35/111497
X-purgate-type: clean
X-purgate-size: 2258
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_1 autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Am 01.12.26 um 01:28 schrieb Stefano Stabellini:
> +xen-devel
> 
> On Fri, 27 Nov 2026, Thomas Huth wrote:
>>   Hi!
>>
>> As you might know, since a couple of releases, QEMU has the policy to treat
>> all versioned machine types older than 6 years as obsolete and disables them
>> automatically. The code then can be removed.
>>
>> This week, I started looking into removing the code of the old pc-q35-4.2 and
>> pc-i440fx-4.2 machine types - but I got stuck with the "xenfv-4.2" machine
>> since this is still calling the pc_i440fx_machine_4_2_options() function.
>>
>> Being a Xen ignorant, this was quite confusing for me: Why is there this old
>> "xenfv-4.2" machine, but not a newer one? Is it still used, or could it be
>> removed nowadays, too? Or if it could not get removed completely, could it get
>> replaced by a newer variant or non-versioned machine type instead?
> 
> Upstream Xen (libxl) does not use versioned machine types: it always
> passes "-machine xenfv". From that point of view, xenfv-4.2 as such
> could be removed.
> 
> However, since the removal of xenfv-3.1, "xenfv" is an alias of
> xenfv-4.2 (see 6ccf1e73fc). If we remove xenfv-4.2, "xenfv" goes away
> with it and HVM guests started by libxl fail with:
> 
>    qemu-system-i386: unsupported machine type: "xenfv"
> 
> So xenfv-4.2 cannot simply be dropped, but we could turn it into a
> non-versioned machine type. It would need to keep the current 4.2
> properties so that live migration and save/restore of existing guests
> keep working.

Uh, that's not how machine types are supposed to work in QEMU. We don't have 
any migration guarantees for non-versioned machine type. Actually, migration 
compatibility is exactly the reason for having versioned machine types. So 
we cannot simply drop the "-4.2" suffix here and guarantee that the machine 
type will stay stable!

So I think you should introduce a newer xenfv-12.0 machine type in the next 
release cycle, and make sure that Xen is using that one for the next couple 
of years (instead of relying on the non-versioned alias). Then, after some 
grace period, we should finally remove the xenfv-4.2 machine type and the 
old compat stuff from QEMU. WDYT?

  Thomas



