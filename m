Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B864C606A327
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 16:22:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CQPejIhl;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Q5g91U0u
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=3UcxnYCAgg+MOyXXNlexDOESDASOPHPRfxVxbqUkLP8=; b=CQPejIhlWzqP7FdgPQD+KvjACu
	mIczSti5134JQEGtV27hzl8TbHXx2CI4EFJN+p8Yxo+y2aBl0jvYJo1SUUEb68NcEoXaWeTxehShx
	DLXrbRS8j8Qj6YEicF61z93hZ80BV+QERHFx+8GLIvOhIhk3wf0G5bA3Z1SO/nl5c7OLsDVtYKeqP
	BXSFxJhHA/QLDmAYOyllwIexVWjd7W3Zw4azb4v4spmXJ2c046aofnk6K3fhaZKeQYj+Sk18hJ1YP
	Ac0jzC2GAcaMnEv76GFxw5uKr20zZ3S40JehpXULDIXs0FFr20Z6q4pMd5bdajZvW2euZY18xpwH0
	REG0DbVQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc3Na-00000001IH7-1QmA;
	Fri, 11 Dec 2026 16:21:54 +0000
Received: from mail-wm1-x32b.google.com ([2a00:1450:4864:20::32b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc3NX-00000001IGT-2cwB
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 16:21:53 +0000
Received: by mail-wm1-x32b.google.com with SMTP id 5b1f17b1804b1-4bb845433b8so2585e9.0
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 08:21:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797006108; x=1797610908; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3UcxnYCAgg+MOyXXNlexDOESDASOPHPRfxVxbqUkLP8=;
        b=Q5g91U0uryL9R0eOs0Fl8TAPkdg1SEKj/bh4opFuQyurGKtvDLCISwZGcBtmqt0YP9
         btrTuNtM/BcROTTVP8+sTtFev6CfUKcBWGdFUXL8wSmUzBf+61PgJ09ioWxTPAuPtadn
         0nzrD/teGOLPVLI429myqW8zpYtNM2sydb2K2gNRcMxunmWGNJbkZSp2/IXBHFBrA/Ic
         HCodapeKzauOPqeHJv8fji+irL17wi9SWAEIM+h8d3jxOj6buvyClsXomuhBHT2oXQ0M
         b75R5mDtRKasuEBcSwO2UJmsDvhB231buBJiVarzMIyM0oXKlQtBfmf74EyuSVCnktT7
         tmhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797006108; x=1797610908;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3UcxnYCAgg+MOyXXNlexDOESDASOPHPRfxVxbqUkLP8=;
        b=CXSdz/rnQ/pYV+hDqGF6bCrF5zRzadeHvV+V+Qpb79xGzi6hvnXEtYA13F8bBcR2Fu
         AlBkPZEhGjUpkjEOwc76Cy2r8oVEcxAhU7hz2N7UryrNZNBVX+rkiaKLk8QNns18G0Bn
         5AgQrnKpNJOEbylkiO3Pqq1+5oLPyPq3S8X3s62EbQfmvLHVPxF/UTiUW5SqW8Fh5hHi
         wrDjG6rHCONBFOu90GG4/T+4pMsofdPbQnwfM1pjOVdWljSTwiWDDdIg9UGzM3zQ9pvp
         fJxsWZSuHfZDCYxN/HwHTai5xKkSzHf49qe4twfoE0L9mK6hEb3nZ0fXJY2hFKt3/XA3
         jDrw==
X-Forwarded-Encrypted: i=1; AL+hErEhfmJwvC6Q4ZfnVq5bGgL1pW8cPpygy0GXDC41dVUALduj6l7ySgNPbXrdKkknlsc+Fg7QWBcpgP3LxJLmVSUK@lists.infradead.org
X-Gm-Message-State: APuU4Z86s/mXMWKz8ulXdRPcFLyzwjvj5UsI0DlOHAZWsv8q1LKGu6nu
	oz4zjeSpdOHW8mIdo2OArHO0EQ8pJPhip10oXzQyfS4Cca+oVTIgbeOQ0vXofnWvSg==
X-Gm-Gg: AZFdTZdMn/P1T+DMMxqXxFcIwrpkh7qyFg9VhlvGdx7wzXh954g3tIzIdyAVWbOJRb/
	JaJPeOzEhyfyM64wzDq9fMj7Zys3/Y63Jnog3WyU7GPU6oj1dmUMQZKr4+cW0wET2+vKxw1803+
	Mn2LUtIdfv6pWkeBadTI25dJAvO+Bt+WA/NC6L3ys4tr3K2jkygPNOqC0/el3ewUqO6BcwkN3Zg
	5sW2Gj50Fbzp1toPiPwWVWA8jnyXOp4decW49BWw/+XA2tEV5bDtiJ6L3Iqe96k/YTbkRTlO8Iv
	aGTVQs/TOiHLmwj9xyjiWMveNRuKpTntMSqw4MXWTKnnoJDMqbL0zliOGptHry1ClYqvAvi/qZG
	Z6dabGA8+UvsINW81V7EeJ/+WFfG0mZc0zVBLnsSNeN9P4g0bun08HwfC/Y+Eq6t4Q/rKDFvh1j
	SHB0Tmc2QcOwu1Cci4RDjDDl+/0ut7QVI6F1PNn1tpbchIFyyWvv6nfP4fVbEM0eVU+pdE/pbvi
	cyXOGLAEFEiFsGnTt0U5oX8TG90TvBGIFE/SMDNTeS/6LPwAaNOSL/MdBV4Q4zUKmHCfQMQdCCu
	WxJG+Prc80tbJl8+m8SvouCxlwvXl60KB661K9oKcEOaqxwE8dwa1nYH5SuCKbgjSToNprJVJ87
	+7C3gelwnW4erznUm
X-Received: by 2002:a05:600c:4012:b0:4bb:eafe:2c7b with SMTP id 5b1f17b1804b1-4bc2e1d32ccmr175725e9.33.1797006107750;
        Fri, 11 Dec 2026 08:21:47 -0800 (PST)
Received: from google.com (250.192.189.35.bc.googleusercontent.com. [35.189.192.250])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc27bd69c2sm31178475e9.1.2026.12.11.08.21.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:21:47 -0800 (PST)
Date: Fri, 11 Dec 2026 16:21:42 +0000
From: Mostafa Saleh <smostafa@google.com>
To: Jason Gunthorpe <jgg@ziepe.ca>
Cc: Robin Murphy <robin.murphy@arm.com>, Fred Griffoul <griffoul@gmail.com>,
	Guanghui Feng <guanghuifeng@linux.alibaba.com>,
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
Message-ID: <axwjFu_nRV1CAh5K@google.com>
References: <20260603151804.1963871-33-guanghuifeng@linux.alibaba.com>
 <20261207115651.989223-1-guanghuifeng@linux.alibaba.com>
 <c0a7fd51-14e2-44ff-a2b1-64d500a0acc1@arm.com>
 <20261208000127.GQ1074888@ziepe.ca>
 <cf60d065-df45-423a-84aa-f765e10c0a4f@arm.com>
 <20261208194411.GZ1074888@ziepe.ca>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261208194411.GZ1074888@ziepe.ca>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_082151_684304_33411D0F 
X-CRM114-Status: GOOD (  24.69  )
X-Spam-Score: -14.3 (--------------)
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
X-Spam-Status: No, score=-11.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	FSL_HELO_FAKE,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_IN_DEF_DKIM_WL autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 08, 2026 at 03:44:11PM -0400, Jason Gunthorpe wrote:
> On Tue, Dec 08, 2026 at 06:54:07PM +0000, Robin Murphy wrote:
> 
> > There's a further idea I had in mind but didn't mention, but chatting with
> > Mostafa earlier apparently he's been thinking about too, is that for
> > iommu_dma_unmap() and probably various other "do the thing for every PA we
> > want to unmap" cases we'd rather not have an extra walk at all, if only we
> > could give this same "walk" callback to iommu_unmap() itself, to call for
> > each PTE as it's removed. Plus that starts to look quite attractive for all
> > those partial-unmap-failure handling cases to be able to inherently know
> > that they have definitely done the thing for whatever was unmapped, and not
> > done it for what wasn't...
> 
> So Fred was working on this:
> 
> https://patch.msgid.link/20261111185931.94882-1-griffoul@gmail.com    
> 
> Should we try and focus on that instead?

Yes, that is very similar to what I was thinking of as I replied to
thread.
I think that would be the more suitable direction here also, the main
benefit of iommu_iova_to_phys_length() is that it can distinguish
phys 0 from a failure, but not sure if worth it.


Thanks,
Mostafa

> 
> Guanghui, I forget your motivation, does Fred's approach help you too?
> 
> I think the API design here is a useful one to offer from the core
> 
> +extern phys_addr_t iommu_iova_to_phys_length(struct iommu_domain *domain,
> +					     dma_addr_t iova,
> +					     dma_addr_t last_iova,
> +					     size_t *mapped_length);
> 
> But with Fred's version you wouldn't need this.
> 
> The upside here compared to Fred's series is that it is much easier to
> retrofit iommu_iova_to_phys_length() into older drivers and to provide a
> helper that uses existing drivers.
> 
> Jason

