Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95ECA606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 06:37:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=K4xAcj7p;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cqvyKB32
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Message-ID:Date:References:In-Reply-To:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ZA3yKyL2FgFbNLM6MI9XAyQx3XHBITrh0G3v/qJY/cw=; b=K4xAcj7pLOu0EM
	NtBHzxQ01okJDMtvgA6EQmJ22TR3CuvxPSvgkoJdl34MRFGBhEaL7FNk+/xkrFCIMLIDPCaVnvob9
	ZsZKFqsXHub05KT21pGEoJybWjqHmg7kTIkXPXIGALgWZouD7uaykSjYt9FaScPJ5/tITRBec70um
	ctNnZ9aXmDPuE1uuZZGKK9v6cXmso4F0MtZCBFDkkk3GJaYKOF/fT0WPFChNXmsXCIK4NN7D5+P0F
	O7xq9KBf2NormNeUKx9gdBFArMLFCBQOVLuI4lGQRJg64J/a/WPgRLQlPeLjia/j33pUjpFGHt+zH
	q8hn+w3iROhdXko/pRIg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaSLr-00000004irq-1l65;
	Mon, 07 Dec 2026 06:37:31 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaSLo-00000004iqb-2kni
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 06:37:28 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id CAF7D6147A;
	Mon,  7 Dec 2026 06:37:27 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A06061F00A17;
	Mon,  7 Dec 2026 06:37:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796625447;
	bh=ZA3yKyL2FgFbNLM6MI9XAyQx3XHBITrh0G3v/qJY/cw=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=cqvyKB32qXidP+hxCw8ZceEjA0Dx3KxNimaXJpMAAR5XDXJPkc1paajRI+zY2K2Ew
	 GBoTDquu2sD1ZwEEusYFqpYKmHHy2w/NKNAhVlFYQQdGI/Wb7+l2fajmHJ/RyxC0Lu
	 HAhLkxLtftPfLO/r2KkmRDIIA5R0mDoN5W5cR8PnAYUfMtcRcaBvfRWVDc0pfS0AOq
	 6YltpdUDwnvQ+2UDsq0GiQCN+xEGzUHadzU04JK4MSIYzK1k72UqsqRkRwFDbiRiRE
	 D7FDxHl7aeO7Uo8KabGSJRJ94st+GjFFt6vxnOgv8PZHnGeicFwqnNyaacMCtx+Ndl
	 YNZa8FKaHUNlQ==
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
Subject: RE: [PATCH v10 14/18] iommufd/viommu: Identify physical IOMMU
 backing with a tag
In-Reply-To: <CO1PR11MB4835E28E0DD69128E26D11BC8C572@CO1PR11MB4835.namprd11.prod.outlook.com>
References: <20261125081121.379481-1-aneesh.kumar@kernel.org>
 <20261125081121.379481-15-aneesh.kumar@kernel.org>
 <CO1PR11MB4835458425AAF082CFFBAFF68C4B2@CO1PR11MB4835.namprd11.prod.outlook.com>
 <yq5azeul1pfl.fsf@kernel.org>
 <CO1PR11MB4835E28E0DD69128E26D11BC8C572@CO1PR11MB4835.namprd11.prod.outlook.com>
Date: Mon, 07 Dec 2026 12:07:14 +0530
Message-ID: <yq5ay0a1bnqd.fsf@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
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

"Tian, Kevin" <kevin.tian@intel.com> writes:

>> From: Aneesh Kumar K.V <aneesh.kumar@kernel.org>
>> Sent: Friday, December 4, 2026 3:22 PM
>>=20
>> "Tian, Kevin" <kevin.tian@intel.com> writes:
>>=20
>> >> From: Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>
>> >> Sent: Wednesday, November 25, 2026 4:11 PM
>> >>
>> >> When allocating a vDEVICE or nested HWPT, IOMMUFD checks that the
>> >> device
>> >> and its vIOMMU use the same physical IOMMU.
>> >>
>> >> The next patch adds vIOMMUs implemented by a TSM. These store a TSM
>> >> pointer instead of a physical IOMMU pointer, so the same comparison
>> >> cannot be used.
>> >>
>> >> Add a backing field to identify vIOMMUs that use a physical IOMMU, and
>> >> perform the comparison only for those vIOMMUs. All existing vIOMMUs
>> >> select that value, so their behavior is unchanged.
>> >>
>> >
>> > something behind this needs more consideration.
>> >
>> > currently the uapi description includes below for viommu:
>> >
>> > * Allocate a virtual IOMMU object, representing the underlying physical
>> IOMMU's
>> >  * virtualization support that is a security-isolated slice of the rea=
l IOMMU
>> HW
>> >
>> > it implies that all vdevices behind a viommu must belong to a same phy=
sical
>> > iommu. This is the reason why we have "viommu->iommu_dev !=3D
>> iommu_dev "
>> > check today.
>> >
>> > this patch and next intend to put that constraint only on the legacy u=
sage,
>> > probably based on the observation that there is only one tsm in a plat=
form
>> > so one tsm viommu can support all kinds of devices behind different
>> physical
>> > IOMMUs.
>> >
>> > it's probably true for tdx. I didn't see an obvious gap on that assump=
tion.
>> >
>> > but looking at your cca repo, cca_vdevice_init() has an internal check=
 on
>> > " params.psmmu_phys !=3D psmmu->phys ". so it actually has the same
>> > constraint, but you just move the check from iommufd core to the tsm
>> > driver which doesn't sound correct.
>> >
>> > not sure about AMD.
>> >
>> > We have two options here. One is to inherit the current uapi definition
>> > for tsm then abandon this patch. otherwise to not break the existing u=
api
>> > we'd better introduce a new viommu_alloc flag to explicitly mark the
>> > viommu as CC type which then can be defined with a different semantics
>> > from legacy.
>> >
>> > an explicit flag also changes the fallback scheme when selecting the
>> > viommu provider, i.e. calling tsm_get_device() only when the flag is s=
et
>> > instead of calling it in all cases.
>>=20
>> For TSM-backed vIOMMUs, the current code leaves device compatibility
>> validation to the TSM backend rather than requiring a physical-IOMMU
>> association in the IOMMUFD core. This follows the earlier discussion:
>> https://lore.kernel.org/all/20260924192054.GA16465@ziepe.ca/
>>=20
>> The TSM driver involves the physical IOMMU as needed. For example, CCA
>> checks both the device=E2=80=99s TSM association and its pSMMU.
>>=20
>> we could generalize this by moving the physical-IOMMU association check
>> from iommufd_vdevice_alloc_ioctl() into the existing drivers=E2=80=99
>> vdevice_init() callbacks. Those drivers would retain their current 1:1
>> restriction, while TSM backends would enforce their own compatibility
>> requirements.
>>=20
>> Something like
>>=20
>>  static int arm_vsmmu_vdevice_init(struct iommufd_vdevice *vdev)
>>  {
>>  	struct device *dev =3D iommufd_vdevice_to_device(vdev);
>> -	struct arm_smmu_master *master =3D dev_iommu_priv_get(dev);
>> +	struct arm_smmu_master *master;
>> +	int ret;
>> +
>> +	ret =3D iommufd_vdevice_validate_iommu(vdev);
>> +	if (ret)
>> +		return ret;
>> +
>> +	master =3D dev_iommu_priv_get(dev);
>>=20
>>=20
>
> Generalization is for dedup instead of adding duplications.
>

By generalization, I meant having vdevice_init() perform the necessary
device compatibility validation for each backend, as the TSM backend
already does.

>
> as chatted with Jason it's simpler to keep the 1:1 restriction in the cor=
e,
> inherited by all viommu backends.
>

OK, I thought we were still leaning toward having each backend validate
device compatibility. The earlier reply suggested that approach.

"
It shouldn't, if the user requestes a TSM iommu type that should go
directly to the TSM driver, and the TSM driver should involve its
physical iommu as necessary.
"

Conceptually, a TSM-provided vIOMMU is managed by the TSM rather than
the host IOMMU driver. Wouldn't it therefore be confusing for the host
kernel to populate viommu->iommu_dev for it? For CCA, the RMM manages
the protected state, while the TSM driver obtains the physical SMMU
information from the host.

-aneesh

