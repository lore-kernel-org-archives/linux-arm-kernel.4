Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6B9F606A324
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 27 Dec 2026 17:30:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FGPDfOW4;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XSLdDKai
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Message-ID:Date
	:Cc:To:From:Subject:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=2SRGMEDLJpoXkOVmovQfm7mFcQS+LrfR2dl/4Nfa+m4=; b=FGPDfOW4tiKUEngkgSeKjFZVNe
	4fIfYXSn9QFDQLyH/blh1TB09kZF5iJ2s4/EF2ijogliANZ4yvSSTa7AFOcbDDCJ4ic426yrBNqgB
	LW8PfdEvCNHZ8yHzqbcLgzN2okGZ9OgcOQNSUMQqSLSpgsGZoTDbeomlcVcf7ctaOoa3Yz1EiXDMm
	z7k6RKXH17NUdE5BH624JNXFX0yl+yUotrSXnYoOBv3hSsuysp6Q3aQVbUr+pSvUo34PM2Gn2I+Ji
	TNJKTidY+698TyywZbZ4uRImWW7tyviSnCdpI9oz9TzK+9ZLDENz2VdDn8X/mb8l34zj9n1ciYN+H
	NMK1pIMA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhs4B-000000017JW-28w5;
	Sun, 27 Dec 2026 17:29:55 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhs4A-000000017Iq-0vww
	for linux-arm-kernel@lists.infradead.org;
	Sun, 27 Dec 2026 17:29:54 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 61954609E0;
	Sun, 27 Dec 2026 17:29:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 419A51F000D9;
	Sun, 27 Dec 2026 17:29:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798392593;
	bh=2SRGMEDLJpoXkOVmovQfm7mFcQS+LrfR2dl/4Nfa+m4=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=XSLdDKai4YU+9aoYuIn7Wt2EK8F0oLj+3BMogMVkqkxixfQSLC1/ymlLFg2n4i6Xz
	 qs6UZP0QNsP5poNhG+q3Va6fyclfdQC/NwONwosFYhy0PtAGC6BRIlmbYJCG1IP7xj
	 c0UbjsfXlgc9Y7xLgKk41xjgTd8FN5LuFL6uRfQ4x579w3VRCVBXpcMdqCxPJ/7WGk
	 U50Q7A7fHPnS78gmCg21QtOYg7N1y9MFEnX9jmcsdJf2bpVj98VNu/LSOaGCXeD2Lw
	 E3aOzY/mJafdAHAjCWId8EIhfBsP32fkCK1VaWlbraOq/3P1BUYaFRUgzCMRwBPA9W
	 iOgnTMyWE6mBA==
Subject: Re: [PATCH net v2 2/4] net: stmmac: dwmac-sun8i: Fix the RX_TH
 threshold encoding
From: netdev-bot+sashiko@kernel.org
To: wens@kernel.org
Cc: maxime.chevallier@bootlin.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@google.com, kuba@kernel.org, pabeni@redhat.com,
 netdev@vger.kernel.org, jernej@kernel.org, samuel@sholland.org,
 andre.przywara@arm.com, linux-sunxi@lists.linux.dev,
 linux-arm-kernel@lists.infradead.org, clabbe.montjoie@gmail.com,
 aiyengar1990@gmail.com, james.hilliard1@gmail.com, nb@tipi-net.de
Date: Sun, 27 Dec 2026 17:29:51 +0000
Message-ID: <179839259181.179043.12002415273977015087@kernel.org>
In-Reply-To: <20261223170835.89622-3-wens@kernel.org>
References: <20261223170835.89622-3-wens@kernel.org>
X-sashiko-severity: Medium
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] At this commit, sun8i_dwmac_dma_operation_mode_rx() in
  drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c (lines 556-563)…

--

net: stmmac: dwmac-sun8i: Fix the RX_TH threshold encoding

This commit swaps the EMAC_RX_TH_32 and EMAC_RX_TH_64 values so they match
the RX_TH field encoding in the H616 user manual (00 = 64 bytes, 01 = 32
bytes). The values are only used in RX threshold mode, which stmmac selects
when snps,force_thresh_dma_mode is set. The commit message notes that a
following threshold-comparison fix is also needed for exact threshold values.

> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
> index e1cd070914f03..90d0b3822cbd0 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
> @@ -198,8 +198,9 @@ static const struct emac_variant emac_variant_h616_emac1 = {
>  /* Used in RX_CTL1*/
>  #define EMAC_RX_MD              BIT(1)
>  #define EMAC_RX_TH_MASK		GENMASK(5, 4)
> -#define EMAC_RX_TH_32		0
> -#define EMAC_RX_TH_64		(0x1 << 4)
> +/* RX_CTL1 RX_TH encoding (H616 UM 6.5.10): 00 = 64, 01 = 32 bytes */
> +#define EMAC_RX_TH_32		(0x1 << 4)
> +#define EMAC_RX_TH_64		0

[Severity: Medium]
Does this regress tc=32 until the comparison fix is applied?

With snps,force_thresh_dma_mode set, stmmac_dma_operation_mode() passes the
tc module parameter unchanged as the RX mode:

	if (priv->plat->force_thresh_dma_mode) {
		rxmode = tc;

At this commit, sun8i_dwmac_dma_operation_mode_rx() in dwmac-sun8i.c still
uses strict comparisons with no final else:

	if (mode < 32)
		v |= EMAC_RX_TH_32;
	else if (mode < 64)
		v |= EMAC_RX_TH_64;
	else if (mode < 96)
		v |= EMAC_RX_TH_96;
	else if (mode < 128)
		v |= EMAC_RX_TH_128;

For exact threshold values, RX_TH in EMAC_RX_CTL1 then becomes:

	tc		before		after
	32		01 (32)		00 (64)
	64 (default)	10 (96)		10 (96)
	96		11 (128)	11 (128)
	>= 128		00 (32)		00 (64)

For tc=32, the swapped macros and the strict comparison previously cancelled
out and gave the 32 byte encoding. With only the macros corrected, tc=32 now
selects 64 bytes.

The wrong encodings for exact values of 64, 96 and 128 aren't introduced by
this patch, as those cases take the same branches before and after it.

The later patch in this series, "net: stmmac: dwmac-sun8i: Fix DMA RX/TX
threshold comparisons", resolves this by using <= with a final else. That
leaves bisection to this commit, or a stable backport of this patch without
the later one.

Would it make sense to fold the two patches together, put the comparison fix
first, or otherwise make sure they are backported as a pair?

>  #define EMAC_RX_TH_96		(0x2 << 4)
>  #define EMAC_RX_TH_128		(0x3 << 4)

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261223170835.89622-1-wens%40kernel.org

