Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09D3C606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 10:58:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lJwYzRwN;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VXrqZ0LH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=VFKAxR+rUlbq34AcV9MdmyfXhgH8ONSdyryu5aNMJYE=; b=lJwYzRwN6w9CSevFra+zry9Hz7
	95r7cAyHckgaQrS98HODynlvXDbKoFm6dhKrBG+H1kVMrkIA7L+5wynKO79DeTxZg8fqepgIko5rE
	HYNgYrMJ7TNlMiNihR/mgv8IP06cJRUjMtKwTTdJboIozqR9naRPymHwNMglNB57bassKP+V5KTUt
	vmjPLhUteqe05YedcRZtQHFq8+0AHee0dOVE0/n0AC2enr9VAYi8p0UhzvxYGsUxjFNOUpLj1njOx
	H5GaSBpPzwj19Wi/EgtxTsN4EL1lp5G1aESupdP6wsZt2QVl5QUymLeyrZOAaZf/mRicty8sh9g4c
	VA3YCOtQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdQEy-0000000AGrr-0PFj;
	Tue, 15 Dec 2026 10:58:40 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdQEx-0000000AGrF-0gyE
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 10:58:39 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 3DB57605C6
	for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 10:58:38 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1A65B1F00936;
	Tue, 15 Dec 2026 10:58:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797332317;
	bh=VFKAxR+rUlbq34AcV9MdmyfXhgH8ONSdyryu5aNMJYE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=VXrqZ0LH2OTz6YE71BVUiu/sbYOG1VaUAu+k0PrbmqG2ltyc0yWZDVkptxv51GIgj
	 x+/ij2uOPxncfhkKxg3pJ7OGR3jWNJF/TVCmLR+I436vBrVSPbtCMRXMx2rDYL5HPc
	 76zF7jusoDexIRu56Tmncd3IIZ+2U4CqMygP+VwBiaDeFAYJrvWsWHZDQWpuiVpGRq
	 aBx25hK8ckZ9n80/U1LAfGqNf/Y2KH/2o92Gqqgy8UDDKgtXHK+UqsjGBST/W12Js4
	 FeavSInosR1clSaxdmL4Ra3rCHXUp0M2wvgeR23XxqvKhpcqcgP+w/GD06cKfUd7Kl
	 UAhxLJEqolVqQ==
Date: Tue, 15 Dec 2026 16:28:33 +0530
From: Vinod Koul <vkoul@kernel.org>
To: Linus Walleij <linusw@kernel.org>
Cc: Frank Li <Frank.Li@kernel.org>, linux-arm-kernel@lists.infradead.org,
	dmaengine@vger.kernel.org, Ulf Hansson <ulfh@kernel.org>
Subject: Re: [PATCH] dmaengine: ste_dma40: Keep prepared descriptors across
 termination
Message-ID: <ayEdWROaGiR1rSVY@parshuram>
References: <20261104-dma40-fixes-v1-1-48c5180f5210@kernel.org>
 <CAD++jLmuWeOp3mBGtbJsXpiD8cMgBSw6fVzuhF7-KVs-D8Gf6g@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAD++jLmuWeOp3mBGtbJsXpiD8cMgBSw6fVzuhF7-KVs-D8Gf6g@mail.gmail.com>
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
X-Spam-Status: No, score=-12.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 08-12-26, 01:20, Linus Walleij wrote:
> Hi Vinod,
> 
> On Wed, Nov 4, 2026 at 10:28 PM Linus Walleij <linusw@kernel.org> wrote:
> 
> > MMCI can prepare the next request while the current DMA transfer is
> > running. If the current request fails, its error handler terminates the
> > channel before the next descriptor has been submitted.
> >
> > d40_term_all() frees that descriptor from prepare_queue, although MMCI
> > still holds its pointer. Submitting it later accesses freed memory in
> > d40_tx_submit(). A reported crash writes to 0x104 through a list pointer
> > containing LIST_POISON1, which is consistent with this sequence.
> >
> > Termination only cancels transfers that have been submitted. Leave
> > prepared descriptors on prepare_queue so the client can still submit
> > them, and release any remaining prepared descriptors when the channel
> > resources are freed. Keep tracking them so abandoned descriptors are
> > reclaimed at channel teardown.
> >
> > Fixes: 82babbb361f2 ("dmaengine/ste_dma40: fix memory leak due to prepared descriptors")
> > Signed-off-by: Linus Walleij <linusw@kernel.org>
> 
> Could you apply this patch?

Done

> 
> It's not necessary to put into fixes at this point, it should just
> go in before the other patch I have floating,
> "[PATCH v3] dmaengine: ste_dma40: Use power domain for LCLA SRAM"

Okay, thanks

-- 
~Vinod

