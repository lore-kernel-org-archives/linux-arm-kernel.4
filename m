Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3E22606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 09:50:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uOygnLV6;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=muoM3moK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=104jO6dqDG7yLx3UW1j57/PstOkC1duZG5oOnlGPxYw=; b=uOygnLV6y9Wd6h05TeBQSduRpV
	jivjjqrsiZnuhZi6FWFkZ9461VXFnzH8RjN5WRX9s/WruEyUR0p8WYHSc1AYFUO8S9n03uoOi3K1p
	D3sO4yFSpz5KoKWaJolpdUvEiMUnnqTEq1bYmg4T2Tp9QelE2xdBYwSBb/8JBG9CNMhNr+19P3oNB
	EUxD6PgH5d9hvlrC13BG+/hKn0wVDfO/9dhGJzvqBZML1C6WC0bYuq3lruddjntRqX57m1nU8OIHX
	rYjbO4TS702tzxdk1Fsauvy+qb3Bs55xASmIHdkvEmcpdXsqj2Hp1zLh4avyS1qEjwI+kCtN6f0X6
	K2+qWMhA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdPAn-0000000A4d8-1ojN;
	Tue, 15 Dec 2026 09:50:17 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdPAm-0000000A4cu-22kd
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 09:50:16 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id CE09841137;
	Tue, 15 Dec 2026 09:50:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8B13E1F01568;
	Tue, 15 Dec 2026 09:50:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797328215;
	bh=104jO6dqDG7yLx3UW1j57/PstOkC1duZG5oOnlGPxYw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=muoM3moKlt+YviAE8gn9xrGh9NjE01BUvvIZkbR4q/o68WUhvY8mjO7r5dzAO2DQX
	 NawVwHY3HCyPMPQRr+7l65H6CboR2caQjhvdIMyyex54NdnK5hp/4zdPB69gbOv9Zn
	 GrKCk4vkhKtxIgyUyk6rA2FWevP3ZDINmwjpzeIJ1adabSUXMCk+Ccfz0ufVUIQskN
	 djethYw3xQcbenVsDkhOaHvZYR4mGKi8W2ZMOWDATnk4sNqAjPkgVgXzAn8PgMmRlh
	 wCT/5i7k3EpKThPqlRiDVQgY/UyOhwsKLIojwlfZYb1zW2AJab/FV0SiTQ2dlW9QPE
	 j/7GvmcbZYpvQ==
Date: Tue, 15 Dec 2026 09:50:10 +0000
From: Lee Jones <lee@kernel.org>
To: Frank Li <Frank.li@oss.nxp.com>
Cc: Jacky Huang <ychuang3@nuvoton.com>, Shan-Chun Hung <schung@nuvoton.com>,
	Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>,
	Robin Murphy <robin.murphy@arm.com>,
	linux-arm-kernel@lists.infradead.org, dmaengine@vger.kernel.org,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [RESEND v2 07/11] dmaengine: arm-dma350: Query
 dma_cookie_status() under vc.lock in d350_tx_status()
Message-ID: <20261215095010.GU4353@kernel.org>
References: <20261210200719.3541000-1-lee@kernel.org>
 <20261210200719.3541000-8-lee@kernel.org>
 <ayB16esf0g4TH6g5@lizhi-Precision-Tower-5810>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ayB16esf0g4TH6g5@lizhi-Precision-Tower-5810>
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

On Mon, 14 Dec 2026, Frank Li wrote:

> On Thu, Dec 10, 2026 at 08:06:09PM +0000, Lee Jones wrote:
> > Calling dma_cookie_status() before acquiring dch->vc.lock in
> > d350_tx_status() races with d350_irq() completing the active descriptor
> > and starting the next queued transfer, causing d350_tx_status() to
> > observe a stale DMA_IN_PROGRESS status and falsely return DMA_ERROR.
> >
> > Move the dma_cookie_status() call inside the dch->vc.lock critical
> > section.
> >
> > Fixes: 5d099706449d ("dmaengine: Add Arm DMA-350 driver")
> > Closes: https://sashiko.dev/#/bug/linux-524816d7-ed1c-4f2b-b4c3-65a7e8bb45a3
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Lee Jones <lee@kernel.org>
> > ---
> 
> Reviewed-by: Frank Li <Frank.Li@nxp.com>

Thanks for all of these Frank.  Your efforts are appreciated.

-- 
Lee Jones

