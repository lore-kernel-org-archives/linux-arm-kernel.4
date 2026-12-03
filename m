Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 220FB606A322
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 02:57:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=P8UqM1+i;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cpfuR2um
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:To:Subject:Cc:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=EWGb/8efUNMN1xcj1wPKrJj6e4WHXpWyfP+rqLyHfyE=; b=P8UqM1+iOTrUC8
	8llubPVZp2OSzsQ5SR04IW1/ngHU8xEKxHJS/TKc1QEEK5q6vthq6CSO68Ax4L7+I6t9F+PTZxT+8
	JNJy1pJz38JYjigaGR+Rw/zk4DFYsBhW00p7RvAoaQi55jJ95TX07XmcJ87qjNFk6gZvMBQioeA5n
	0pjqGiA2ZGneLWQMbx74czdWSKC9pbcoid023BlLiaQsDH5tOXsqoPkBzDnUwYuo8lVqomAshPsiF
	ifbfTc+5lkyzjJB1h07ieON67rUdmtnAKEhr8ZV2EeMSS+qYcunZXBH7OVDmhX+OAiInohI5Wl72N
	g/s2zpfRupTbxG/vulgg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYx0r-0000000DIDv-2WJ5;
	Thu, 03 Dec 2026 02:57:37 +0000
Received: from mgamail.intel.com ([192.198.163.16])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYx0o-0000000DIDE-1XLZ
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 02:57:35 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796266654; x=1827802654;
  h=message-id:date:mime-version:cc:subject:to:references:
   from:in-reply-to:content-transfer-encoding;
  bh=EWGb/8efUNMN1xcj1wPKrJj6e4WHXpWyfP+rqLyHfyE=;
  b=cpfuR2umxIuPCrg2HiotoxK8Xq36HP7b9Y9dTIG/bCFwXPEhqSX0sW8C
   DRjgIopM8EUiQgwcwiM+7nnSU/7lC6GleHA6oLZPL8EJ250QPRJQSlpoB
   sPf4Iqr+pNwWDJycQxNMiaOsouKCtlwhs4acVvZzGcs7ILTe6y4FNCo7q
   Oqe3Mg+SbSidEobYZMFlMcrlgfOX+7WabbHsmsFSuFJ31UHam9V86QZUs
   7yfsrCpGf+GyrYEJk5KxpO50yIGtlcEBrvzZW7+X9FbWWWqpPOg3Iiv5X
   8F+hIh1RSJBZSutIc3L7TbQl5zNrAJBgZd0BCsfN6IfNWN9FGIRtsyVl+
   Q==;
X-CSE-ConnectionGUID: prmwY2mCS1CYMF+CeuYGcg==
X-CSE-MsgGUID: MvAQmWkBQ5+HEWnq/Xco2g==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5214915"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5214915"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 18:57:33 -0800
X-CSE-ConnectionGUID: Dii6s5EMSV6uKGCaFmJCoA==
X-CSE-MsgGUID: CukwQSrQQGmDakeWyuslQQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="13628549"
Received: from unknown (HELO [10.238.1.144]) ([10.238.1.144])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 18:57:25 -0800
Message-ID: <602f368d-6b4f-4502-bd17-124e1cb2ff7a@linux.intel.com>
Date: Thu, 3 Dec 2026 10:57:22 +0800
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
Subject: Re: [PATCH v10 11/18] PCI/TSM: Remove the legacy bind and unbind
 interface
To: "Aneesh Kumar K.V (Arm)" <aneesh.kumar@kernel.org>,
 linux-coco@lists.linux.dev
References: <20261125081121.379481-1-aneesh.kumar@kernel.org>
 <20261125081121.379481-12-aneesh.kumar@kernel.org>
Content-Language: en-US
From: Baolu Lu <baolu.lu@linux.intel.com>
In-Reply-To: <20261125081121.379481-12-aneesh.kumar@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_185734_466670_3AFF2D61 
X-CRM114-Status: UNSURE (   8.49  )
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
X-Spam-Status: No, score=-15.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/25/2026 4:11 PM, Aneesh Kumar K.V (Arm) wrote:
> Remove pci_tsm_bind(), pci_tsm_unbind(), their callbacks and the pci_tdi
> structure. Device security state will be managed through vIOMMU
> operations.
> 
> Remove the bound sysfs attribute and its ABI documentation, since they
> report state maintained by the removed interface.
> 
> Signed-off-by: Aneesh Kumar K.V (Arm)<aneesh.kumar@kernel.org>
> ---
>   Documentation/ABI/testing/sysfs-bus-pci |  14 ---
>   drivers/pci/tsm.c                       | 150 +-----------------------
>   include/linux/pci-tsm.h                 |  34 +-----
>   3 files changed, 2 insertions(+), 196 deletions(-)

Reviewed-by: Lu Baolu <baolu.lu@linux.intel.com>

