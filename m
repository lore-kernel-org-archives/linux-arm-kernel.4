Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE55F606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 14:58:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FFa2Y0wC;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=VaZWMaX9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=HyqPFwc4IyArcClY6B0RvuBT8BqueGxSomdofZOzs88=; b=FFa2Y0wCVrGE9a3sOWdKhXFd1p
	aVHTKcSfbFeQPPEONPZ9HH65IwiF0gqXHUpKbm2taV8Gql/7p0nNB3BXkAm1M1QOaBMpD+C1iw/3C
	fPUtHc1Tqah4rBBDs38J6nkqFMc51IaBzWT6D3tCHYlQ6Fvu21A+NpjuEHNEabKja1bKZUNHvv7Yq
	QhWxrhdIBjv6C1U33adbm+B+c6/OBw7Wqd3tjBJOsDLxXkpAJul23w+Y6UZqh6utgDNFtTFvJzqWb
	3ocSb3H1DRZ/dckI1I4FFwBk4tdV6+1AN2o2blGfn8L7735QkcXWQ4G4hbQZY5cR19MGRGB7WbHsL
	iUAVutiw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbJ7t-0000000CMdZ-3siA;
	Wed, 09 Dec 2026 14:58:37 +0000
Received: from mail-qk1-x735.google.com ([2607:f8b0:4864:20::735])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbJ7q-0000000CMcN-0m1I
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 14:58:35 +0000
Received: by mail-qk1-x735.google.com with SMTP id af79cd13be357-94961bfe1a0so75913485a.3
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 06:58:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1796828313; x=1797433113; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HyqPFwc4IyArcClY6B0RvuBT8BqueGxSomdofZOzs88=;
        b=VaZWMaX9ANrtfKp2XtXOWJfaITL+5xiR4uDyUjYQQIkgNbEJoido0LWvPtslrhXUHP
         vQtdypV2E6dsyb2N7vzoz/yapKFofIkZfQs5HEQq+X+IFUWvSFuI3tncgJYrPQGobC3v
         iZ1zl/FBP1jqei1CWJyDPsYgB9EazR9x97Lg43kzkkBISFYgLPJqH5xKnwp5zMbuIntY
         3VGRvytnukZsaiupvLxfCYZ+I5GzdECaWhVwafULHBWIEwYPaEzUuzZwcl0c0UoD1art
         OMvHe8P2V5B0gI5OHQy11yAmD5ak9rIU+mi9D2vgSiju+A4kywkN1Tv4HIjUPboFxKme
         bI3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796828313; x=1797433113;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HyqPFwc4IyArcClY6B0RvuBT8BqueGxSomdofZOzs88=;
        b=hpc9gBJ+psHlzJ7dCAOyfXpFyO4OmW9dDBVhOn1UEeHcGTU0FWkIGFA9q5IwaSx7S0
         gt1cqj85A1z6mdVIG+lOFLK/2OvLHK8jcILAtlomBPe9+lb/gCBlCawamVESaJW3buH3
         B+MX333dHud0qV99YSomajW+hR1mUn2KiTQhnyprh9FthI/5xaIO1xeF7b18vzjBkYBA
         ex8tWkNbByN7Kim+SVzhL30YDvKfAibVmzWufty0FwPmWW0WKGCxuE0McLYCBYzctDNe
         d4PBj5kqPQQo7iTOPOXr2mndu6WAldGC7uHiqhuiyIY/gCF7D2FkKpxKCxAv0eoMNjF4
         51jA==
X-Forwarded-Encrypted: i=1; AL+hErFvVYlfxiQ+cvPGeD3F23KdgR/pV8wMdgf1wmp9cT/T1LXWo9fpc8LnPxty2d8woCv27EK+IT2ONT65zPl/wv3g@lists.infradead.org
X-Gm-Message-State: APuU4Z/WrB0n8dw+uMTl4dFLvmeCqGEaUhr1vo5eM9BOL2+SiFCluY1x
	2EuwHseDpWdM63s85ae3QSie2aF6VWj8q6lp9joc9fo3anPOeAHM7jOol1dcsgxkbaA=
X-Gm-Gg: AZFdTZdggUKYYP7i+gZryfVtBVxiNJizrlBWyBcZ3XrCs71TVsQY9z4oAtJcsmdWUFu
	pHtobne7Nsa1qRTDUGSUJO89m1g16tDnpdLzPdEzrMhpDtJPICRZ1sdfHmPT4FIVJlnOAxVAJxa
	t9opUYzqlURzDQUr/x0+sFqZGuaJlgoqeimPhQXF13ViD8If/3Hen74guKblaKr3SaMNc6TGTWf
	Aj233GPqgkOb8u5BpTNE8YPJCYXUgR1yyFSbifc4Q8ohgoiuTi0m9jQjFULx6YBZGto/9mRFcRa
	eD4oy7zh3qEktpx1TX419aIb9ZSM70UG3JhPx2Tu88Bm0lmhffwpV2Vv/DoPjWjG9/GjfMH/ysS
	tSz7DjQ0HFqK9lEP/uioxLxfERMYHE2459UttCLqB608hH2crNbacg4aGwTLVb/tG2zapCpU3nm
	gZLmX60EvWbZUpU4ylqq4Od0cCvsXnTtXbg5Oy1yAZaD+ECdlzx73WzSgPgmwC9MOE1VHTkLl/t
	QSKxYxFD98TlZkZOCV94HWouvyADBqZA2zKkgJubD2k8qmSxfKPUNxGDG0eICxpuDm5GgFHWvae
	FDl7kibkUogjFd/vfhPhStj219SYUifdofW0x0x9TQ3PYLf2MvUR90rGQs3D13P08RN/5k4B8k6
	yLyUYpJz9tbdXUkyltmVmYMSwdbS4Gw==
X-Received: by 2002:a05:620a:2950:b0:939:2d77:d6a8 with SMTP id af79cd13be357-94ac2f0dbc2mr491639185a.34.1796828312805;
        Wed, 09 Dec 2026 06:58:32 -0800 (PST)
Received: from ziepe.ca (smsdpe0106w-142-68-97-81.pppoe-dynamic.high-speed.pei.bellaliant.net. [142.68.97.81])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ac4472c79sm196551385a.35.2026.12.09.06.58.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:58:32 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xbJ7n-000000077Vf-278w;
	Wed, 09 Dec 2026 10:58:31 -0400
Date: Wed, 9 Dec 2026 10:58:31 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: "Tian, Kevin" <kevin.tian@intel.com>
Cc: "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>,
	"linux-coco@lists.linux.dev" <linux-coco@lists.linux.dev>,
	Alex Williamson <alex@shazbot.org>,
	Alexey Kardashevskiy <aik@amd.com>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Jacob Pan <jacob.pan@linux.microsoft.com>,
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
	"patches@lists.linux.dev" <patches@lists.linux.dev>,
	Lu Baolu <baolu.lu@linux.intel.com>
Subject: Re: [PATCH v10 08/18] iommufd: Add a vDEVICE operation ioctl
 framework
Message-ID: <20261209145831.GE1074888@ziepe.ca>
References: <20261125081121.379481-9-aneesh.kumar@kernel.org>
 <SA2PR11MB4844600B28BE9E496F1AE3038C4B2@SA2PR11MB4844.namprd11.prod.outlook.com>
 <yq5a1p7y4w3k.fsf@kernel.org>
 <CO1PR11MB48352BF9E5D80789C08B345F8C4B2@CO1PR11MB4835.namprd11.prod.outlook.com>
 <20261203160113.GF1074888@ziepe.ca>
 <CO1PR11MB483538DA67A1F219CE2024508C4A2@CO1PR11MB4835.namprd11.prod.outlook.com>
 <20261204180444.GK1074888@ziepe.ca>
 <CO1PR11MB4835DF264E9146331CC14A738C572@CO1PR11MB4835.namprd11.prod.outlook.com>
 <20261208010423.GS1074888@ziepe.ca>
 <CO1PR11MB483522F605052D97829C26E98C552@CO1PR11MB4835.namprd11.prod.outlook.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CO1PR11MB483522F605052D97829C26E98C552@CO1PR11MB4835.namprd11.prod.outlook.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_065834_228880_18264002 
X-CRM114-Status: GOOD (  13.47  )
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

On Wed, Dec 09, 2026 at 05:21:12AM +0000, Tian, Kevin wrote:

> oh this is about the host side. I wonder whether host pci core etc. should
> be aware of the LOCKED state to prevent inadvertent (not buggy) changes
> to any locked state as such attempt will move the device to ERROR. there
> are so many locked PCI config fields which may be touched in various
> places. I'm not sure it's reliable to rely on the admin to remember not
> doing any operation involving those paths. Having the core to reject
> such attempts would be more failsafe.

Yeah, maybe it would be a nice to have.

I'm not entirely sure how the host will track the locked/run/error
state yet either so we have to see

Jason

