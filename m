Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15318606A327
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 08:24:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=M86q9TBb;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KP1chlXA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=FM/YeVzjtcv3c0IuY+uoP175yJ4XGMKvkR7Q40iSqmE=; b=M86q9TBbO9/sTf6oG1X9b324GZ
	ksy9uPxh6Opr8/BUrJS/H1ClTEN/eqTSIOnygjmLXrsqwTeZsT+qFp4F3p3pixWlFbT3jG3Gfxeg7
	q0vfG5BoGWoB9ATRRoALwLN4+lmuEys5VGfCWcH80TsQPte1CXpANeGhjhLJQPg5CLK0q23UWkfWP
	1lRfHMkT+z3+3Wf0dV4ZrfT6lLH3mnVfQMxNTE1SrP1QOHeOpIcCEhkQGC6ypQWPq7Cr+QYofTDKE
	eCbwc9nsu5VlHRbzFXlggTFKcRMCcB/CUOc5roporl2fE8TgQYDAH/0UAbLWQ4PcUDUjw5JXAJr0w
	cdzl2WAw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdkIu-0000000CwUh-0e7O;
	Wed, 16 Dec 2026 08:24:04 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdkIt-0000000CwUa-1Lof
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 08:24:03 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with UTF8SMTP id BA57061160;
	Wed, 16 Dec 2026 08:24:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 915341F00936;
	Wed, 16 Dec 2026 08:24:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797409442;
	bh=FM/YeVzjtcv3c0IuY+uoP175yJ4XGMKvkR7Q40iSqmE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=KP1chlXAd/f2VkRJKoB1YxdPFsPyKsfE650DTu7RZ7spKfr0Jw73V0F2t+YdrIdVW
	 cScOf3Ec5b0Cvic4rbT+s7KECSF1gF7iYLwDWS0pcyOpIufrZ7caDWYdHhhwHImvE5
	 WAepK101QCoDIxtIMMlcLNeLEhlrnV0as0U6UAHnERiVbv2Nnu+XQdjm6+5CJcQj0s
	 gRf0UA6PdOzlieDPReEZSMy094dRkRd7UL+hPIjV9eaul1aPwcR9UtBGMyu9O2/zbl
	 nanqKc+CvCsgIU/o+xt2UOx4O7GgeFdT93Jy6ieXwFOojMtDnFKCCjEo9UPTmG6bZD
	 06CzB7wATNUxw==
Date: Wed, 16 Dec 2026 09:23:55 +0100
From: Bartosz Golaszewski <brgl@kernel.org>
To: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Cc: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>, 
	lorenzo.bianconi@oss.qualcomm.com, Maxime Chevallier <maxime.chevallier@bootlin.com>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, 
	Paolo Abeni <pabeni@redhat.com>, Maxime Coquelin <mcoquelin.stm32@gmail.com>, 
	Alexandre Torgue <alexandre.torgue@foss.st.com>, Serge Semin <fancer.lancer@gmail.com>, 
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>, Clark Williams <clrkwllms@kernel.org>, 
	Steven Rostedt <rostedt@goodmis.org>, Russell King <linux@armlinux.org.uk>, 
	Suraj Jaiswal <quic_jsuraj@quicinc.com>, netdev@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
	linux-stm32@st-md-mailman.stormreply.com, linux-arm-kernel@lists.infradead.org, 
	linux-rt-devel@lists.linux.dev, Andrew Lunn <andrew@lunn.ch>, 
	Jianrong Wu <jianrong.wu@oss.qualcomm.com>
Subject: Re: [PATCH net v5 1/2] net: stmmac: dwmac-qcom-ethqos: fix DMA reset
 timeout after safety error
Message-ID: <ohyalu6463onih6gdhfx66ubeofmntrkk6mffh7dzy2tgslkk4@e7h4eybtohbg>
References: <20261216-safety_fix-v5-0-29d639b506a1@oss.qualcomm.com>
 <20261216-safety_fix-v5-1-29d639b506a1@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261216-safety_fix-v5-1-29d639b506a1@oss.qualcomm.com>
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
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 16, 2026 at 02:38:12PM +0800, Hongmei Xu wrote:
> After a functional safety error (TXUES), stmmac_reset_subtask() performs
> dev_close()/dev_open(). During dev_close(), serdes_powerdown() shuts down
> the SerDes. When dev_open() calls stmmac_reset() shortly after
> serdes_powerup(), the external PHY has not yet recovered its CDR lock,
> so the GMAC4 RX clock domain has no clock and the DMA soft reset hangs.
> 
> Add a new pre_reset hook to plat_stmmacenet_data, and assign callback
> in Qualcomm ETHQOS glue driver implementing pre-reset setup (SGMII loopback
> and function clock enable), and performing the pre-reset check in
> stmmac_reset() before the actual DMA reset in stmmac core.
> 
> Fixes: 3c466d6537b9 ("net: stmmac: qcom-ethqos: enable SGMII loopback during DMA reset on sa8775p-ride-r3")
> Co-developed-by: Jianrong Wu <jianrong.wu@oss.qualcomm.com>
> Signed-off-by: Jianrong Wu <jianrong.wu@oss.qualcomm.com>
> Signed-off-by: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
> ---

I've given my R-b under v4[1]. Please carry over the tags even when
using b4.

Bart

[1] https://lore.kernel.org/all/cd5w2hj662q4u57dvnsih7zgjv4vsbvny76urui5fp7rgyldyn@wss2madr4xrd/

