Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A649F606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 15:28:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BxCSw8KB;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=NHZsm4Qc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Nh3ElKYbYOXVmqrsBEXMhk4WdfjthkCV8OOQDsv0iRw=; b=BxCSw8KB6IwIx/enOWBNWoDRuN
	y35c6SDsW/JXZJ5V6WKA1dh4AmYDmUUFykwix24Uqcj2pv0Upa/khCrrDRl/wS3yQO9NqR6itB1UI
	XgdngCkBjK07zxpF4vgTqNcL7qCbTlBUyaPDKVYBvzBH82HCksVxvpK8I25kKOmiZXPnWhI0QxHpP
	aBzo9EVzJG3F5T22Fu9frA0LBBzxxjesmA3qL4ax2HpKhqDmEnRyzjP9jzCmow4aAxkYxW6Qt+WsW
	+C0YSMztvJOv3ot9pWJKF9NiUPKJ/SnZtoS1FC19UA7WwrTa1c7OtcMwI4TnoFhup6tGp7e+CVVHj
	CU40PfQw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbJak-0000000CRFH-1g2s;
	Wed, 09 Dec 2026 15:28:27 +0000
Received: from mail-qk1-x736.google.com ([2607:f8b0:4864:20::736])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbJaa-0000000CRAs-2XyG
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 15:28:19 +0000
Received: by mail-qk1-x736.google.com with SMTP id af79cd13be357-94960131b30so73122485a.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 07:28:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1796830095; x=1797434895; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Nh3ElKYbYOXVmqrsBEXMhk4WdfjthkCV8OOQDsv0iRw=;
        b=NHZsm4QcHktLWNIv/EJG5kvRQ7WcXWwOk4xlkR5vSGxfVh12ubQ8tviZHqim9N52m7
         HYpqKdZfuiyu1O5H3/W1oL/wmfYCxMMF4/RYERLICxzA4L7zV7EC8C2rcbkR2Y7s2m5z
         jpPsVs2RYS86Op/wUOxF/1WrrpXCMzsW+ZYTJhK74lNquE9s0zOod4lXc3HrAhpno5Ar
         b3sL2g7Tl/2bKE/Rk4LFm91iZKZ5xWLeBQJ5kvZtHAkPEa61xbTH+NIDRJAGk+P2lU3B
         rKsTA5EKNjvnb5aW+h+GWwuF3aeZNpNt3uALR29LaK9MQMQdiQ0tD4YC/7kWjn2ny8kf
         MI6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796830095; x=1797434895;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Nh3ElKYbYOXVmqrsBEXMhk4WdfjthkCV8OOQDsv0iRw=;
        b=L8iuYKWmwLWZ0T9R5TXd0UFu5pIr4A+nQpx7fU44+mPo5RGgbX08uFH37WSpbRCb7v
         qazu816SkFjyV/xrzOFs07Nqg1LnLupqHLfX7TQ2kaIq6vG161PJ4S9A55nL/2f3KgV4
         k750ObNgfbPC3vjGdO4ZzDpfEPHsUaiLI6071w4oBmqAB2duiM97Khz7sDiUW66e5FRW
         uZhWS2blg38mchioZTGBoXg/YUg8DLkucbqXVzVgyUnDQN7gUESsqCzJgKByFuJWs9pq
         6KioirHeQ1DxCKn2I+ox6X6Eb6CInpSIEXScKWjb4TOWwbrgXX2dTBdBpp7TSWOloj10
         KZVw==
X-Forwarded-Encrypted: i=1; AL+hErGwUpHLdh51PQp+DmWqF9wp+0FCFx3rgR66lk1hnKnuW5EbKA7F0DXh1+i9DoJvuDtAlZZNT4d/DykVDXLqUint@lists.infradead.org
X-Gm-Message-State: APuU4Z8SC0PxxHKW9SZv7QmMhjWAWviCGrsYbE/Y+eIDMhWFkIpd7PbR
	fUBUoVektFL3WQNT8McMu1+RIcvWT//dMeWWdfKqqdXT+ZBroRwQ30DvUy9XkRfV7HY=
X-Gm-Gg: AZFdTZeos0oCUvO8HZI4fI1BHc4gjpZVca58Ky+DOl7eB+poeZX0HVjE6p/QNidINUN
	rBsCJ18tYdmPnSHHkgwzytwMcZirKIAPbMzbnMdpm22mE7vKzpHVUb0JhVMN6ME8HGWYgsdzG9y
	7gaO9e0pr4yXyeNsZ4iPHD+c/cAy3Wre8pQblTfA8uvd/eO6rewBVeXYGtWjTMUKWYCXodE+ZKB
	Nu9rw+MacRvs3xUvm/y2x0fCx/QPBjbledvzxm96A9vJz/Ri1NhVkUimIeVt2Q82VGa4/eOJmjr
	634NykMIayBcXXgkk7i8Wx6iHRiS4/ynGyoetGkxWGeFgn5QZmT1eZkngZjxoSM5RSKGmM3uhDi
	+pytLY52ECyp021SCtjXdADZQPH35JY7q3mJHIdiXpnCFpdrNeTc7x/wcDGosT6y7oeKryC5Ein
	/CKMQJ34MyevzA9Cc0OGNXt4LWcL9qRKf7dfMk8/iDiIgCSHAa2u2lMJAvXqOPBAY6UyG8F+1jI
	xMWt+Gt9e+v49gVLcBQvwyShx9Jc3Y1RNrXF1AHFn/JguU8U+7pnLo4g/N+0lZPXo5B9/cnFy5K
	ueQ/xJpljtMpsDxCmrQjaoHRB3qzZZMYW53KJo7hJMdaIUv8aMhQyOCQ5HnYURSZrcwxZEWrOgk
	qfWaSSrqD
X-Received: by 2002:a05:620a:488f:b0:949:3f0b:4cd5 with SMTP id af79cd13be357-94ac2ea58dbmr572409485a.71.1796830095242;
        Wed, 09 Dec 2026 07:28:15 -0800 (PST)
Received: from ziepe.ca (smsdpe0106w-142-68-97-81.pppoe-dynamic.high-speed.pei.bellaliant.net. [142.68.97.81])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ac43f9b34sm202370485a.12.2026.12.09.07.28.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 07:28:14 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xbJaY-00000007BMD-0Z85;
	Wed, 09 Dec 2026 11:28:14 -0400
Date: Wed, 9 Dec 2026 11:28:14 -0400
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
	"patches@lists.linux.dev" <patches@lists.linux.dev>
Subject: Re: [PATCH v10 14/18] iommufd/viommu: Identify physical IOMMU
 backing with a tag
Message-ID: <20261209152814.GG1074888@ziepe.ca>
References: <20261125081121.379481-1-aneesh.kumar@kernel.org>
 <20261125081121.379481-15-aneesh.kumar@kernel.org>
 <CO1PR11MB4835458425AAF082CFFBAFF68C4B2@CO1PR11MB4835.namprd11.prod.outlook.com>
 <yq5azeul1pfl.fsf@kernel.org>
 <CO1PR11MB4835E28E0DD69128E26D11BC8C572@CO1PR11MB4835.namprd11.prod.outlook.com>
 <yq5ay0a1bnqd.fsf@kernel.org>
 <CO1PR11MB4835213FB8A3A4FE1944ADE38C572@CO1PR11MB4835.namprd11.prod.outlook.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CO1PR11MB4835213FB8A3A4FE1944ADE38C572@CO1PR11MB4835.namprd11.prod.outlook.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_072816_653251_F05786C7 
X-CRM114-Status: UNSURE (   9.22  )
X-CRM114-Notice: Please train this message.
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

On Mon, Dec 07, 2026 at 08:05:13AM +0000, Tian, Kevin wrote:

> IMHO the iommu_dev association is fixed in hardware, no matter which
> software component manages the vIOMMU. It's simple to follow the
> current uAPI definition to keep the 1:1 restriction in the core. Then the tsm
> driver may add more restrictions on their own.

I think we can start here because it keeps things simple

But I forsee an expansion where some TSMs will be able to support a
single vIOMMU per-TVM and that single VIOMMU can handle devices from
all the pIOMMUs.

Intel might implement this because they don't have iommu command queue
offload and it will give them huge performance gains for certain
system configurations vs a 1:1 approach.

But it is easy enough to add on top an all:1 mode later.

Jason

