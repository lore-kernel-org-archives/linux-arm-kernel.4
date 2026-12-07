Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F306B606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 11:45:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KNB+TFyp;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=1m0chtvg;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=bo7bDowy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=hgOWPD1F4S6ar7VoA2f9ybPUzkoH9PB3oCgjHjAEFqM=; b=KNB+TFypqRMnu8/ACLfs2cB9HZ
	3Z7WsfbWL+P6zoNB3asHMN8KhJ2P7UyCA986edmS3zF8S27uoy+pvfxBiLuxk5rK9kZqz1hEH16KX
	pANRnzLjUqTQYzg+MqYlMawBL4yvAsz9Zf3OMtWb5qQHnklWa30YVYC/Ihbf3bSgTd8WkJ0vir3s1
	5LBJrCkyHQGYbzqXfHY/h2CSzFf2drTINvjqZY95Lm1KqqQogbyLfhxk16fImRtk+MHp/Uob4IFSF
	7Xx3Zh67oYzcknMViOx6GTVwFfuFtTyuFR5N+sLXBPyuhrWOvafymI2lednp+3Rvcmb51x5zqjg4B
	j7mZxYsQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaX9Q-00000005Q3u-4Bzv;
	Mon, 07 Dec 2026 11:45:01 +0000
Received: from galois.linutronix.de ([193.142.43.55])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaX9O-00000005Q1j-0G23
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 11:44:59 +0000
Date: Mon, 7 Dec 2026 12:44:51 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796643893;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=hgOWPD1F4S6ar7VoA2f9ybPUzkoH9PB3oCgjHjAEFqM=;
	b=1m0chtvgCM0cFrKApxgkoUn09/pqV3rVIm9QHsDl9Vwgw/QI60AuooluBRUfOH4tGPySYR
	aERheRQtLkGwEIgpWga1ILTkHj9BR6A892scqRoRn4pzwHuwNbFsVcQOUs9lo2kroLj9Td
	FftTsKuGyEmz71jIUZICw82xCvk7T0PFhjwlQ/RL9zbVMeZjYEhMmzPiPIViA+QbcqhY5A
	hg18Dei4j1SMFR8scshGXERZ3m+FaLmGxHDnevKMeVqTZaiDWdAgwd/LLWwKIGoBz/LKu8
	UFgHUJtTKDWTbyV/cN0pDT0P5Cg182g1HG2F7oFpHM+RtiWIdR3imyRNI0QJMg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796643893;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=hgOWPD1F4S6ar7VoA2f9ybPUzkoH9PB3oCgjHjAEFqM=;
	b=bo7bDowy7zIZWgBD4F9UgNfkC0L/tdawutPTbH38io50wpLsAHCf7w7pA348JYzVE8jE4l
	S4BvvBzcFdxL5EBQ==
From: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
To: Xinsheng Zhu <xinsheng.zhu.ny@gmail.com>
Cc: linux-usb@vger.kernel.org, nkapron@google.com,
	gregkh@linuxfoundation.org, daniel@zonque.org,
	haojian.zhuang@gmail.com, robert.jarzmik@free.fr,
	clrkwllms@kernel.org, rostedt@goodmis.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rt-devel@lists.linux.dev
Subject: Re: [PATCH usb-next v4] usb: gadget: pxa27x_udc: fix request
 completion locking on PREEMPT_RT
Message-ID: <20261207114451.qL-sLis6@linutronix.de>
References: <20261205232247.38270-1-xinsheng.zhu.ny@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261205232247.38270-1-xinsheng.zhu.ny@gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_034458_248332_C1F3CE71 
X-CRM114-Status: GOOD (  10.81  )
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

On 2026-12-05 18:22:47 [-0500], Xinsheng Zhu wrote:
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

Looks reasonable. Was this tested on real hardware?

> Fixes: 5e23e90f3388 ("USB: pxa27x_udc: Fix deadlocks on request queueing")
> Signed-off-by: Xinsheng Zhu <xinsheng.zhu.ny@gmail.com>

Reviewed-by: Sebastian Andrzej Siewior <bigeasy@linutronix.de>

Sebastian

