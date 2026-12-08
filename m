Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE076606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 01:04:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gkjiAZmM;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=BeOi5YZb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=P4UtnTmlFPWLJyX8KT/9GceaSgXBjKHdoq+s/uoVUlM=; b=gkjiAZmMVg6PwN9zdxYtzn/h0V
	6MgQ/X+zkNzGUirIITOaj83ejDrSDw5ri4W/lyIZ8U07DskLPaDc0dB7nmFZ5ID0N5xZ5AnX/NHVI
	T/8/tHiWQDrlWxv2kyxSnO0JybUnnwVuA4TtNV1aOH1t7CsyigXnuAPcJM0Hui/i7n4WYFCe0yXIs
	Jzh+NQiuwNFZvRetZoHallemFJX5WyoJ3/pG7Zcj4LI2CRZB9XVUeHV/0jY1uxhU/9GkdB98oQZ2h
	ayB4YaICU8a7jYWSk2Ycv4BXD5CT4u9AGiqI36IWFjlFOCZFSPktdWP3+qcnIWgqOEuQhCcoW22Y2
	Ybi5obGw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xajd7-00000007syf-2df2;
	Tue, 08 Dec 2026 01:04:29 +0000
Received: from mail-qt1-x82d.google.com ([2607:f8b0:4864:20::82d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xajd5-00000007syC-0f7Y
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 01:04:28 +0000
Received: by mail-qt1-x82d.google.com with SMTP id d75a77b69052e-537548b811aso31158271cf.3
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 17:04:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1796691865; x=1797296665; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=P4UtnTmlFPWLJyX8KT/9GceaSgXBjKHdoq+s/uoVUlM=;
        b=BeOi5YZbQjCHxu6jNepVSe+Z5/QLmG+7NIzPIyvvt0uR8OhORs5d0PQCIF7YuDV5fc
         ym6hXeVUgYNRc5xmRm1OHgTjpgZ3rU8bWbtM9gJpEQEbPfqnO4upwY2smoAyBaX8MQFV
         bRKIsEM8c0rOu25ArD7O5fZN1D0HrBYZJgX1NYWMgoAdtZagVRJ6G3ItfWbiTaMmIFLT
         kd4RpbP1+iEXSIgnmZdNr0qfAu8W5Us/TjxGRoIemdt75KEd/okl0NLhNqfagofBUxOu
         ASwmiJ9UPnh9i2AYp4iGf+KEGUOBHVCjOrPuLX2mXrpGNkMhCjj+wdJavW6HuCTft9i5
         8IQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796691865; x=1797296665;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=P4UtnTmlFPWLJyX8KT/9GceaSgXBjKHdoq+s/uoVUlM=;
        b=GvF4izL4sLjWy7TXENWRSCf4efMdxFTSop6yoXefA2SK/N6f/PWboC2XjIHtLZpguR
         ieBg5Yf9YSHDgZKlr6xCOaTT71ROSnW5G+yRuQ8mfgn4czPUU25Mbag2s/QgUJb1KipC
         o1DwU/WeNoH+UUYuJop/9SowBOqvK4fDvHfdUNUBASEAf9KexFlvOxyIoTuE6c0gxCbB
         OcI6mZtofkQ54+M2Ar2pfkWY0+LEyzEkx/Pnv6inKdvgOwYPg7q1GRRb8Njq3iY1zzqI
         DTVOmoq3Vu5+KzhVC2WglBbgKu+uOV1vOyHFM8HXiF29CMsxulqgkwlW5vlqcRq9A+zF
         0RDQ==
X-Forwarded-Encrypted: i=1; AL+hErHaJXp/GfFRDtHjhz7bWbtvhiz7moBVdRuOAYcZndFlMhH3sdwe9RnDnmfUHmotbjmRgQL/LLIGdh1xlh994fB4@lists.infradead.org
X-Gm-Message-State: APuU4Z9zF8tIzOUpJczKWwsqAX0AWMNNoqMnPZPz/YmIE5xgvRKO8hTh
	xYAVDeCepwLkgMPBs9cLJR8F6+VZRaAY8EB5UwNy3oNcDw1irUz0Hpm82NJ8vXiRX5c=
X-Gm-Gg: AZFdTZekwLx9KRcGWgEpT09RQladLqUT/7fO7TEnl8dIDVJVjZFWOR1dMbx4z0MvpxI
	fVdzO5o9Di9tAhyiQ/IAmPNu/GRjkTn/boOkdp14OBNLF8d8e3EyPlrSvxPX73bWlTEukNFPC4c
	mY4SvcRF2nMoMAJYoFRWbcdRuIru2SWWKMY7SxOLoiN0Zq8SxWRWFNuavAOb4og8hrJrlTVIBGo
	tmWNX0oKTWaAkRg1l5GUj/YymvrCNOOaVolsYIbMDA/i7traeeQAQcp2CxDZfapHk0s5nkhFTz6
	nK89PBrkgD2AcZ8pctE5EWT01Pq1dvJja4QkCi/vItZ9iqlYeqoH8WLRq96GSHFLfxicF1ZkxVx
	9mH+jGlWQMZykNeYUEX4vzTQrVl48hwDH4JfI4mpo2StLVhbp2cy/NRP5WxQcXJ+JvQ0M6+R0K5
	/ENk9GSwyrZzsXmxvHRWUEsUmBiO6ugnVBk002VqPINWsUen0zEvb3KZ8y6UShucsOwUmjfgWWB
	4ySc0a0xmpbtdnwXbDXXHLw/Tsw83ruRUDyC/ie9uPspqOAvzDhP2MFx4y92qb3STeAEtCECi4u
	5CM5DpfEUNs8lWmDXv0p+CD7sUkvLbtaxXteLS4Q0hz4FjFiekQrNOm5Tr7WtKSd2C+YutaxAuD
	8PTBOIuMfWg==
X-Received: by 2002:a05:622a:5c0d:b0:536:990d:79a2 with SMTP id d75a77b69052e-55e3896b2c7mr181468671cf.17.1796691865151;
        Mon, 07 Dec 2026 17:04:25 -0800 (PST)
Received: from ziepe.ca (smsdpe0106w-142-68-97-81.pppoe-dynamic.high-speed.pei.bellaliant.net. [142.68.97.81])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e366238f3sm103669971cf.9.2026.12.07.17.04.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 17:04:24 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xajd1-00000001lVc-1rh8;
	Mon, 07 Dec 2026 21:04:23 -0400
Date: Mon, 7 Dec 2026 21:04:23 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: "Tian, Kevin" <kevin.tian@intel.com>
Cc: "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>,
	"linux-coco@lists.linux.dev" <linux-coco@lists.linux.dev>,
	Alex Williamson <alex@shazbot.org>,
	Alexey Kardashevskiy <aik@amd.com>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Jacob Pan <jacob.pan@linux.microsoft.com>,
	Joerg Roedel <joro@8bytes.org>, Jonathan Cameron <jic23@kernel.org>,
	Jonathan Hunter <jonathanh@nvidia.com>,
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
	"patches@lists.linux.dev" <patches@lists.linux.dev>,
	Lu Baolu <baolu.lu@linux.intel.com>
Subject: Re: [PATCH v10 08/18] iommufd: Add a vDEVICE operation ioctl
 framework
Message-ID: <20261208010423.GS1074888@ziepe.ca>
References: <20261125081121.379481-1-aneesh.kumar@kernel.org>
 <20261125081121.379481-9-aneesh.kumar@kernel.org>
 <SA2PR11MB4844600B28BE9E496F1AE3038C4B2@SA2PR11MB4844.namprd11.prod.outlook.com>
 <yq5a1p7y4w3k.fsf@kernel.org>
 <CO1PR11MB48352BF9E5D80789C08B345F8C4B2@CO1PR11MB4835.namprd11.prod.outlook.com>
 <20261203160113.GF1074888@ziepe.ca>
 <CO1PR11MB483538DA67A1F219CE2024508C4A2@CO1PR11MB4835.namprd11.prod.outlook.com>
 <20261204180444.GK1074888@ziepe.ca>
 <CO1PR11MB4835DF264E9146331CC14A738C572@CO1PR11MB4835.namprd11.prod.outlook.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CO1PR11MB4835DF264E9146331CC14A738C572@CO1PR11MB4835.namprd11.prod.outlook.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_170427_222783_02936B05 
X-CRM114-Status: GOOD (  42.00  )
X-Spam-Score: -2.1 (--)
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

On Mon, Dec 07, 2026 at 07:03:41AM +0000, Tian, Kevin wrote:
> > From: Jason Gunthorpe <jgg@ziepe.ca>
> > Sent: Saturday, December 5, 2026 2:05 AM
> > 
> > On Fri, Dec 04, 2026 at 03:24:55AM +0000, Tian, Kevin wrote:
> > 
> > > I didn't follow the attestation part closely, so may need more background
> > > to better understand the open here. I vaguely remember you gave an idea
> > > about returning a ctlv fd in vdev creation, but not sure whether you already
> > > covered all your thoughts there.
> > 
> > Yeah, that's a bit separate
> > 
> > But you can imagine the system as a tunnel,
> >  1) The host gets an attestation FD it reports SPDM information and
> >     the host accepts it
> >  2) The VMM gets an attestation FD and it gives the same SPDM
> >     information and maybe a bit more, scoped to the VDEVICE, not the
> >     physical device. So collection actions on this FD (only) cause
> >     guest visible changes.
> 
> so this is expected to be collected only when the vdevice is unlocked?

I don't think it matters, guest can do collections whenever it likes
after it starts.

> >  3) The guest guest an attestaion FD, and it shows the same
> >     information as #1, in the same way
> 
> I guess the info is closer to #2 instead of #1, as the guest must know
> vdevice-scoped info e.g. the tdi report while #1 is purely spdm...

Yes, the TDI report would also be present.  In theory the host could
see the tdi report too, just nobody will implement that and it seems
useless. The extra things on the #2 FD should not be presented to
guest userspace, which is why I pointed to #1.

> > The attestation FD is reflecting standards based stuff, so it turns
> > out all the vendors have or can align to it, in all three
> > presentations.
> > 
> > Then there are four attestation ops:
> >               Physical                  Guest
> >  prepare      VERSION .. GET_DIGESTS    TDISP LOCKED
> >  start        KEY_EXCHANGE .. FINISH    no change
> 
> 'no change' implies  no-op?

yes
 
> >  get evidence GET_MEASUREMENTS          GET_MEASUREMENTS
> >      	      				TDISP INTERFACE_REPORT
> >  accept       Load IDE Keys             TDISP RUN
> > 
> > and the device trust sequence:
> >  trust=full
> >  bind         pIOMMU to DMA             DMA_ENABLE
> >                                         vIOMMU to DMA
> 
> why is DMA_ENABLE not required on physical when transiting trust
> from none to full?

There is no such thing as DMA_ENABLE on physical. DMA_ENABLE is the
command to the secure monitor to permit T=1 DMA.

physical uses the pIOMMU driver to enforce this.

> btw how does mmio accept fit in above sequence? I can't tell
> whether it's relevant to attestation/trust or free to be done at
> any proper point in tsm driver.

I don't know we had that settled, Ankit had some sketches.. AT some
point along this path we have to validate that the guest understanding
of the device matches the trusted understanding and check the
interface report.

That can be done wherever it is convenient after we do accept.

> > I don't know how the VMM will relay the TDISP locked/run ops right
> > now, but the guest/host side seems to be working out.
> 
> seems relay is all via vendor specific protocol right now, though a new
> discussion just arose on whether to standardize it in another thread.

Yeah, but it seems like AMD has a "forward encrypted RPC" as their
primary protocol, so it is different..

> > This is also convient because the session binding from LOCKED -> RUN,
> > that proves nothing unlocked it, is contained entirely with a single
> > FD under a single cookie, which seems much more robust than what we
> > had with sysfs..
> > 
> 
> btw there is one open (not sure whether it's discussed somewhere). Do you
> expect this LOCKED state recorded in struct pci_dev so other drivers (pci core,
> vfio-pci, etc.) can block certain operations which may change the locked
> device state as defined by tdisp while a device is LOCKED. 

I was not expecting to have to do this? If guest userspace does it
wrong they get to be sad.. The driver trust level is the tool to keep
the device isolated.

I know the host has to do things like revoke the MMIO, but what else?

If the host is buggy and plonks something then falls out of LOCKED/RUN
then host is buggy.. AFAIK nothing happens autonomously so the VMM
would have done it?

Jason

