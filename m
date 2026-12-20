Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A55F1606A334
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 01:20:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=siVD84Xg;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iUpONN2f
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:To:
	From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=CIWIhD/CrH8mzoYd+15eG/QxJLBaqCl9zu3SjUuzcVY=; b=siVD84XgTH0Ife
	3Gfi/WZs0DSs9JsBRWNmBVSNq2kko8ZYzUUXhDtufXIjVlbSNe/a3/5eAt0YrcXgjHUHdbbd3pLiA
	rXGFOcy6UofM8f7DWGKY9JOP7/nABWScoz0M7aooKbsr1+V4+PT/HgjjN+eCtr0HUscd0ftu2Gpye
	cVx0EHKF+1MK71LWnWQ1pGeOaPlThFC+IPREbIS7vAsk/P6+aReZGqt6/RgKucxFGOXXCVvoRVIbP
	yf0ZiDogsKJtb3Uii5zE/d3V5cshhe8xTOYse99CpoFB50m39py61D0MM5z7QoDO8Tes//tuIBih7
	35L+rGkRjjGjJ+J5e07g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xf5bW-00000005X57-1v3s;
	Sun, 20 Dec 2026 01:20:50 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xf5bV-00000005X4y-21tj
	for linux-arm-kernel@lists.infradead.org;
	Sun, 20 Dec 2026 01:20:49 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 3DEEC43EF1;
	Sun, 20 Dec 2026 01:20:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 825D61F000DC;
	Sun, 20 Dec 2026 01:20:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797729649;
	bh=CIWIhD/CrH8mzoYd+15eG/QxJLBaqCl9zu3SjUuzcVY=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=iUpONN2fgr26NVzV0ZFEkN6vnCptpP8YzLZ+BVwxxxMSk5lqptuCKWsC3QdTITxGA
	 00YMkhuPL2iXG64oM3uTuBhwxXzaocZ0qoh1BIPAHqa9oFqKsiQRw2bFVuoRIypH5m
	 nzRJquGO3a9QziZnE4jRnK7JX6Pd877tJWfm9M6nTs4Wxmn0KwSU83Oubf+qIUtcqV
	 WtRF0QZWSmaWBR6w4+pFCZj5dYZSC6QMHsf1Os/yQmPEidVCvMLSwd6P7xSMjckrkj
	 1Dhwmd4yLUNMGTQgW9a6JARrb/AwrT74jxSoNHbIi0TNQjHmYcdGQt0CBba1zQNx/r
	 Wl4Nfv8ueH9iA==
Date: Sat, 19 Dec 2026 17:20:47 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: James Hilliard <james.hilliard1@gmail.com>
Cc: netdev@vger.kernel.org, Maxime Chevallier
 <maxime.chevallier@bootlin.com>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet
 <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Maxime Coquelin
 <mcoquelin.stm32@gmail.com>, Alexandre Torgue
 <alexandre.torgue@foss.st.com>, Chen-Yu Tsai <wens@kernel.org>, Jernej
 Skrabec <jernej.skrabec@gmail.com>, Samuel Holland <samuel@sholland.org>,
 LABBE Corentin <clabbe.montjoie@gmail.com>, Willem de Bruijn
 <willemb@google.com>, Nicolai Buchwitz <nbb@tipi-net.de>, Ong Boon Leong
 <boon.leong.ong@intel.com>, Sam Edwards <cfsworks@gmail.com>, Oleksij
 Rempel <o.rempel@pengutronix.de>, linux-arm-kernel@lists.infradead.org,
 linux-sunxi@lists.linux.dev, stable+noautosel@kernel.org
Subject: Re: [PATCH net-next v6 2/7] net: stmmac: dwmac-sun8i: deliver RX
 checksum errors to the stack
Message-ID: <20261219172047.118f9377@kernel.org>
In-Reply-To: <20261215-submit-sun8i-rxall-v1-v6-2-784f50f01fcb@gmail.com>
References: <20261215-submit-sun8i-rxall-v1-v6-0-784f50f01fcb@gmail.com>
	<20261215-submit-sun8i-rxall-v1-v6-2-784f50f01fcb@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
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
X-Spam-Status: No, score=-7.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 15 Dec 2026 12:04:30 -0700 James Hilliard wrote:
>  struct mac_device_info {
>  	const struct stmmac_ops *mac;
>  	const struct stmmac_desc_ops *desc;
> +	/* Defaults to the descriptor format's decoder unless the MAC overrides it. */
> +	int (*rx_status)(struct stmmac_extra_stats *x, struct dma_desc *p);
>  	const struct stmmac_dma_ops *dma;
>  	const struct stmmac_mode_ops *mode;
>  	const struct stmmac_hwtimestamp *ptp;

Could you double check this is the right place to stick a callback in?
I noticed there's no existing callback here but when trying to
investigate if there's a more usual place i realized series no longer
applies..

