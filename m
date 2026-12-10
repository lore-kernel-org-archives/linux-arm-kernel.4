Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9B67606A335
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 08:41:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JHtbZcVO;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hEa1aET2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Content-Type:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=T/gBJicA1l4VPGDYngDBWyrbnfzNw+t03FEd16MPCv8=; b=JHtbZcVOHa4fZc3vJ4UKDaMa4E
	GObanLwaifNgzYdfWpWA9QZmwYjlvqpnaVXcWdqaaxGDH6MIhlLM5q/WwEFM/3WWxUzhRQqgtQOoI
	Y2I3crpVPejzwGkAwxYh5b9uMdJJvDZ0hwnGBlqBcJxtmKkKtVp8n8WWX7OxljHJYvPvryYXSzVbZ
	9QgPv1zF4sVUyI9tFQDg9aUxuHEM6NO7cTIERi2p/VpWC/yQutKSI8b+K7Q9JW2VIx4LAFuFd/y97
	YcuXUEoPOZhhZBBceWZhXnazDvaEGoflXNphJnAGjtoXlT80T2M/d0WR9GffjWoq3n9D0cUtdn8Fg
	ZnzbAgBg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbZiV-0000000ECJP-1hjO;
	Thu, 10 Dec 2026 08:41:31 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbZiT-0000000ECIL-1dc5
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 08:41:29 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D20624049D
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 08:41:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B686C1F00A12
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 08:41:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796892088;
	bh=T/gBJicA1l4VPGDYngDBWyrbnfzNw+t03FEd16MPCv8=;
	h=References:In-Reply-To:Reply-To:From:Date:Subject:To:Cc;
	b=hEa1aET2iRgpIcMyEGWJULWnblJy7/9VkVrcbe8pbenFEZ5bMgOBpdDf597FQBuoH
	 mBU5PBgfIT4CuSjh3VXYJ3oxE0BIIErSHLALbnYHJYnQ6fZSWn/GhXDUDjMmJnKABn
	 0ps4ciMYPWSf4La6vdByv+1e5X5hbXbzHfsgX51ETFI1KydhBHyu59X468/7VQoDzd
	 7jPiIut4urzJ/XJ2AXsYemzGOlYb3BR+LDrOQkEJDUCB0enkWeFGEAf40K6tQ1h1rd
	 Hsf2EBtXTyDfV2yeViPW8BxtVZQQiMm2zjZC/+XMvGDuVY0XMRmlaxQG7g2rrI2n2H
	 A8J0RWesg4c7g==
Received: by mail-lj1-f172.google.com with SMTP id 38308e7fff4ca-3afdc36f3abso16021401fa.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 00:41:28 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErG9Y7qlX3s1J9WXFZhiR+eFcWpilaJz/V6D1AK357hj5QpxhtKQDlDPrxYiIZj+k1TSRkvMr/5x5WW2T3GzNity@lists.infradead.org
X-Gm-Message-State: AB4q+uErEMBDdOzSQye20d17oAO6pBvcBBvvk6wl7zrp4nwNyP1xKkFg
	KW+l4odcB3yYi2m8W+xHucQsjPZVE+e9fG1ouyLQVIB9jvRj7q+wUwyqPxNa1TRP5Fb9QDlKvdZ
	2mOW5vjpq2q0FVFRF+poB0hhP5owIwQY=
X-Received: by 2002:a05:651c:a335:b0:3ae:7d51:5e5a with SMTP id
 38308e7fff4ca-3b044a68a4fmr12668891fa.26.1796892087207; Thu, 10 Dec 2026
 00:41:27 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261208145335.2357050-1-wens@kernel.org> <20261208145335.2357050-3-wens@kernel.org>
In-Reply-To: <20261208145335.2357050-3-wens@kernel.org>
From: Chen-Yu Tsai <wens@kernel.org>
Date: Thu, 10 Dec 2026 16:41:13 +0800
X-Gmail-Original-Message-ID: <CAGb2v67tASari=OzbmHpYXKZX3nPFCEhmatVE4qvgSC80i8yew@mail.gmail.com>
X-Gm-Features: Aa3M54pF5LnfspNoQYzdNYfkVAb2vsimwXsbnxnb3UFfjFEpXvp6UiV04ofigdA
Message-ID: <CAGb2v67tASari=OzbmHpYXKZX3nPFCEhmatVE4qvgSC80i8yew@mail.gmail.com>
Subject: Re: [PATCH net 2/2] net: stmmac: align BUF_SIZE_8KiB to 16 bytes
 within 13-bit descriptor field
To: Maxime Chevallier <maxime.chevallier@bootlin.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@google.com>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	Arun Iyengar <aiyengar1990@gmail.com>, James Hilliard <james.hilliard1@gmail.com>, 
	Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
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
Reply-To: wens@kernel.org
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 8, 2026 at 10:53=E2=80=AFPM Chen-Yu Tsai <wens@kernel.org> wrot=
e:
>
> Commit 8137b6ef0ce4 ("net: stmmac: Fix RX packet size > 8191") changed
> BUF_SIZE_8KiB from 8192 to 8188 so it fits in the 13-bit enhanced RX
> descriptor RBS1/RBS2 field (ERDES1_BUFFER1_SIZE_MASK) and is a multiple
> of 4 bytes.
>
> However, DesignWare MAC DMA engines require RX buffer sizes to be a
> multiple of the DMA bus width (4, 8, or 16 bytes for 32-, 64-, or
> 128-bit buses) [1]. Because BUF_SIZE_8KiB is used as the RX buffer size
> across DMA descriptors and registers, 8188 (0x1ffc) is only 4-byte
> aligned and violates the alignment requirement on 64- and 128-bit buses
> (where hardware ignores the lower bits).
>
> Align BUF_SIZE_8KiB to 8176 (8192 - 16), matching the 16-byte alignment
> of BUF_SIZE_16KiB (16368) and BUF_SIZE_2KiB (2032).
>
> This patch and commit message were drafted with Antigravity (AI coding
> assistant) under the author's direction and review, and compile-tested
> with W=3D1 C=3D1 on arm and arm64 (not hardware-tested). I don't have
> hardware that supports enhanced descriptors.
>
> [1] STMicroelectronics STM32F4 Reference Manual (RM0090 Rev 22),
>     section 33.6.8 (RDES1 RBS1/RBS2);
>     Intel Arria 10 Hard Processor System Technical Reference Manual
>     (683711, 2023.07.23), section 18.5.3.2.2, Table 192
>
> Fixes: 8137b6ef0ce4 ("net: stmmac: Fix RX packet size > 8191")
> Signed-off-by: Chen-Yu Tsai <wens@kernel.org>

I got my other boards back up and running, and this patch has been tested
on

- Allwinner T527 (DWMAC4/5):
  verified DMA_CH0_RX_CONTROL =3D 0x00083FE1 (RBSZ =3D 8176) at MTU 6000.

- Rockchip RK3566 / RK3568 (DWMAC4/5): verified RBSZ =3D 8176 at MTU 6000.

> ---
>  drivers/net/ethernet/stmicro/stmmac/common.h | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/drivers/net/ethernet/stmicro/stmmac/common.h b/drivers/net/e=
thernet/stmicro/stmmac/common.h
> index 947eac0170aa..fe47760058d7 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/common.h
> +++ b/drivers/net/ethernet/stmicro/stmmac/common.h
> @@ -533,7 +533,7 @@ struct dma_features {
>
>  /* RX Buffer size must be multiple of 4/8/16 bytes */
>  #define BUF_SIZE_16KiB 16368
> -#define BUF_SIZE_8KiB 8188
> +#define BUF_SIZE_8KiB 8176
>  #define BUF_SIZE_4KiB 4096
>  #define BUF_SIZE_2KiB 2032
>
> --
> 2.53.0
>

