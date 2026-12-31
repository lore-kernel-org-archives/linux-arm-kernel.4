Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E006D606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 31 Dec 2026 13:45:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qIhmgBXP;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gyVz/Bn2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Ic0Z8kqS18+WPSLhsQm4eXDDbusagZSBsC8FXcwWl30=; b=qIhmgBXP5sqK1fC9Ie6NHdOKNW
	QLdEpJ8b++ueLxyUmlB5UBTysRp7XsnkfY8z7duRouaP5tVMTAt1EqWQrxhtlOp2GZh0NaXiDzqdZ
	0KtLhDH2PGP7VmrtTXRziFVSGg4OfQ/y1xaoCx/H4X242csQJdLXoIzYj6VaxeDos8Psggl9cj6Jb
	oLc1CWFENXLHhgDUJW2xnNMI/h4HLNov3kV5ofQp4Sl6uViA/4uFWTBZnN7Zq4aah/hY9rSzPrrIp
	/AqgDGWkHHWvEvk41HGJZBiby6CjQaLMa1A8ZiBJ5Cm5fr6+g5UlXBFr9Ho6gvIKW09a6hNcoATzM
	/sPZgHnw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjGT0-000000008mT-1Rnp;
	Thu, 31 Dec 2026 13:45:18 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjGSy-000000008mK-3U8M
	for linux-arm-kernel@lists.infradead.org;
	Thu, 31 Dec 2026 13:45:16 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 0541C60A4D;
	Thu, 31 Dec 2026 13:45:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DCFF61F000DB;
	Thu, 31 Dec 2026 13:45:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798724715;
	bh=Ic0Z8kqS18+WPSLhsQm4eXDDbusagZSBsC8FXcwWl30=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=gyVz/Bn2a9cXKyLbfnlUAYybvaqqskTrjxF+6tY0ZYk2alOpHIoRmHWIGDJYKR7zg
	 JiV1V5JTUOg+FAwC+1AJ+ry13nS/+yffN6X2mAS8F0x8oXqnRwMhu0BQ9/Z3m2I6zf
	 zI/7zo4EC8Lfi8UbwmOTH0b5+fjx/PnDPFQtPSgGz6GhmK4Ix/Q9A4EuXLbJz3gjdF
	 TWiL8Oh5DOxCPyw+4w9BM/rTnmPnWuwsI+bHK/e2ZijwYPHWc30FSgKrPE/NHyZ5i8
	 KR3DDCTYZuOlc1Uil7uZm3OmYp3uNAr66rAxYRef8PzlSryU6iyFKWfHVsLFrmyc5T
	 4qymTKi2UFRVg==
Date: Thu, 31 Dec 2026 13:45:13 +0000
From: Sudeep Holla <sudeep.holla@kernel.org>
To: Omkar Anand Kulkarni <omkar.kulkarni@arm.com>
Cc: linux-arm-kernel@lists.infradead.org, james.morse@arm.com,
	Sudeep Holla <sudeep.holla@kernel.org>
Subject: Re: [PATCH] mailbox: pcc: Use threaded IRQ for shared platform IRQs
Message-ID: <20261231-refreshing-mini-auk-23940c@sudeepholla>
References: <20261123161231.3912629-1-omkar.kulkarni@arm.com>
 <20261123-imported-dainty-chicken-6409ac@sudeepholla>
 <kovsdwsvqbgonhnemrfihmwijccbegee2lgpybnyzg2u56ltpi@oxiesofeptyd>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <kovsdwsvqbgonhnemrfihmwijccbegee2lgpybnyzg2u56ltpi@oxiesofeptyd>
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

On Mon, Dec 28, 2026 at 08:12:05PM +0530, Omkar Anand Kulkarni wrote:
> On Mon, Nov 23, 2026 at 04:45:59PM +0000, Sudeep Holla wrote:

[...]

> > 
> > The issue is multiple PCC sub-space can share the interrupt line.
> > By moving it into threaded irq, access to the IRQ related registers
> > may need to be protected which is otherwise not required and is totally
> > unnecessary. I need to think through it to see if it can be done just
> > within the handler instead of register level locking.
> > 
> > Or am I overthinking here ? Let me read the code, PCC part of ACPI spec
> > and think.
> >
> 
> Thanks, this is a valid concern.
> 
> I have addressed this in v2 by keeping the threaded IRQ path limited to
> PCC interrupts that firmware marks shareable. Non-shareable PCC
> interrupts continue to use devm_request_irq().
>

If you look at the code, it is not firmware marking it as shared, it is
just driver checking if the IRQ is level rather than edge. So we have no
indication from the firmware.

> For the shared case, v2 adds a primary hard-IRQ filter which only wakes
> the threaded handler when the interrupt belongs to that PCC channel.
> This keeps unrelated interrupts on the shared line from running the full
> PCC completion path.
> 

OK will have a look.

> I also added a spinlock around the PCC register read-modify-write and
> error-clear sequences. This covers the doorbell, platform interrupt
> acknowledgement, command-complete update and error-clear paths. The lock
> is kept narrow and is not held across mbox_chan_received_data(),
> mbox_chan_txdone(), or any client callback.
> 

The spinlock essentially serialises one thread to run but then why do we
need threaded IRQ(I know because GED driver uses it so).

Further, it may impact all the existing platforms which share IRQs
within PCC sub-channels. I am not sure if that is acceptable impact on
the existing systems.

-- 
Regards,
Sudeep

