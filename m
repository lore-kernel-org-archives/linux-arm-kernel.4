Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4E88606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 28 Dec 2026 14:42:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wiD3EMpX;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=mhFwTVXC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=d3qqS+MWSkgZhGHNhRVANli5NFynxiQ5A3yegwRFvfQ=; b=wiD3EMpXF+7ApojeGOaejB9UDB
	Bcmd5t4UZRfbbU1qwiDKrwUJ5DeqCYh5uwPp9gnce/53eq20VeeqyFsYt397VFqcX+fMIq7TuXwO8
	eHK1D9flHM/XUZ4dT4C1OEosj8NikM/lVAGcf+k5OxmLIJIUCs59ggOaRQozsLHqf/eKNMLDy8h3Y
	IkRbGFSTsBK8M4sW2MrRpgRMYt8XPRA9nm1dnv+DJWT4H56MTDTR6xWkCcCZo4yp+PcXjh7bdO14G
	+nrXgv0QncfZ+7aTMkgDDOjeOgyi3jrTC31zGptbL3XheSmfios9L3iPbJ/MRtKn+P66PzpC8bfSG
	Txovjc9g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiBvc-00000002TBA-3aT8;
	Mon, 28 Dec 2026 14:42:24 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiBvZ-00000002TAG-2hAj
	for linux-arm-kernel@lists.infradead.org;
	Mon, 28 Dec 2026 14:42:23 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id EA9F0497;
	Mon, 28 Dec 2026 06:42:10 -0800 (PST)
Received: from localhost (cesw-lenovo-m90-1s-i9-03.blr.arm.com [10.164.19.7])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id D06293F673;
	Mon, 28 Dec 2026 06:42:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1798468928; bh=MKn7p2z9pauLYD9sANNJ+oHHcyYkDgMt+BhK9KykIr4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=mhFwTVXCSm3yElXzlThQtOFETQOf+jvmWYfrylCe8uF9gF2EPwLJvQ7rKHJs6BLnF
	 XbqtluH2aIiSwpscM5LcWyLEFl2bx3bWz2FUYZKtAD+4F1jhoE2jh08Hcc5VTyMaaE
	 liPHNqjNXtCFPqn6QfHQGMsrvXeq3ZZeBIWA/ug8=
Date: Mon, 28 Dec 2026 20:12:05 +0530
From: Omkar Anand Kulkarni <omkar.kulkarni@arm.com>
To: Sudeep Holla <sudeep.holla@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, james.morse@arm.com
Subject: Re: [PATCH] mailbox: pcc: Use threaded IRQ for shared platform IRQs
Message-ID: <kovsdwsvqbgonhnemrfihmwijccbegee2lgpybnyzg2u56ltpi@oxiesofeptyd>
References: <20261123161231.3912629-1-omkar.kulkarni@arm.com>
 <20261123-imported-dainty-chicken-6409ac@sudeepholla>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261123-imported-dainty-chicken-6409ac@sudeepholla>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_064221_849722_BFF53684 
X-CRM114-Status: GOOD (  23.27  )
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
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 23, 2026 at 04:45:59PM +0000, Sudeep Holla wrote:
> Hi Omkar,
> 
> Next time, please use get_maintainer.pl that would list proper lists and
> maintainers.
> 
> On Mon, Nov 23, 2026 at 09:42:31PM +0530, Omkar Anand Kulkarni wrote:
> > PCC platform interrupts can be shared with other ACPI interrupt
> > consumers. One observed case is a PCC platform interrupt sharing the
> > same hardware IRQ line with ACPI GED.
> > 
> 
> Hmm, interesting.
> 
> > ACPI GED requests shared interrupts with request_threaded_irq() and
> > IRQF_ONESHOT. If PCC requests the same shared IRQ without IRQF_ONESHOT,
> > genirq rejects the second registration because the shared IRQ users do
> > not agree on oneshot semantics.
> > 
> 
> Fair enough.
> 
> > Commit 673327028cd6 ("mailbox: pcc: Remove spurious IRQF_ONESHOT usage")
> > removed IRQF_ONESHOT from the PCC request because PCC was using
> > devm_request_irq(), and IRQF_ONESHOT is only valid with a threaded
> > handler.
> > 
> 
> Indeed, but ..
> 
> > Fix the shared platform IRQ case by requesting it with
> > devm_request_threaded_irq() and IRQF_SHARED | IRQF_ONESHOT. Keep
> > non-shared platform IRQs on devm_request_irq().
> > 
> 
> The issue is multiple PCC sub-space can share the interrupt line.
> By moving it into threaded irq, access to the IRQ related registers
> may need to be protected which is otherwise not required and is totally
> unnecessary. I need to think through it to see if it can be done just
> within the handler instead of register level locking.
> 
> Or am I overthinking here ? Let me read the code, PCC part of ACPI spec
> and think.
>

Thanks, this is a valid concern.

I have addressed this in v2 by keeping the threaded IRQ path limited to
PCC interrupts that firmware marks shareable. Non-shareable PCC
interrupts continue to use devm_request_irq().

For the shared case, v2 adds a primary hard-IRQ filter which only wakes
the threaded handler when the interrupt belongs to that PCC channel.
This keeps unrelated interrupts on the shared line from running the full
PCC completion path.

I also added a spinlock around the PCC register read-modify-write and
error-clear sequences. This covers the doorbell, platform interrupt
acknowledgement, command-complete update and error-clear paths. The lock
is kept narrow and is not held across mbox_chan_received_data(),
mbox_chan_txdone(), or any client callback.

I also moved the platform IRQ ACK after the channel/completion checks,
so PCC does not acknowledge an interrupt that does not belong to that
subspace.

I tested v2 on a Phoenix platform where ACPI GED shares IRQ 13 and IRQ
14 with multiple pcc-mbox users. SCMI over PCC initialized successfully,
cppc_cpufreq was active, cpufreq policy reads completed, and I did not
observe a genirq IRQF_ONESHOT mismatch, PCC timeout, IRQ storm, RCU
stall, or lockup.

I will send v2 with these updates.

> -- 
> Regards,
> Sudeep
> 

