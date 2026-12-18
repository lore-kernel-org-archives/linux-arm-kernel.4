Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C18D9606A333
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 09:47:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=imFVFR6I;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=bQg59P+4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:In-Reply-To:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=eYnmlXnA5kKEFeIFmVoH47ygO6zDS2Tkazizem0DxGw=; b=imFVFR6IM8u/+7rvX8iYuXnwLd
	Rurd92gavD3oGz8FM3PNGc2HHJ0ayvzLrNL82bgSCWg4Ri/+YiwlhWOHRlFzPCy97I9b+H93gXigF
	+ptEj9HhepcJIqHCqzK4W23z5dMghxsL3vdg2z1UNKuitsZ/b2ubdlX9jk4AAvCXPb0UU0hwoG3b8
	UZnbVaxZ0TeQlGQU4+9e6bhnMvjzn6RyyQIg79QKMlsM+mLNC3pYh7i3FO/SIlJuBbEF0pWT1UxDU
	Iiy3pMKFtqvpgXEsGwZXlnD+EuVBUXi4kD+Z7wQDkKtR3P3QvqJ32Y91hLcaNUxn+ZvrvqHtXXE1+
	YT/CGgSQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeUYT-00000001swA-4AOR;
	Fri, 18 Dec 2026 09:47:13 +0000
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeUYR-00000001suw-45hE
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 09:47:13 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797587229;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=eYnmlXnA5kKEFeIFmVoH47ygO6zDS2Tkazizem0DxGw=;
	b=bQg59P+48WeUoyJObSmLj7qNW922J6lK9LTK+XxCDufEQ8O2VGX/SY5zEzzS7HWxvmVe9e
	SWkMY84FhNARrUfVb2r986k79IU01N5SCxBY8UN7122NK7gK1PmciKJKku3TR6db682iLk
	bbg7f/nyCXtMgEOAoxOw+1Pi026lN6w=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-16-DM4uv2THNEGbHXqXMXQi0w-1; Fri,
 18 Dec 2026 09:47:07 +0000
X-MC-Unique: DM4uv2THNEGbHXqXMXQi0w-1
X-Mimecast-MFC-AGG-ID: DM4uv2THNEGbHXqXMXQi0w_1797587225
Received: from mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.111])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 31A3019560A6;
	Fri, 18 Dec 2026 09:47:04 +0000 (UTC)
Received: from onestero-thinkpadp1gen7.tpbc.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with SMTP id 0C2951800286;
	Fri, 18 Dec 2026 09:47:01 +0000 (UTC)
Received: by onestero-thinkpadp1gen7.tpbc.csb (nbSMTP-1.00) for uid 13628
	oleg@redhat.com; Fri, 18 Dec 2026 10:47:03 +0100 (CET)
Date: Fri, 18 Dec 2026 10:47:00 +0100
From: Oleg Nesterov <oleg@redhat.com>
To: Wei-chung Hsu <weihsu@google.com>
Cc: Russell King <linux@armlinux.org.uk>,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
	kees@kernel.org, arnd@kernel.org
Subject: Re: [PATCH] ARM: ptrace: return -ENOSYS for user-issued syscall(-1)
 when traced
Message-ID: <ayUA7nQZov12PfXn@redhat.com>
References: <20261209223459.3959288-1-weihsu@google.com>
 <CAAaw+0XPrRagpm0uHx=Lo5hL9VK6kYpnyt=-3_BDeXvLe5jJDQ@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
In-Reply-To: <CAAaw+0XPrRagpm0uHx=Lo5hL9VK6kYpnyt=-3_BDeXvLe5jJDQ@mail.gmail.com>
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.111
X-Mimecast-MFC-PROC-ID: acCdPPMLVyJd0xKmhKHWdqI4gKHeWYyxZXdwKlQbL2c_1797587225
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_014712_153432_399A8465 
X-CRM114-Status: UNSURE (   9.39  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: 0.5 (/)
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-7.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/17, Wei-chung Hsu wrote:
>
> Hi Russell, Oleg, Kees, Arnd,
>
> Gentle ping on this patch (+Cc Kees and Arnd since they were missed on
> the original send):

Hi Wei-chung,

Sorry, but I can't review this patch (although it look good to me)

This low-level change is arm-specific, and unfortunately I know absolutely
nothing about arm. I leave this to arm maintainers.

Oleg.


