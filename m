Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2510C606A686
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 19:27:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pjswItJR;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=o3/5wkGj;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=outgoing.csail.mit.edu header.i=@outgoing.csail.mit.edu header.a=rsa-sha256 header.s=test20231205 header.b=GbIpyf7n
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=w70mCM3qnKGQtkfe7P06uvyOtWC6EIwMhE4RCFgSQJk=; b=pjswItJRnnAefJEnFobc733GHF
	S+F5DXa30CruUt19PBbVV4egr325Bb6mPGFzWwNnI63IVtcKTtp1FHFsebEJmZhKGjF8gkg8FMDk/
	an+/h8M+Z54Q8kKDiZlyJq/8bJIOcE7z+1DUHVR7ulauJduYBFaL5cN5C7YTSHScovHlHnavfyaE+
	kgEtq0guSC4IfSV+Bfb49YEegiFM2sHeHHqav0BghSyV8V7zUFxmD80ZBvAgNhEvKBohGUZKFG6aS
	gSKvpVvQq0bF6gww1AhJpWNxYFzjdZSHoX0zt8s5PEkldPZvAbKqX44qv18K+htCSMzMFO7qgkI9p
	YXVQ6HbQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZCT1-0000000Fnvb-1TcI;
	Thu, 03 Dec 2026 19:27:43 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZCSx-0000000FnvJ-0bpe
	for linux-arm-kernel@bombadil.infradead.org;
	Thu, 03 Dec 2026 19:27:39 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=w70mCM3qnKGQtkfe7P06uvyOtWC6EIwMhE4RCFgSQJk=; b=o3/5wkGjwXlLZzRB9AV+acDnlF
	UhqxpJg/mp24mgXROQ5/hu5H1UjAMpadyrsDG2fTamk4p7hZOGgpc0nzZJGYBvv7rt38ahiSS2xZJ
	mhtJVd7v6CVcfNRvMULIgULy4xx1++Uj1kCgvjwgdQZAGcabn5mA8B++HI+WPcuZXQxnTXxiuJ6ip
	FIZHoa+jE9jtXHFMjTW383UtO1WOe/x83O0qxPrRtZdx2MQr73os2b1sxQKrPLaO2KCfyi1jE/Cq+
	w8OZ22gHU74MfsyYfD8h5/Pz24fEbXPrFjqSiXtpAsPexVIXy4Y1ByTJWQV5lC/MFdtpvi+MkqILt
	k9vqiYcQ==;
Received: from outgoing2021.csail.mit.edu ([128.30.2.78])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZCSt-0000000DcFj-3KcC
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 19:27:37 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=outgoing.csail.mit.edu; s=test20231205; h=In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:
	List-Help:List-Unsubscribe:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=w70mCM3qnKGQtkfe7P06uvyOtWC6EIwMhE4RCFgSQJk=; t=1796326055; x=1797190055; 
	b=GbIpyf7nb/OhdZdCgR3vyLaYeicErLPa38I6aX5AOI2dDi43r01p+EvvO5SBpMe5SwC/qjTW1ZZ
	qj42qy4NI/dZDgGo7+qAm+1TZDBFfvrTWC4c5iolj4M9X3QuGSm46W+0uE1B5nhNDr0uI/jayGukU
	GCWXrvehHA+ab6pl0mSaE+UihQKbsSFqpr8M/jIQAyPdMT8c0uo5wu9I+CBT8LXixq5ADkxPo0qdk
	k38IfYG6s6EyHcgF9NQSLcmJulT5/VXTI7IYRAmDGj6KOEe1ce4n0IgtxWAyXvcVcxOVuSgw9t09F
	xhwTBNDAVgSKkg00q4xQlHP2KV4QM2lVjCZw==;
Received: from [49.207.236.52] (helo=csail.mit.edu)
	by outgoing2021.csail.mit.edu with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.95)
	(envelope-from <srivatsa@csail.mit.edu>)
	id 1xZCSp-002AgD-Rn;
	Thu, 03 Dec 2026 14:27:32 -0500
Date: Fri, 4 Dec 2026 00:57:18 +0530
From: "Srivatsa S. Bhat" <srivatsa@csail.mit.edu>
To: Prasanna Kumar T S M <ptsm@linux.microsoft.com>
Cc: jassisinghbrar@gmail.com, michal.simek@amd.com, tanmay.shah@amd.com,
	saeed.nowshadi@amd.com, linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, ssengar@linux.microsoft.com,
	tgopinath@linux.microsoft.com, tejas.patel@xilinx.com,
	rajan.vaja@xilinx.com, abhyuday.godhasara@xilinx.com,
	gregkh@linuxfoundation.org
Subject: Re: [PATCH v2 1/2] mailbox: zynqmp-ipi: Fix CPU hotplug state cleanup
Message-ID: <axHCltFT_eMdXXux@csail.mit.edu>
References: <20261130094513.2454356-1-ptsm@linux.microsoft.com>
 <20261130094513.2454356-2-ptsm@linux.microsoft.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261130094513.2454356-2-ptsm@linux.microsoft.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_192735_963312_2AE797FB 
X-CRM114-Status: GOOD (  11.15  )
X-Spam-Score: -0.0 (/)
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
X-Spam-Status: No, score=-3.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Prasanna,

On Mon, Nov 30, 2026 at 01:45:12AM -0800, Prasanna Kumar T S M wrote:
>  
>  	/* Setup function for the CPU hot-plug cases */
> -	cpuhp_setup_state(CPUHP_AP_ONLINE_DYN, "mailbox/sgi:starting",
> -			  xlnx_mbox_cpuhp_start, xlnx_mbox_cpuhp_down);
> +	pdata->hp_state = cpuhp_setup_state(CPUHP_AP_ONLINE_DYN,
> +					    "mailbox/sgi:starting",
> +					    xlnx_mbox_cpuhp_start,
> +					    xlnx_mbox_cpuhp_down);

As discussed in your v1 discussion, I posted a separate patch series to address
the state name mismatches across the tree, which includes the zynqmp-ipi and
soc-xilinx drivers as patches 1 and 2 in the series.

https://lore.kernel.org/all/20261204-fix-cpuhp-state-names-v1-0-32e62361ce1d@csail.mit.edu/

I believe these two series can go in independently, and the resulting merge
conflicts should be trivial.

Regards,
Srivatsa

