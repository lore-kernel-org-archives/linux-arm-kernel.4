Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1FC9606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 27 Dec 2026 19:05:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=q8m6u53W;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Gvk188a0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=yol43wGxwaohZsK7PcYQZrI4UCUbk1eobvGPpI1beOg=; b=q8m6u53WmIJZZPuQgCt0NoW6mL
	w2dtsKvseeGWRq3mPUL4VCvNYPGpUYpLK384+j2GHQ9y/ZDmQU0ebGiBMdqwNDrs4P903BKVG4vQb
	hn3DwqMthhnStDvqk/A37uDFYt9iwRnFGrkwtp619z3aF1oSaE5gmXlk2uqvNTBakX+PlM9latOyE
	ATzzh/MevT4Az1DYgZfakWwzEqyt5tUCflVIwD269uC9t30qeiVytSb9FsE67bcky7HpiinNrwkE0
	2hIcRMVelUNhk2uar+ExUUuALbNTnPnO7i2yqK6BS85qx4RIq7IJnJKAocXdgu4fyLnhzqPSgGq08
	TReGDaCA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhtYN-00000001EXg-1Ojm;
	Sun, 27 Dec 2026 19:05:11 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhtYJ-00000001EXG-3jxp
	for linux-arm-kernel@lists.infradead.org;
	Sun, 27 Dec 2026 19:05:10 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 4A296497;
	Sun, 27 Dec 2026 11:05:01 -0800 (PST)
Received: from pluto (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 652453F632;
	Sun, 27 Dec 2026 11:05:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1798398303; bh=lzgxbJWyHWexuK7s8pNJ9Pv99y9vfl2az2fGmbDU6Gg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=Gvk188a0g5WtbvJxaPP3bkxt/s3PSzzw2Ag5twKl8N2XONow3d0NE605LvF+NsWeH
	 HMZ4PaXqS+TsQuu61InZs4OYarXmgOZEi4ovXwCj+IQ/CKBLppvSOL3cxRfZOlhGPy
	 Z5H3wz36eEf2r2U4dwaqePMGT1og2C838xPquVa8=
Date: Sun, 27 Dec 2026 19:04:51 +0000
From: Cristian Marussi <cristian.marussi@arm.com>
To: Xin Liu <xin.liu@oss.qualcomm.com>
Cc: sudeep.holla@kernel.org, cristian.marussi@arm.com,
	arm-scmi@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-rt-devel@lists.linux.dev, linux-kernel@vger.kernel.org,
	bigeasy@linutronix.de, rostedt@goodmis.org, clrkwllms@kernel.org,
	jenswi@kernel.org, sumit.garg@oss.qualcomm.com,
	justin.chen@broadcom.com, tingwei.zhang@oss.qualcomm.com,
	jie.gan@oss.qualcomm.com
Subject: Re: [RFC PATCH 1/3] firmware: arm: scmi: mailbox: Use a semaphore
 for chan_lock
Message-ID: <azFhU7PpmaItADQY@pluto>
References: <sashiko-outbox-287187@kernel.org>
 <20261224110055.2974815-1-xin.liu@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261224110055.2974815-1-xin.liu@oss.qualcomm.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261227_110508_595353_85E0CA40 
X-CRM114-Status: GOOD (  33.40  )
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
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 24, 2026 at 07:00:55PM +0800, Xin Liu wrote:
> On Thu, 24 Dec 2026 10:23:37 +0000, sashiko-bot@kernel.org wrote:
> > Does replacing chan_lock with a semaphore regress PREEMPT_RT scheduling
> > and locking latency for normal SCMI mailbox users?
> >
> > Without priority inheritance, a normal-priority holder preempted before
> > mailbox_mark_txdone() causes unbounded priority inversion on PREEMPT_RT
> > for higher-priority callers on a shared channel, such as the
> > SCHED_DEADLINE schedutil worker (scmi_cpufreq_set_target() -> do_xfer()).
> [...]
> > All SCMI mailbox users pay these regressions even when
> > CONFIG_ARM_SCMI_RAW_MODE_SUPPORT is disabled.  Fixing Raw mode to acquire
> > and release chan_lock in the same context, or keeping struct mutex for
> > normal transfers, would avoid this.
> 
> Agreed. The semaphore takes priority inheritance and priority-ordered
> wakeup away from every regular transfer, also on kernels without
> CONFIG_ARM_SCMI_RAW_MODE_SUPPORT, only to accommodate Raw mode. The same
> applies to the OP-TEE and SMC patches, so I will drop the per-transport
> approach.
> 
> (Adding Sudeep, Cristian and arm-scmi, who were not on this reply.)

Hi,

thanks for looking into this....

I had recently indeed noticed that issue with RAW since it as you
mentioned is flagged out by debug mutex feats:

root@deb-buster-arm64:~# ./scom 0x14 0x0
[  139.073909] arm-scmi arm-scmi.1.auto: Resetting SCMI Raw stack.
[  139.085275] 
[1798388938861][00]<<==[RESP pt=1[  139.086840] ================================================
4 msg_id=0 seq=0 payld=0x0001000[  139.095407] WARNING: lock held when returning to user space!
0]
[  139.103873] 7.4.0-rc1-00054-g0f0349f0220c-dirty #2 Not tainted
[  139.110410] ------------------------------------------------
[  139.116117] scom/267 is leaving the kernel with locks still held!
[  139.122255] locks held by scom/267: 1, last CPU#3:
[  139.127090]  #0: ffff000807d17d40 (&smbox->chan_lock){+.+.}-{4:4}, at: mailbox_send_message+0x50/0xd0
[1798388938912][00]==>>[CMND pt=14 msg_id=0 seq=0 payld=]

Anyway, I have just tested your series on mailbox/smc transports and
worked fine for me...before Sashiko kicked in :P

> 
> For v2 I am looking at fixing it in Raw mode instead: let
> scmi_xfer_raw_worker() also do the .send_message(), so that send, wait
> and .mark_txdone() of a Raw transfer all run in the worker and the
> transports keep their mutex. write() would then only queue the transfer,
> which matches the intent described in raw_mode.c of not leaving the
> write syscall pending; today it already blocks on chan_lock (and
> deadlocks on PREEMPT_RT) for mailbox, OP-TEE and SMC while a previous
> Raw transfer is in flight.

One of the aim of RAW that justified the current design was to be able
to inject messages at will BUT re-using as much as possible the same
code paths of the core SCMI stack: the reason for this was, more than
avoiding code duplication, to be able to use RAW to exercise the core
stack and so be able to test basic functionalities related to SCMI
message handling like routing, timeouts, late replies etc etc, by
injecting crafted messages...

...so the more you move away from the core stack code to implement RAW
functionalities the more we loose the capability to test the core stack:
IOW the risk is that while RAW will work fine (better) for some generic
protocol layer test and debug, any kind of core testing will become
impossible since you will end up NOT exercising anymore the real core
code but the alternative RAW transmission stack.

> 
> The side effects I can see:
> - a send failure can no longer be returned by write(); it would have
>   to be reported through the errors entry or the kernel log;

This is already really bad for the existing tools since the synchronously
reporting of write errors on th write syscall is pretty much natural.

> - today Raw transfers are already serialized per channel on mailbox,
>   OP-TEE and SMC; with a single worker they would be serialized per
>   instance, and on virtio and PCC they would lose concurrent transfers;

This is even worst because RAW is indeed one way I had to exercise
parallel transport and concurrency using transports like virtio...

> - a pending delayed response would delay the next send, unless the
>   delayed-response wait is split out of the worker.
> 

This again would have a perceivable impact on tools...

> Cristian, Sudeep: would that direction be acceptable, or would you
> prefer another way to keep the lock acquire and release in one task?
> 

While I appreciate that this is a behaviour that must be fixed without
impacting normal users, so the semaphore is NOT an option given the
Sashiko remarks, I would also keep in mind that RAW is meant to be
used in test/debug setup and it was definitely NEVER thought for
production, so any less than optimal solution that penalizes a bit
RAW (while keeping it usable) could be acceptable.

Under these assumptions, I'd say the easiest, quickest, and dirtiest
for sure, approach would be to extend the current channel acquire
helpers to use the semaphore ONLY when RAW is compiled in, while
keeping the current mutexes and their PI capabilities for the
general production case when RAW is disabled at build time.

A better unified solution could come later but it could be not so
trivial under these constraints:

 - be PREEMPT_RT friendly and maintain PI characteristics
 - keep the RAW general API behaviour unchanged
 - share as much as possible of the RAW transmission path with
   the core SCMI stack, so that message injection via RAW debugfs
   entries can be used for exercising the SCMI core message handling
   (not simply the transport)

I'll have a thought about it too, but at the end of the day any
solution we find should be a trade-off between complexity and
functionalities: IOW I dont think we should add complexity to the core
standard non-RAW path just to perfectly fix the RAW non-production path.

Thanks,
Cristian



