Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5032F606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 07:15:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=aR3oMUep;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FX0SsAcX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:
	Message-ID:Date:References:In-Reply-To:Subject:Cc:To:From:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=fBzxVtXznoV5vEcynZXukC69DEl2Lp1TfDv8bs9/EFc=; b=aR3oMUepVx1FLS3QhPdmGrjrTd
	9EGSVq+Oe5sUamnhmczb+hwkgd5TfbpIJv++wmJ3oOLwtZcgdWKRkBa+4keDtwladZ2/tcEhC5jlA
	xn7kIT8MnLgSaT3kX77we1YnfFLjtE5jLIw9nVSnDh7UkNoPdcJWIALA2BlpVEP+3Df3TfeTRCP71
	LlmHKCBbwAKTNeWrJGpyOUYOlIho/ZjMGWc7XfjHkt2rtKe0M17j4ggQqFbQiFjY8ppNixAlfHT0b
	oXKXgZ4gJlycNJdD5B+s/9bZk5S3K1NHhsvR0WRxjMAzwN2oFOHSnrscDkFxTfMKxbpe8RhKNWmap
	iwV6a0NA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ12V-0000000Djzu-2xc8;
	Thu, 03 Dec 2026 07:15:35 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ12U-0000000Djzo-2cVU
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 07:15:34 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 9A59C61E14;
	Thu,  3 Dec 2026 07:15:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5B8921F00893;
	Thu,  3 Dec 2026 07:15:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796282133;
	bh=fBzxVtXznoV5vEcynZXukC69DEl2Lp1TfDv8bs9/EFc=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=FX0SsAcXQX6z65s9WvBOrRqoqV7TM+j1Q84dKfZ/4RSnn2hkFk60WYXDwRmyNToV/
	 ByIBJn558rVLx6Zp9mVWVAfEFevOjH+Y5wlwpD4Do8K+otRQoiw+hqD0860k7Zb1am
	 M9VoBM0nDYDmdUqyOBmI0ku+1Wc17KL0bsozh7NnqD+UQYqC4mALXNpAfXlWfcUM3W
	 /XY71eUuHHgcXiH2GpiL/nReapi3e/xlZAD09oyufFG6MgZJF/45yelZ+ox7J3vwUW
	 6xDHPDlmpXiaBQkzavfanK40/wrg97wT+YvWZcl8dUxb52fEx93Dqvnuqn7+kCtENQ
	 ImqImKRlqxGIQ==
X-Mailer: emacs 31.1 (via feedmail 11-beta-1 I)
From: Aneesh Kumar K.V <aneesh.kumar@kernel.org>
To: "Tian, Kevin" <kevin.tian@intel.com>,
	"linux-coco@lists.linux.dev" <linux-coco@lists.linux.dev>
Cc: Alex Williamson <alex@shazbot.org>,
	Alexey Kardashevskiy <aik@amd.com>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Jacob Pan <jacob.pan@linux.microsoft.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Joerg Roedel <joro@8bytes.org>,
	Jonathan Cameron <jic23@kernel.org>,
	Jonathan Hunter <jonathanh@nvidia.com>,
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
	Tom Lendacky <thomas.lendacky@amd.com>,
	"kvm@vger.kernel.org" <kvm@vger.kernel.org>,
	"iommu@lists.linux.dev" <iommu@lists.linux.dev>,
	"linux-arm-kernel@lists.infradead.org" <linux-arm-kernel@lists.infradead.org>,
	"linux-pci@vger.kernel.org" <linux-pci@vger.kernel.org>,
	"linux-tegra@vger.kernel.org" <linux-tegra@vger.kernel.org>,
	"patches@lists.linux.dev" <patches@lists.linux.dev>
Subject: RE: [PATCH v10 00/18] iommufd: TSM-backed virtual IOMMUs for
 confidential guests
In-Reply-To: <CO1PR11MB48358B0901B2AC99625A48038C4B2@CO1PR11MB4835.namprd11.prod.outlook.com>
References: <20261125081121.379481-1-aneesh.kumar@kernel.org>
 <CO1PR11MB48358B0901B2AC99625A48038C4B2@CO1PR11MB4835.namprd11.prod.outlook.com>
Date: Thu, 03 Dec 2026 12:45:15 +0530
Message-ID: <yq5a4icu4yyk.fsf@kernel.org>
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
X-Spam-Status: No, score=-5.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

"Tian, Kevin" <kevin.tian@intel.com> writes:

>> From: Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>
>> Sent: Wednesday, November 25, 2026 4:11 PM
>> 
>> This series adds IOMMUFD and PCI/TSM infrastructure for assigning PCI
>> devices to confidential guests. A TEE Security Manager (TSM) can provide a
>> virtual IOMMU (vIOMMU), and an IOMMUFD vDEVICE object represents a
>> physical
>> device within that virtual IOMMU.
>> 
>> The series adds a common framework for operations on vDEVICE objects and
>> updates lifetime management to keep the VM and device-security resources
>> available while those objects are in use.
>> 
>> The Arm CCA backend is provided in a separate series, together with
>> operations for TEE Device Interface Security Protocol (TDISP) state changes
>> and access to cached device-attestation objects.
>> 
>> The full series, including the Arm CCA backend, is available at:
>> 
>>   https://git.gitlab.arm.com/linux-arm/linux-cca.git
>>   branch: cca/topics/7.4/cca-da-integration-v2
>> 
>> Notes:
>> * Codex was used to assist with commit message formatting and code
>>   rearrangement.
>> 
>> Changes from v9:
>> https://lore.kernel.org/all/20261116081935.85372-1-
>> aneesh.kumar@kernel.org
>> * Split the PCI/TSM get/put helpers from removal of the legacy bind/unbind
>>   interface.
>> * Split the TSM lookup/reference helpers from their IOMMUFD
>>   callers
>> * Replace allocated PCI/TSM contexts with get/put helpers that update the
>>   DSM user count on PF0. Remove unused context accessors and
>>   pci_tsm_is_configured().
>> * Add a tagged union for the physical IOMMU and TSM pointers in a
>> vIOMMU.
>> 
>
> I think this is respun too quickly. As Jason pointed out there are many dependencies
> here, so it's still far from landing. It would be better to allow more time between
> versions to ensure receiving as much feedback as possible from key stakeholders
>  (Jason, Alexey, etc.)
>

One reason for the quick respin was to accommodate feedback from related
discussions in other threads. The last two patches and their locking
will be simplified further based on:

https://patch.msgid.link/20261123083337.2731019-9-aneesh.kumar@kernel.org

So you can skip reviewing those patches for now.

-aneesh

