Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EA24606A324
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 28 Nov 2026 17:50:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bJMKEIUl;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=outgoing.csail.mit.edu header.i=@outgoing.csail.mit.edu header.a=rsa-sha256 header.s=test20231205 header.b=rGHCFngy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=iqRW96y0kuc14t0V0NojneUIlrvqeybivTvsbZjtjbE=; b=bJMKEIUlrM065o4+S+y/AtoL4A
	DXuKqpD8MolEV0rnhg7hi9TPHYdTrBGC+nqbiJnBirJOkTwFreD9FLiqoixlXlCn90CBjGmYjD/HC
	WI/N+ZiNYDK1T1WdwLBxJGCqoF34EWHJaQaJkgGDmzEAoEF1dQ9WHiF2LeMqUGQNnncK6X4KEESe5
	FwMmkCB0cASElzrYf8YfKO4vYlBtI4PIlLbh0vvaB+X/zikrxH4OMOT6xswC+Z9/9Hh2vpkdKGI1T
	ztMtMHHqZrYq2T2iEjZvry0VDTFVsrMwOBvTIbl+fDiqa3PPQOagS5Gp2l2woz7xuLg3Dj2PXJ2Wn
	JOdQEJMg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXMZU-000000014yW-2BoY;
	Sat, 28 Nov 2026 17:50:48 +0000
Received: from outgoing2021.csail.mit.edu ([128.30.2.78])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXMZR-000000014y4-3iv4
	for linux-arm-kernel@lists.infradead.org;
	Sat, 28 Nov 2026 17:50:47 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=outgoing.csail.mit.edu; s=test20231205; h=In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:
	List-Help:List-Unsubscribe:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=iqRW96y0kuc14t0V0NojneUIlrvqeybivTvsbZjtjbE=; t=1795888245; x=1796752245; 
	b=rGHCFngydp5ScQYRNU8YPJ0s2VF1tbkdJFuaFXDv2lnwKOPE7KL2AFIiy0ETEmf+0haaOYTmQDk
	OBzmaka/+8WFm98ok+nmRawmRJmcYMyi0gTGb4TevxOpFrWkWEzQTfXe2A+m4PdhmTB3YoWdD8QKd
	PTbFPBRJrZXVnjpdhy6ef7xiMWMtGDmZ4W06Hdkqn4WHsfNs8d4BVqhxsFatGvKOgcVcuWlnQa4yf
	ft6NyXqJmIqNbVfYQOCI/6VS8Icji2AsjTLIGQgF+Yd/bkM9X6POFIDhJu1IwQ+A+Pj5V6Fow9ngN
	0s118fLUAw37MxE8QgcReAGPuDCC4AIY4uzg==;
Received: from [49.207.199.203] (helo=csail.mit.edu)
	by outgoing2021.csail.mit.edu with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.95)
	(envelope-from <srivatsa@csail.mit.edu>)
	id 1xXMZL-00DZJK-0d;
	Sat, 28 Nov 2026 12:50:39 -0500
Date: Sat, 28 Nov 2026 23:20:32 +0530
From: "Srivatsa S. Bhat" <srivatsa@csail.mit.edu>
To: Prasanna Kumar T S M <ptsm@linux.microsoft.com>
Cc: tgopinath@linux.microsoft.com, ssengar@linux.microsoft.com,
	michal.simek@amd.com, rajan.vaja@xilinx.com, tejas.patel@xilinx.com,
	abhyuday.godhasara@xilinx.com, gregkh@linuxfoundation.org,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
	tglx@linutronix.de
Subject: Re: [PATCH 2/2] soc: xilinx: Fix event manager CPU hotplug state
 cleanup
Message-ID: <awsUaMDAueZDTIJw@csail.mit.edu>
References: <20261103062051.676519-1-ptsm@linux.microsoft.com>
 <20261103063515.679043-1-ptsm@linux.microsoft.com>
 <av1GyoUdnxMV_C2p@csail.mit.edu>
 <d47482fa-f2bc-4ebb-97f6-fc305751d4da@linux.microsoft.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <d47482fa-f2bc-4ebb-97f6-fc305751d4da@linux.microsoft.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261128_095046_113150_47D407CC 
X-CRM114-Status: GOOD (  20.04  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Prasanna,

On Sat, Nov 28, 2026 at 10:35:34PM +0530, Prasanna Kumar T S M wrote:
> Hi Srivatsa,
> 
> On 18-11-2026 12:03, Srivatsa S. Bhat wrote:
> > On Mon, Nov 02, 2026 at 10:35:15PM -0800, Prasanna Kumar T S M wrote:
> > > On driver removal, the event manager removes the CPUHP_AP_ONLINE_DYN
> > > CPU hotplug state instead of the its actual state. This can leave the
> > > event manager callbacks dangling. Use the actual CPU hotplug state
> > > during driver removal.
> > > 

[...]

> > >   	on_each_cpu(xlnx_disable_percpu_irq, NULL, 1);
> > >   	irq_clear_status_flags(virq_sgi, IRQ_PER_CPU);
> > > @@ -660,8 +659,13 @@ static int xlnx_event_manager_probe(struct platform_device *pdev)
> > >   	}
> > >   	/* Setup function for the CPU hot-plug cases */
> > > -	cpuhp_setup_state(CPUHP_AP_ONLINE_DYN, "soc/event:starting",
> > > -			  xlnx_event_cpuhp_start, xlnx_event_cpuhp_down);
> > > +	hp_state = cpuhp_setup_state(CPUHP_AP_ONLINE_DYN,
> > > +			"soc/event:starting", xlnx_event_cpuhp_start,
> > 
> > Let's change :starting to :online as per convention, as this is
> > associated with the ONLINE_DYN state.
> > 
> > Can we also edit the callback names for symmetry similar to the
> > suggestion for patch 1/2?
> 
> I will incorporate these in v2.
> 

Actually, I found several instances of such mismatch throughout the tree, so I
have prepared a patch series to address that tree-wide. I'm planning to send it
out shortly. So, your v2 can continue to retain the original scope of the fixes.

Thank you!

Regards,
Srivatsa

