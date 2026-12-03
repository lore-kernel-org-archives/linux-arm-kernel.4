Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC166606A322
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 08:35:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1qksSAqH;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mLa/TqUD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:
	Message-ID:Date:References:In-Reply-To:Subject:Cc:To:From:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=CYrU5pb9wrUnI4Zlc9WXiiPrmH+d8ekRS5qOCpF70cI=; b=1qksSAqHfPaKQ3u7KDsZDJHEHT
	Q2cMSINegP30TGDqcVWb+jXSVxF94A1JB7sN0iKhqUN90mvrM7DqyZU88Qqf7GyeHLgblr84P8lR9
	2YkXyBGPEzuET6qcFOnQ4vvLMDBWat9R/uMesRVfvQYr+U356xNzP8P092dR5MSU0yLIx+NBfj0+a
	eH0hxjsOZ5FczjKOWn+zAS+SQx40Euvbk/JM5wzsS/gU6dAtp3V1tj0QJZCo6ql8uuJCH6rBVWgj5
	ky5fs5fSQizsLnXhGtulvX+aO04cGa5TtDtpMW3vFOtZuuaBx/z9XRLAKB+9sBpvG5DLwDWIxJZzI
	56i/Q7hg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ2Hu-0000000DsFg-3YqT;
	Thu, 03 Dec 2026 08:35:35 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ2Ht-0000000DsFW-1nfn
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 08:35:33 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 320C141AE4;
	Thu,  3 Dec 2026 08:35:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7A59A1F00899;
	Thu,  3 Dec 2026 08:35:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796286933;
	bh=CYrU5pb9wrUnI4Zlc9WXiiPrmH+d8ekRS5qOCpF70cI=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=mLa/TqUDrikC/TvOx7hV4fFp2Bgi+dGuOVaP+twLbBEspnAAIDk45TcdNYnurfyya
	 TqhsTMa6SqZK3onbPz2hlz0bpwzFVx32qDJBToMQPSTH9qAUPsdaoSkj9KIn/pKbrR
	 4dWd9Iu+og0fw7X8nACpsblNTImbJ8yBT/xq3xl1Xef8YnUbnny6aamydl5oCs6iAz
	 JSyzojdjf2ADN1/QFi2xXLpVbDMDY0AVfwWR/Pwp8LgzFdkWAl1wICLdf2q/If4+EQ
	 VWTZCd/aswIY96D09vPQKiTfBAqqRoiv9G7Dtsv1bhYQLTAd9X9yiGGEAh+gHAA/Oh
	 uX3h2X0+QiKyw==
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
Subject: Re: [PATCH v10 15/18] iommufd/viommu: Allow PCI TSM backends to
 provide vIOMMU operations
In-Reply-To: <35260315-ca61-43be-b092-b5f3cef78f5f@linux.intel.com>
References: <20261125081121.379481-1-aneesh.kumar@kernel.org>
 <20261125081121.379481-16-aneesh.kumar@kernel.org>
 <35260315-ca61-43be-b092-b5f3cef78f5f@linux.intel.com>
Date: Thu, 03 Dec 2026 14:05:20 +0530
Message-ID: <yq5amrqm3gon.fsf@kernel.org>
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
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Baolu Lu <baolu.lu@linux.intel.com> writes:

> On 11/25/2026 4:11 PM, Aneesh Kumar K.V (Arm) wrote:
>> Allow VIOMMU_ALLOC to use the TSM lookup helpers and query its vIOMMU
>> operations before falling back to the physical IOMMU driver.
>> 
>> Add the PCI TSM viommu_get_ops callback and tsm_viommu_get_ops() helper
>> to query operations for a requested vIOMMU type.
>> 
>> Add a TSM backing tag and store iommu_dev and tsm_dev in a union.
>
> [...]
>
>> diff --git a/drivers/iommu/iommufd/viommu.c b/drivers/iommu/iommufd/viommu.c
>> index dab499d24c45..909ef86f39a9 100644
>> --- a/drivers/iommu/iommufd/viommu.c
>> +++ b/drivers/iommu/iommufd/viommu.c
>> @@ -15,6 +15,10 @@ void iommufd_viommu_destroy(struct iommufd_object *obj)
>>   
>>   	if (viommu->ops && viommu->ops->destroy)
>>   		viommu->ops->destroy(viommu);
>> +
>> +	if (viommu->backing == IOMMUFD_VIOMMU_BACKING_TSM)
>> +		tsm_put_device(viommu->tsm_dev);
>> +
>>   	refcount_dec(&viommu->hwpt->common.obj.users);
>>   	if (viommu->kvm_file)
>>   		fput(viommu->kvm_file);
>> @@ -32,7 +36,7 @@ int iommufd_viommu_alloc_ioctl(struct iommufd_ucmd *ucmd)
>>   	struct iommufd_hwpt_paging *hwpt_paging;
>>   	struct iommufd_viommu *viommu;
>>   	struct iommufd_device *idev;
>> -	struct iommu_device *iommu_dev;
>> +	struct iommu_device *iommu_dev = NULL;
>>   	const struct iommufd_viommu_ops *ops;
>>   	size_t viommu_size;
>>   	int rc;
>> @@ -44,20 +48,38 @@ int iommufd_viommu_alloc_ioctl(struct iommufd_ucmd *ucmd)
>>   	if (IS_ERR(idev))
>>   		return PTR_ERR(idev);
>>   
>> -	iommu_dev = iommufd_device_get_iommu_dev(idev);
>> -	if (!iommu_dev) {
>> -		rc = -EOPNOTSUPP;
>> +	struct tsm_dev *tsm_dev __free(tsm_put_device) = tsm_get_device(idev->dev);
>
> cleanup.h asks that goto-based unwinding and __free() not be mixed in
> the same function.
>

As I mentioned in my reply to sashiko email, a patch was not folded in.
I will fix this in the next revision.

>
>> +	if (IS_ERR(tsm_dev)) {
>> +		rc = PTR_ERR(tsm_dev);
>>   		goto out_put_idev;
>>   	}
>> -	if (!iommu_dev->ops->get_viommu_ops) {
>> -		rc = -EOPNOTSUPP;
>> +
>> +	if (tsm_dev)
>> +		ops = tsm_viommu_get_ops(tsm_dev, idev->dev, cmd->type);
>> +	else
>> +		ops = NULL;
>> +
>> +	if (IS_ERR(ops)) {
>> +		rc = PTR_ERR(ops);
>>   		goto out_put_idev;
>>   	}
>
> tsm_viommu_get_ops() returns ops or NULL, and it never returns an error
> pointer itself, but above caller only checks IS_ERR(ops).
>

But that is expected. The intended flow is:

		ops = tsm_viommu_get_ops(tsm_dev, idev->dev, cmd->type);
                if (IS_ERR(ops))
                        return error;
                if (!ops)
               		ops = iommu_dev->ops->get_viommu_ops(idev->dev, cmd->type);


>
>> -	ops = iommu_dev->ops->get_viommu_ops(idev->dev, cmd->type);
>> +
>>   	if (!ops) {
>> -		rc = -EOPNOTSUPP;
>> -		goto out_put_idev;
>> +		tsm_put_device(no_free_ptr(tsm_dev));
>> +

 [ ... 77 lines skipped ... ] 

>> + *
>>    * This operations are mutually exclusive either a tsm_dev instance
>>    * manages physical link properties or it manages function security
>>    * states like TDISP lock/unlock.
>>    */
>>   struct pci_tsm_ops {
>>   	struct module *owner;
>> +	const struct iommufd_viommu_ops *(*viommu_get_ops)(
>> +		struct device *dev, enum iommu_viommu_type type);
>
> This is a host operation, so it would better sit inside link_ops than at
> the top level?
>

Will move it to link_ops in the next revision.


-aneesh

