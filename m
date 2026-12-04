Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9757D606A332
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 06:29:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tJtwHVvG;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nsxb/GvD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:
	Message-ID:Date:References:In-Reply-To:Subject:Cc:To:From:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=VyeP43OD0oLG/6KZ9Xs87uogsCMQus8LEmHXh8B0hZs=; b=tJtwHVvGhs1dtbVlnFge0mD2nX
	nO4HVIfytSqgwiOHZPTNQo6eFYWaIfg01H+b6fKfRrkccfILYZh0lbaqDaRBDL5midcst3GbFhmzU
	WpWDcmGLDDPSVc+ML0jG5P2Bn/iw08OJPCsSFuD5+pn/Kevrt8M2Fe6IoC3Vg6aiX1CBaCk4cI3BS
	K+tpNGh3Nm+OnR92tsIKlQ9nYlQPnqNWwi+zdYTYYwhRlclyVE9kc+fSPIzwUUpcQkbvuLl9NahNw
	sI+mjBYWVdLUDVSrahew8zUS9z02aVK6OKxfzH00tWa85P31pZrSsww1pm26sOoNstA1qvOHcz8rv
	6gedpkMQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZMnA-0000000Gnip-45uE;
	Fri, 04 Dec 2026 06:29:15 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZMmp-0000000GngA-3MwK
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 06:29:11 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id DE042601F8;
	Fri,  4 Dec 2026 06:28:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 23DFA1F000CE;
	Fri,  4 Dec 2026 06:28:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796365730;
	bh=VyeP43OD0oLG/6KZ9Xs87uogsCMQus8LEmHXh8B0hZs=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=Nsxb/GvDLSiFfPnZvlk9Hd7bwxqnffQQE3bhQeLy2m0Q0j9l1X/y/Qm7wNV2tg23O
	 AGMp3AsZgqDNJuaOlZdVPAdBea1gUKly99sbgtO9apU3WrmImbXF1B3UakwpaQBfTj
	 K82zZJhodo/A6tk02A7/kl8/UFpSOgpbHvuSUeKi7R8hgzX2hvOH8T4lmnTzPNuDEu
	 XXciNVHQPvV9KRnNDGxRv+QAxg33k02UVsQzGn6TVjtmOR/GgaGwu78f9hvZO/HvLw
	 /Nc94UnPQ3Kfajf2hHSjeU1H8UYmMcXKIh/a+yIzTaKN7pzYZj1cPcykLs+mROwpL3
	 lzZzIbSLcBFig==
X-Mailer: emacs 31.1 (via feedmail 11-beta-1 I)
From: Aneesh Kumar K.V <aneesh.kumar@kernel.org>
To: Baolu Lu <baolu.lu@linux.intel.com>, linux-coco@lists.linux.dev
Cc: baolu.lu@linux.intel.com, Alex Williamson <alex@shazbot.org>,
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
	Xu Yilun <yilun.xu@linux.intel.com>,
	Ashish Kalra <ashish.kalra@amd.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	Jonathan Cameron <jonathan.cameron@huawei.com>,
	Tom Lendacky <thomas.lendacky@amd.com>, kvm@vger.kernel.org,
	iommu@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
	linux-pci@vger.kernel.org, linux-tegra@vger.kernel.org,
	patches@lists.linux.dev
Subject: Re: [PATCH v10 14/18] iommufd/viommu: Identify physical IOMMU
 backing with a tag
In-Reply-To: <9517555a-ca6f-4a6e-afcb-4414729ade5a@linux.intel.com>
References: <20261125081121.379481-1-aneesh.kumar@kernel.org>
 <20261125081121.379481-15-aneesh.kumar@kernel.org>
 <9517555a-ca6f-4a6e-afcb-4414729ade5a@linux.intel.com>
Date: Fri, 04 Dec 2026 11:58:35 +0530
Message-ID: <yq5a7bhp36gc.fsf@kernel.org>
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
X-Spam-Status: No, score=-16.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Baolu Lu <baolu.lu@linux.intel.com> writes:

> On 11/25/2026 4:11 PM, Aneesh Kumar K.V (Arm) wrote:
>> When allocating a vDEVICE or nested HWPT, IOMMUFD checks that the device
>> and its vIOMMU use the same physical IOMMU.
>> 
>> The next patch adds vIOMMUs implemented by a TSM. These store a TSM
>> pointer instead of a physical IOMMU pointer, so the same comparison
>> cannot be used.
>> 
>> Add a backing field to identify vIOMMUs that use a physical IOMMU, and
>> perform the comparison only for those vIOMMUs. All existing vIOMMUs
>> select that value, so their behavior is unchanged.
>> 
>> Signed-off-by: Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>
>> ---
>>   drivers/iommu/iommufd/hw_pagetable.c | 10 ++++++----
>>   drivers/iommu/iommufd/viommu.c       | 11 +++++++----
>>   include/linux/iommufd.h              |  5 +++++
>>   3 files changed, 18 insertions(+), 8 deletions(-)
>> 
>> diff --git a/drivers/iommu/iommufd/hw_pagetable.c b/drivers/iommu/iommufd/hw_pagetable.c
>> index ae62db50885c..859eadf05f1d 100644
>> --- a/drivers/iommu/iommufd/hw_pagetable.c
>> +++ b/drivers/iommu/iommufd/hw_pagetable.c
>> @@ -404,10 +404,12 @@ int iommufd_hwpt_alloc(struct iommufd_ucmd *ucmd)
>>   		struct iommufd_viommu *viommu;
>>   
>>   		viommu = container_of(pt_obj, struct iommufd_viommu, obj);
>> -		iommu_dev = iommufd_device_get_iommu_dev(idev);
>> -		if (!iommu_dev || viommu->iommu_dev != iommu_dev) {
>> -			rc = -EINVAL;
>> -			goto out_unlock;
>> +		if (viommu->backing == IOMMUFD_VIOMMU_BACKING_IOMMU) {
>> +			iommu_dev = iommufd_device_get_iommu_dev(idev);
>> +			if (!iommu_dev || viommu->iommu_dev != iommu_dev) {
>> +				rc = -EINVAL;
>> +				goto out_unlock;
>> +			}
>
> What happens when viommu->backing != IOMMUFD_VIOMMU_BACKING_IOMMU? A
> nested hwpt is not valid for such a viommu, but this code skips the
> check and still calls iommufd_viommu_alloc_hwpt_nested(). That function
> dereferences viommu->iommu_dev->ops, which after the next patch aliases
> tsm_dev. How about rejecting it explicitly:
>
>          if (viommu->backing != IOMMUFD_VIOMMU_BACKING_IOMMU) {
>                  rc = -EOPNOTSUPP;
>                  goto out_unlock;
>          }
>

I add a similar check in PATCH 16 https://patch.msgid.link/20261125081121.379481-17-aneesh.kumar@kernel.org 
I can move that check into this patch.

>
>          iommu_dev = iommufd_device_get_iommu_dev(idev);
>          if (!iommu_dev || viommu->iommu_dev != iommu_dev) {
>                  rc = -EINVAL;
>                  goto out_unlock;
>          }
>
>>   		}
>>   		hwpt_nested = iommufd_viommu_alloc_hwpt_nested(
>>   			viommu, cmd->flags, &user_data);
>> diff --git a/drivers/iommu/iommufd/viommu.c b/drivers/iommu/iommufd/viommu.c
>> index 472381b96a8e..dab499d24c45 100644
>> --- a/drivers/iommu/iommufd/viommu.c
>> +++ b/drivers/iommu/iommufd/viommu.c
>> @@ -105,6 +105,7 @@ int iommufd_viommu_alloc_ioctl(struct iommufd_ucmd *ucmd)
>>   	 * pluggable IOMMU instance (if exists) is responsible for refcounting
>>   	 * on its own.
>>   	 */
>> +	viommu->backing = IOMMUFD_VIOMMU_BACKING_IOMMU;
>>   	viommu->iommu_dev = iommu_dev;
>>   
>>   	rc = ops->viommu_init(viommu, idev->dev,
>> @@ -218,10 +219,12 @@ int iommufd_vdevice_alloc_ioctl(struct iommufd_ucmd *ucmd)
>>   		goto out_put_idev;
>>   	}
>>   
>> -	iommu_dev = iommufd_device_get_iommu_dev(idev);
>> -	if (!iommu_dev || viommu->iommu_dev != iommu_dev) {
>> -		rc = -EINVAL;
>> -		goto out_put_idev;
>> +	if (viommu->backing == IOMMUFD_VIOMMU_BACKING_IOMMU) {
>> +		iommu_dev = iommufd_device_get_iommu_dev(idev);
>> +		if (!iommu_dev || viommu->iommu_dev != iommu_dev) {
>> +			rc = -EINVAL;
>> +			goto out_put_idev;
>> +		}
>
> Similar concern here, although a tsm-backed viommu does need vdevices,
> so this path can't simply be rejected. Skipping the check means the core
> accepts any idev for a tsm viommu, without verifying that the device is
> managed by viommu->tsm_dev.
>


cca_vdevice_init() performs the required check. This keeps the vIOMMU
backing validation close to where it is used. I can add a comment here
stating that vdevice_init() must validate the vIOMMU backing tag.

-aneesh

