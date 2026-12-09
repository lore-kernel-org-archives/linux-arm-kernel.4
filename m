Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 269D9606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 12:10:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HXf0wNfm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=G8piKgV5ukhOGN0eLt0USsXk59V04JIKCsTplvwmc0w=; b=HXf0wNfmPrKESkVDzRtTVvixC2
	J9EAo6G9zgG3Z/KfsHvCONUYezwSV+PklCRstcJHdlNmbVt34mFeNoMG6F8gUpRNxd1iURN0ZmFF0
	Rh9Jt2PxEBqz7IQDKxWBuGFqTMJLokfbxrnJruJQyszTAipMF4+8yp7cILlKnhOP43nvkWMs29EOm
	kIa/gZkKoD/1rZek+bh3lj3K2GomJ8njjTWowBEI+fLIRj/R+kZ4piUkCwqvfbO1xQA5VLjCmmsTD
	9ScfQKqvIAWjiqH9qW0yULL/ZrsNqAgwBzxqJm7BnF4dlruotFEDDHUW7jqyzs7R2ejT/VGlUKJoz
	LRQB1DTA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbGUd-0000000Bwrh-0sKP;
	Wed, 09 Dec 2026 12:09:55 +0000
Received: from pidgin.makrotopia.org ([2a07:2ec0:3002::65])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbGTK-0000000Bwnn-3Yq1
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 12:09:50 +0000
Received: from local
	by pidgin.makrotopia.org with esmtpsa (TLS1.3:TLS_AES_256_GCM_SHA384:256:X25519MLKEM768)
	 (Exim 4.100.1)
	(envelope-from <daniel@makrotopia.org>)
	id 1xbEsB-000000000rJ-3f1v;
	Wed, 09 Dec 2026 12:08:24 +0000
Date: Wed, 9 Dec 2026 12:08:20 +0000
From: Daniel Golle <daniel@makrotopia.org>
To: Alastair D'Silva <alastair@d-silva.org>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Maxime Chevallier <maxime.chevallier@bootlin.com>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Richard Cochran <richardcochran@gmail.com>,
	Maxime Ripard <mripard@kernel.org>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Jacob George <jacob@by-ai-for-ai.com>, netdev@vger.kernel.org,
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-stm32@st-md-mailman.stormreply.com
Subject: Re: [PATCH v2 7/7] arm64: dts: allwinner:
 sun60i-a733-orangepi-4-pro: Enable GMAC0 Ethernet
Message-ID: <axlEtGBOtGYII6u4@makrotopia.org>
References: <20261130013002.3513695-1-alastair@d-silva.org>
 <20261130013002.3513695-8-alastair@d-silva.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261130013002.3513695-8-alastair@d-silva.org>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_040841_449059_A699F202 
X-CRM114-Status: GOOD (  11.03  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-4.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Alastair,

On Mon, Nov 30, 2026 at 12:30:02PM +1100, Alastair D'Silva wrote:
> The Orange Pi 4 Pro connects A733 GMAC0 to a Motorcomm YT8531 Gigabit
> PHY over RGMII without PCB trace delays, relies on the PHY 125 MHz
> CLK_OUT for external GMII TX clocking (allwinner,rgmii-clk-ext), and
[...]
> +	phy-mode = "rgmii-id";
> +	phy-handle = <&ext_rgmii_phy>;
> +	phy-supply = <&reg_swout1>;
> +	allwinner,rgmii-clk-ext;

On my Orange Pi 4 Pro (V1.3.2), measured with iperf3 at 1000 Mbit/s
full duplex:

- EXT_GMII transmits nothing, with your v2 arrangement (rgmii-id, RX
  clock inversion, PHY TX delay, no MAC delays) as well as with the v1
  delays (rgmii, MAC delays 2160 ps TX and 3780 ps RX). The MAC counts
  the frames as sent, none reaches the link partner; receive works.
- INT_GMII with the v1 delays loses about 2 % of the transmitted frames
  at any rate, so TCP transmit falls to 69 Mbit/s.
- INT_GMII with your v2 arrangement works: TCP 900 Mbit/s transmit with
  2 retransmits in 60 s and 632 Mbit/s receive, UDP transmit without
  loss up to the 291 Mbit/s the board reaches, and 26 receive CRC errors
  in 8.4 million frames. Bidirectional, transmit drops to 152 Mbit/s
  against 927 Mbit/s receive, which I have not looked into yet.

So the v2 delays are right for this board, but its transmit clock has to
be the internal one, and the DT should not set allwinner,rgmii-clk-ext.
On which board revision, and with which delays, did INT_GMII stall for
you? If it was with the v1 delays, that is the 2 % loss above.

For transparency: an LLM coding assistant was used to analyse the board
runs and to draft this mail. The results come from runs on the board.

Thanks,
Daniel

