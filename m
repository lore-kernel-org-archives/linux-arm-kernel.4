Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63FF0606A69B
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 15:25:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=iCoC7NRQ;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=GzV1nioA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=yAF/7HfoK3FRIdQro44RFk6Kt52szgU5hmXkHazntXA=; b=iCoC7NRQDIZnXM6XOox5SxJ5wn
	55FbdXpnBoB9z7hQZSOl1E/4xnluUlvKPb0jv92ZGkEX8bBNlgfCw3UuzAl5MMn2WpBrnzH+GNufK
	tq0jRVmnbhNVhus+z4r/MyeIurT0d7+Y1DV07EBw9xOJB9CXSLnqq3AFZnGoL2QZpAV+20xpj2pQJ
	i9FqkxYMOKiuKG03R4PxvbsBO9JDJ8TpW/aHPuQ661fnFYJT4Bfk9DsudGGYdEhRAfva6EifBhQmp
	Qtt0QipB46f5o6zqcbrxrpQXA2NA8pvtBjt8UBmSSImxYv6wWLU5eRIGQLi2azjnZHSaUX9U4O6BA
	TkDkMOVQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbJXV-0000000CQkY-1cnl;
	Wed, 09 Dec 2026 15:25:05 +0000
Received: from mail-qk1-x732.google.com ([2607:f8b0:4864:20::732])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbJXP-0000000CQiy-1w25
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 15:25:03 +0000
Received: by mail-qk1-x732.google.com with SMTP id af79cd13be357-93f20c3aaa5so99882885a.2
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 07:24:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1796829898; x=1797434698; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=yAF/7HfoK3FRIdQro44RFk6Kt52szgU5hmXkHazntXA=;
        b=GzV1nioANZbFgo5CC7+DaZb2D0VxLqsUhdKCtL8u6FLCrAPiI1OTnFkm3gvX93bc+t
         OWDGQu6FJHqV/XSyuXfGHEpoSEUXF2Wa2gUMCM4L97ZiJq894bFR1hwJZHUPQxNu/mtv
         Ryq4MwfZx/Bh8OP1EOuTVQIHfD4/MLSsdtVivRL7QtgrAy4IfRvKbXkzpJJwupdWFNO9
         MQKPHZeSLhHcnEhz5XCttMfMMe3x+yPxab4f4NQfav5BGD+faWFHmG8v8kPhFH0Jr1v5
         5jIyLIg3WIwSrmNcLkbXFPRNZz9rAl79QwLudsbhHNfnozWulJQ/b7iy4/gNYHww7Pb+
         lrdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796829898; x=1797434698;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yAF/7HfoK3FRIdQro44RFk6Kt52szgU5hmXkHazntXA=;
        b=Ab+awy5GAACFEBXN64pDRuTwrQv4UnyoGy4ZisGTsYhqw9fS7K3qNMCXawgjQ4szLL
         Jodp78xB0b2N5Pxw/eQYo+p/DWFqUS1JFhP6tVjt/AmtuFIA+hJ3Ir5jd8DJ3Hzqm5ir
         8bZDTZuz1dJimSlJohZjjbNj49q2t73G5StCM+mXNnDr0u0NvtMjcEhPylsSVP1y/cx9
         wyn3h/X0fwSkV5yt+24G1WcBHYKHK+o9/PDlnJ6Ql9U1Y23Sw+TcP3ywYL+VPj5fsd3q
         d9Xr35OqGBHuP9OX95o+K4wA73j/vwh72Qzh8HWwSl4N4agS9g3Z55co1VH53+ms5mE8
         mKXA==
X-Forwarded-Encrypted: i=1; AL+hErEro7ugM16PLTMHllL3YoslsngVzgu42vBPlIu/LWzrY4l4rOfunuLsAB8dsravQGbD/JS2nbDVs/yNqi3S3DjH@lists.infradead.org
X-Gm-Message-State: APuU4Z9h1An+i4yCbAi31U0UrpyOh0gqjq29XXkf7YtWD9JzwkbMT4HF
	XcJuTMwY6nsh0B9JlkmfGCXJl8YXC9EHoyuZn7o/N8kKGZiK9xCKLtUH3SVH2PAe21E=
X-Gm-Gg: AZFdTZfL0VTv4xTsRYhzggxHV8OFP9UBd8RNIMeLJpPCFaS6T2xbgnXBkNek9Wl3+kH
	BDTAGUDwuMszlYhIpHzfE8NyEOVF5zLpUnic1fcTo8QgSzAbzwHvk86TgTjBKvs2klBmI/8cFBS
	ZdDAp+zl+NKaqPOAg7Yi6ljpNJYI0TFwFk7T8yu+vYxnXqGxRsCWvNxhmCMeuAUWiBjmh0kzrT0
	A0m/5W3GtMTV559ukBGsVcamBGHIyLKSLv9eqGDSg1/2XddlOoPZeUlCPDxHtMCREA5w5feENFP
	nadO+aFMIPvi3j3TRHVQqMo4VLA8zU2u3PTjCnTlMII5SDSZG+wGJ3fdCDXUfpiaVAcqSuUSJI7
	8zi7UCZQ4xGvS5eKldPAZaUc6CbK1nTwSZeIvZddws9twuoq7nsnf+bQrRgqN1ZrWDiATDmxCBn
	aAVQHLZe+MsN2RiQUBsVW9qziTSRCaVjW+AJF7prElZIpi93jXc6CuKaAmxBbx9ia9GtwZsI3H2
	V+r6BiInhIFt/GaVwGclvGT+JAUhWrZSbrk452XfcOlPLNt2oV0/wbs5rVvgTMLPDDJ6GW4j1Xq
	t5uqmSBOMvLbENhpE7kVtD7k8+bSKYk2/TJC4XaDS1gpfPYGhjDua9peC1qUQMWfO675QIncwwI
	z6F5XXVqB
X-Received: by 2002:a05:620a:29cf:b0:94a:889:5a33 with SMTP id af79cd13be357-94ac2d3e5a0mr563016385a.30.1796829898111;
        Wed, 09 Dec 2026 07:24:58 -0800 (PST)
Received: from ziepe.ca (smsdpe0106w-142-68-97-81.pppoe-dynamic.high-speed.pei.bellaliant.net. [142.68.97.81])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ac44773a5sm200873285a.40.2026.12.09.07.24.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 07:24:57 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xbJXN-00000007B3C-02dA;
	Wed, 09 Dec 2026 11:24:57 -0400
Date: Wed, 9 Dec 2026 11:24:56 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: "Tian, Kevin" <kevin.tian@intel.com>
Cc: Jacob Pan <jacob.pan@linux.microsoft.com>,
	"Aneesh Kumar K.V (Arm)" <aneesh.kumar@kernel.org>,
	"linux-coco@lists.linux.dev" <linux-coco@lists.linux.dev>,
	Alex Williamson <alex@shazbot.org>,
	Alexey Kardashevskiy <aik@amd.com>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Joerg Roedel <joro@8bytes.org>, Jonathan Cameron <jic23@kernel.org>,
	Jonathan Hunter <jonathanh@nvidia.com>,
	Krishna Reddy <vdumpa@nvidia.com>, Lukas Wunner <lukas@wunner.de>,
	Nicolin Chen <nicolinc@nvidia.com>,
	Robin Murphy <robin.murphy@arm.com>,
	Samuel Ortiz <sameo@rivosinc.com>,
	Shameer Kolothum <shameerali.kolothum.thodi@huawei.com>,
	Steven Price <steven.price@arm.com>,
	Suravee Suthikulpanit <suravee.suthikulpanit@amd.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Thierry Reding <thierry.reding@kernel.org>,
	Vasant Hegde <vasant.hegde@amd.com>, Will Deacon <will@kernel.org>,
	Xu Yilun <yilun.xu@linux.intel.com>,
	Ashish Kalra <ashish.kalra@amd.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	Jonathan Cameron <jonathan.cameron@huawei.com>,
	Tom Lendacky <thomas.lendacky@amd.com>,
	"kvm@vger.kernel.org" <kvm@vger.kernel.org>,
	"iommu@lists.linux.dev" <iommu@lists.linux.dev>,
	"linux-arm-kernel@lists.infradead.org" <linux-arm-kernel@lists.infradead.org>,
	"linux-pci@vger.kernel.org" <linux-pci@vger.kernel.org>,
	"linux-tegra@vger.kernel.org" <linux-tegra@vger.kernel.org>,
	"patches@lists.linux.dev" <patches@lists.linux.dev>
Subject: Re: [PATCH v10 14/18] iommufd/viommu: Identify physical IOMMU
 backing with a tag
Message-ID: <20261209152456.GF1074888@ziepe.ca>
References: <20261125081121.379481-1-aneesh.kumar@kernel.org>
 <20261125081121.379481-15-aneesh.kumar@kernel.org>
 <CO1PR11MB4835458425AAF082CFFBAFF68C4B2@CO1PR11MB4835.namprd11.prod.outlook.com>
 <20261203155422.GE1074888@ziepe.ca>
 <CO1PR11MB4835B828576D75D3BB1E62CA8C4A2@CO1PR11MB4835.namprd11.prod.outlook.com>
 <20261204162855.00002cfc@linux.microsoft.com>
 <CO1PR11MB4835C3DEAC79712FD58A09958C572@CO1PR11MB4835.namprd11.prod.outlook.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CO1PR11MB4835C3DEAC79712FD58A09958C572@CO1PR11MB4835.namprd11.prod.outlook.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_072500_729623_38268687 
X-CRM114-Status: GOOD (  20.63  )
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

On Mon, Dec 07, 2026 at 05:49:14AM +0000, Tian, Kevin wrote:
> > I think mshv/pkvm use case of viommu may present a subtle exception
> > here.
> > 
> > In case of attaching device to a VM with hypervisor owned S2, it is mshv
> > or pkvm that owns the pIOMMU, so host IOMMUFD has no visibility into the
> > mapping of 1:1 mapping. As we discussed earlier [1], we could fish the
> > viommu ops from partition vm file. viommu is per VM[2]. So in this case,
> > the iommu_dev is synthetic, does not represent a physical slice of the
> > hw iommu.
> > 
> > I think this restriction "device->iommu_dev == viommu->iommu_dev" still
> > works for mshv but just wanted to see if there are things I missed.
> 
> yeah mshv could still fake a per-vm iommu_dev to ease it. I guess having
> a valid iommu_dev pointer may be helpful in other cases, but no concrete
> example now...

There is HW where mshv cannot hide the per-iommu differences. Unless
you fully give up on guest command queue.

So you need *some* way to create viommu objects linked to specific HW
resources that encompass specific sets of struct devices.

And userspace has to discover this so it can create the right
groupings.

You are probably right that a fake iommu driver per grouping is the
right way forward for a future mshv.

TSM has the same general issue, but it should be able to use the
physical iommu as guidance for the grouping, and userspace already has
visibility into this.

Jason

