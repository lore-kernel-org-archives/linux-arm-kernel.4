Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D600606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 12:29:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HqZOBrI9;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AnQMf+dr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:
	Message-ID:Date:References:In-Reply-To:Subject:Cc:To:From:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=R/VOeYQxYCJazqzdQMM+3t4n0Uovc8cZEIfIkDkVB7M=; b=HqZOBrI9ou36JMZVCSBL8+XtOT
	RtUYrn8AyUUzKXtB4OEjt3CbHaDIkfvB0kc0whiqXI5qV2IVfHb51FjsFElHhIeXs8dOlgDmplj3s
	N1ow/AE02jsD6Vz+bcCV2bUFd9e7gWNU/RDfO2caa49/pDfplHhq7PR+tpP7/NFosH6kiUbh0+tg3
	mzqMrIUKWIari2YJbJtZkeDf6hNCovvC36+PRjRggDFlKNMe+uYuLd7v5FfyhSoVxzKj/xUZpPLXH
	bzBrnmGXQ6okIlhOOYNuHTZWVb/xHHdNG6J7a6fS1oQp6JzmcejBf/7YaHMXPPkGIHHdhhMP1R0RK
	YdlWruXw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYjSV-0000000BTeH-101T;
	Wed, 02 Dec 2026 12:29:15 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYjSU-0000000BTeB-0644
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 12:29:14 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 9C3EB418E7;
	Wed,  2 Dec 2026 12:29:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AD9EA1F000C1;
	Wed,  2 Dec 2026 12:29:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796214553;
	bh=R/VOeYQxYCJazqzdQMM+3t4n0Uovc8cZEIfIkDkVB7M=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=AnQMf+dr9lmBhK79r+xO/7joVcgjyjqQEAoeWOue4X40ZMcEIq3K77fFW7lJikjOJ
	 caKELHxHMmaUYwxvWxwwmgfIKIgRDw/rr++aaIZVIdjHvolntL7+pauark8PV5r6Ld
	 NhSkwmZORVHl7WeDyUD9qEXAuwEGkf+u6PG1/rnZiNCvE3UKvlVFjiNKs6QCCcXdwa
	 uwzPn2mw2Buxv8k8Db33fta/CzKl+/mig5co6anMXgYBlYcNaP0kTSq1M14htyi58E
	 3rX0SIJHDq/LwaRpha1bG6hm9LsnFdyFwr4g9ZT4cCcgOCIuzkqvSp220X3gct73CE
	 2LmikxXQ+lTsw==
X-Mailer: emacs 31.1 (via feedmail 11-beta-1 I)
From: Aneesh Kumar K.V <aneesh.kumar@kernel.org>
To: Xu Yilun <yilun.xu@linux.intel.com>
Cc: linux-coco@lists.linux.dev, Alex Williamson <alex@shazbot.org>,
	Alexey Kardashevskiy <aik@amd.com>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Jacob Pan <jacob.pan@linux.microsoft.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Joerg Roedel <joro@8bytes.org>,
	Jonathan Cameron <jic23@kernel.org>,
	Jonathan Hunter <jonathanh@nvidia.com>,
	Kevin Tian <kevin.tian@intel.com>,
	Krishna Reddy <vdumpa@nvidia.com>,
	Lukas Wunner <lukas@wunner.de>,
	Nicolin Chen <nicolinc@nvidia.com>,
	Robin Murphy <robin.murphy@arm.com>,
	Samuel Ortiz <sameo@rivosinc.com>,
	Shameer Kolothum <shameerali.kolothum.thodi@huawei.com>,
	Steven Price <steven.price@arm.com>,
	Suravee Suthikulpanit <suravee.suthikulpanit@amd.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Thierry Reding <thierry.reding@kernel.org>,
	Vasant Hegde <vasant.hegde@amd.com>,
	Will Deacon <will@kernel.org>,
	Ashish Kalra <ashish.kalra@amd.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	Jonathan Cameron <jonathan.cameron@huawei.com>,
	Tom Lendacky <thomas.lendacky@amd.com>, kvm@vger.kernel.org,
	iommu@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
	linux-pci@vger.kernel.org, linux-tegra@vger.kernel.org,
	patches@lists.linux.dev
Subject: Re: [PATCH v10 03/18] virt: coco: tsm: Remove the device from
 lookup before PCI teardown
In-Reply-To: <awztUJSERsGu9P9M@yilunxu-OptiPlex-7050>
References: <20261125081121.379481-1-aneesh.kumar@kernel.org>
 <20261125081121.379481-4-aneesh.kumar@kernel.org>
 <awztUJSERsGu9P9M@yilunxu-OptiPlex-7050>
Date: Wed, 02 Dec 2026 17:58:59 +0530
Message-ID: <yq5a7bhr50j8.fsf@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Xu Yilun <yilun.xu@linux.intel.com> writes:

> On Wed, Nov 25, 2026 at 01:41:06PM +0530, Aneesh Kumar K.V (Arm) wrote:
>> PCI connect looks up a TSM by ID under pci_tsm_rwsem. Previously,
>> pci_tsm_unregister() released that lock after tearing down PCI state
>> while the TSM was still in the class lookup. A racing connect could then
>> attach a new PCI context that the teardown would never see.
>> 
>> Remove the device from the class lookup before pci_tsm_unregister() that
>> destroy their contexts. Drop the device reference only after PCI
>> teardown completes.
>> 
>> Reviewed-by: Kevin Tian <kevin.tian@intel.com>
>> Cc: Alexey Kardashevskiy <aik@amd.com>
>> Cc: Jason Gunthorpe <jgg@ziepe.ca>
>> Cc: Lukas Wunner <lukas@wunner.de>
>> Cc: linux-coco@lists.linux.dev
>> Fixes: 3225f52cde56 ("PCI/TSM: Establish Secure Sessions and Link Encryption")
>> Signed-off-by: Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>
>> ---
>>  drivers/virt/coco/tsm-core.c | 20 +++++++++++++-------
>>  1 file changed, 13 insertions(+), 7 deletions(-)
>> 
>> diff --git a/drivers/virt/coco/tsm-core.c b/drivers/virt/coco/tsm-core.c
>> index 3e45b58183e2..863e2f5bb166 100644
>> --- a/drivers/virt/coco/tsm-core.c
>> +++ b/drivers/virt/coco/tsm-core.c
>> @@ -56,8 +56,8 @@ static struct tsm_dev *alloc_tsm_dev(struct device *parent)
>>  	return no_free_ptr(tsm_dev);
>>  }
>>  
>> -static struct tsm_dev *tsm_register_pci_or_reset(struct tsm_dev *tsm_dev,
>> -						 struct pci_tsm_ops *pci_ops)
>> +static int tsm_register_pci_or_reset(struct tsm_dev *tsm_dev,
>> +				     struct pci_tsm_ops *pci_ops)
>>  {
>>  	int rc;
>>  
>> @@ -66,13 +66,12 @@ static struct tsm_dev *tsm_register_pci_or_reset(struct tsm_dev *tsm_dev,
>>  	if (rc) {
>>  		dev_err(tsm_dev->dev.parent,
>>  			"PCI/TSM registration failure: %d\n", rc);
>> -		device_unregister(&tsm_dev->dev);
>> -		return ERR_PTR(rc);
>> +		return rc;
>>  	}
>>  
>>  	/* Notify TSM userspace that PCI/TSM operations are now possible */
>>  	kobject_uevent(&tsm_dev->dev.kobj, KOBJ_CHANGE);
>> -	return tsm_dev;
>> +	return 0;
>>  }
>>  
>>  struct tsm_dev *tsm_register(struct device *parent, struct pci_tsm_ops *pci_ops)
>> @@ -96,14 +95,21 @@ struct tsm_dev *tsm_register(struct device *parent, struct pci_tsm_ops *pci_ops)
>>  	if (rc)
>>  		return ERR_PTR(rc);
>>  
>> -	return tsm_register_pci_or_reset(no_free_ptr(tsm_dev), pci_ops);
>> +	rc = tsm_register_pci_or_reset(tsm_dev, pci_ops);
>> +	if (rc) {
>> +		device_del(dev);
>> +		return ERR_PTR(rc);
>> +	}
>> +	return no_free_ptr(tsm_dev);
>
> These changes don't make functional difference, it is just trying to
> use the same function calls as the tsm_unregister(). I still don't
> think they are needed:
>

OK, I will move the tsm_register() changes to the next patch.

-aneesh

