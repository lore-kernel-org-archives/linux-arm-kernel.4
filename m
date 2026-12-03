Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16A08606A322
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 05:24:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RXX8A6HO;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WhK9n5cq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:To:Subject:Cc:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=M9tZ8dOhUNfiDyAVyYgRRXbsvjWiRg8FdGgfUpuLKnE=; b=RXX8A6HOA6bUgB
	fQO9udLqKRl/iVOvcTlYzAWR2LHRboV2KEn3OMoScouSmD0vHwTwS9MIATEzg1EYz8A5Rie5aQHja
	kj8u78jfVMudXNAzhTx3LlmKMBi6D4iR/x3OWzLamFydjl+uIVEMJ8kGRfHnIWkPo0Y1/Oi6vpAN9
	r9ybceNotc6aNbT/1thbKQHcCYh5u3jnO68utsH/U4xX9NQVJUuHC1ibd8xZzzo3OLj/+rXdvZkRv
	BHJbVUynk4wgLWN7PuAAn8Z6dC0sLRiiFoD82EvVz+fi+dDzxVme/B8uXVSb4GZlgBoJwb4sK9BRF
	DjhKYBDxoARKOdYs5zvA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYzJB-0000000DaKJ-2DLf;
	Thu, 03 Dec 2026 05:24:41 +0000
Received: from mgamail.intel.com ([192.198.163.13])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYzJ5-0000000DaIY-1mnS
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 05:24:41 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796275475; x=1827811475;
  h=message-id:date:mime-version:cc:subject:to:references:
   from:in-reply-to:content-transfer-encoding;
  bh=M9tZ8dOhUNfiDyAVyYgRRXbsvjWiRg8FdGgfUpuLKnE=;
  b=WhK9n5cq1Wk+u0hB3p07sa+1QKHC1OMqURGNd3xMZwGa0hc98nwi06a4
   Rn4xM3sDUSr4Ifu86jtsC4fBMmNnP+piz+5T2GmhtFtrkc0tEKLmSswDq
   0j8Tvm/Ulv2ejgX+YQVsnPDdhCD2hENu1L0i2hKIbckHJNKIF3TMSOjJD
   z8VseNtEJkNt5YkaK73yNYas16GYaNghJTHgTExIMcscAoxFxlUVMO865
   LWS/PyIowdSyzfZPPnqfIbRHDpsVd34KrzGs5VPWdKXbV8QUfiIwPP6i7
   sAruG4NgePgbM5SZOc3XufLDHPEAom3SRBn6sAZLponfxGrWiG9YV6rRo
   g==;
X-CSE-ConnectionGUID: dDna1GxuSI6s2t+mZh4olw==
X-CSE-MsgGUID: nbOr41H1S96LyXM8FMvokw==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5189584"
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="5189584"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 21:24:34 -0800
X-CSE-ConnectionGUID: hbAvrFZMSJmkPXVIcYPAFQ==
X-CSE-MsgGUID: aN9m0FGQQs+vaAEVHyNX8w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="14036346"
Received: from unknown (HELO [10.238.1.144]) ([10.238.1.144])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 21:24:27 -0800
Message-ID: <9517555a-ca6f-4a6e-afcb-4414729ade5a@linux.intel.com>
Date: Thu, 3 Dec 2026 13:24:25 +0800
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
Subject: Re: [PATCH v10 14/18] iommufd/viommu: Identify physical IOMMU backing
 with a tag
To: "Aneesh Kumar K.V (Arm)" <aneesh.kumar@kernel.org>,
 linux-coco@lists.linux.dev
References: <20261125081121.379481-1-aneesh.kumar@kernel.org>
 <20261125081121.379481-15-aneesh.kumar@kernel.org>
Content-Language: en-US
From: Baolu Lu <baolu.lu@linux.intel.com>
In-Reply-To: <20261125081121.379481-15-aneesh.kumar@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_212435_526386_91B3ED85 
X-CRM114-Status: GOOD (  23.03  )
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
X-Spam-Status: No, score=-15.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/25/2026 4:11 PM, Aneesh Kumar K.V (Arm) wrote:
> When allocating a vDEVICE or nested HWPT, IOMMUFD checks that the device
> and its vIOMMU use the same physical IOMMU.
> 
> The next patch adds vIOMMUs implemented by a TSM. These store a TSM
> pointer instead of a physical IOMMU pointer, so the same comparison
> cannot be used.
> 
> Add a backing field to identify vIOMMUs that use a physical IOMMU, and
> perform the comparison only for those vIOMMUs. All existing vIOMMUs
> select that value, so their behavior is unchanged.
> 
> Signed-off-by: Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>
> ---
>   drivers/iommu/iommufd/hw_pagetable.c | 10 ++++++----
>   drivers/iommu/iommufd/viommu.c       | 11 +++++++----
>   include/linux/iommufd.h              |  5 +++++
>   3 files changed, 18 insertions(+), 8 deletions(-)
> 
> diff --git a/drivers/iommu/iommufd/hw_pagetable.c b/drivers/iommu/iommufd/hw_pagetable.c
> index ae62db50885c..859eadf05f1d 100644
> --- a/drivers/iommu/iommufd/hw_pagetable.c
> +++ b/drivers/iommu/iommufd/hw_pagetable.c
> @@ -404,10 +404,12 @@ int iommufd_hwpt_alloc(struct iommufd_ucmd *ucmd)
>   		struct iommufd_viommu *viommu;
>   
>   		viommu = container_of(pt_obj, struct iommufd_viommu, obj);
> -		iommu_dev = iommufd_device_get_iommu_dev(idev);
> -		if (!iommu_dev || viommu->iommu_dev != iommu_dev) {
> -			rc = -EINVAL;
> -			goto out_unlock;
> +		if (viommu->backing == IOMMUFD_VIOMMU_BACKING_IOMMU) {
> +			iommu_dev = iommufd_device_get_iommu_dev(idev);
> +			if (!iommu_dev || viommu->iommu_dev != iommu_dev) {
> +				rc = -EINVAL;
> +				goto out_unlock;
> +			}

What happens when viommu->backing != IOMMUFD_VIOMMU_BACKING_IOMMU? A
nested hwpt is not valid for such a viommu, but this code skips the
check and still calls iommufd_viommu_alloc_hwpt_nested(). That function
dereferences viommu->iommu_dev->ops, which after the next patch aliases
tsm_dev. How about rejecting it explicitly:

         if (viommu->backing != IOMMUFD_VIOMMU_BACKING_IOMMU) {
                 rc = -EOPNOTSUPP;
                 goto out_unlock;
         }

         iommu_dev = iommufd_device_get_iommu_dev(idev);
         if (!iommu_dev || viommu->iommu_dev != iommu_dev) {
                 rc = -EINVAL;
                 goto out_unlock;
         }

>   		}
>   		hwpt_nested = iommufd_viommu_alloc_hwpt_nested(
>   			viommu, cmd->flags, &user_data);
> diff --git a/drivers/iommu/iommufd/viommu.c b/drivers/iommu/iommufd/viommu.c
> index 472381b96a8e..dab499d24c45 100644
> --- a/drivers/iommu/iommufd/viommu.c
> +++ b/drivers/iommu/iommufd/viommu.c
> @@ -105,6 +105,7 @@ int iommufd_viommu_alloc_ioctl(struct iommufd_ucmd *ucmd)
>   	 * pluggable IOMMU instance (if exists) is responsible for refcounting
>   	 * on its own.
>   	 */
> +	viommu->backing = IOMMUFD_VIOMMU_BACKING_IOMMU;
>   	viommu->iommu_dev = iommu_dev;
>   
>   	rc = ops->viommu_init(viommu, idev->dev,
> @@ -218,10 +219,12 @@ int iommufd_vdevice_alloc_ioctl(struct iommufd_ucmd *ucmd)
>   		goto out_put_idev;
>   	}
>   
> -	iommu_dev = iommufd_device_get_iommu_dev(idev);
> -	if (!iommu_dev || viommu->iommu_dev != iommu_dev) {
> -		rc = -EINVAL;
> -		goto out_put_idev;
> +	if (viommu->backing == IOMMUFD_VIOMMU_BACKING_IOMMU) {
> +		iommu_dev = iommufd_device_get_iommu_dev(idev);
> +		if (!iommu_dev || viommu->iommu_dev != iommu_dev) {
> +			rc = -EINVAL;
> +			goto out_put_idev;
> +		}

Similar concern here, although a tsm-backed viommu does need vdevices,
so this path can't simply be rejected. Skipping the check means the core
accepts any idev for a tsm viommu, without verifying that the device is
managed by viommu->tsm_dev.

>   	}
>   
>   	mutex_lock(&idev->igroup->lock);
> diff --git a/include/linux/iommufd.h b/include/linux/iommufd.h
> index 5f5c67b24134..192d46b8ccfd 100644
> --- a/include/linux/iommufd.h
> +++ b/include/linux/iommufd.h
> @@ -98,9 +98,14 @@ void iommufd_access_detach(struct iommufd_access *access);
>   
>   void iommufd_ctx_get(struct iommufd_ctx *ictx);
>   
> +enum iommufd_viommu_backing {
> +	IOMMUFD_VIOMMU_BACKING_IOMMU,
> +};
> +
>   struct iommufd_viommu {
>   	struct iommufd_object obj;
>   	struct iommufd_ctx *ictx;
> +	enum iommufd_viommu_backing backing;
>   	struct iommu_device *iommu_dev;
>   	struct iommufd_hwpt_paging *hwpt;
>   	struct file *kvm_file;

Thanks,
baolu

