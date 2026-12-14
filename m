Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7136C606BF7F
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 09:08:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fyvusmoQ;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y/Qoi7da
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=tK4hKK9Piac9c21miiHZsAaaroE0K2s46mh/tdMlcj4=; b=fyvusmoQx96B99p0Lqp7X1NX0j
	jI5ilO1nwhsFB36Jtn7FVqfzrcigRI14yl8VNZRPuqQ3NnMK3wv4n4dnFaInLzxYCkUpk7ZHAkybR
	f6ntfmfC17eh054MvLVr2z3GCAw1fbHReAE2Z58sigPkWJ3k1yHb590JHdmPDpDFQ4KuSrVwo3851
	k89mVJkScw5JwJXVkYNU77REt1Hrs8oeTFlPJ1aLrlcHZscaxSil91KL7Sdp3klG4xHc9CjwgqmBI
	kHfQY2Pv583guPf1hPpuW5xveh+FqV4VzzU8PzoZ1vARCoqkdoB42NoYKYSmpf5lhPKYN/wit+RZ5
	/jE94ByQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd22m-00000006oiC-3C7A;
	Mon, 14 Dec 2026 09:08:28 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd22P-00000006o0I-3HfN;
	Mon, 14 Dec 2026 09:08:05 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 376A860D05;
	Mon, 14 Dec 2026 09:08:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 703C91F01D70;
	Mon, 14 Dec 2026 09:08:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239284;
	bh=tK4hKK9Piac9c21miiHZsAaaroE0K2s46mh/tdMlcj4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Y/Qoi7daNFP4KOJOtl48sMlGVbgXFlXeGt51NcHcaSOMFFNWZVg/VOBtoSZ90vIzh
	 Kx11q5luQ8uXtUdGC/F3xUui3GYmgGI5YbV8S0wEoe50eEf8kM9AtR6VG8ff9vq8Wj
	 sQjpyDoPbhO+nGe8uwLQ9RGgsveiFWEVVhaTo/pb8tfu/dhO5UKLfSfSbC42Iujva8
	 1LF7umr2BLZ8gaAm4sw4EaDkrg30HDmIclCbu4IJxhc3pb6jLzoqtB/bkA5PW1oi9v
	 JlDYa3ktQns2qdnZfoSRqGh03uIZc5DLryOvH3x114ZtAZ67CQCCEhJ2zzwtpcVJd2
	 QCjIcPz5vedrw==
Date: Mon, 14 Dec 2026 10:08:02 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: Jassi Brar <jassisinghbrar@gmail.com>, 
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, linux-rpi-kernel@lists.infradead.org, stable@vger.kernel.org, 
	Ray Jui <ray.jui@broadcom.com>, linux-arm-kernel@lists.infradead.org, 
	Scott Branden <scott.branden@broadcom.com>, linux-kernel@vger.kernel.org, 
	Florian Fainelli <florian.fainelli@broadcom.com>
Subject: Re: [PATCH] mailbox: bcm2835: fix NULL deref in IRQ handler during
 probe
Message-ID: <20261214-eminent-bullfinch-of-defiance-9be5d6@quoll>
References: <20261211192607.2249341-1-yuanfuxie@stu.pku.edu.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261211192607.2249341-1-yuanfuxie@stu.pku.edu.cn>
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Sat, 12 Dec 2026 03:26:05 +0800, Yuanfu Xie wrote:
> bcm2835_mbox_probe() calls devm_request_irq() at
> drivers/mailbox/bcm2835-mailbox.c:159 and allocates
> mbox->controller.chans at :170 (master b3b75d4f18c4).  The request passes
> IRQF_NO_SUSPEND but not IRQF_NO_AUTOEN, so __setup_irq()
> (kernel/irq/manage.c:1771) starts the line before devm_request_irq()
> returns and the handler can run while probe is still between the two
> statements.
> 
> bcm2835_mbox_irq() takes &mbox->controller.chans[0] (:70) and hands it
> to mbox_chan_received_data() (:75), which dereferences chan->cl
> (drivers/mailbox/mailbox.c:152).  chans is NULL in that window, so the
> first access is a read of struct mbox_chan.cl at offset 16 of a NULL
> pointer:
> 
>  BUG: KASAN: null-ptr-deref in mbox_chan_received_data+0x1c/0x50
>  Read of size 8 at addr 0000000000000010 by task repro/85
>  Call Trace:
>   <TASK>
>   mbox_chan_received_data+0x1c/0x50
>   bcm2835_mbox_irq+0x8b/0xe0 [bcm2835_mailbox]
>   __handle_irq_event_percpu+0x115/0x430
>   handle_irq_event+0x59/0xc0
>   handle_level_irq+0x120/0x250
>   handle_irq_desc+0x60/0x80
>   ...
>   </TASK>
>  BUG: kernel NULL pointer dereference, address: 0000000000000010
>  Oops: Oops: 0000 [#1] SMP KASAN NOPTI
> 
> The interrupt is level-triggered and probe neither clears the pending
> message nor the receive enable bit, so the window is reached when the
> firmware or a previous kernel (kexec) leaves MAIL0_CNF bit0 set and a
> message in the FIFO before the driver binds.  Nothing on the path checks
> chans, the controller registration or chan->cl; the MAIL0_STA
> FIFO-not-empty test (:72) is the condition that lets the handler
> proceed, not a guard, and probe and the handler share no lock.  A driver
> binding is required, so an unprivileged user cannot reach this.
> 
> Moving the allocation earlier is not enough on its own: chan->cl is set
> only by __mbox_bind_client() (drivers/mailbox/mailbox.c:367), and no
> client can bind before devm_mbox_controller_register() at :174, so cl is
> NULL for the whole window wherever chans is allocated.  Clear MAIL0_CNF,
> which gates the receive interrupt, before the handler is installed - the
> write bcm2835_shutdown() already does at :106 - and move the chans
> allocation and the rest of the controller setup ahead of
> devm_request_irq().  bcm2835_startup() (:97) enables the interrupt again
> once a client is bound, and by then cl is set.
> 
> Fixes: 0bae6af6d704 ("mailbox: Enable BCM2835 mailbox support")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
>  drivers/mailbox/bcm2835-mailbox.c | 11 ++++++-----
>  1 file changed, 6 insertions(+), 5 deletions(-)
> 
> Tested in a QEMU guest on a v7.3 kernel with KASAN and lockdep, with the
> bcm2835-mailbox module built out of tree from an unmodified v7.3 source
> and bound to a stub platform device.  A kretprobe held the probe for 3 s
> right after request_threaded_irq(); inside that window a stub kernel
> thread called generic_handle_irq() on the line, the same path into the
> driver as a hard interrupt (handle_level_irq -> handle_irq_event ->
> __handle_irq_event_percpu -> action->handler).  The report above appeared
> in 4/4 runs.  With this patch the same test gave no report in 2/2 runs
> (the stub observed MAIL0_CNF cleared by the driver and did not deliver).
> The two failure returns left in probe (the chans allocation and
> devm_request_irq) both unwind through devm; no new resource needs to be
> released by hand.  checkpatch --strict reports 0 errors, 0 warnings and
> 1 check (the alignment of the moved devm_request_irq() continuation
> line), the same check checkpatch reports on the unmodified file.  The
> order is the same on master b3b75d4f18c4, where the patch applies.
> 
> A reproducer is available privately on request.
> 

You sent multiple independent patches, to multiple independent
subsystems. The amount of these patches clearly suggest this was
AI generated and most likely not tested.

More importantly, you sent all this work without properly organizing
relevant patches into patchsets. This makes reviewing difficult
and might cause multiple reviewers to address the same issue.
Replying to the entire set is impossible and requires handling each
patch independently, instead of applying or discarding the set.
Maintainers also won't see the bigger picture of your work. Quite
worrying.

Please read kernel documentation BEFORE posting more work. It will
explain you how to identify subsystems, how to organize your work per
subsystem (so a patchset grouping multiple patches with a short cover
letter), how to document the issue discovery method and what was
or was not tested.

It looks like you are doing the same approach as infamous last try from vulab.
To remind: some maintainers marked everything from vulab as spam. Lesson to
learn for you (my expectation was that you should NOT repeat known and obvious
mistakes, but clearly doing any homework before posting thousands of emails is
too much to ask).

Best regards,
Krzysztof





