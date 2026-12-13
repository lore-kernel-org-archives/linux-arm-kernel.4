Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C0D7606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 01:31:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=X/jFdngP;
	dkim=pass (2048-bit key) header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=dItjRQcI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=1TNtJsxe3YKwjVvd/ZNNOnZTBaZe7gacr+iC+USSCps=; b=X/jFdngPQf5LFR
	b69Na76vX5TVjN07SzgNQdMNkrY6O7B8n+qqChl/6aKB9J/FAkddzePj81CZW3/K68cYckp68xJXB
	vgepfSv0vu5T69wN1UkM7KBTgItTynDzF2nwBBW69650kyk6mcr64bD40fTy0R9olSYnQR8kOiI5N
	ivKmIVYWXg3UUVels0BhEmExWiRDN7rjbVqOfQVdan3+96OCUsKY7qTsOWUP8pbeb7xFiMFv7RJRg
	1cMq2Mq3ZUwWiIXGiCckhw0s9TXGOtogOEcsaIXiTumZSuJBsC9zVZZ4MOdraL08Mw0aW+/yB7GVM
	q4vcy9kee+R55N1JucEQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcYQi-00000003q6Q-0Z33;
	Sun, 13 Dec 2026 01:31:12 +0000
Received: from watt.d-silva.org ([119.15.109.137] helo=www.nmnhosting.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcYQf-00000003q4N-0Bmi;
	Sun, 13 Dec 2026 01:31:10 +0000
Received: from Hawking.lan (hawking.lan [10.0.1.4])
	by www.nmnhosting.com (Postfix) with ESMTP id 9A7F04036F;
	Sun, 13 Dec 2026 12:30:58 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=d-silva.org; s=2025a;
	t=1797125458;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=1TNtJsxe3YKwjVvd/ZNNOnZTBaZe7gacr+iC+USSCps=;
	b=dItjRQcIRVG1wmgXpROz7OVUyA8XM082mShOMi0HHNwkjVP3hIrvF0l+ifCo3P0fjRXrMJ
	KPj1PHCHwGT7iA7vNEfFH1KLIBDXbJZ/n+rnBYz8pGlmUNOD1lbJMPe4t2qvwHVwmda/W5
	428AgfaONDeok2DeZ6TtuSrH2TZ4ldBYn44KX5vA65AdFt4zOsoN57EFLVClXPp8+zOSuF
	E7G/m+7LG0Je7yC/Oe/CLgi1ROH0klj2vfS9Z2xNvYQCNdq+JjL7dCuF3EvoPAYb0bN24G
	Tk4unVw60/QhnRBDnEztjyeokl6Z/W9jbHXZty3PJQhk37bLHI2oBBTinyj8Ig==
From: Alastair D'Silva <alastair@d-silva.org>
To: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>,
	Vinod Koul <vkoul@kernel.org>
Cc: Alastair D'Silva <alastair@d-silva.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Maxime Ripard <mripard@kernel.org>,
	devicetree@vger.kernel.org,
	linux-phy@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 0/3] phy: sun4i-usb: A733 USB PHY binding and OTG bus clock
Date: Sun, 13 Dec 2026 12:30:58 +1100
Message-ID: <20261213013058.3204404-1-alastair@d-silva.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261210112557.36960-1-vinicius.eduardo.pedrosa@gmail.com>
References: <20261210112557.36960-1-vinicius.eduardo.pedrosa@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_173109_550028_16C7DF23 
X-CRM114-Status: GOOD (  14.22  )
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
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 10 Dec 2026 08:25:54 -0300, Vinicius Pedrosa wrote:
> The A733 PHY0 control registers are behind CLK_BUS_OTG. Alastair
> confirmed that accesses to those registers require the gate to be
> enabled. Following Rob's review [1], patch 1 requires a third "bus"
> clock for the A733 compatible. Patch 3 enables that clock for PHY0
> from phy_init to phy_exit.
>
> In v3 the A733 compatible kept the D1 fallback. Krzysztof asked [3]
> whether the device works correctly when bound by the D1 compatible. It
> doesn't reliably: the A733 shares the D1 register layout, but I saw
> intermittent USB1 enumeration failures with the D1 reset/SIDDQ order,
> and PHY0 needs the OTG bus gate to reach its control registers. v4
> drops the fallback. Patches 2 and 3 are unchanged from v3.
>
> I tested USB1 on a Cubie A7Z using two lab kernel configurations,
> alternating six warm boots of each. The previous configuration was
> the stable lab kernel, which uses the D1 PHY setup with a local SIDDQ
> fix and local PHY tuning. It is not the v2 series as posted, so it
> isn't evidence about the unmodified D1 code. The new one used the A733
> configuration with the v3 driver changes, adapted to the lab kernel.
> The onboard AIC8800 enumerated at 480 Mbps in all 12 boots, and
> bus-otg remained disabled. No cold boots were performed.

Hi Vinicius,

I tested this v4 series on an Xunlong OrangePi 4 Pro (USB1 host, no
clk_ignore_unused, standalone "allwinner,sun60i-a733-usb-phy" with the
three clocks) on top of next-20261209:

- Both the onboard USB 2.0 hub (1a40:0101) and a SanDisk Ultra Fit flash
  drive (0781:5583) enumerate at 480 Mbps.
- clk_summary shows bus-otg claimed by 4100400.phy ("bus") with
  enable_cnt = 0 while only PHY1 is active.
- 15 consecutive ehci1/ohci1 unbind/rebind cycles (exercising PHY exit
  and siddq_before_reset init) all re-enumerated both devices at 480
  Mbps with zero errors.
- Sequential 64 MiB reads from the flash drive ran at 31.9 MiB/s with
  zero errors.

Tested-by: Alastair D'Silva <alastair@d-silva.org>

Cheers,

-- 
Alastair D'Silva

