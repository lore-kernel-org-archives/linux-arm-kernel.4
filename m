Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81816606A685
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 00:01:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=SWvieFxP;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=KeR5g4EF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=q5yfUPJji28KQEGe+0d6yjRRMXNCsBw9zBxGKOqr3YU=; b=SWvieFxPvcDWM9wvSxF0iU3q1t
	vcV0v1ETQJ/1lw71EWxn0KBagQ2VwZ9THvCsecz+TD5mdU2Q0Z1bxCTktgFhV89vb8wOEeRoHUjg5
	ZyvcU7ISf8tJUJzAmwN2z4vQvo01DPKQSgWp5fY/KIfALbC9zeKUz3+9mWToo/Qotd33fk0lxNC7O
	o5JF+rePpMYsGbzTB5BBvJ14eyQFSLD1rfPH/GXVARQprgmcO21D1GoVjrkopJDxypc+GpIjY5vhd
	zHbxaH6UKJaNJqpnZCJsR2mojjxqm+27eioaHg14TJINsHDvC5GMVQ+A/hUxgn5HHmgfM19q/Q76K
	MTPCb2cQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaieD-00000007mv5-23Qc;
	Tue, 08 Dec 2026 00:01:33 +0000
Received: from mail-qt1-x82e.google.com ([2607:f8b0:4864:20::82e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaieB-00000007muH-1sSi
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 00:01:32 +0000
Received: by mail-qt1-x82e.google.com with SMTP id d75a77b69052e-55d2f5f1e26so38398331cf.3
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 16:01:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1796688090; x=1797292890; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=q5yfUPJji28KQEGe+0d6yjRRMXNCsBw9zBxGKOqr3YU=;
        b=KeR5g4EFyLOqsM1f0hss5eCLu4XIZ9tEDD2Pr041fnV/pRdakYsn3UD6HRUAj821rb
         yyPv9J/FA1Myee9YR4xhVRoC1RNKdrMYbmcXCyTPf1LeG0D7q42NCZMfcCTvPNo8XvFD
         dEYaNVqBREO9y+m6nBjoxlILPoFABjpjzUiOu5ZJRsx4bpBxWTGvihnHY1UWRavlymob
         siRRFUU54rJ6IuXe+wDUbxTaYZB0eF1eQfuW2+cxN+iJnUlO/axgXwSdvKY2AEqYZuwJ
         NEDAtv9Lrd1bkPA6Tjga6Hz2VKOkayDrQ6NhvASy7Fpv4h+jQ7fHEzn7XGTrtwrldO8n
         g6vg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796688090; x=1797292890;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=q5yfUPJji28KQEGe+0d6yjRRMXNCsBw9zBxGKOqr3YU=;
        b=dX9WT9LxaoX5122GP74C+t7tQwU1+EFHtjj8lEZSJADDlxg4mrNO95hfVYsklid34q
         3zo5FCvuSkCWp766onyVrC8re2D6y6MDmfEtRgVzTjjs8qvNVYmgeYunNZRHIeJk1lmz
         ZTRJBmZsFEtNONBHOv1UvkBvc0mK5L0iq51hjEyJkt+DugwOWSNQSWTeEV70KqqKjQcL
         8wYyaXb2ptlnGXxJjF0EHwCN3pThF0upPFZQOoDmfpyWhVpczlm03ASOjFoPeyNmGG3U
         VaV4KC/OiyyEVC9hB8Sc+3g4K5mZuDItvA1/3LM6SRF142FXFiuT6LHJmEazgHl0MuRc
         6r9w==
X-Forwarded-Encrypted: i=1; AL+hErEP4QbqcJezNKDbJB1VEbl+yUZdcnPqKE8cKokfbfixEZhKJTyceSlMyytI9OavA5gZBRIBJShHE2YcfTHaevL1@lists.infradead.org
X-Gm-Message-State: APuU4Z+9E2Y4JUVyKbMImVxLzP2V8DcumvKgeO7+1rYaPORBBwzyyBpN
	eu3cxCzpdKhjj+JE13vT7McoC3/7/5jAaDLTwo7mo1Grq/G1O672oQwk1KkJgGsGJF0=
X-Gm-Gg: AZFdTZcBjRrqmvHvyblpfgNYRiiMsoTfbN+7yYnAtAE7MRFrJ79ZFhMI4JjDfDjiO6+
	8AKUtfRmKIBlFra4ghr/Q4Q2GCx/8C3r+dA6CFxS9yOJeBnGLkaIed67i+dYK+GZw4tu1u9oVP9
	IgafPRhfbQEYQDhXTNVOblby+hpbsZM7rJ06v5jmmdOhBdjFQXE4cAnXtv6tNfe6agtmAJIlXVf
	01SzpnSLNf23aztS6NgajknUaTi5KbYmyliXMJM69QexCoxe6gj2hMZSLgpGAvQLCqFH+i2YnX1
	+Xgge/5i1OL2RKNYmHEPQqxfE+RY7qiIZnOy+rUP3cAUL+z7I9I6WG0znKZDOS3GN3be/XtDLV8
	soMDFQVmDf8vspCnPHMmVgg/sOdbGrg+HQIY4aSY1gj2u4Rc9IhvpQpnIQW+QvIYcno44xuFGOz
	6Y5Uzy+nTtL0s3DWasko8/wwmXRrZxvvwtpC0nnm2/4e/+C2Lpb/WPI8zwcC/uENlDk/d31eOyj
	CxXS/XCSb7cNzB6Hpn/PyB19SXNaVrOz8UtHe63v2RQcqprSVTzTcFCY245IpZPNRI0xjY+2uDC
	eFzVx6sghzuwIDXMtHF1HDE9J3UxQ1mfL2TxhMlxm8eJSp/SyTnzWT44K+MW1gSYWBvcJ5MzwIo
	oDh3viiHU
X-Received: by 2002:a05:622a:a19:b0:55d:846f:ca79 with SMTP id d75a77b69052e-55e38d73324mr190205291cf.55.1796688089859;
        Mon, 07 Dec 2026 16:01:29 -0800 (PST)
Received: from ziepe.ca (smsdpe0106w-142-68-97-81.pppoe-dynamic.high-speed.pei.bellaliant.net. [142.68.97.81])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e05b6264sm101372636d6.43.2026.12.07.16.01.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 16:01:28 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xaie7-00000001Zcv-3Q8H;
	Mon, 07 Dec 2026 20:01:27 -0400
Date: Mon, 7 Dec 2026 20:01:27 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: Robin Murphy <robin.murphy@arm.com>
Cc: Guanghui Feng <guanghuifeng@linux.alibaba.com>,
	adrian.larumbe@collabora.com, airlied@gmail.com, alex@shazbot.org,
	alikernel-developer@linux.alibaba.com, baolu.lu@linux.intel.com,
	boris.brezillon@collabora.com, dri-devel@lists.freedesktop.org,
	dwmw2@infradead.org, iommu@lists.linux.dev, joro@8bytes.org,
	kevin.tian@intel.com, kvm@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
	liviu.dudau@arm.com, maarten.lankhorst@linux.intel.com,
	mripard@kernel.org, oliver.yang@linux.alibaba.com, robh@kernel.org,
	shiyu.zsq@linux.alibaba.com, steven.price@arm.com,
	suravee.suthikulpanit@amd.com, tzimmermann@suse.de,
	wei.guo.simon@linux.alibaba.com, will@kernel.org,
	xlpang@linux.alibaba.com
Subject: Re: [PATCH v4 00/33] iommu: Add iova_to_phys_length() for efficient
 contiguous range queries
Message-ID: <20261208000127.GQ1074888@ziepe.ca>
References: <20260603151804.1963871-33-guanghuifeng@linux.alibaba.com>
 <20261207115651.989223-1-guanghuifeng@linux.alibaba.com>
 <c0a7fd51-14e2-44ff-a2b1-64d500a0acc1@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <c0a7fd51-14e2-44ff-a2b1-64d500a0acc1@arm.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_160131_643568_73A947D4 
X-CRM114-Status: GOOD (  28.38  )
X-Spam-Score: -2.1 (--)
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

On Mon, Dec 07, 2026 at 06:27:52PM +0000, Robin Murphy wrote:
> On 07/12/2026 11:56 am, Guanghui Feng wrote:
> > This series adds a new iommu_domain_ops callback, iova_to_phys_length(),
> > that returns both the physical address and the length of the maximal
> > physically contiguous mapping starting at a given IOVA, bounded by a
> > caller-supplied endpoint. This allows VFIO and iommufd to efficiently
> > traverse large IOVA ranges by actual mapping granularity instead of
> > fixed PAGE_SIZE steps.
> > 
> > The core IOMMU layer accumulates across entries for drivers that only
> > report single-entry lengths, so callers always get the maximal
> > contiguous range from a single call.
> 
> I can't say I'm much of a fan of churning all the drivers with a fiddly
> interface which only helps one very specific usage, which most of those
> drivers will never do anyway...

IIRC the DMA API had one of these loops too, so I think is it more
broad that just vfio.

> We already have the pgtable_walk interface in io-pgtable, so why not just
> generalise that up to the IOMMU API level, and have VFIO accumulate physical
> ranges with its own callback?

I wanted to do this additionally.

> reducing the number of IOMMU API calls, then surely having the ability to
> accumulate multiple physical ranges within a single walk call, without
> having to restart walking each time, and then make just one combined unmap
> at the end, is the ultimate?

It is, but it is more tricky since you have to journal the ranges and
then be able to restart your walk. Or maybe unmap can be done inside
the walk without disturbing it, or something.

Not sure how much benefit it brings, many vfio cases are large page
and just being able to read the large page alone is already a huge
optimization.

Even if we had a walker I'd still want to offer a better interface for
getting back the iova with a size since that seems to be a common ask
and is easy to use.

> obviously be trivial), so initially you'd only need to bother with the
> VFIO-relevant drivers, but I could see a complete conversion of all the
> other "embedded" drivers being of some potential benefit to iommu-dma too.

You see a use case there for walking?

That said, I'm also not keen on seeing all the drivers converted like
this. It is interesting to look at, and maybe fine, but we should
start out smaller by adding the new API and then implementing in on
top of the existing ops, and then optimizing it, possibly only in
iommupt..

Then if we add the walk op the call just becomes implemented that way.

Jason

