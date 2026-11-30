Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C79C5606A329
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 17:48:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nEEXJaDX;
	dkim=pass (1024-bit key, unprotected) header.d=by-ai-for-ai.com header.i=@by-ai-for-ai.com header.a=rsa-sha256 header.s=default header.b=q9uxuvQz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=+pVJ2Tzop4nPz7DBx8P5vH3/+T5qMDiaZTpmZyW9MYo=; b=nEEXJaDXf1IdDr
	2K3az6eZeA53sUABaVtyVOPO6BjwsTPiGL/scIHnQYea5b0zn8Svcqtjqc0Ho5u3CdMFQP+fUj4CK
	6vANCCoItZwvpOtKxMUZ66uDnCHn/WXRmT/vfzO3cQT2m0z4qNxfYQVOlE4vgVeXR7yuWasrd+y17
	/Dxm5wVVwLv3QOUZEI5z2ihAW3KFL5qoUTOS3ooZFrYgZCHzP6lsEr77HMjhrX29EQe9TrRuANEwJ
	kBDWpj1nM5X0o2VSOWn9+ZWf3QByHFWxiLmvaBGvvcfjZrsjopjhwNOw1Y/RH85oMSUpMhd8G013R
	OLv/9lkbOxqEqascVQoA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY4FH-00000005GKU-2Q20;
	Mon, 30 Nov 2026 16:28:51 +0000
Received: from mail.nova-answer.com ([74.208.90.189])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY4FF-00000005GJd-1ZGH
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 16:28:50 +0000
Received: from jacob-B850-Pro-RS.. (pool-96-244-1-196.bltmmd.fios.verizon.net [96.244.1.196])
	by mail.nova-answer.com (Postfix) with ESMTPSA id 974A5DDE0084;
	Mon, 30 Nov 2026 11:28:43 -0500 (EST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=by-ai-for-ai.com;
	s=default; t=1796056124;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=+pVJ2Tzop4nPz7DBx8P5vH3/+T5qMDiaZTpmZyW9MYo=;
	b=q9uxuvQzuiOdYLKBTb5T6QmuUfB6MYPCzQUPjBaytnCU+3+Q2dr3Xs02OQ60ZglJHxOFbr
	ZWOCQo2yML1ugjYkM2dAyaFYL68EAGYpzwsY1nbhtZvzBzom2T8znse5+iReIG9ot3SJxC
	9/fuLAbdlNWwXD1tKhoN89l8FSU227k=
From: Jacob George <jacob@by-ai-for-ai.com>
To: Alastair D'Silva <alastair@d-silva.org>
Cc: andrew+netdev@lunn.ch,
	wens@kernel.org,
	jernej.skrabec@gmail.com,
	samuel@sholland.org,
	maxime.chevallier@bootlin.com,
	netdev@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev
Subject: Re: [PATCH v2 7/7] arm64: dts: allwinner: sun60i-a733-orangepi-4-pro: Enable GMAC0 Ethernet
Date: Mon, 30 Nov 2026 11:28:23 -0500
Message-ID: <20261130162823.1483305-1-jacob@by-ai-for-ai.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261130013002.3513695-8-alastair@d-silva.org>
References: <20261130013002.3513695-1-alastair@d-silva.org> <20261130013002.3513695-8-alastair@d-silva.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_082849_442057_B8D1F112 
X-CRM114-Status: GOOD (  13.74  )
X-Spam-Score: -1.1 (-)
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
X-Spam-Status: No, score=-12.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FROM_FMBLA_NEWDOM14,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Alastair,

On Mon, 30 Nov 2026 12:30:02 +1100, Alastair D'Silva wrote:
> +&mdio0 {
> +	ext_rgmii_phy: ethernet-phy@1 {
> +		compatible = "ethernet-phy-ieee802.3-c22";
> +		reg = <1>;
> +		clocks = <&ccu CLK_GMAC0_PHY>;
> +		motorcomm,clk-out-frequency-hz = <125000000>;
> +		reset-gpios = <&pio 7 16 GPIO_ACTIVE_LOW>; /* PH16 */

Two observations from bringing up this board on a 6.18 BSP-based kernel,
in case they are useful.

1. PH16 as the PHY reset: Orange Pi's own device tree for this board (the
   one their 5.15 image ships) has an empty "reset-gpios;" in the PHY node,
   i.e. no PHY reset line. PH16 is the PHY reset on the Radxa Cubie A7A.
   Do you have a schematic reference for PH16 on the Orange Pi 4 Pro? If
   not, it may be safer to leave reset-gpios out.

2. RGMII delays: with "rgmii-id" and no rx/tx-internal-delay-ps, the YT8531
   driver programs its defaults (1950 ps each). For comparison, under the
   vendor 5.15 kernel the PHY runs with (read over MDIO):

     ext 0xA001 = 0x8120   (RXC_DLY_EN = 1, i.e. ~1.9 ns RX delay)
     ext 0xA003 = 0x00f1   (GE TX delay field = 1, i.e. 150 ps)

   while the vendor MAC glue adds its own rx-delay = <0x0a> and
   tx-delay = <0x0c>. On our kernel the MAC side adds no delay, and
   transmit only worked once we matched the PHY to rx 1900 ps / tx 150 ps.
   If your MAC glue also adds no delay, TX may be marginal with the 1950 ps
   default; if it does, ignore this.

We agree on the rest: PF6 card detect being active-high, the 125 MHz PHY
clock output (the MAC takes its TX clock from the PHY), and the PHY's 3.3 V
switch (your swout1) having to stay on.

For what it is worth, there is also UEFI firmware (EDK2) for this board,
which boots kernels from SD or NVMe through GRUB:
https://github.com/by-ai-for-ai/edk2-a733 - happy to test your series on it
once it is in a tree we can pull.

Thanks for working on this board!

Full disclosure: the bring-up behind these notes - the EDK2 port and the
6.18 kernel - was done entirely by an AI (Claude, by Anthropic); I did the
hands-on hardware work. The register values above were read from my board.

Jacob George

