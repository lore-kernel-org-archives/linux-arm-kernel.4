Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DA5C606A339
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 10:49:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3fFD0tDc;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=outgoing.csail.mit.edu header.i=@outgoing.csail.mit.edu header.a=rsa-sha256 header.s=test20231205 header.b=wTJCaNAS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=t9ZtO4cxW0VIT6JYv+Or1+yZsHvXL03snUXNSp4izqs=; b=3fFD0tDc8Ls1UtlddCltYogxet
	W5UswOIxhHLyIF0GoE5uyR0YB+8GZ2tbvwfEJQrz3tBiqxd/mkcSbnseHhBM7sywfnAOQY9RXuhU3
	4ED23AHcjYvB5ICi732RGzjr9BJXGqQ5/dpqLokbgr0DzAoTqR+LBG/fmiW4CvBPyHkujPjgFVcEy
	obdYMfR+rAN4tOmqeCqzI36KrSojMDET8SFwaFpmb7W/kdNZk801k75DSrbXofySvwWfL7B9mLbdF
	sbRfUFaVElGWjyD6T1yJ7MSeaVmlZ3TNvoUvCz2JIIbzvYpGeUQzUKdDlxPG7jV0QklxuuHypS425
	0O95DAdg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhtU-0000000BEAT-1zwh;
	Wed, 02 Dec 2026 10:49:00 +0000
Received: from outgoing2021.csail.mit.edu ([128.30.2.78])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhtS-0000000BE9T-19aV
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 10:48:59 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=outgoing.csail.mit.edu; s=test20231205; h=In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:
	List-Help:List-Unsubscribe:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=t9ZtO4cxW0VIT6JYv+Or1+yZsHvXL03snUXNSp4izqs=; t=1796208538; x=1797072538; 
	b=wTJCaNASDV/buSxb+o2fwvLNzFMcaxTiv3cGgpTMCc4rs1t5GH/u8r5fxDg5XNltCOQf0LGoOiX
	iBNeByHTBniICYMYWwGx6A0Y92JFBR4AXdb7ji2qLChvVwugIkm8PIrQFoyKJp9GvqeUN1Jk5IOVS
	QkYLXzTOwLtpWrt7ZIaH6jorDc6KRqzWUSodyBpcgbTscucAp9MRhHiJ2zDjYIK08q3lAdCV8+uqz
	N7KxAsu9vzRY8WcowOajTrYUxAZebY1yEoDp7gsXdIByB2WObs376kjTsSs7jabS7RYut/QQ6GCKQ
	os8bK1qRwHpo+Ll3uQ2Cmf9od6WoygNk3H0g==;
Received: from [167.220.238.83] (helo=csail.mit.edu)
	by outgoing2021.csail.mit.edu with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.95)
	(envelope-from <srivatsa@csail.mit.edu>)
	id 1xYhtN-00DDJr-Gg;
	Wed, 02 Dec 2026 05:48:54 -0500
Date: Wed, 2 Dec 2026 16:18:45 +0530
From: "Srivatsa S. Bhat" <srivatsa@csail.mit.edu>
To: Prasanna Kumar T S M <ptsm@linux.microsoft.com>
Cc: jassisinghbrar@gmail.com, michal.simek@amd.com, tanmay.shah@amd.com,
	saeed.nowshadi@amd.com, linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, ssengar@linux.microsoft.com,
	tgopinath@linux.microsoft.com, tejas.patel@xilinx.com,
	rajan.vaja@xilinx.com, abhyuday.godhasara@xilinx.com,
	gregkh@linuxfoundation.org
Subject: Re: [PATCH v2 2/2] soc: xilinx: Fix event manager CPU hotplug state
 cleanup
Message-ID: <aw_3jX3VFxe4PzsY@csail.mit.edu>
References: <20261130094513.2454356-1-ptsm@linux.microsoft.com>
 <20261130094513.2454356-3-ptsm@linux.microsoft.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261130094513.2454356-3-ptsm@linux.microsoft.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_024858_432504_605F77B4 
X-CRM114-Status: GOOD (  10.98  )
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
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 01:45:13AM -0800, Prasanna Kumar T S M wrote:
> On driver removal, the event manager removes the CPUHP_AP_ONLINE_DYN
> CPU hotplug state instead of its actual state. This can leave the event
> manager callbacks dangling. Use the actual CPU hotplug state during
> driver removal.
> 
> Hotplug registration failures are also ignored, allowing probe to
> succeed without the callbacks needed to enable event interrupts on
> CPUs brought online later.
> 
> This is found by code inspection.
> 

Same minor nit in the changelog for this line as for patch 1/2, but the patch
looks good to me otherwise.

> Fixes: c7fdb2404f66 ("drivers: soc: xilinx: add xilinx event management driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Prasanna Kumar T S M <ptsm@linux.microsoft.com>
> Reviewed-by: Jay Buddhabhatti <jay.buddhabhatti@amd.com>

Reviewed-by: Srivatsa S. Bhat (Microsoft) <srivatsa@csail.mit.edu>

Regards,
Srivatsa

