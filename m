Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8759C606A322
	for <linux-arm-kernel@archiver.kernel.org>; Sat,  5 Dec 2026 00:29:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ya1e75Wv;
	dkim=pass (1024-bit key) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=SDuTOV3y
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:To:
	From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=bZ+dfe5DAalpGB9NCHuBmwiRNm13yzKfNXhG3m6pwOw=; b=ya1e75Wvl6lfby
	aIA3oOLhaNck4OVW/1WV3DrnBujD3AjLS//KxWBLiv/aZPmtoFPw8jtUwH58QchFgiIwdRdWssaY/
	caccN0riyriF4Y654dyyfngkkDxOf0ZOA2FF57iAr1Xw1mRjuINvxYv8clMCmbHXb+z9Dri4+Fbnf
	CayxQHceCczoQhOXNk1fAC+BOoXdQeRVxaiVpOrMTPj2UOeQb+90b5vwDhq5wKBChqbboHEoY3BRh
	FtfiUv42NKCA8k6q5tTzk9vbvxs8VNMpoL6JtFwgydJG9cOuWTtD7iz09Qd4DxzAdERNnOWIugMeI
	OaYO+NYihn66WFjVUhtg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZdeV-00000001nxf-1ZTL;
	Sat, 05 Dec 2026 00:29:23 +0000
Received: from linux.microsoft.com ([13.77.154.182])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZdeO-00000001nwn-1LAl
	for linux-arm-kernel@lists.infradead.org;
	Sat, 05 Dec 2026 00:29:18 +0000
Received: from localhost (unknown [4.194.122.162])
	by linux.microsoft.com (Postfix) with ESMTPSA id 19D4920B7178;
	Fri,  4 Dec 2026 16:28:59 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com 19D4920B7178
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1796430552;
	bh=bZ+dfe5DAalpGB9NCHuBmwiRNm13yzKfNXhG3m6pwOw=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References:From;
	b=SDuTOV3y9tyXJEgNy4iS39UeenCHzah8/oM17nxpYle44HwfmApmYbPcFSkBq0OtI
	 tD5dxcTZ4ipu2KirFrY5Dm6OSpjbAPWv7K8PsaFjoF///T7kiQHOwYkXj/ZlP6hkaj
	 lO/amItJlW1B/9cJ0JuFAfQqZZX6bRia3yrhYt+Y=
Date: Fri, 4 Dec 2026 16:28:55 -0800
From: Jacob Pan <jacob.pan@linux.microsoft.com>
To: "Tian, Kevin" <kevin.tian@intel.com>
Cc: Jason Gunthorpe <jgg@ziepe.ca>, "Aneesh Kumar K.V (Arm)"
 <aneesh.kumar@kernel.org>, "linux-coco@lists.linux.dev"
 <linux-coco@lists.linux.dev>, Alex Williamson <alex@shazbot.org>, Alexey
 Kardashevskiy <aik@amd.com>, Bjorn Helgaas <bhelgaas@google.com>, Catalin
 Marinas <catalin.marinas@arm.com>, Joerg Roedel <joro@8bytes.org>,
 "Jonathan Cameron" <jic23@kernel.org>, Jonathan Hunter
 <jonathanh@nvidia.com>, "Krishna Reddy" <vdumpa@nvidia.com>, Lukas Wunner
 <lukas@wunner.de>, Nicolin Chen <nicolinc@nvidia.com>, Robin Murphy
 <robin.murphy@arm.com>, Samuel Ortiz <sameo@rivosinc.com>, Shameer Kolothum
 <shameerali.kolothum.thodi@huawei.com>, Steven Price
 <steven.price@arm.com>, Suravee Suthikulpanit
 <suravee.suthikulpanit@amd.com>, Suzuki K Poulose <suzuki.poulose@arm.com>,
 Thierry Reding <thierry.reding@kernel.org>, "Vasant Hegde"
 <vasant.hegde@amd.com>, Will Deacon <will@kernel.org>, Xu Yilun
 <yilun.xu@linux.intel.com>, Ashish Kalra <ashish.kalra@amd.com>, Herbert Xu
 <herbert@gondor.apana.org.au>, Jonathan Cameron
 <jonathan.cameron@huawei.com>, Tom Lendacky <thomas.lendacky@amd.com>,
 "kvm@vger.kernel.org" <kvm@vger.kernel.org>, "iommu@lists.linux.dev"
 <iommu@lists.linux.dev>, "linux-arm-kernel@lists.infradead.org"
 <linux-arm-kernel@lists.infradead.org>, "linux-pci@vger.kernel.org"
 <linux-pci@vger.kernel.org>, "linux-tegra@vger.kernel.org"
 <linux-tegra@vger.kernel.org>, "patches@lists.linux.dev"
 <patches@lists.linux.dev>, jacob.pan@linux.microsoft.com
Subject: Re: [PATCH v10 14/18] iommufd/viommu: Identify physical IOMMU
 backing with a tag
Message-ID: <20261204162855.00002cfc@linux.microsoft.com>
In-Reply-To: <CO1PR11MB4835B828576D75D3BB1E62CA8C4A2@CO1PR11MB4835.namprd11.prod.outlook.com>
References: <20261125081121.379481-1-aneesh.kumar@kernel.org>
	<20261125081121.379481-15-aneesh.kumar@kernel.org>
	<CO1PR11MB4835458425AAF082CFFBAFF68C4B2@CO1PR11MB4835.namprd11.prod.outlook.com>
	<20261203155422.GE1074888@ziepe.ca>
	<CO1PR11MB4835B828576D75D3BB1E62CA8C4A2@CO1PR11MB4835.namprd11.prod.outlook.com>
Organization: LSG
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.51; x86_64-w64-mingw32)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-7.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_2 autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_162916_555623_CAC44CF7 
X-CRM114-Status: GOOD (  34.05  )
X-Spam-Score: -4.4 (----)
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

Hi Kevin,

On Fri, 4 Dec 2026 02:49:22 +0000
"Tian, Kevin" <kevin.tian@intel.com> wrote:

> > From: Jason Gunthorpe <jgg@ziepe.ca>
> > Sent: Thursday, December 3, 2026 11:54 PM
> > 
> > On Thu, Dec 03, 2026 at 06:42:51AM +0000, Tian, Kevin wrote:
> >   
> > > this patch and next intend to put that constraint only on the
> > > legacy usage, probably based on the observation that there is
> > > only one tsm in a platform so one tsm viommu can support all
> > > kinds of devices behind different  
> > physical  
> > > IOMMUs.  
> > 
> > That won't be true for ARM or AMD. Any viommu that has a direct
> > bypass command queue to the guest must have viommu 1:1 with piommu.
> > 
> > For these tsm cases the viommu driver should be selecting if it is
> > compatible
> > 
> > And maybe that is the proper generalization, make all the drivers
> > work that way and the physical drivers simple always require 1:1  
> 
> yes, that way we keep the current semantics. No need of various
> backing tags as done here.
> 
> >   
> > > We have two options here. One is to inherit the current uapi
> > > definition for tsm then abandon this patch. otherwise to not
> > > break the existing uapi we'd better introduce a new viommu_alloc
> > > flag to explicitly mark the viommu as CC type which then can be
> > > defined with a different semantics from legacy.  
> > 
> > Not sure I see the uAPI issue? The VMM basically needs to know the
> > rules for the viommu it selected when it selects it. If it is a 1:1
> > with physical or not is baked into the selection, I Think, or should
> > be returned by one of the driver's GET_INFOs ?
> >   
> 
> the 1:1 restriction is written in current uAPI description, while
> this patch seems to violate it for tsm viommu in iommufd core.
> 
> I'd opt for inheriting the 1:1 restriction for all tsm viommus. It's
> simpler.

I think mshv/pkvm use case of viommu may present a subtle exception
here.

In case of attaching device to a VM with hypervisor owned S2, it is mshv
or pkvm that owns the pIOMMU, so host IOMMUFD has no visibility into the
mapping of 1:1 mapping. As we discussed earlier [1], we could fish the
viommu ops from partition vm file. viommu is per VM[2]. So in this case,
the iommu_dev is synthetic, does not represent a physical slice of the
hw iommu.

I think this restriction "device->iommu_dev == viommu->iommu_dev" still
works for mshv but just wanted to see if there are things I missed.

[1] https://lore.kernel.org/all/20261109184901.GQ663069@ziepe.ca/
[2]
https://lore.kernel.org/all/20260925190742.1575380-3-jacob.pan@linux.microsoft.com/

