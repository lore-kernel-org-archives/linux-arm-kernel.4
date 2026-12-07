Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28CDD606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 13:35:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mfVi9D2a;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=TTc7Ml+i;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=h0gAUZCp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=hyr9N1qVpsbSprp3RCiIGTLotPZ40rI2/dPtqN9T1cI=; b=mfVi9D2aGRX8O2/aCgwyzPVLuk
	HARPqL6c9p8TOqm5qYPttVpigegRkgZVSC76NBr1A3shX7SbNalQXtuaJ73eTbOmVrXhnvAN1BAgM
	2ZfrZpa5zCigC/8YvEbYVrjpr2qwXj8iUdg5lzbrKCl7TvJq2coU1jYQ8nVE7FlwYD/wTDEoEU0kc
	J5M5K3ZIN+Ny79FJxHlJNkNJK2+VKbPxXq9Ihh8KaJP/ncNqTvBfZXve6p2vIK/R2BF55a7dZP72f
	VydYJ5lBudCyt8tKXM0bYiSlwkgDzX5tJAq/4vq8GGZZteIyWDgk4H+t2YMJxXiAWQwVA7RhFxMKn
	7oJGcRYg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaYsA-00000005p0l-3tt0;
	Mon, 07 Dec 2026 13:35:18 +0000
Received: from galois.linutronix.de ([193.142.43.55])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaYs7-00000005ozx-0MMe
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 13:35:17 +0000
Date: Mon, 7 Dec 2026 14:35:10 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796650512;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=hyr9N1qVpsbSprp3RCiIGTLotPZ40rI2/dPtqN9T1cI=;
	b=TTc7Ml+ibqAxMtHuOqFh3QfAr2avo7QZ4J8oS+3V9GD4e00FsmIp3WmuwwICdyxsnfIirs
	4Uh8plWo6mhPjj+J+DfE5fWih3EBdafiP9PDC7lnwLxyI/h+G4e20x5Iazp712oZivWrCm
	GVwr8b3Hv1/KvFxjxwb2j1cIkSelO+wdohjk+BmICsBpl0mLho0kTnwxLShHQpG4CN04Dm
	vQWYSnrKhLH6AGa+atHqi4sQAcVJZUexHAqgv3blTJeOU8th8HF5nDCf7EDyMADnrdeqJM
	RrMKOjftrmAD22XXgh+IBJ+qDRDYvZva5ErlCv03IZ7AQ/4W3uKJuY0ZIWweag==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796650512;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=hyr9N1qVpsbSprp3RCiIGTLotPZ40rI2/dPtqN9T1cI=;
	b=h0gAUZCp/Fd+s8t4Yh9lb9lswI5zw+yK83J/HiEaZw117iKqLjm+7FFeTWdQ5WH+trVNPf
	WU6RhLiMXh3JtGDg==
From: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
To: Greg KH <gregkh@linuxfoundation.org>
Cc: Xinsheng Zhu <xinsheng.zhu.ny@gmail.com>, linux-usb@vger.kernel.org,
	nkapron@google.com, daniel@zonque.org, haojian.zhuang@gmail.com,
	robert.jarzmik@free.fr, clrkwllms@kernel.org, rostedt@goodmis.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rt-devel@lists.linux.dev
Subject: Re: [PATCH usb-next v4] usb: gadget: pxa27x_udc: fix request
 completion locking on PREEMPT_RT
Message-ID: <20261207133510.BPBjFazG@linutronix.de>
References: <20261205232247.38270-1-xinsheng.zhu.ny@gmail.com>
 <2026120724-unworldly-frugally-36c1@gregkh>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <2026120724-unworldly-frugally-36c1@gregkh>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_053515_286374_325DDA70 
X-CRM114-Status: UNSURE (   9.60  )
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
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-07 21:20:39 [+0900], Greg KH wrote:
> > -static void req_done(struct pxa_ep *ep, struct pxa27x_request *req, int status,
> > -	unsigned long *pflags)
> > +static void req_done(struct pxa_ep *ep, struct pxa27x_request *req, int status)
> 
> No __must_hold()?
> 
> >  {
> > -	unsigned long	flags;
> > +	lockdep_assert_held(&ep->lock);
> 
> Why?  Shouldn't __must_hold() catch this?

__must_hold() is static analyser and lockdep_assert_held() is lockdep.
Different tools but yes, it should.

> >  
> >  	ep_del_request(ep, req);
> >  	if (likely(req->req.status == -EINPROGRESS))
> > @@ -672,48 +671,46 @@ static void req_done(struct pxa_ep *ep, struct pxa27x_request *req, int status,
> >  			&req->req, status,
> >  			req->req.actual, req->req.length);
> >  
> > -	if (pflags)
> > -		spin_unlock_irqrestore(&ep->lock, *pflags);
> > -	local_irq_save(flags);
> > +	spin_unlock(&ep->lock);
> 
> So you have a function that releases and then grabs the lock?  That's an
> anti-pattern, I'm amazed that a LLM generated that :(
> 
> And no irq issues?

The lock must be dropped because the callback might enqueue another req
on that ep which would deadlock. I don't remember *why* exactly but the
callbacks are usually invoked with disabled interrupts. It is probably
because non-IRQ path such as "cancel" might skip _irqsave() on their
locking.

> greg k-h

Sebastian

