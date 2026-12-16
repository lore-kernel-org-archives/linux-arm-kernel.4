Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45F9F606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 18:27:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MqEb3eC+;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l8muTOUo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Message-ID:Date
	:Cc:To:From:Subject:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=3qhn7es9QOZfD3STqlJVRFLDtpo7LQwYtUEuXOd8eDw=; b=MqEb3eC+WUR5esB5ZKK8AAwwgq
	FaveVT6znIDwSu6m55WZjSSNUILCAqm9d3P9NKzJkxPMrlBH3rUh/RJ4IrDw5btl6Iu9YUVDCATQB
	GIR+R6UDzyRhUO1OKMgatc/GRFOM72y6mg5xF3M/wAJAJ94yBLX7WB2tM8WsHj2Ve58ChqVRsKykh
	wsUnlD8QhOF9KNrUFqpshzCol89Z2h9FV6u6gw6S7tqRC7mZITtNnWMpiuLqLTwJ6u6k1sR6naUHg
	RBEYX7ml1g4lEt0Rk8FJWhFcqPTN1outEiHMLn5PZfBRllSn5T4qdevVGYpMKt2T8IUVhwVi8ZqXj
	vBsv0MCw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdtiT-0000000Eka4-1OI7;
	Wed, 16 Dec 2026 18:27:05 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdtiF-0000000EkXH-0uOl
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 18:26:51 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 81D8740835;
	Wed, 16 Dec 2026 18:26:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9AE791F01565;
	Wed, 16 Dec 2026 18:26:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797445610;
	bh=3qhn7es9QOZfD3STqlJVRFLDtpo7LQwYtUEuXOd8eDw=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=l8muTOUowkNSSeqQQGPdNpTAQQU6oWilhNR2w9peMV11VFrJZ1aIztkvThAmDCQ1V
	 ukQLGQFRFtdtayCi4R1PKVYCw03rnPNQUlIU1cR3r/IpjbqjOoXw6Bg6Ooc4CKlDwl
	 wgYXtJPyiTiEjjLxv5qlAj9k8zzGoGH26epCpRkZ2FllVaEVvgI+yLzndCYIk6Jcw5
	 bQ5TwtJvcew2E5NC328HMsQVgm8RRy9rZADosZNXeLbiZ4oHhv8ppV2Xn8v2dnBzW5
	 N2+6EmTy2S8Dz82gMahJOvrriF4Cj1vkdF+Sx2wYWUHc75vs/RD3dqSCJYAvUPFdIK
	 K/ZThKfNos7Ig==
Subject: Re: [PATCH net v2 2/2] net: stmmac: align BUF_SIZE_8KiB to 16 bytes
 within 13-bit descriptor field
From: netdev-bot+sashiko@kernel.org
To: wens@kernel.org
Cc: maxime.chevallier@bootlin.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@google.com, kuba@kernel.org, pabeni@redhat.com,
 netdev@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 aiyengar1990@gmail.com, david.laight.linux@gmail.com,
 james.hilliard1@gmail.com, lorenzo.bianconi@oss.qualcomm.com
Date: Wed, 16 Dec 2026 18:26:49 +0000
Message-ID: <179744560913.3136.10582322612845886234@kernel.org>
In-Reply-To: <20261213112607.477267-3-wens@kernel.org>
References: <20261213112607.477267-3-wens@kernel.org>
X-sashiko-severity: Low
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
X-Spam-Status: No, score=-7.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] The commit message undersells what the new chain-mode cap in
  stmmac_setup_dma_desc() changes.

--

net: stmmac: align BUF_SIZE_8KiB to 16 bytes within 13-bit descriptor field

This commit lowers BUF_SIZE_8KiB from 8188 to 8176. That makes the RX
buffer size a multiple of the 16-byte DMA bus width, and two 8 KiB
buffers then fit within BUF_SIZE_16KiB in enhanced ring mode. It also
caps dma_buf_sz to BUF_SIZE_8KiB in stmmac_setup_dma_desc() for
enhanced descriptors in chain mode.

> Also cap dma_buf_sz to BUF_SIZE_8KiB in stmmac_setup_dma_desc() for
> enhanced descriptors in chain mode, where des3 holds the next-descriptor
> pointer and hardware can only write up to BUF_SIZE_8KiB bytes into
> buffer 1. Otherwise, lowering BUF_SIZE_8KiB shifts the stmmac_set_bfsize()
> 8 KiB/16 KiB threshold down to MTU 8151..8162 and allocates 16 KiB
> buffers that chain-mode descriptors cannot use.

[Severity: Low]
Does this paragraph describe the full effect of the new cap? In enhanced
chain mode, the cap in stmmac_setup_dma_desc() changes dma_buf_sz for
every MTU above 8150, not only for the 8151..8162 window.

chain_mode_ops in drivers/net/ethernet/stmicro/stmmac/chain_mode.c has no
.set_16kib_bfsize callback. So stmmac_set_16kib_bfsize() returns -EINVAL,
bfsize becomes 0, and the code falls through to stmmac_set_bfsize(len):

drivers/net/ethernet/stmicro/stmmac/stmmac_main.c:stmmac_set_bfsize() {
	if (len > BUF_SIZE_8KiB)
		ret = BUF_SIZE_16KiB;
    ...
}

With the old BUF_SIZE_8KiB of 8188, this already returned BUF_SIZE_16KiB
for MTU 8163..9000 (len = mtu + 26 > 8188). Chain mode never programs
buffer 2, so the second half of those buffers was never used.

After this patch, those MTUs get a dma_buf_sz of 8176 instead of 16368.
On 4 KiB pages, __alloc_dma_rx_desc_resources() then computes num_pages
as 3 instead of 5:

	pp_params.order = order_base_2(num_pages);

As a result, the page pool order drops from 3 to 2, which halves the RX
memory used per buffer at those MTUs.

The code change itself looks fine. Since the patch carries a Fixes: tag,
could the commit message also say that the cap changes RX buffer
allocation for the existing MTU 8163..9000 range in enhanced chain mode?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261213112607.477267-1-wens%40kernel.org

