Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D266606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 19:44:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hZ6Bybtv;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=MomiLhcH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=PlzYn/L9iwT+7NQVsxoHlXlKTex9yRkFOZyuXswg4kQ=; b=hZ6BybtvbqW6H8RcOJSptL56UC
	tIXHEqnHF7jcLoNLYX8bGCxjkJ6aAOkuLZdkVTe1lr1Grx1ophwzCWcJ/+ppGtpKXKt/pcfmmOa1+
	5oJ3sFUL1iYlJ/6fzQD4BArZCzMZhSWzqGYjA1ReS+orJYDAc2WK1c2kan7bDhW6kJzkNRTJwUAn5
	RyMyhY9/qRP6Gstpsf+Af/KY0UsQ8HGlDbk9SlnLR5CPCZV0U6YNfmoRJ9daqwkJTPG5bI7uVr2CG
	x/dUxPiJqro3D++ihm7+3apVFC8zHOFRzb3cNPlhVq4JAmRdqtgIGgTB3LWctxbVXzXQEA96kYIk6
	8Go6oKIw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb16s-0000000ABQ0-0nhi;
	Tue, 08 Dec 2026 19:44:22 +0000
Received: from mail-qv1-xf33.google.com ([2607:f8b0:4864:20::f33])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb16k-0000000ABOg-1Ekt
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 19:44:20 +0000
Received: by mail-qv1-xf33.google.com with SMTP id 6a1803df08f44-921df7e7f36so2273916d6.3
        for <linux-arm-kernel@lists.infradead.org>; Tue, 08 Dec 2026 11:44:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1796759052; x=1797363852; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=PlzYn/L9iwT+7NQVsxoHlXlKTex9yRkFOZyuXswg4kQ=;
        b=MomiLhcHvKzodcZ21yecWMPgpfyygxkJqZhi8qJmrElAA/B6oi72I/vSedYzNqcV+y
         pDyCtWCOIlf8mlu1I1nHMEXK6zy/yETs4MSC6uRXbLR/mXeQNFopUaPxi5SmhA4+wWDP
         t7QdqGP5ACjTUJ6Km2xlVmD3naeCudh+vJlGn3GluXIR3CbDci0nm90p6i6I6bUppEeL
         HxDdmoRvzg2M9l49pZMVjAwjGzFtyaqOFc4KkcWvZipX0KznIAh7z9yHiSdPEbSwTqM3
         NwybOGywV65jFDCq+lpHo/wOJn0dM7cpBVXyBMaassT1eyzeWyG034mlEkY0cdF4ord5
         ClJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796759052; x=1797363852;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PlzYn/L9iwT+7NQVsxoHlXlKTex9yRkFOZyuXswg4kQ=;
        b=MbUN/x5l/u21ttXoL5VC0+0hnYwNrDiVc4GnpsY1/ySpQDrj2TgBZq2WYJ/W4vDK88
         U/NPihtXAMgsybzexEuWTX/xndRtAW0YwSd167LO+NBDYVu/ytHVfSZbnNFuHgVMr29v
         gGrXwKKcTXlSLA3IIh7yPI+zriPdbMJ8u7P54PQVIoo8047TRcdimRLrJADb9UfYLWqp
         Kme6wJAIreiI1iM28McZMCVfev+fRC7j2ihnUeXv8Sj41VEdyXOJOJvfFJ0iByju54aY
         ODRLCLaL6dFj52KCC4r6F0F5D8K5b18ujOjLq8U9yN8eK1StUx98k0Gco8Dt9cI35hXe
         vMeQ==
X-Forwarded-Encrypted: i=1; AL+hErFerYRNuHrqu4qcY315qk/nQP6sdROZCECWu/s8KhSezzMQuixnQ8N0AkiIQcSiUX70YACsJEZDCya+KvgASIy9@lists.infradead.org
X-Gm-Message-State: AB4q+uH4ygwsJhVY4K6dh0basCtPqqz2/zQs56DcB4BmJWAZ2i2cxE3Z
	aOjAQVKg8S9EQ0DwTP9ebM704oN3zESW/9f6ieucqfRNRIQoZhA6HCwOvhtvNaBQWTs=
X-Gm-Gg: AZFdTZdkuE8rDCnIQWO8W15lRSeoL63VGSVM3qWWC+YHRK56fCglzc5/nc6tgWkYm0N
	/HorUnf80euOvpNWyB/SzAZMtNeKP6geolHD4zHhf/0CxcJ1iyMHlk1XueKOMFtQ0ym9Ksx97Et
	FW3X6GomHi3wFDPxjaUiHoFCNc8dvbGVlTSScMOAFOhCkPTkQ5Yyzo6VIkkmgs2Ol6pToBjGKdc
	/8Z6gBRBXqsDK+uUbFgFasbKU+LVgRj4Wndt6QTPipD7MgaH7GuLiwyifLNWAqdqae4jVnycA7n
	xYhK6aHeqnaDjAjIKybHnIuSQkVfYssIcseC6sjCyegcMMZLP9e+6vY6I9W+/qI/8zKFWkBOu28
	krlIdvk/daBPXYrTNQP8ftTXePUR2mhzd1jis2TnYMcTkp3gM5csx5EyHZcWtaEko2i2YrwZV83
	oTcNkuLkkT+yvV4VpzDyHPeZpsPh+NPNVmo9D4eYeszON6CKTg7g05kqNHBxWaEjASUzYhrUfTE
	HUZhD31Vbm4KEGUC3WfXLIxxO/L7OqjoV8T+l1NGULRBQ7oiX2KmnruL31fE5CN8jAjZYGG3qfd
	Qs56XEXbKq1DGvevDPTSXM3i5MVWdqDhA/6P/8GJRXyEjbNjsXKIWx81nySGptJ4H+QcW8cuMeh
	XxnuFt+0X
X-Received: by 2002:a05:6214:3186:b0:921:d4c4:9e6b with SMTP id 6a1803df08f44-923c36e16d5mr2594936d6.58.1796759052561;
        Tue, 08 Dec 2026 11:44:12 -0800 (PST)
Received: from ziepe.ca (smsdpe0106w-142-68-97-81.pppoe-dynamic.high-speed.pei.bellaliant.net. [142.68.97.81])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923c318bc62sm2269136d6.40.2026.12.08.11.44.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 11:44:12 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xb16h-00000004fJ2-1Kag;
	Tue, 08 Dec 2026 15:44:11 -0400
Date: Tue, 8 Dec 2026 15:44:11 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: Robin Murphy <robin.murphy@arm.com>, Fred Griffoul <griffoul@gmail.com>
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
	xlpang@linux.alibaba.com, Mostafa Saleh <smostafa@google.com>
Subject: Re: [PATCH v4 00/33] iommu: Add iova_to_phys_length() for efficient
 contiguous range queries
Message-ID: <20261208194411.GZ1074888@ziepe.ca>
References: <20260603151804.1963871-33-guanghuifeng@linux.alibaba.com>
 <20261207115651.989223-1-guanghuifeng@linux.alibaba.com>
 <c0a7fd51-14e2-44ff-a2b1-64d500a0acc1@arm.com>
 <20261208000127.GQ1074888@ziepe.ca>
 <cf60d065-df45-423a-84aa-f765e10c0a4f@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <cf60d065-df45-423a-84aa-f765e10c0a4f@arm.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_114414_503005_9FCBA67C 
X-CRM114-Status: GOOD (  13.94  )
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
X-Spam-Status: No, score=-6.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 08, 2026 at 06:54:07PM +0000, Robin Murphy wrote:

> There's a further idea I had in mind but didn't mention, but chatting with
> Mostafa earlier apparently he's been thinking about too, is that for
> iommu_dma_unmap() and probably various other "do the thing for every PA we
> want to unmap" cases we'd rather not have an extra walk at all, if only we
> could give this same "walk" callback to iommu_unmap() itself, to call for
> each PTE as it's removed. Plus that starts to look quite attractive for all
> those partial-unmap-failure handling cases to be able to inherently know
> that they have definitely done the thing for whatever was unmapped, and not
> done it for what wasn't...

So Fred was working on this:

https://patch.msgid.link/20261111185931.94882-1-griffoul@gmail.com    

Should we try and focus on that instead?

Guanghui, I forget your motivation, does Fred's approach help you too?

I think the API design here is a useful one to offer from the core

+extern phys_addr_t iommu_iova_to_phys_length(struct iommu_domain *domain,
+					     dma_addr_t iova,
+					     dma_addr_t last_iova,
+					     size_t *mapped_length);

But with Fred's version you wouldn't need this.

The upside here compared to Fred's series is that it is much easier to
retrofit iommu_iova_to_phys_length() into older drivers and to provide a
helper that uses existing drivers.

Jason

