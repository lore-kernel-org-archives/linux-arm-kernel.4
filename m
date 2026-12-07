Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7833F606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 12:20:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YtHv9hsR;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=MCoB2+wS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=4tf5w6UvxqWRi9hYWx74MoaegL684FFlKWBlM22vnnY=; b=YtHv9hsRZGxC6/W0bVfBvGLjOn
	Mp5JhvJCmlHXH5aWUBP/HTA9wiaXcuvm7+wiqvv1RM03hTGPT6i+qTnincXSfxcSzeknfdT2bCMzm
	fczlOp5Brd0Yk+24cEsaJpCcBz2VuBCfLhzbKgh76MoNsrzBcR5h/nKcsXRhXojTiryxeY3X5fhva
	d4WUZWyga+rME6u2KdSnOP17BqtftnPKEWLc2cClFu51TJaELzrk4t+nfCV1r59lVw6P9szM2f2GC
	nAGUw0Vq1c9RNDKOKqWtk1UvQ0OksYMpWEhLy4X3z+WqYxOuGQWNYSupGdjk+4dODGQaTLsztbfsg
	Z89ZsZgQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaXi1-00000005aDE-051q;
	Mon, 07 Dec 2026 12:20:45 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaXhz-00000005aCr-04Ue
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 12:20:43 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id BC48861894;
	Mon,  7 Dec 2026 12:20:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1B6F71F00936;
	Mon,  7 Dec 2026 12:20:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796646041;
	bh=4tf5w6UvxqWRi9hYWx74MoaegL684FFlKWBlM22vnnY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=MCoB2+wSva79ngrPC4QIwfRRIDYtuP21T9d7tAn9t28NOGJty8qZ8OBS65Oy2LaOS
	 wmnxUNakhI98iY7bHGH8VbxC5F3BmSnhmmlJPsNKHKF3X8k50APfQMyF2hk3r7fOuU
	 OWyoaFl94320h5c3/iI8kquVqd8NBMEfqO0HsIDE=
Date: Mon, 7 Dec 2026 21:20:39 +0900
From: Greg KH <gregkh@linuxfoundation.org>
To: Xinsheng Zhu <xinsheng.zhu.ny@gmail.com>
Cc: linux-usb@vger.kernel.org, nkapron@google.com, daniel@zonque.org,
	haojian.zhuang@gmail.com, robert.jarzmik@free.fr,
	bigeasy@linutronix.de, clrkwllms@kernel.org, rostedt@goodmis.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rt-devel@lists.linux.dev
Subject: Re: [PATCH usb-next v4] usb: gadget: pxa27x_udc: fix request
 completion locking on PREEMPT_RT
Message-ID: <2026120724-unworldly-frugally-36c1@gregkh>
References: <20261205232247.38270-1-xinsheng.zhu.ny@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261205232247.38270-1-xinsheng.zhu.ny@gmail.com>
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Dec 05, 2026 at 06:22:47PM -0500, Xinsheng Zhu wrote:
> req_done() explicitly disables local interrupts around
> usb_gadget_giveback_request(). The completion callback may acquire
> spinlocks, which become sleeping locks on PREEMPT_RT and cannot be
> acquired with interrupts disabled.
> 
> Use spin_unlock() and spin_lock() around the giveback, following
> the locking pattern introduced in commit 8d63c83d8eb9
> ("USB: gadget: dummy-hcd: Fix locking bug in RT-enabled kernels")
> and commit 09bf21bf5249 ("usbip: Fix locking bug in RT-enabled kernels").
> This keeps interrupts disabled during the giveback on non-RT kernels
> without explicitly disabling them on PREEMPT_RT.
> 
> Require ep->lock to be held when calling req_done(),
> ep_end_in_req() and ep_end_out_req(). Acquire the lock in the
> previously unlocked EP0 completion paths to protect both request
> removal and endpoint statistics updates.
> 
> pxa_ep_dequeue() drops ep->lock after finding the request but
> before removing it from the queue. A concurrent completion may
> retire and free the request in this window. Keep ep->lock held
> across the request lookup and removal.
> 
> Remove the now unnecessary pflags parameter from the completion
> helpers, update their kernel-doc and add lockdep_assert_held()
> to req_done() to check its locking contract.

How was this tested, on real hardware?

> Fixes: 5e23e90f3388 ("USB: pxa27x_udc: Fix deadlocks on request queueing")
> Signed-off-by: Xinsheng Zhu <xinsheng.zhu.ny@gmail.com>
> ---
> Changes in v4:
> - Require ep->lock to be held on entry to req_done(),
>   ep_end_in_req() and ep_end_out_req().
> - Move lock acquisition to the previously unlocked EP0 completion
>   paths to also protect endpoint statistics updates.
> - Remove the locked parameter from the completion helpers.
> - Add lockdep_assert_held() to req_done().
> - Update the corresponding kernel-doc and call sites.
> 
> v3: https://lore.kernel.org/r/20261205214738.93588-1-xinsheng.zhu.ny@gmail.com
> 
>  drivers/usb/gadget/udc/pxa27x_udc.c | 84 ++++++++++++++---------------
>  1 file changed, 42 insertions(+), 42 deletions(-)
> 
> diff --git a/drivers/usb/gadget/udc/pxa27x_udc.c b/drivers/usb/gadget/udc/pxa27x_udc.c
> index 9fd079cb65c6..32285d66393e 100644
> --- a/drivers/usb/gadget/udc/pxa27x_udc.c
> +++ b/drivers/usb/gadget/udc/pxa27x_udc.c
> @@ -650,16 +650,15 @@ static void ep_del_request(struct pxa_ep *ep, struct pxa27x_request *req)
>   * @ep: pxa physical endpoint
>   * @req: pxa request
>   * @status: usb request status sent to gadget API
> - * @pflags: flags of previous spinlock_irq_save() or NULL if no lock held
>   *
> - * Context: ep->lock held if flags not NULL, else ep->lock released
> + * Context: ep->lock held with spin_lock_irqsave().
>   *
> - * Retire a pxa27x usb request. Endpoint must be locked.
> + * Retire a pxa27x usb request. Temporarily release the endpoint
> + * lock around the completion callback and return with it held.
>   */
> -static void req_done(struct pxa_ep *ep, struct pxa27x_request *req, int status,
> -	unsigned long *pflags)
> +static void req_done(struct pxa_ep *ep, struct pxa27x_request *req, int status)

No __must_hold()?

>  {
> -	unsigned long	flags;
> +	lockdep_assert_held(&ep->lock);

Why?  Shouldn't __must_hold() catch this?

>  
>  	ep_del_request(ep, req);
>  	if (likely(req->req.status == -EINPROGRESS))
> @@ -672,48 +671,46 @@ static void req_done(struct pxa_ep *ep, struct pxa27x_request *req, int status,
>  			&req->req, status,
>  			req->req.actual, req->req.length);
>  
> -	if (pflags)
> -		spin_unlock_irqrestore(&ep->lock, *pflags);
> -	local_irq_save(flags);
> +	spin_unlock(&ep->lock);

So you have a function that releases and then grabs the lock?  That's an
anti-pattern, I'm amazed that a LLM generated that :(

And no irq issues?

>  	usb_gadget_giveback_request(&req->udc_usb_ep->usb_ep, &req->req);
> -	local_irq_restore(flags);
> -	if (pflags)
> -		spin_lock_irqsave(&ep->lock, *pflags);
> +	spin_lock(&ep->lock);
>  }
>  
>  /**
>   * ep_end_out_req - Ends endpoint OUT request
>   * @ep: physical endpoint
>   * @req: pxa request
> - * @pflags: flags of previous spinlock_irq_save() or NULL if no lock held
>   *
> - * Context: ep->lock held or released (see req_done())
> + * Context: ep->lock held with spin_lock_irqsave().

Again, __must_hold().  Seems LLMs don't know about that either :(

thanks,

greg k-h

