Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4E66606A323
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 23:40:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wz+PoLV9;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mnpuHrv0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Message-ID:Date
	:Cc:To:From:Subject:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=LB/X3FncCW3k+0BpJr4Dcu2En6HdoJTHniMRoJXeZO0=; b=wz+PoLV9KPmw+C1ixvrbQM1xjQ
	Pt83wGeHwj/v0BdAJ2ydPpw9ws9RnAYj6/6sG/UiBEyu7ZMHa2K4ZPP+pPFBqQ3KhPx6hyljPzc+Q
	6R3K8D2lMi+T0xMEPl5RYsEp6JeApoYAFD6Udi80iDn7Wm7lJ5XwIg8dbQUW32BLSagjXuYh1LWj/
	NaIMjAIAvwgN+EwWZEl2kzvsMC59+BJUE8B7gaVAWd8UUVr54djkRH7RtXdnc8eNZRv6Ecy2IMW8r
	Ec+pHYvYSkOGV/9X12wdz+HgACgBPzPBlDMrm90aDxXdTlizl65pWkb4p0gtfHbF9gO4DMq0fMgjj
	CjysYonQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeL4l-00000000kyC-0P17;
	Thu, 17 Dec 2026 23:39:55 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeL4j-00000000kxz-3rrt
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 23:39:54 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 30E7642B87;
	Thu, 17 Dec 2026 23:39:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 304821F000D9;
	Thu, 17 Dec 2026 23:39:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797550793;
	bh=LB/X3FncCW3k+0BpJr4Dcu2En6HdoJTHniMRoJXeZO0=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=mnpuHrv0l4xlZsq9YVYj7sgXvLW7kjDjNehTfJLLnyhb+2oSHX5UifpCbvMPGYyMp
	 JRIkMOyFZu6NkfIB3rZE86cmoxSehg0zG0omCzYq/d0RfsFL7yUurh0npb9PKj54L4
	 1fT6Il8AqOFwv/PsaShITpnSDWweu0+LjCEnB3xXkA6VOy54MKLOJLFXjtznEq7Pg4
	 1b6HEMwhTv41iudAiwxsu0vBoE8Noq7FbILCq+1EiYzDin+GodnJhCkHvjg1PWzsKT
	 5A1+YcZtCmMnCQ955pS6eyfnttxTSLmi+ONLi6JPsZOIEGfawHq5L9VonGcnSm9UbL
	 YiVDe/iRH9m4w==
Subject: Re: [PATCH net 2/6] net: stmmac: dwmac-sun8i: Fix the RX_TH threshold
 encoding
From: netdev-bot+sashiko@kernel.org
To: wens@kernel.org
Cc: maxime.chevallier@bootlin.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@google.com, kuba@kernel.org, pabeni@redhat.com,
 netdev@vger.kernel.org, jernej@kernel.org, samuel@sholland.org,
 linux-sunxi@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
 clabbe.montjoie@gmail.com, aiyengar1990@gmail.com, james.hilliard1@gmail.com,
 nb@tipi-net.de
Date: Thu, 17 Dec 2026 23:39:51 +0000
Message-ID: <179755079167.3147.3908895943200658108@kernel.org>
In-Reply-To: <20261214173815.1457826-3-wens@kernel.org>
References: <20261214173815.1457826-3-wens@kernel.org>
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] In sun8i_dwmac_dma_operation_mode_rx()
  (drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c), this patch swaps…

--

net: stmmac: dwmac-sun8i: Fix the RX_TH threshold encoding

This commit swaps the EMAC_RX_TH_32 and EMAC_RX_TH_64 encodings in
dwmac-sun8i to match the H616 user manual, where RX_TH 00 means 64 bytes
and 01 means 32 bytes. The values only matter in RX threshold DMA mode,
which needs snps,force_thresh_dma_mode.

> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c
> index 2ece7ba9dd73b..acb7be45255d0 100644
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

[Severity: Low]
The encoding looks correct now. Does this commit on its own make the
programmed threshold worse for some tc values, though?

The only user of these macros is sun8i_dwmac_dma_operation_mode_rx(), and
this patch does not change its comparison ladder:

drivers/net/ethernet/stmicro/stmmac/dwmac-sun8i.c:sun8i_dwmac_dma_operation_mode_rx() {
    ...
		if (mode < 32)
			v |= EMAC_RX_TH_32;
		else if (mode < 64)
			v |= EMAC_RX_TH_64;
		else if (mode < 96)
			v |= EMAC_RX_TH_96;
		else if (mode < 128)
			v |= EMAC_RX_TH_128;
    ...
}

When force_thresh_dma_mode is set, stmmac_dma_operation_mode() passes
rxmode = tc (TC_DEFAULT is 64). At this commit, the RX_TH values work out
as follows:

  tc < 32          -> 0x10 (32 bytes)
  32 <= tc < 64    -> 0x00 (64 bytes)
  64 <= tc < 96    -> 0x20 (96 bytes)
  96 <= tc < 128   -> 0x30 (128 bytes)
  tc >= 128        -> 0x00 (64 bytes)

That means tc = 32/64/96/128 program 64/96/128/64 bytes.

Before this patch, tc in [32, 63] got 32 bytes, because the swapped encoding
cancelled out the off-by-one in the ladder. This patch fixes the tc < 32
case, but the [32, 63] range goes from accidentally correct to wrong.

The next patch in the series, "net: stmmac: dwmac-sun8i: Fix DMA RX/TX
threshold comparisons", changes the ladder to <= with a final else. After
that change, tc = 32/64/96/128 map to 0x10/0x00/0x20/0x30. That patch also
carries the same Fixes: 9f93ac8d4085 tag, so only the bisect state between
the two patches is affected.

Should the commit message say that the comparison fix is needed for correct
behaviour? Right now that is only mentioned in the notes below the "---"
line. Would folding the two changes together, or ordering the ladder fix
first, avoid the intermediate state?

>  #define EMAC_RX_TH_96		(0x2 << 4)
>  #define EMAC_RX_TH_128		(0x3 << 4)
>  #define EMAC_RX_DMA_EN  BIT(30)

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261214173815.1457826-1-wens%40kernel.org

