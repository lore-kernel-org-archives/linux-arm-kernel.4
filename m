Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A166606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 09:03:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=21l2FPZP;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c8bzYLHy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=0BD66GV6h7qXVGIEmOR4r1ouR2crjbVtcFIciqLNfqc=; b=21l2FPZPT3xGP/900bxBjZFwEb
	UpNK6QeO5shmpuqNa8M8sI5dAOk5t/M7F8Ts8Jm1DuU7BxERGOH0XAZ7d++I9RMSfXEdVGo4AEoOH
	xjwAvoSDDP7lyzhUxCpxyq4u/Uoke2ZckOFfY0Gb4AF/avOy3NAd8E6RtZ/2cbPh7fGh3lWawUGra
	8ZeMueQH7p1CT7oJTy4yGWdgNfXkreJq/jDRFWmqFalp68vzvCT08SXKk0XJ3ySDo45xBFvYdiDiD
	JzgAWjsOJUPKT+m+LcLDQCTodnwEnET8PXJ4UPC/9jHRTrmQXWbGBWdI0LSp+iEN5Yjkce+jzWjRM
	5+/+PjJA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xba3W-0000000EGZJ-48f9;
	Thu, 10 Dec 2026 09:03:14 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xba3V-0000000EGYs-49sj
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 09:03:14 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id E72AD443B7;
	Thu, 10 Dec 2026 09:03:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0A8701F0092B;
	Thu, 10 Dec 2026 09:03:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796893392;
	bh=0BD66GV6h7qXVGIEmOR4r1ouR2crjbVtcFIciqLNfqc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=c8bzYLHyNEU5G+CHfS4RYV+OIolS9ZFBiM2+z7fDwhA34f3or+1I6g9sbowDSVosM
	 Ks5pSf3M3lhEy6BgMHPjCiLpADOIqdhP30G/9PTXmD4h6dvddgO6YSHMoD7rbreXWG
	 r4Tyg2SamFUgTxRG0xuE/b/oIfSEKKjNnXqpVr7KBKaaKZrHJ4XlG1ms5ptlnnOgwD
	 QnoA043z97DUXFiUA7sk9Xg0Fx/6uFETAqAQ3XSqqMtrLIXqqBoiNzLPwHedHCShL9
	 LR2e0rYgACtjJh5ugjR+ieBnfuvh9Ri1zPohSNBTCijZ8eAGAQIvTZMvYoJ7lpjdlB
	 kEeYC2ZqpzRUQ==
Date: Thu, 10 Dec 2026 10:03:07 +0100
From: Lorenzo Pieralisi <lpieralisi@kernel.org>
To: Thomas Gleixner <tglx@kernel.org>
Cc: Sascha Bischoff <sascha.bischoff@arm.com>,
	Marc Zyngier <maz@kernel.org>, Radu Rendec <radu@rendec.net>,
	Timothy Hayes <timothy.hayes@arm.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Jonathan Cameron <jic23@kernel.org>,
	"Rafael J. Wysocki" <rafael.j.wysocki@intel.com>,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
	Fuad Tabba <fuad.tabba@linux.dev>
Subject: Re: [PATCH v5 08/13] irqchip/gic-v5: Clean the allocated linear
 device table size
Message-ID: <axpqy3Exk62o2Utf@red-moon>
References: <20261209-host_gicv5_fixes-v5-0-1adf97b363aa@arm.com>
 <20261209-host_gicv5_fixes-v5-8-1adf97b363aa@arm.com>
 <87h5gmi27n.ffs@fw13>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <87h5gmi27n.ffs@fw13>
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 09, 2026 at 10:17:00PM +0100, Thomas Gleixner wrote:
> On Wed, Dec 09 2026 at 16:41, Sascha Bischoff wrote:
> > Recalculate the size after capping the DeviceID width.
> 
> > -	sz = BIT_ULL(device_id_bits) * sizeof(*devtab);
> > -	if (sz > KMALLOC_MAX_SIZE) {
> > +	if (BIT_ULL(device_id_bits) * sizeof(*devtab) > KMALLOC_MAX_SIZE) {
> >  		u8 device_id_cap = ilog2(KMALLOC_MAX_SIZE/sizeof(*devtab));
> >  
> >  		pr_warn("Limiting device ID bits from %u to %u\n",
> >  			device_id_bits, device_id_cap);
> >  		device_id_bits = device_id_cap;
> >  	}
> > +	sz = BIT_ULL(device_id_bits) * sizeof(*devtab);
> 
> I wouldn't have noticed if that didn't conflict. But now I looked deep
> and really have to ask what's wrong with people?
> 
> The obvious proper fix is:
> 
>  	u8 device_id_cap = ilog2(KMALLOC_MAX_SIZE / sizeof(*devtab));
> 
>         if (device_id_bits > device_id_cap) {
>         	pr_warn();
>                 device_id_bits = device_id_cap;
>         }
>         
> device_id_cap is a compile time constant and this simplifies the
> condition and makes the code actually comprehensible.
> 
> Let me think about how to deal with stable tags and merge conflicts....

If that simplifies things we can drop this patch and send it when 7.4 lands,
we will deal with stable backport failures then owing to 0af298e62e5c (that
went in at 7.4-rc2 AFAICS).

Thanks,
Lorenzo

