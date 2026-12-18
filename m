Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67865606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 01:46:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KS2O5X9Z;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V/wc7ax8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:To:
	From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ykKoaQRtd4SkNuiAYHjblkhXolflvpKrrCaCE28LMrQ=; b=KS2O5X9Z1xxFEn
	fTDQ2rqviD4nxgtdWEWIfAO7iFYZpbqwPUPXAb4GOX26bS1zmhyx96GCaxaq7TiigvXGDu84Pn4ID
	KxsmajsJyglsY12cMvgbcYPh4eiYkm6TH9TEh2SYSdfoLz4MkwZORUHzQgfYfctBB55OD4bhvjSTG
	i6XZSH0Pn8NYxCFvbFO2DJXqkR0/P0WSokVVDvE3A/19Pek6ppGgUFjgCU/AfZsZxUm1PWi00RGS1
	W5xShB4E1K7DePkXvqJxw2DDRjtocctlVv9SoCPSKqDcC2P/kyyVo+UAtGpxn8KjEk/3ToRAKM6xE
	ojuz5GodF5czNEAW7AQw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeN3F-00000000y1i-2jcZ;
	Fri, 18 Dec 2026 01:46:29 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeN3E-00000000y1c-2Q4k
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 01:46:28 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id F335E42368;
	Fri, 18 Dec 2026 01:46:27 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1D2151F000D9;
	Fri, 18 Dec 2026 01:46:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797558387;
	bh=ykKoaQRtd4SkNuiAYHjblkhXolflvpKrrCaCE28LMrQ=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=V/wc7ax8QEG5SIfG2xJizDV06c6aRKbagNlHYyp4fAyo60NbyzImyRy8XcmENVML+
	 X/UW9uWSi7RhECbahxf67ZnsTrHyx34psCv4//RBcw+2b2zuGjQXOww1rLWl3/v+Y9
	 7pjtMHf7aWm+oJZXSq7lrn0vrexAN/g5R70J0vu+06dCFIXb6bz7XeT6pcqkPQVKQ0
	 GhEcdiwB6BkA1xh6qzKLYh8VLQw1fGrmeKhJTYA/iHXNPw65NY+4U9g/KYSlfIpixA
	 nvse8/dmS0IX672fJAwvzunWrGYT4das3VjyUQKZdcpe3ISsl4BJv2cU1XmXxdqu8W
	 GuEgC0wMe+s5A==
Date: Thu, 17 Dec 2026 17:46:26 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Sagar Cheluvegowda <sagar.cheluvegowda@oss.qualcomm.com>
Cc: maxime.chevallier@bootlin.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, pabeni@redhat.com,
 mcoquelin.stm32@gmail.com, alexandre.torgue@foss.st.com,
 Jose.Abreu@synopsys.com, netdev@vger.kernel.org,
 linux-stm32@st-md-mailman.stormreply.com,
 linux-arm-kernel@lists.infradead.org, linux-arm-msm@vger.kernel.org,
 linux-kernel@vger.kernel.org, lorenzo.bianconi@oss.qualcomm.com,
 hongmei.xu@oss.qualcomm.com, abhishek.chauhan@oss.qualcomm.com,
 sarosh.hasan@oss.qualcomm.com
Subject: Re: [PATCH net] net: stmmac: xgmac: fix RX split header length on
 multi-descriptor frames
Message-ID: <20261217174626.7d973dc3@kernel.org>
In-Reply-To: <20261125192531.1940982-1-sagar.cheluvegowda@oss.qualcomm.com>
References: <20261125192531.1940982-1-sagar.cheluvegowda@oss.qualcomm.com>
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
X-Spam-Status: No, score=-7.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 25 Nov 2026 11:25:31 -0800 Sagar Cheluvegowda wrote:
> dwxgmac2_get_rx_header_len() only reads the split header length (HL)
> from RDES2 when RDES3.L34T is non-zero. L34T, like all RDES3 status
> fields other than bits [31:28], is only valid on the last descriptor
> (LD set). HL, on the other hand, is only valid on the first descriptor
> (FD set), and the databook's "Header Length Availability in RDES2"
> table states that HL is available in RDES2[9:0] when FD=1 and LD=0,
> without any dependency on L34T.
> 
> A frame spans multiple descriptors when it is larger than the RX buffer
> size. This can happen at any MTU, as XGMAC_CORE_INIT_RX sets GPSLCE and
> WD with GPSL = XGMAC_JUMBO_LEN (16368), so the MAC accepts frames up to
> 16368 bytes while dma_buf_sz is only 1536 at an MTU of 1500.
> 
> For such a frame, the first descriptor has FD set and LD clear, and
> L34T is not valid there. When it reads as zero, hlen stays 0 and
> stmmac_rx_buf1_len() falls through to the rx_not_ls path, which counts
> buffer 1 as a full dma_buf_sz although it only holds the split header.
> The frame length accounting is then wrong and the skb is built with
> the wrong data.
> 
> Read HL whenever the first descriptor is not also the last one, and
> keep the L34T check for single-descriptor frames. Also return early
> when FD is not set, as HL is not defined there. The caller already
> ignores the header length for non-first descriptors, so this part
> does not change the current behaviour.

Applied, thanks!

