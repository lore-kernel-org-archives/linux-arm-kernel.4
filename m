Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52D20606A322
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 06:10:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=SYoNFXX8;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=B8pojtkt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:To:Subject:Cc:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=wg/HdvlufaQfXcIT5NPa6us7e4zWHkjmsMZR9FCR3Yo=; b=SYoNFXX8UjGM/1
	/DL2jioKt0RN+pvwTbil47yz35ky6/1smpK2c/oIVDlBAs0SYKpoYWgO+pwniwuKOqCZkSTpTcp2w
	c/5JaJkTN8hvsaBr4BRe42VzdkBvZL9YcvjflZ3v7f5cu/vqElmVuC45zfTKvnqjyBmMcBls0m/j5
	M1r6dax04VpdxyW4dAxGrzT/f+d/N0GE58cQ8tkJpH1whOA6oCw31G0fXTVrIThAgXkE5xzkdYpXf
	qkgEfrXv3SVxCda48qRlsI595GaRuUxKqkeow/fIbjSMDT6589ofQDR//9Sk8JUInDzmylDlKLiIx
	nW38zHvsfA9n35n3wHjw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ01N-0000000DeWh-1IFY;
	Thu, 03 Dec 2026 06:10:22 +0000
Received: from mgamail.intel.com ([192.198.163.13])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ01J-0000000DeWD-237Y
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 06:10:19 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796278217; x=1827814217;
  h=message-id:date:mime-version:cc:subject:to:references:
   from:in-reply-to:content-transfer-encoding;
  bh=wg/HdvlufaQfXcIT5NPa6us7e4zWHkjmsMZR9FCR3Yo=;
  b=B8pojtkt0jJFaiWwidZosMn1s0eFje+Jv6rbDpZsTbK3P3USujYD5Kvz
   yMkCimBDzm4AUpvL9xRao7nmEeFGijwoSDMgkNdQGtW0aY1vNXwFqFAnf
   wXIZSGD8RVxh74SzX8womR5g3FJ4g9kddpS+B/qbCNsSnaI2J8WZ4tAug
   I/bAi21rX4ETYA4NDNuBl+FOp1yJ4rVXUkvmk+jbmXnte7HQC8ekI1jX/
   PV/lluqJVYK/V3GHZFo86maaQ0VWcJ0RS854pSbiudopqsQS/c0NExz/l
   WDFsdLEq0xs+dJEObyq4f9nGcoLEHj13j0ljk+oQL+CtwAe4YAvjTo8nr
   Q==;
X-CSE-ConnectionGUID: nfm31vOoR3GDciftbpRnXA==
X-CSE-MsgGUID: +9b6FnKZTHK1bg6+UMZ47g==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5192246"
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="5192246"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 22:10:16 -0800
X-CSE-ConnectionGUID: QhzT+9YyQdqZ/Ry2Uypxlg==
X-CSE-MsgGUID: 6Kd0dzRySbWvMxuYup3W2A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="13863883"
Received: from unknown (HELO [10.238.1.144]) ([10.238.1.144])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 22:10:09 -0800
Message-ID: <35260315-ca61-43be-b092-b5f3cef78f5f@linux.intel.com>
Date: Thu, 3 Dec 2026 14:10:06 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Cc: baolu.lu@linux.intel.com, Alex Williamson <alex@shazbot.org>,
 Alexey Kardashevskiy <aik@amd.com>, Bjorn Helgaas <bhelgaas@google.com>,
 Catalin Marinas <catalin.marinas@arm.com>,
 Jacob Pan <jacob.pan@linux.microsoft.com>, Jason Gunthorpe <jgg@ziepe.ca>,
 Joerg Roedel <joro@8bytes.org>, Jonathan Cameron <jic23@kernel.org>,
 Jonathan Hunter <jonathanh@nvidia.com>, Kevin Tian <kevin.tian@intel.com>,
 Krishna Reddy <vdumpa@nvidia.com>, Lukas Wunner <lukas@wunner.de>,
 Nicolin Chen <nicolinc@nvidia.com>, Robin Murphy <robin.murphy@arm.com>,
 Samuel Ortiz <sameo@rivosinc.com>,
 Shameer Kolothum <shameerali.kolothum.thodi@huawei.com>,
 Steven Price <steven.price@arm.com>,
 Suravee Suthikulpanit <suravee.suthikulpanit@amd.com>,
 Suzuki K Poulose <suzuki.poulose@arm.com>,
 Thierry Reding <thierry.reding@kernel.org>,
 Vasant Hegde <vasant.hegde@amd.com>, Will Deacon <will@kernel.org>,
 Xu Yilun <yilun.xu@linux.intel.com>, Ashish Kalra <ashish.kalra@amd.com>,
 Herbert Xu <herbert@gondor.apana.org.au>,
 Jonathan Cameron <jonathan.cameron@huawei.com>,
 Tom Lendacky <thomas.lendacky@amd.com>, kvm@vger.kernel.org,
 iommu@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
 linux-pci@vger.kernel.org, linux-tegra@vger.kernel.org,
 patches@lists.linux.dev
Subject: Re: [PATCH v10 15/18] iommufd/viommu: Allow PCI TSM backends to
 provide vIOMMU operations
To: "Aneesh Kumar K.V (Arm)" <aneesh.kumar@kernel.org>,
 linux-coco@lists.linux.dev
References: <20261125081121.379481-1-aneesh.kumar@kernel.org>
 <20261125081121.379481-16-aneesh.kumar@kernel.org>
Content-Language: en-US
From: Baolu Lu <baolu.lu@linux.intel.com>
In-Reply-To: <20261125081121.379481-16-aneesh.kumar@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_221018_194843_2772044B 
X-CRM114-Status: GOOD (  25.66  )
X-Spam-Score: -4.2 (----)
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
X-Spam-Status: No, score=-10.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/25/2026 4:11 PM, Aneesh Kumar K.V (Arm) wrote:
> Allow VIOMMU_ALLOC to use the TSM lookup helpers and query its vIOMMU
> operations before falling back to the physical IOMMU driver.
> 
> Add the PCI TSM viommu_get_ops callback and tsm_viommu_get_ops() helper
> to query operations for a requested vIOMMU type.
> 
> Add a TSM backing tag and store iommu_dev and tsm_dev in a union.

[...]

> diff --git a/drivers/iommu/iommufd/viommu.c b/drivers/iommu/iommufd/viommu.c
> index dab499d24c45..909ef86f39a9 100644
> --- a/drivers/iommu/iommufd/viommu.c
> +++ b/drivers/iommu/iommufd/viommu.c
> @@ -15,6 +15,10 @@ void iommufd_viommu_destroy(struct iommufd_object *obj)
>   
>   	if (viommu->ops && viommu->ops->destroy)
>   		viommu->ops->destroy(viommu);
> +
> +	if (viommu->backing == IOMMUFD_VIOMMU_BACKING_TSM)
> +		tsm_put_device(viommu->tsm_dev);
> +
>   	refcount_dec(&viommu->hwpt->common.obj.users);
>   	if (viommu->kvm_file)
>   		fput(viommu->kvm_file);
> @@ -32,7 +36,7 @@ int iommufd_viommu_alloc_ioctl(struct iommufd_ucmd *ucmd)
>   	struct iommufd_hwpt_paging *hwpt_paging;
>   	struct iommufd_viommu *viommu;
>   	struct iommufd_device *idev;
> -	struct iommu_device *iommu_dev;
> +	struct iommu_device *iommu_dev = NULL;
>   	const struct iommufd_viommu_ops *ops;
>   	size_t viommu_size;
>   	int rc;
> @@ -44,20 +48,38 @@ int iommufd_viommu_alloc_ioctl(struct iommufd_ucmd *ucmd)
>   	if (IS_ERR(idev))
>   		return PTR_ERR(idev);
>   
> -	iommu_dev = iommufd_device_get_iommu_dev(idev);
> -	if (!iommu_dev) {
> -		rc = -EOPNOTSUPP;
> +	struct tsm_dev *tsm_dev __free(tsm_put_device) = tsm_get_device(idev->dev);

cleanup.h asks that goto-based unwinding and __free() not be mixed in
the same function.

> +	if (IS_ERR(tsm_dev)) {
> +		rc = PTR_ERR(tsm_dev);
>   		goto out_put_idev;
>   	}
> -	if (!iommu_dev->ops->get_viommu_ops) {
> -		rc = -EOPNOTSUPP;
> +
> +	if (tsm_dev)
> +		ops = tsm_viommu_get_ops(tsm_dev, idev->dev, cmd->type);
> +	else
> +		ops = NULL;
> +
> +	if (IS_ERR(ops)) {
> +		rc = PTR_ERR(ops);
>   		goto out_put_idev;
>   	}

tsm_viommu_get_ops() returns ops or NULL, and it never returns an error
pointer itself, but above caller only checks IS_ERR(ops).

> -	ops = iommu_dev->ops->get_viommu_ops(idev->dev, cmd->type);
> +
>   	if (!ops) {
> -		rc = -EOPNOTSUPP;
> -		goto out_put_idev;
> +		tsm_put_device(no_free_ptr(tsm_dev));
> +
> +		iommu_dev = iommufd_device_get_iommu_dev(idev);
> +		if (!iommu_dev || !iommu_dev->ops->get_viommu_ops) {
> +			rc = -EOPNOTSUPP;
> +			goto out_put_idev;
> +		}
> +
> +		ops = iommu_dev->ops->get_viommu_ops(idev->dev, cmd->type);
> +		if (!ops) {
> +			rc = -EOPNOTSUPP;
> +			goto out_put_idev;
> +		}
>   	}
> +
>   	/*
>   	 * It is a driver bug to omit the required operations or provide a size
>   	 * smaller than the core vIOMMU structure.
> @@ -100,13 +122,19 @@ int iommufd_viommu_alloc_ioctl(struct iommufd_ucmd *ucmd)
>   	refcount_inc(&viommu->hwpt->common.obj.users);
>   	INIT_LIST_HEAD(&viommu->veventqs);
>   	init_rwsem(&viommu->veventqs_rwsem);
> -	/*
> -	 * It is the most likely case that a physical IOMMU is unpluggable. A
> -	 * pluggable IOMMU instance (if exists) is responsible for refcounting
> -	 * on its own.
> -	 */
> -	viommu->backing = IOMMUFD_VIOMMU_BACKING_IOMMU;
> -	viommu->iommu_dev = iommu_dev;
> +
> +	if (tsm_dev) {
> +		viommu->backing = IOMMUFD_VIOMMU_BACKING_TSM;
> +		viommu->tsm_dev = no_free_ptr(tsm_dev);
> +	} else {
> +		/*
> +		 * It is the most likely case that a physical IOMMU is unpluggable.
> +		 * A pluggable IOMMU instance (if exists) is responsible for
> +		 * refcounting on its own.
> +		 */
> +		viommu->backing = IOMMUFD_VIOMMU_BACKING_IOMMU;
> +		viommu->iommu_dev = iommu_dev;
> +	}
>   
>   	rc = ops->viommu_init(viommu, idev->dev,
>   			      hwpt_paging->common.domain,

[...]

> diff --git a/include/linux/pci-tsm.h b/include/linux/pci-tsm.h
> index 6e31faa2c36c..44895c585d75 100644
> --- a/include/linux/pci-tsm.h
> +++ b/include/linux/pci-tsm.h
> @@ -3,7 +3,9 @@
>   #define __PCI_TSM_H
>   #include <linux/mutex.h>
>   #include <linux/pci.h>
> +#include <uapi/linux/iommufd.h>
>   
> +struct iommufd_viommu_ops;
>   struct module;
>   struct pci_tsm;
>   struct tsm_dev;
> @@ -16,14 +18,23 @@ struct tsm_dev;
>    * @devsec_ops: Lock, unlock, and interrogate the security state of the
>    *		function via the platform TSM (typically virtual function
>    *		operations).
> + * @viommu_get_ops: Return operations for a supported TSM-owned vIOMMU type,
> + *		  or NULL if unsupported
>    * @owner: Module implementing the PCI TSM operations
>    *
> + * The vIOMMU owner holds a TSM device reference and pins the backend module
> + * before querying @viommu_get_ops, releasing both after vIOMMU destruction.
> + * A backend providing this callback must not unregister its TSM while the
> + * module is pinned.

As mentioned on previous patch, a caller can't enforce this: tsm
unregister happens on driver unbind or device removal, not on module
unload. It appears that only tsm core can enfore this.

> + *
>    * This operations are mutually exclusive either a tsm_dev instance
>    * manages physical link properties or it manages function security
>    * states like TDISP lock/unlock.
>    */
>   struct pci_tsm_ops {
>   	struct module *owner;
> +	const struct iommufd_viommu_ops *(*viommu_get_ops)(
> +		struct device *dev, enum iommu_viommu_type type);

This is a host operation, so it would better sit inside link_ops than at
the top level?

>   
>   	/*
>   	 * struct pci_tsm_link_ops - Manage physical link and the TSM/DSM session

[...]

Thanks,
baolu

