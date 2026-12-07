Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14D9D606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 13:51:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rW/rwMdv;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=F8hIRcWa;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=8LXKcXfK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=bO7AXoORr/Y+JoHkb6+x/wdg8O9TrFnK46IImkvPb0o=; b=rW/rwMdvKkOde9sSuR8bvCg6X/
	faOmZtqZpn8Gy5d9t1vU3I8JHEr2yXe9ItorWxyDXcV8Fhek6man061bi37fZpOFCP6R8Ro0qoeN5
	dmIRndbCi2nDxEOFU+ZT/7i4x0fxZRzDHvkOxomzh6XF4k+auG9gx7maKku9i0nbvJy+OK/BYDfl6
	f3ybGbH3Pycko2Qctkbpxx2/ZI/34Ihr47nuCaHeuwFFm8GwLu0ANVMKXVvZH1NKxOEAET0wjzoiX
	QMmdhuPFJ/5osiGrn6rRVoBC/izi648KXKZKSwD6un6nv3qanQozjlRUkCWmBZPizjxEr5neRvOSQ
	neUhLYVA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaZ7e-00000005rmQ-141S;
	Mon, 07 Dec 2026 13:51:18 +0000
Received: from galois.linutronix.de ([2a0a:51c0:0:12e:550::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaZ7a-00000005rly-2Qtf
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 13:51:16 +0000
Date: Mon, 7 Dec 2026 14:51:09 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796651471;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=bO7AXoORr/Y+JoHkb6+x/wdg8O9TrFnK46IImkvPb0o=;
	b=F8hIRcWaDtRzyVraghu+xwkalHmUQAFNRjCSzwT0CLqi8Yz7jgg7GsfEyartyYudmPLHK6
	QrfXJmm6YpchEEu60z8DZ01Y/JToMONSvwcj0QNashThQCCn9EQiQvI1blQ6ZYQjOTNXkB
	R27/jIQYQjLLPJ8f631oKIzDBaQ0QiTq4Rrea7ncnUtYhWytzRtIYGUoj6OQF6DgK7Oe7C
	bVh2E2qzc0ux9gSaOTgSBXBtMmFDalcYafbk6z9vvBfxbv78B4zsSJAzZN4YPfXxid3E79
	BnfW3WqMouzekpl6plvvFQ64oN+D22RC70egpeTvosmXni2wR1ZZra9sbs5sCg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796651471;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=bO7AXoORr/Y+JoHkb6+x/wdg8O9TrFnK46IImkvPb0o=;
	b=8LXKcXfK9btrJ/LiIcgAMNUDemuG/Auw09Pryk3VMl2FR4xFP2iLGu02JsFA1DuMfagG3I
	064jGRe+FVWW2SCA==
From: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
To: Greg KH <gregkh@linuxfoundation.org>
Cc: Xinsheng Zhu <xinsheng.zhu.ny@gmail.com>, linux-usb@vger.kernel.org,
	nkapron@google.com, daniel@zonque.org, haojian.zhuang@gmail.com,
	robert.jarzmik@free.fr, clrkwllms@kernel.org, rostedt@goodmis.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rt-devel@lists.linux.dev
Subject: Re: [PATCH usb-next v4] usb: gadget: pxa27x_udc: fix request
 completion locking on PREEMPT_RT
Message-ID: <20261207135109.fd2E52qu@linutronix.de>
References: <20261205232247.38270-1-xinsheng.zhu.ny@gmail.com>
 <2026120724-appliance-resident-91e6@gregkh>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <2026120724-appliance-resident-91e6@gregkh>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_055114_760319_0CA318AD 
X-CRM114-Status: UNSURE (   7.96  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -4.4 (----)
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-07 21:22:04 [+0900], Greg KH wrote:
> > Fixes: 5e23e90f3388 ("USB: pxa27x_udc: Fix deadlocks on request queueing")
> > Signed-off-by: Xinsheng Zhu <xinsheng.zhu.ny@gmail.com>
> 
> What about this patch:
> 	https://lore.kernel.org/r/20261204185128.1688263-1-praneethb2002@gmail.com
> 
> ?

So it seems that the error case pxa_ep_queue() removes the request
without any locking. I would suggest to add this _here_ since we get rid
of that local_irq_save().

Sebastian

