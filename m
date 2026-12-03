Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 084F8606A322
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 02:49:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=egulZ/Wf;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Hpb42xn4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:To:Subject:Cc:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=l7SzNh44PtZsQ+0ceUZal5J8f8kASFQytejGVdT25Uw=; b=egulZ/Wfk6vqi8
	nnuV9WlBd0q9RxCjcVjTD/51rQ6jeTvTI4ENNaLT77icL/egcje6EhxSC2qsL7Kwii89ERmraVBQr
	QMSTYP6oMunV2DYQ7s3I/tKi3NvwgepXNcmGydT4+iZAMI+O5AddPWucWKa8s7CQQ7Nq4lmiVGt3j
	sTVp2ODMRdk5zmcI7PkX5RXRjjrH2oL+Dz7iOGxAN8rTEENdOh58gb2ILCKtIZv/eidBvMilE/rZA
	LXNMUAYpHyPtKaij2+qsNYBRsfkbzccaqrtXEGcfCIkWgTVVvc3t7rDNEJ3SKEjX3CYmt+FDOF2tm
	gMMX95Ia42G/uDldEQuQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYwst-0000000DHfu-2dDZ;
	Thu, 03 Dec 2026 02:49:23 +0000
Received: from mgamail.intel.com ([198.175.65.11])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYwsq-0000000DHfX-2Nez
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 02:49:22 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796266161; x=1827802161;
  h=message-id:date:mime-version:cc:subject:to:references:
   from:in-reply-to:content-transfer-encoding;
  bh=l7SzNh44PtZsQ+0ceUZal5J8f8kASFQytejGVdT25Uw=;
  b=Hpb42xn4Fl30MwzMQJxHJ5AXAtBIaUSAnEH6iwKEhwJ0Jh7khdhwp94p
   FqQBuypO6CiMh7GrELfX0fHZ4aGTa9JqCFxS7P7hCjiTqv+0n9qojkEVP
   gZf5S3w1xD7npVEKUQ5z19TsFXpADbY75uBHKW6ZBJNzvzcby6kRjsCkw
   KHgwf7B30RRfW9XCMC9QfyTxPzOucDxfR5R+Qis0pIp6H1Ox0pCjGO0RJ
   ZxZGmOPoGwqOOJKlHTGdGfg7oHIMD6RaVYWIASxED2ehi373+cLpfGg2v
   tO3HUMvd0WgBGuy/O/pMlbjsYSbmEPEPzYEHO2PL331BchKG3h5xLkXHy
   Q==;
X-CSE-ConnectionGUID: QHt9+tIISjyme2uaK/gm+A==
X-CSE-MsgGUID: oTjhMm7gSVqy56GXg0x0JA==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5106970"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5106970"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 18:49:20 -0800
X-CSE-ConnectionGUID: rD3fU+baTOmvF76Bj07axw==
X-CSE-MsgGUID: BdnIc+u2RWSun+stYnEvJQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="13627738"
Received: from unknown (HELO [10.238.1.144]) ([10.238.1.144])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 18:49:11 -0800
Message-ID: <a2173358-0a3f-4327-9dfb-89caeaf08440@linux.intel.com>
Date: Thu, 3 Dec 2026 10:49:08 +0800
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
Subject: Re: [PATCH v10 10/18] PCI/TSM: Add helpers to prevent disconnect
 while in use
To: "Aneesh Kumar K.V (Arm)" <aneesh.kumar@kernel.org>,
 linux-coco@lists.linux.dev
References: <20261125081121.379481-1-aneesh.kumar@kernel.org>
 <20261125081121.379481-11-aneesh.kumar@kernel.org>
Content-Language: en-US
From: Baolu Lu <baolu.lu@linux.intel.com>
In-Reply-To: <20261125081121.379481-11-aneesh.kumar@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_184920_685930_D6FF6E1D 
X-CRM114-Status: GOOD (  30.61  )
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
> Add PCI TEE Security Manager (TSM) helpers that prevent PF0 disconnect
> while a function is in use. Validate the function's TSM association and
> increment PF0's dsm_context_users count on get. Find PF0 through the
> same function and decrement the count on put. Reject disconnect with
> -EBUSY until all users have released it.
> 
> The caller must prevent removal of the function between get and put, for
> example by keeping its VFIO device open. No per-call allocation is
> needed.
> 
> Cc: Bjorn Helgaas <bhelgaas@google.com>
> Cc: linux-pci@vger.kernel.org
> Cc: Alexey Kardashevskiy <aik@amd.com>
> Cc: Jason Gunthorpe <jgg@ziepe.ca>
> Cc: Lukas Wunner <lukas@wunner.de>
> Signed-off-by: Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>
> ---
>   Documentation/ABI/testing/sysfs-bus-pci |  1 +
>   drivers/pci/tsm.c                       | 79 ++++++++++++++++++++++---
>   include/linux/pci-tsm.h                 | 14 +++++
>   3 files changed, 85 insertions(+), 9 deletions(-)
> 
> diff --git a/Documentation/ABI/testing/sysfs-bus-pci b/Documentation/ABI/testing/sysfs-bus-pci
> index be9126e56894..2906257eb610 100644
> --- a/Documentation/ABI/testing/sysfs-bus-pci
> +++ b/Documentation/ABI/testing/sysfs-bus-pci
> @@ -660,6 +660,7 @@ Contact:	linux-coco@lists.linux.dev
>   Description:
>   		(WO) Write the name of the TSM device that was specified
>   		to 'connect' to teardown the connection.
> +		The write fails with EBUSY if the TSM is in use.

"In use" is vague for an ABI document. Something like "while any
function managed by this DSM is assigned to a TVM" would tell userspace
what to undo before retrying.

>   
>   What:		/sys/bus/pci/devices/.../tsm/dsm
>   Contact:	linux-coco@lists.linux.dev
> diff --git a/drivers/pci/tsm.c b/drivers/pci/tsm.c
> index 1423c64dc9c8..73f16a9a78ef 100644
> --- a/drivers/pci/tsm.c
> +++ b/drivers/pci/tsm.c
> @@ -292,6 +292,51 @@ static int remove_fn(struct pci_dev *pdev, void *data)
>   	return 0;
>   }
>   
> +/**
> + * pci_tsm_context_get() - Prevent disconnect of a device's PF0 TSM connection
> + * @pdev: PCI function whose PF0 TSM connection must remain active
> + * @tsm_dev: TSM that must manage the device's connection
> + *
> + * Verify that @pdev is connected to @tsm_dev and increment the DSM user count.
> + * Each successful call requires a matching pci_tsm_context_put() for @pdev.
> + * The caller must prevent removal of @pdev until that put, for example by
> + * keeping the VFIO device open.
> + *
> + * Return: 0 on success, or a negative error code on failure.
> + */
> +int pci_tsm_context_get(struct pci_dev *pdev, struct tsm_dev *tsm_dev)
> +{
> +	struct pci_tsm_pf0 *pf0;
> +
> +	guard(rwsem_read)(&pci_tsm_rwsem);
> +	if (!pdev->tsm || !is_link_tsm(pdev->tsm->tsm_dev))
> +		return -EOPNOTSUPP;
> +
> +	/* The device must be connected to the TSM requested by the caller. */
> +	if (pdev->tsm->tsm_dev != tsm_dev)
> +		return -EXDEV;
> +
> +	pf0 = to_pci_tsm_pf0(pdev->tsm);
> +	guard(mutex)(&pf0->lock);
> +	pf0->dsm_context_users++;
> +	return 0;
> +}
> +EXPORT_SYMBOL_GPL(pci_tsm_context_get);
> +
> +void pci_tsm_context_put(struct pci_dev *pdev)
> +{
> +	struct pci_tsm_pf0 *pf0;
> +
> +	down_read(&pci_tsm_rwsem);
> +	pf0 = to_pci_tsm_pf0(pdev->tsm);
> +	mutex_lock(&pf0->lock);
> +	if (!WARN_ON(!pf0->dsm_context_users))
> +		pf0->dsm_context_users--;
> +	mutex_unlock(&pf0->lock);
> +	up_read(&pci_tsm_rwsem);
> +}
> +EXPORT_SYMBOL_GPL(pci_tsm_context_put);
> +
>   /*
>    * Note, this helper only returns an error code and takes an argument for
>    * compatibility with the pci_walk_bus() callback prototype. pci_tsm_unbind()
> @@ -381,7 +426,7 @@ static void pci_tsm_unbind_all(struct pci_dev *pdev)
>   	__pci_tsm_unbind(pdev, NULL);
>   }
>   
> -static void __pci_tsm_disconnect(struct pci_dev *pdev)
> +static int __pci_tsm_disconnect(struct pci_dev *pdev)
>   {
>   	struct pci_tsm_pf0 *tsm_pf0 = to_pci_tsm_pf0(pdev->tsm);
>   	const struct pci_tsm_ops *ops = to_pci_tsm_ops(pdev->tsm);
> @@ -392,18 +437,29 @@ static void __pci_tsm_disconnect(struct pci_dev *pdev)
>   	pci_tsm_unbind_all(pdev);
>   
>   	/*
> -	 * disconnect() is uninterruptible as it may be called for device
> -	 * teardown
> +	 * Refuse to disconnect the link until all contexts have been released.
> +	 *
> +	 * disconnect() is uninterruptible as it may also be called for device
> +	 * teardown.
>   	 */
>   	guard(mutex)(&tsm_pf0->lock);
> +	if (tsm_pf0->dsm_context_users)
> +		return -EBUSY;
> +
>   	pci_tsm_walk_fns_reverse(pdev, remove_fn, NULL);
>   	ops->disconnect(pdev);
> +	return 0;
>   }
>   
> -static void pci_tsm_disconnect(struct pci_dev *pdev)
> +static int pci_tsm_disconnect(struct pci_dev *pdev)
>   {
> -	__pci_tsm_disconnect(pdev);
> +	int ret = __pci_tsm_disconnect(pdev);
> +
> +	if (ret)
> +		return ret;
> +
>   	tsm_remove(pdev->tsm);
> +	return 0;
>   }
>   
>   static ssize_t disconnect_store(struct device *dev,
> @@ -425,7 +481,10 @@ static ssize_t disconnect_store(struct device *dev,
>   	if (!sysfs_streq(buf, dev_name(&tsm_dev->dev)))
>   		return -EINVAL;
>   
> -	pci_tsm_disconnect(pdev);
> +	rc = pci_tsm_disconnect(pdev);
> +	if (rc)
> +		return rc;
> +
>   	return len;
>   }
>   static DEVICE_ATTR_WO(disconnect);
> @@ -768,10 +827,12 @@ static void __pci_tsm_destroy(struct pci_dev *pdev, struct tsm_dev *tsm_dev)
>   	else if (tsm_dev != tsm->tsm_dev)
>   		return;
>   
> -	if (is_link_tsm(tsm_dev) && is_pci_tsm_pf0(pdev))
> -		pci_tsm_disconnect(pdev);
> -	else
> +	if (is_link_tsm(tsm_dev) && is_pci_tsm_pf0(pdev)) {
> +		if (pci_tsm_disconnect(pdev))
> +			pci_warn(pdev, "TSM connection is still in use\n");

This will cause leaks and use-after-free. A warning is not a good
solution for such BUSY case in a cannot-fail path.

> +	} else {
>   		pci_tsm_fn_exit(pdev);
> +	}
>   }
>   
>   void pci_tsm_destroy(struct pci_dev *pdev)
> diff --git a/include/linux/pci-tsm.h b/include/linux/pci-tsm.h
> index 6fe3d0ea875f..38b03d71e3f3 100644
> --- a/include/linux/pci-tsm.h
> +++ b/include/linux/pci-tsm.h
> @@ -110,11 +110,13 @@ struct pci_tsm {
>    * struct pci_tsm_pf0 - Physical Function 0 TDISP link context
>    * @base_tsm: generic core "tsm" context
>    * @lock: mutual exclustion for pci_tsm_ops invocation
> + * @dsm_context_users: users preventing DSM disconnect
>    * @doe_mb: PCIe Data Object Exchange mailbox
>    */
>   struct pci_tsm_pf0 {
>   	struct pci_tsm base_tsm;
>   	struct mutex lock;
> +	unsigned int dsm_context_users;
>   	struct pci_doe_mb *doe_mb;
>   };
>   
> @@ -165,6 +167,8 @@ int pci_tsm_bind(struct pci_dev *pdev, struct kvm *kvm, u32 tdi_id);
>   void pci_tsm_unbind(struct pci_dev *pdev);
>   void pci_tsm_tdi_constructor(struct pci_dev *pdev, struct pci_tdi *tdi,
>   			     struct kvm *kvm, u32 tdi_id);
> +int pci_tsm_context_get(struct pci_dev *pdev, struct tsm_dev *tsm_dev);
> +void pci_tsm_context_put(struct pci_dev *pdev);
>   #else
>   static inline int pci_tsm_register(struct tsm_dev *tsm_dev)
>   {
> @@ -180,5 +184,15 @@ static inline int pci_tsm_bind(struct pci_dev *pdev, struct kvm *kvm, u64 tdi_id
>   static inline void pci_tsm_unbind(struct pci_dev *pdev)
>   {
>   }
> +static inline int
> +pci_tsm_context_get(struct pci_dev *pdev, struct tsm_dev *tsm_dev)
> +{
> +	return -EOPNOTSUPP;
> +}
> +
> +static inline void pci_tsm_context_put(struct pci_dev *pdev)
> +{
> +}
> +
>   #endif
>   #endif /*__PCI_TSM_H */

Thanks,
baolu

