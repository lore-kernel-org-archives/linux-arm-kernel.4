Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 497CE606A322
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 16:36:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dqvAl6/M;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Hr4NDYAB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=/aOMQIi90vK2/pya1nMdOwu9WIDkiEcZ8npqCIzZjxI=; b=dqvAl6/MEYguy9
	2n798VcubdvO2pxxlOxlODBXsiR9kyVMfUG/BOnkKpgsiWIzXd5r7Sig2RfPycJX/z0d9B9LtzRMV
	4G84nOE7iCsuVeyg90BQQeq7J+Sip70QpCIyhiza0LMB5NCz3mGGOgblj9FHOA11P3r5zI2yO4M27
	cJ65HxSB3xljhynDYDYJ3HG2dMADH6iBOalADkYh68xxrwPDvARN5QsrWf0perUEcTIIAlIm2lMaj
	OX8vcwX6pupDJPDB6a+ZdTZbq3EDDpY0FNrGV5aBLmhtw2nzYclLYSNXA8eyyhA4D7pLgVbam8oZP
	aKnpiWMx8escRiKxlqYg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdVWA-0000000BBdC-0IGL;
	Tue, 15 Dec 2026 16:36:46 +0000
Received: from out-241.mta0.migadu.com ([2001:41d0:1004:224b::f1] helo=mta0.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdVW7-0000000BBc5-1AeC
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 16:36:45 +0000
X-Envelope-To: linux-arm-kernel@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=Fn6atAVR2X3SUd1C8eCfzo8EQn4/uVqzKlkuqaDPO6w=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797352598; v=1; x=1797957398;
 b=Hr4NDYABo4kovoMwRyGj/RRdZpRYcbDuA10/ORHTbc/g7AgBKk0MxQSEPXAHGI8kNBuqyyuw
 unaoY816y4ey4i7Tgc81pimUlwVJFHisys3YZ1CGCft1BadyiVtNLIKdKlniZfu8Y3ZPejyLNUP
 AJR5F5sn++dn57Od0nTiOQVg=
X-Envelope-To: linux-arm-kernel@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id 0f4fb409e4f85201;
	Tue, 15 Dec 2026 16:36:38 +0000
X-Mizu-Trace-ID: 0f4fb409e4f85201
X-Migadu-Flow: FLOW_OUT
Message-ID: <35d2ea8f-0b6c-4f37-80bb-2929feec3ee8@linux.dev>
Date: Wed, 16 Dec 2026 00:36:23 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] irqchip/gic-v3-its: Work around GIC-700/700T/720AE VMAPP
 errata
To: Jia He <justin.he@arm.com>
Cc: Marc Zyngier <maz@kernel.org>, Thomas Gleixner <tglx@kernel.org>,
 nd@arm.com, Radu Rendec <radu@rendec.net>,
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>,
 Mark Rutland <mark.rutland@arm.com>, Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap
 <rdunlap@infradead.org>, Nianyao Tang <tangnianyao@huawei.com>,
 linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev,
 linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261215124701.3374208-1-justin.he@arm.com>
Content-Language: en-US
From: Zenghui Yu <zenghui.yu@linux.dev>
In-Reply-To: <20261215124701.3374208-1-justin.he@arm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_083643_519726_BADF348C 
X-CRM114-Status: GOOD (  19.71  )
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
X-Spam-Status: No, score=-19.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/15/26 8:47 PM, Jia He wrote:
> GICv4.1 defines VMAPP {V=0} as self-synchronising, so the driver does
> not follow it with a VSYNC. On GIC-700 (erratum 4850137), GIC-700T
> (erratum 4860755) and GIC-720AE (erratum 4860751), the ITS advances
> GITS_CREADR without waiting for the Distributor to complete the unmap.
> As a result:
> 
> - the virtual pending table can still be read or written for some time
>   after a VMAPP {V=0, Alloc=1};
> 
> - a VMAPP {V=0, Alloc=0} and a VMAPP {V=0, Alloc=1} issued on different
>   ITSs can be reordered, leading to spurious VMAPP_NO_MAP errors.
> 
> The erratum requires a SYNC or VSYNC on the same ITS after the VMAPP.
> Use a VSYNC: on affected parts, keep the vPE as the sync object for
> the unmap, so that the driver follows it with a VSYNC as on GICv4.0.
> The driver waits for the VSYNC before unmapping the vPE from the next
> ITS, which also takes care of the reordering.
> 
> This VSYNC was removed by commit 80e9963fb3b5 ("irqchip/gic-v3-its:
> Fix VSYNC referencing an unmapped VPE on GIC v4.1"), since the
> architecture allows a VSYNC to a vPE that is not mapped to generate
> an SError. The affected parts do not report an error in this case.
> 
> No fixed revision is currently documented. Match by product ID and
> implementer, leaving the workaround enabled for all revisions of
> these products.
> 
> The additional VSYNC is only issued when unmapping a vPE; it does
> not add overhead to the normal interrupt delivery or vCPU load/put
> paths.
> 
> Suggested-by: Marc Zyngier <maz@kernel.org>
> Signed-off-by: Jia He <justin.he@arm.com>
> ---
>  Documentation/arch/arm64/silicon-errata.rst |  6 ++++
>  drivers/irqchip/irq-gic-v3-its.c            | 33 +++++++++++++++++++--
>  2 files changed, 37 insertions(+), 2 deletions(-)

Looks good to me, so

Reviewed-by: Zenghui Yu <zenghui.yu@linux.dev>

Thanks,
Zenghui

