Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBB8F606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 09:14:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oQbkpqVw;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=joO4OeKL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=413JF4swzkrww0mePxOja+pAMUNKMFyXa1IS1tPC/80=; b=oQbkpqVwvQQOI/4/ci7SGzjfqK
	hvFEA75vW6NNGyuf4qCj8hKaDsiM+Q0WO47jUtDBzefncSUaZuFRkSVz3kIHPdADA0MYOWPM7lsjN
	fdkJOstVxsSJgW89L1/L8JnFtcvjiwfUFBgH9jxQmptMKWEzKhSae5GRnjX94M1I7VFT2dZFyG2JT
	iq+HWP4SymM5RKG4DGzeqw/QHY8xHTIOQVMtpB+obUg1zHLNTwL2dU4E6uOuzt80k0Y3F5MHGYWIt
	GsnzmGHTvU/S9lshivLl41umdl+2QKRt1aU46oERwbgtdf2eyHJzYogEqMDMmrhM4SBw2ccjC4jxr
	Z+H01fWg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbaEU-0000000EHm5-3mYr;
	Thu, 10 Dec 2026 09:14:34 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbaET-0000000EHlv-1xgb
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 09:14:33 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id CEA9741753;
	Thu, 10 Dec 2026 09:14:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4C9641F0092B;
	Thu, 10 Dec 2026 09:14:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796894072;
	bh=413JF4swzkrww0mePxOja+pAMUNKMFyXa1IS1tPC/80=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=joO4OeKL1UiyGv1GZ7emYzLV+r/AqtWy5UmPFdlde/tj/qKVZeTlMuNaR2NTyrKYa
	 cC9w7EkJLQ7GKfvt54WcVxdfP1b8UERygGLLnQ33CGiQjXi0Ajsv1F5HNTXBLPxIoU
	 97WIj5ShBy93sc1g3f7I9rnRQxbz2V5YQcEk8rWlsUpw6BA1mcxZaK848+tUQJpNu9
	 eLTLYfBOMBBQuCvUPb/BJ6ptCKOPfjBkzWR2686apdJWrWfLcunW3FdaPD2Wc+zghT
	 +k9bm/AqLCU0tFblleqIG25dp0xT/5mTTLG02qpljeegYaU7XJzZzim3Ni+r/1pfVH
	 OEY/ZXQ6sw+6w==
Date: Thu, 10 Dec 2026 10:14:26 +0100
From: Lorenzo Pieralisi <lpieralisi@kernel.org>
To: Zenghui Yu <yuzenghui@huawei.com>
Cc: linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev,
	linux-kernel@vger.kernel.org, maz@kernel.org, tglx@kernel.org,
	radu@rendec.net, sascha.bischoff@arm.com, oupton@kernel.org,
	fuad.tabba@linux.dev, joey.gouly@arm.com, seiden@linux.ibm.com,
	suzuki.poulose@arm.com, wangzhigang17@huawei.com
Subject: Re: [PATCH v3 2/2] irqchip/gic-v5: Replace the dead linear IST ID
 cap with a build-time check
Message-ID: <axptcp8LWUyysHLs@red-moon>
References: <20261208130904.643-1-yuzenghui@huawei.com>
 <20261208130904.643-3-yuzenghui@huawei.com>
 <axk42VnJmO_C7KY4@red-moon>
 <7a9e2b7a-9539-29be-7d51-41f0431b613f@huawei.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <7a9e2b7a-9539-29be-7d51-41f0431b613f@huawei.com>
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 10, 2026 at 03:40:56PM +0800, Zenghui Yu wrote:
> Hi Lorenzo,
> 
> On 2026/12/9 19:17, Lorenzo Pieralisi wrote:
> > On Tue, Dec 08, 2026 at 09:09:04PM +0800, Zenghui Yu wrote:
> > > @@ -15,11 +14,22 @@
> > >  #include <linux/irqchip/arm-gic-v5.h>
> > >  
> > >  /*
> > > - * Hardcoded ID_BITS limit for systems supporting only a 1-level IST
> > > - * table. Systems supporting only a 1-level IST table aren't expected
> > > - * to require more than 2^12 LPIs. Tweak as required.
> > > + * On hardware that only supports a 1-level IST, gicv5_irs_init_ist() asks for
> > > + * at most max(LPI_ID_BITS_LINEAR, MIN_LPI_ID_BITS) LPI ID bits.
> > > + * LPI_ID_BITS_LINEAR is the hardcoded LPI_ID_BITS limit for such systems, which
> > > + * aren't expected to require more than 2^12 LPIs. MIN_LPI_ID_BITS is at most 14
> > 
> > You should not mentioned 2^12 because you are making the check generic on the
> > macro value right ?
> > 
> > > + * as per the architecture, so currently the table is at most 256KB (with
> > 
> > Remove "currently" and I think you should also remove "at most 256KB" because
> > that depends on the static defined value.
> > 
> > The current values belong to the commit log, the comment is there to stay
> > and should be clear independently.
> > 
> > Make it generic and explain the reasoning behind it, that's it.
> > 
> > > + * 16-byte ISTEs).
> > > + *
> > > + * On hardware with 2-level IST support, it uses a linear table only when the
> > 
> > s/it uses/the driver opts into/
> > 
> > > + * whole ID space fits in one L2 table. The table is then at most 64KB.
> > 
> > "which is smaller than the size required in the linear table worst case scenario
> > outline above".
> 
> Do you suggest something like:
> 
> /*
>  * On hardware that only supports a 1-level IST, gicv5_irs_init_ist() asks for
>  * at most max(LPI_ID_BITS_LINEAR, MIN_LPI_ID_BITS) LPI ID bits.
>  * LPI_ID_BITS_LINEAR is the default LPI_ID_BITS for such systems, which aren't
>  * expected to require too many LPIs. MIN_LPI_ID_BITS is at most 14 as per the
>  * architecture.

Replace:

"LPI_ID_BITS_LINEAR is the default LPI_ID_BITS for such systems, which aren't
expected to require too many LPIs."

With:

"LPI_ID_BITS_LINEAR represents the default number of LPI bits for such systems
and it is set as a compile time constant that can be tweaked if needed."

Thanks,
Lorenzo

>  *
>  * On hardware with 2-level IST support, the driver opts into a linear table
>  * only when the whole ID space fits in one L2 table. The table is then at most
>  * 64KB, which is smaller than the size required in the linear table worst case
>  * scenario outlined above.
>  */
> 
> Thanks,
> Zenghui

