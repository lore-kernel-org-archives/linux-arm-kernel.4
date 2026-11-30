Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE688606A32A
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 02:50:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=L/sOYyRI;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DUSNWl+Q
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=XnngYehMGIeJsI5iTBqcfdTBu2DIXWr5LGkGhufoVv4=; b=L/sOYyRIXB1FexgBboLx1umZxl
	MoTJihLxmoBsEJzKPlqaS8AMwiJAEYPiGVEySZ7ZSduSR47lM9N53uVimkTv311R6j2kU+AtxYFbs
	lYU9dNLSv4WWFTpC31u2zMDtJbeCRFk1CUA/NJlmexP7fEFncIq9uPK1d6u2EXvsj5C7uCTCpebxi
	2MT8xg7Vy7/rmFjzfwD3SAwZwkdEJq1TpthSCZnhYoFjytnTapEJ2yNmzcInK+9BaWGI7/XIxsB0L
	mrtOu9CkExyHr1iUBvbtymJu8Mkbc72j3BL6GvinCKFpTv+OUUx9ZmYk6ZGBMbQBE6JgPl3M/jVmi
	CQ+rmZFA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXrSp-000000031xC-2t5m;
	Mon, 30 Nov 2026 02:49:59 +0000
Received: from mgamail.intel.com ([198.175.65.12])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXrSc-000000031sw-1REO
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 02:49:47 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796006987; x=1827542987;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=aSpXU3lybEnS3Avc0kizjMar+Ev6TqYZM7qXhNN6bMA=;
  b=DUSNWl+Q+SUTw4YLr6Xoo8ALOG1q3Jur/DY8KX3PL+lVbE2jWiZtxMmS
   VQb/ooLeTGSsKfyyBYUfbY3Mhr+DmEmF8Bw3MhpzNuoYn+PL+WyBhw84R
   zmnnVZUCpMI9MmwdH01BPssge/qxmK0dOFdYHz5Y9b9R8o6L2FLwqD4IH
   r24LD+mdie7J5RaYNBUO5ccvQ+l9hE13vrdxeywKUXWu9ICAR/l1inzBf
   8GydyHDd/Niy5N0d18S6dAkwNQrYE2U3IZp59ZBYYykZhKF7ML89Wr41T
   r48KS1M1O+d+bIrmbTwSHgdPQTg43XDkKSt7Dk2Qvm+KPmJ4WAEV2gQon
   w==;
X-CSE-ConnectionGUID: al1aai7fQb2M4vMTNXQWDg==
X-CSE-MsgGUID: YxuNQ31nSe+Vo3nDB1WTfw==
X-IronPort-AV: E=McAfee;i="6800,10657,11981"; a="4731090"
X-IronPort-AV: E=Sophos;i="6.27,241,1787036400"; 
   d="scan'208";a="4731090"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Nov 2026 18:49:45 -0800
X-CSE-ConnectionGUID: d0codUC5SPqpBKgx2EcAQg==
X-CSE-MsgGUID: z33Gwwu5RQ2/k6sqp19l6w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,241,1787036400"; 
   d="scan'208";a="12691421"
Received: from yilunxu-optiplex-7050.sh.intel.com (HELO localhost) ([10.239.47.46])
  by orviesa004.jf.intel.com with ESMTP; 29 Nov 2026 18:49:38 -0800
Date: Mon, 30 Nov 2026 10:39:03 +0800
From: Xu Yilun <yilun.xu@linux.intel.com>
To: "Aneesh Kumar K.V (Arm)" <aneesh.kumar@kernel.org>
Cc: linux-coco@lists.linux.dev, Alex Williamson <alex@shazbot.org>,
	Alexey Kardashevskiy <aik@amd.com>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Jacob Pan <jacob.pan@linux.microsoft.com>,
	Jason Gunthorpe <jgg@ziepe.ca>, Joerg Roedel <joro@8bytes.org>,
	Jonathan Cameron <jic23@kernel.org>,
	Jonathan Hunter <jonathanh@nvidia.com>,
	Kevin Tian <kevin.tian@intel.com>,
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
	Ashish Kalra <ashish.kalra@amd.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	Jonathan Cameron <jonathan.cameron@huawei.com>,
	Tom Lendacky <thomas.lendacky@amd.com>, kvm@vger.kernel.org,
	iommu@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
	linux-pci@vger.kernel.org, linux-tegra@vger.kernel.org,
	patches@lists.linux.dev, Lu Baolu <baolu.lu@linux.intel.com>
Subject: Re: [PATCH v10 02/18] virt: coco: tsm: Require PCI operations when
 registering a TSM
Message-ID: <awzhx5VvnK/HZyuv@yilunxu-OptiPlex-7050>
References: <20261125081121.379481-1-aneesh.kumar@kernel.org>
 <20261125081121.379481-3-aneesh.kumar@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261125081121.379481-3-aneesh.kumar@kernel.org>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_184946_461652_27871222 
X-CRM114-Status: UNSURE (   8.41  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Nov 25, 2026 at 01:41:05PM +0530, Aneesh Kumar K.V (Arm) wrote:
> Reject a NULL pci_ops argument in tsm_register(). Every registered TSM
> now has PCI operations, so registration no longer needs separate paths
> for TSMs without them.
> 
> Registration guarantees pci_ops is set, so call pci_tsm_unregister()
> without testing that pointer again.
> 
> Cc: Alexey Kardashevskiy <aik@amd.com>
> Cc: Jason Gunthorpe <jgg@ziepe.ca>
> Cc: Lukas Wunner <lukas@wunner.de>
> Cc: linux-coco@lists.linux.dev
> Reviewed-by: Lu Baolu <baolu.lu@linux.intel.com>
> Signed-off-by: Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>

Reviewed-by: Xu Yilun <yilun.xu@intel.com>

