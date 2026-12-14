Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6729D606A32E
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 09:49:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DBDL6TJU;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ku+eur9K
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=JFRGa9HAfnr5m0ayuS3rD5fG/KgWso21uzv5t/RVgm8=; b=DBDL6TJU+zd9cjcLMOBzmct4je
	WTq75nzRy+Hfewjw7jlI221a6iUcGHQHNCOCgQAbxp9gTA/lhwPlv/Tls3ri56UCq4dN7HxynlK0L
	6QbePz+0itOrAJrC+wrTTNtqUCsyLDLzzdbHTmIC/lcTalplALK15tyq9hMzLp6IVKoXFOkN7Y2r9
	SqvhLf2bzYrMgPSos5x7vDc0GbmJOG3fv+DXRnLoSWavMgGqoOObM7I8WUc+NgWKNa1L09DEf7h2l
	afpxAUpSwRxWJlDQIY9biS9cvG40jCpGbuyHR+z+pvEC2rIRmqE+GRY+SDG0cgykH3MaMz+psY7bZ
	zjRrAWfw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd2gG-000000071JV-1gVZ;
	Mon, 14 Dec 2026 09:49:16 +0000
Received: from out-176.mta0.migadu.com ([2001:41d0:1004:224b::b0] helo=mta0.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd2gD-000000071J2-1PiF
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 09:49:15 +0000
X-Envelope-To: linux-arm-kernel@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=KdHLfKLKVJG7435xTSV/ntfNzby2X1pruIt4kFVy4B0=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797241751; v=1; x=1797846551;
 b=ku+eur9K9zoYWQVNDsEfrXghQnZM8Ziw+xQpABnWw0ybKRaSKJ5jb1WrZcGLa0GMjSxjoaiB
 OE5x9tP0eQ04V8ChbsKCRpKa7i2p4hkc1oAJOqgXXvT8oC9FkaYjfmDLmKesYqvnOh1+vXDJ1rK
 glW3FznhhT29Nlx1GPqplnmM=
X-Envelope-To: linux-arm-kernel@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id 755c1e61d06c73ed;
	Mon, 14 Dec 2026 09:49:10 +0000
X-Mizu-Trace-ID: 755c1e61d06c73ed
X-Migadu-Flow: FLOW_OUT
Received: by mail-lf1-f51.google.com with SMTP id 2adb3069b0e04-5c35549daeaso10006e87.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 01:49:10 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGjFVAhm21hM/76N2YYqRDKfOM2Cxr1NdnQfUI5vq2ZvZb2hcKeFdZDVTpgEMdYI4dUZKC5OLYNLrjncBUlOxaL@lists.infradead.org
X-Gm-Message-State: AB4q+uFuAJzl9+CaCHI3CRmk8E7t3DGgAZ0LhVQ4daewllcLR99eOduk
	xo7PQos5GCuzKXXnthE6S7dtrNBHthl8ZzO5pWcgTCoOXB4CXP0UGIkJqb/PAy/2LHhRUe0n2EA
	oqTB16KPfx/lAon8xHMK8xaibBiPtEt1wlD0gQ3Ie
X-Received: by 2002:a05:6512:1389:b0:5c3:8554:def7 with SMTP id
 2adb3069b0e04-5c5133766efmr111750e87.23.1797241749515; Mon, 14 Dec 2026
 01:49:09 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261210110722.31693-1-steven.price@arm.com> <20261210110722.31693-11-steven.price@arm.com>
 <20261214083757.3352502-1-fuad.tabba@linux.dev> <e3d3b053-9136-43e6-b89b-eb6b4a27af2d@arm.com>
In-Reply-To: <e3d3b053-9136-43e6-b89b-eb6b4a27af2d@arm.com>
From: Fuad Tabba <fuad.tabba@linux.dev>
Date: Mon, 14 Dec 2026 09:48:33 +0000
X-Gmail-Original-Message-ID: <CA+EHjTwEQX9yoR6Y8-pzxWaab-c+BzsTDFVrFPMt8tAWSfxe2Q@mail.gmail.com>
X-Gm-Features: Aa3M54oRB2ASQ3M2Ilg2_FZdSJOpdBNn50jHLf50EHlWzl9a12GrWBYjgYpJV8o
Message-ID: <CA+EHjTwEQX9yoR6Y8-pzxWaab-c+BzsTDFVrFPMt8tAWSfxe2Q@mail.gmail.com>
Subject: Re: [PATCH v7 10/11] KVM: arm64: CCA: Support runtime faulting of memory
To: Suzuki K Poulose <suzuki.poulose@arm.com>
Cc: Steven Price <steven.price@arm.com>, kvm@vger.kernel.org, kvmarm@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	linux-coco@lists.linux.dev, Catalin Marinas <catalin.marinas@arm.com>, 
	Marc Zyngier <maz@kernel.org>, Will Deacon <will@kernel.org>, Oliver Upton <oliver.upton@linux.dev>, 
	James Morse <james.morse@arm.com>, Zenghui Yu <yuzenghui@huawei.com>, 
	Joey Gouly <joey.gouly@arm.com>, Alexandru Elisei <alexandru.elisei@arm.com>, 
	Christoffer Dall <christoffer.dall@arm.com>, 
	Ganapatrao Kulkarni <gankulkarni@os.amperecomputing.com>, Gavin Shan <gshan@redhat.com>, 
	Shanker Donthineni <sdonthineni@nvidia.com>, Alper Gun <alpergun@google.com>, 
	"Aneesh Kumar K . V" <aneesh.kumar@kernel.org>, Emi Kisanuki <fj0570is@fujitsu.com>, 
	Vishal Annapurve <vannapurve@google.com>, WeiLin.Chang@arm.com, 
	Lorenzo Pieralisi <lpieralisi@kernel.org>, Kohei Enju <enju.kohei@fujitsu.com>, 
	Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_014913_643090_3E5CD94B 
X-CRM114-Status: GOOD (  14.16  )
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 14 Dec 2026 at 09:41, Suzuki K Poulose <suzuki.poulose@arm.com> wrote:
>
> Hi Fuad
>
> On 14/12/2026 08:37, Fuad Tabba wrote:
> > Hi Steven,
> >
> > On Thu, 10 Dec 2026 11:07:20 +0000, Steven Price <steven.price@arm.com> wrote:
> > [...]
> >> diff --git a/arch/arm64/kvm/rmi.c b/arch/arm64/kvm/rmi.c
> > [...]
> >> +static int realm_map_unprotected(struct kvm *kvm,
> >> +                             unsigned long ipa,
> >> +                             kvm_pfn_t pfn,
> >> +                             unsigned long size,
> >> +                             enum kvm_pgtable_prot prot,
> >> +                             struct kvm_mmu_memory_cache *memcache,
> >> +                             phys_addr_t *mapped_top)
> > [...]
> >> +    if (prot & KVM_PGTABLE_PROT_R)
> >> +            flags |= FIELD_PREP(RMI_RTT_UNPROT_MAP_FLAGS_S2AP_MASK, RMI_S2AP_DIRECT_READ);
> >> +    if (prot & KVM_PGTABLE_PROT_W)
> >> +            flags |= FIELD_PREP(RMI_RTT_UNPROT_MAP_FLAGS_S2AP_MASK, RMI_S2AP_DIRECT_WRITE);
> >
> > RMI_S2AP_DIRECT_READ is BIT(1) and RMI_S2AP_DIRECT_WRITE is BIT(0) in
> > include/linux/arm-smccc-rmi.h, while in S2AP direct encoding 0b01 is
> > read-only and 0b10 is write-only. When prot has KVM_PGTABLE_PROT_R
> > without KVM_PGTABLE_PROT_W (for example on empty_zero_page or a
> > PROT_READ VMA in a writable memslot), realm_map_unprotected() would map
> > that memory write-only. Swap those definitions in arm-smccc-rmi.h.
>
> The flags is an input parameter for the RMM. The RMM builds the
> attributes for the S2 PTE from the flags KVM passes. i.e., flags
> is not directly embedded in the PTE.

I see, thanks. Clearly I need to read up on the RMM :)

Cheers,
/fuad

