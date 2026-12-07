Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90393606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 12:22:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Rl5eJYof;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ySUjqOC7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=vfrd/InV3xkZfv7rDPCGUKYrHXTy/4M3foo/RQr4qeQ=; b=Rl5eJYofqBzG9U/4evDUrwbzQv
	UeKve/d1nQ8lpEX/VDPP8LpCGsLElvoAKPOTZYWnrYcWDvWEngJgiXks6MNNorZKuE6KzRNFu7Jjs
	5imjvQqAew9eCHXZsi82OOVeh7t1pY3jiAz4BfipactvKCSeK6sEBZkdFFe6jCsQo3DND/B2Gyxz+
	gWXONiXKMTX6mziptf0GWjatRNpkqZoSp4LeAtap8akU8xcuJvoCe/JsqG0Bs4qPC5ixWNfO3tb2V
	M4BrItm56dHjzDxJccI5xtinN5NiftxGqQZLmrLUXPKiZ0UuHKIXwdoJQJaXtzZw1C8KtUC0DF/tE
	8a3TGr9A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaXjM-00000005aOo-1yFr;
	Mon, 07 Dec 2026 12:22:08 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaXjL-00000005aOK-27sa
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 12:22:07 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id ED795407B9;
	Mon,  7 Dec 2026 12:22:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7B6861F00A12;
	Mon,  7 Dec 2026 12:22:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796646126;
	bh=vfrd/InV3xkZfv7rDPCGUKYrHXTy/4M3foo/RQr4qeQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ySUjqOC7wf+PZRZVbwGGWO/Se6m+1WRA9P1wacEItrOpifxXjjS8rgU6rAPUvwCdS
	 FJI/nhgxolGHCH0/UbPl8Df6TPlvKtTzRgg7D124hzEmjHkGLesuDOPdlf9hKRLvu9
	 E0H0dERPRI9ra9n4ju+dJcP5FVEzrnExG4hmReF4=
Date: Mon, 7 Dec 2026 21:22:04 +0900
From: Greg KH <gregkh@linuxfoundation.org>
To: Xinsheng Zhu <xinsheng.zhu.ny@gmail.com>
Cc: linux-usb@vger.kernel.org, nkapron@google.com, daniel@zonque.org,
	haojian.zhuang@gmail.com, robert.jarzmik@free.fr,
	bigeasy@linutronix.de, clrkwllms@kernel.org, rostedt@goodmis.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rt-devel@lists.linux.dev
Subject: Re: [PATCH usb-next v4] usb: gadget: pxa27x_udc: fix request
 completion locking on PREEMPT_RT
Message-ID: <2026120724-appliance-resident-91e6@gregkh>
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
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
> 
> Fixes: 5e23e90f3388 ("USB: pxa27x_udc: Fix deadlocks on request queueing")
> Signed-off-by: Xinsheng Zhu <xinsheng.zhu.ny@gmail.com>

What about this patch:
	https://lore.kernel.org/r/20261204185128.1688263-1-praneethb2002@gmail.com

?

