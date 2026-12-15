Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39145606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 08:11:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=TAzR3KxR;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=outgoing.csail.mit.edu header.i=@outgoing.csail.mit.edu header.a=rsa-sha256 header.s=test20231205 header.b=a09ea3lF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=gseHB/hOekg5B/OX1GFF+DWaxRG7RAeIKBBN+4fmOM0=; b=TAzR3KxRL3wdn1bJT+Qwy+4jiI
	p5hazviDB6xkg0sEPRQKlJ/W7z58mXeR9pSeuiIF+EwfhxsxDkaAxTRshvXbkBGNqSFknxZJT455n
	t3K5dqr+eWGO2NQBc4nr0Ws+jCkF5MRdJrVPoYkAHIXUiZQ2rdOdbZDzqIlr3K8qiltNsVipReeNT
	/WNXSPq+fniYMMj9r6I8ys453Uf/uTNNVdaCMDSVce0ZEoWfi6yGZPYzdYEau6cLtygTo3jBNgpgs
	eJhLIATVY+coWxLPPYXMKO0mEhDWC2Bi0ntbYpfkIfm5AfpYehtTKfLxtxYbaBaHfDRaHieISgRMe
	yLRzFzfA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdNcx-00000009rZ3-0I4m;
	Tue, 15 Dec 2026 08:11:15 +0000
Received: from outgoing2021.csail.mit.edu ([128.30.2.78])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdNcu-00000009rYG-0Cuj
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 08:11:13 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=outgoing.csail.mit.edu; s=test20231205; h=In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:
	List-Help:List-Unsubscribe:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=gseHB/hOekg5B/OX1GFF+DWaxRG7RAeIKBBN+4fmOM0=; t=1797322271; x=1798186271; 
	b=a09ea3lF4xXKn44A/xO549pzS++cp7+I195fL51/jCZ0WWxWBsE6bu5Ga6VNjP1VYCt888TaSdI
	5dGxOpSsU2DlsWyEYGDv5EeTsju2pBYclBGUfSkWGnpL6Wo6A8Vb3rjMRdRmGZbEYuqOgTCOMFYJl
	lkjSuQZLAmUMR4KT/uOckKG4YtY552XwQEQRzZbtsawmsulizBWgNk6PdhF4vkQKh+z9/cFz+RO7W
	BwtgXYaZG1YIclE99HKUHOfQJzMxbE7UvvWSlyBdom+z2843l9Jj4WuAC4oQRRnaG2L6aKZg6A7QT
	zdzLV4A+wT6kg9AXeKXtz/jTRBRhiFvrWakA==;
Received: from [167.220.238.95] (helo=csail.mit.edu)
	by outgoing2021.csail.mit.edu with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.95)
	(envelope-from <srivatsa@csail.mit.edu>)
	id 1xdNcp-008gUf-Dr;
	Tue, 15 Dec 2026 03:11:07 -0500
Date: Tue, 15 Dec 2026 13:41:00 +0530
From: "Srivatsa S. Bhat" <srivatsa@csail.mit.edu>
To: Prasanna Kumar T S M <ptsm@linux.microsoft.com>
Cc: jassisinghbrar@gmail.com, michal.simek@amd.com, tanmay.shah@amd.com,
	saeed.nowshadi@amd.com, linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, ssengar@linux.microsoft.com,
	tgopinath@linux.microsoft.com, jay.buddhabhatti@amd.com,
	gregkh@linuxfoundation.org, radheys@amd.com, tglx@kernel.org
Subject: Re: [PATCH v3 0/5] Fix CPU hotplug and SGI cleanup in Xilinx drivers
Message-ID: <ayD2FN-zmmppOFHh@csail.mit.edu>
References: <20261204050453.18005-1-ptsm@linux.microsoft.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261204050453.18005-1-ptsm@linux.microsoft.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_001112_320892_F8A11EE6 
X-CRM114-Status: GOOD (  14.04  )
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
X-Spam-Status: No, score=-15.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Prasanna,

On Thu, Dec 03, 2026 at 09:04:48PM -0800, Prasanna Kumar T S M wrote:
> Both the ZynqMP IPI mailbox driver and the Xilinx event management
> driver register dynamic CPU hotplug callbacks using CPUHP_AP_ONLINE_DYN,
> but discard the allocated state ID and later attempt to remove
> CPUHP_AP_ONLINE_DYN directly. This leaves the actual callbacks dangling
> after driver removal and ignores hotplug registration failures.
> 
> This series fixes CPU hotplug state tracking and SGI teardown in both
> drivers.
> 
> Changes since v2:
> - Return cpuhp_setup_state() error directly from xlnx_mbox_init_sgi()
>   and leave SGI teardown to the caller, as discussed on v1.
> - Split the request_percpu_irq() / unmapped virq_sgi cleanup fix into
>   a separate patch.
> - Add cleanup patches for both drivers to remove the now-redundant
>   on_each_cpu(xlnx_disable_percpu_irq, ...) calls.
> 
> Link to v2: https://lore.kernel.org/lkml/20261130094513.2454356-1-ptsm@linux.microsoft.com/.
> 

Thank you for addressing all the prior review feedback in v3.

For the entire v3 series (all 5 patches):

Reviewed-by: Srivatsa S. Bhat (Microsoft) <srivatsa@csail.mit.edu>

> Prasanna Kumar T S M (5):
>   mailbox: zynqmp-ipi: Fix CPU hotplug state cleanup
>   mailbox: zynqmp-ipi: Fix SGI cleanup on request_percpu_irq() failure
>   mailbox: zynqmp-ipi: Remove redundant percpu IRQ disable
>   soc: xilinx: Fix event manager CPU hotplug state cleanup
>   soc: xilinx: Remove redundant percpu IRQ disable
> 
>  drivers/mailbox/zynqmp-ipi-mailbox.c    | 35 ++++++++++++-------------
>  drivers/soc/xilinx/xlnx_event_manager.c | 22 ++++++++--------
>  2 files changed, 28 insertions(+), 29 deletions(-)
> 
> -- 
> 2.49.0
> 

Regards,
Srivatsa

