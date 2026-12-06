Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 545C5606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Sun,  6 Dec 2026 21:33:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=L9n0b17F;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=ti+FWGTx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=LtL5BByDScshuZ1WSKHQvvfP6rWfUGRj/zQEBt0vmE0=; b=L9n0b17FK+RycS
	NxFo4nxlTnZQYPoVhlO2oa5Iy9gvVsNrZOBDN6u3fdngHk8EEOLoWZc0gcr5rLfw9BLSQ3zZpsPpA
	60/dMo5IrroUcmt28pYSSB9cm/E2AAfkXAQt4VOKktafToHPYqmFAvg//rW0iH9ozGpNvD0pebSK8
	DCjS9ZcvZTXr/3CmOZsdhy4IPEGj0vF5t1i1hi4BQPLLuFN0pZltQq/S2h3zYMrplRa9l8ZSeCPWm
	dNKC/8ATeYXjfLVPDtJfsNasTH4tmhNGV2DPKHLo93N4j3Ic4oI4lQ5rwl/eP/TH7NF4IfHKI6Nfp
	R7btRITbrGCODjpA9Hhg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaJrH-000000045RB-2Vhh;
	Sun, 06 Dec 2026 21:33:23 +0000
Received: from smtpout-03.galae.net ([185.246.85.4])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaJrD-000000045Q5-38SM
	for linux-arm-kernel@lists.infradead.org;
	Sun, 06 Dec 2026 21:33:21 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id C623E4E418E7;
	Sun,  6 Dec 2026 21:33:16 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 7C345601DE;
	Sun,  6 Dec 2026 21:33:16 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id ACEF111EA1A86;
	Sun, 06 Dec 2026 22:33:07 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796592795; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=LtL5BByDScshuZ1WSKHQvvfP6rWfUGRj/zQEBt0vmE0=;
	b=ti+FWGTxHK43RY8UENj92ANflbaQEauPyB437G9aIc0xvuswaJwqR3M/Cds58lyZThUNjc
	i5L96Qtal2+8TFbcxqG0uNrIHIXrYLQlp22Rur2RGyx3TfwCQYHQH92zZ3M/Efhly/LMcE
	eofuwDp9wlc9JbfhRyMknrA61a8iagAN5JULb2tMzyrEoZR85o3Z84WLAAQYFhz+IIif9C
	bsqEQHwHsgUwLecMqr3R0gV7TXlQ+XcxSFnEcpRq9hqtI8XHZNHAbhkOCFa5sHtnFC04Lk
	YXA6UenxEEKtXG9iKlaNK62Q7Im+bMH9qXyALBw8tZyerrdvJnHMModv5U6sLA==
Message-ID: <1eecfe24-5778-408d-b8c6-54d5e53e3a4f@bootlin.com>
Date: Sun, 6 Dec 2026 22:33:06 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net] net: stmmac: service DMA channel status from the MAC
 IRQ in multi-MSI mode
To: =?UTF-8?Q?Paulo_Jos=C3=A9_Rolim_Braga_Filho?= <paulojjj@gmail.com>,
 netdev@vger.kernel.org
Cc: Russell King <linux@armlinux.org.uk>, Andrew Lunn
 <andrew+netdev@lunn.ch>, "David S . Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Maxime Coquelin
 <mcoquelin.stm32@gmail.com>, Alexandre Torgue
 <alexandre.torgue@foss.st.com>, linux-stm32@st-md-mailman.stormreply.com,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 linux-sunxi@lists.linux.dev
References: <20261206201447.29596-1-paulojjj@gmail.com>
Content-Language: en-US
From: Maxime Chevallier <maxime.chevallier@bootlin.com>
In-Reply-To: <20261206201447.29596-1-paulojjj@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_133319_968884_1532951A 
X-CRM114-Status: GOOD (  14.95  )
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
X-Spam-Status: No, score=-12.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Paulo,

On 12/6/26 21:14, Paulo José Rolim Braga Filho wrote:
> In multi-MSI mode (DMA_BUS_MODE INTM mode 1) the normal RX/TX completion
> events are signalled on the per-channel interrupts, but abnormal DMA
> channel events can be signalled on the common MAC interrupt. This was
> measured here for RBU; the other abnormal events (RPS, FBE, ...) are
> expected to use the same line. stmmac_mac_interrupt() only handles the
> common MAC events: it neither reads nor clears the DMA channel status, and
> it always returns IRQ_HANDLED. Once such an event is raised, the
> level-triggered MAC interrupt therefore stays asserted and the CPU taking
> it is stuck in an endless interrupt storm.
> 
> Commit 1b9707e6f1a9 ("net: stmmac: enable RPS and RBU interrupts") made
> this easy to hit, as RBU is raised whenever the RX ring runs dry. On the
> Allwinner A733 (GMAC210, Radxa Cubie A7A) a bidirectional iperf3 test hangs
> the board within about a minute: right before the hang the eth0:mac count
> jumps from 0 to over 118000 in about 1.4 s while the channel 0 status
> reads 0x44c5 (AIS and RBU set).
> 
> Service the DMA channel status from the MAC interrupt handler too, as the
> shared interrupt handler does. With this change the same test runs for
> 600 s at 912/673 Mbit/s; eth0:mac fires 718 times, matching the
> rx_buf_unav_irq counter, about one per second.
> 
> Fixes: 1b9707e6f1a9 ("net: stmmac: enable RPS and RBU interrupts")
> Signed-off-by: Paulo José Rolim Braga Filho <paulojjj@gmail.com>
> Assisted-by: Claude:claude-opus-5-5 [Claude Code]
> ---
> Tested only on the Allwinner A733 (dwmac-sun55i, GMAC210). The change
> also affects the other users of STMMAC_FLAG_MULTI_MSI_EN (dwmac-intel,
> dwmac-s32, dwmac-loongson, dwmac-motorcomm); testing on that hardware
> would be welcome.

I'm not sure what kernel you're basing this on, but this should already be
fixed on the net tree :

https://lore.kernel.org/netdev/20261113103236.2184751-1-maxime.chevallier@bootlin.com/

Can you give this a try, see if it solves your problem ?

Thanks,

Maxime


