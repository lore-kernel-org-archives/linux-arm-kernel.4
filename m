Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 620BF606A320
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 26 Dec 2026 04:43:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=K0eePyhK;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eldumwi6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Message-ID:Date
	:Cc:To:From:Subject:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=OgoUNCIyF/INXaFvBD6iZBk7tyvflgwEVgfm/Y7EHVM=; b=K0eePyhK3Vpu0GV9v7ZSF4SuMs
	BHmJ6UZNM0PU9sijGEEfZrELISnpowseU3jJgwCG/S+jXmRUR3p9bpXSbXb/Y4q2TSxAzF1PwtDET
	BJf6F7/uqvYg1/dT+h8FKinOocTWXSv0cNaXyFIvjg41eKCPK5Qew9aXSUximW33r0GBaikdnZkMp
	mEjP48oU74XWHL5GbVDdSWFeXOksafPSEl2iYDHLou7LJFIZhoy45QDPvUnMaR3nuSwZPOGxBQisd
	KhvpU0cV7qrET9tP70/+iYdWSh0vDrosRnF82rNSYcjjwpf+RyJMUHizRaEbZe+ExavwPNYSVp7KG
	GLNQ6DPw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhJcf-0000000GzVO-1AQW;
	Sat, 26 Dec 2026 04:43:13 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhJce-0000000GzVI-04yI
	for linux-arm-kernel@lists.infradead.org;
	Sat, 26 Dec 2026 04:43:12 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 832D041FB1;
	Sat, 26 Dec 2026 04:43:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B6C1D1F000D9;
	Sat, 26 Dec 2026 04:43:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798260191;
	bh=OgoUNCIyF/INXaFvBD6iZBk7tyvflgwEVgfm/Y7EHVM=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=eldumwi6x00UKKqYrRfvN5QXgZu/go8IKBkZgGkvVi/q/WYP/Ct9hIWvn6eMBUWR4
	 3WNVGxga1c2HL8DSQZskVo+0I2QSxOIqJqQQcmEfsRspv+qaQRDnDvVuoswOFhzDf2
	 eqLre10ViswfhJVS2JozlsmOxtnFWXfVczoQCKAWm91zS45qLF91mptxQyArXzgvij
	 Ghy4uAc5e703TtuXP5+DWg39OvBP+Dix0oFEy1xSiUMZbG/h82ZqlyVqQ+iiFgF5pr
	 wlrsvHAK7ESOl8iApmHilfZCy21rbzP0iCAEKGlB9Qv7Vr9mRzYg9DZ0S9KqrGexHi
	 9Ei0T8y2wM8dg==
Subject: Re: [PATCH net v8 1/2] net: stmmac: dwmac-qcom-ethqos: fix DMA reset
 timeout after safety error
From: netdev-bot+sashiko@kernel.org
To: hongmei.xu@oss.qualcomm.com
Cc: mohd.anwar@oss.qualcomm.com, lorenzo.bianconi@oss.qualcomm.com,
 maxime.chevallier@bootlin.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 mcoquelin.stm32@gmail.com, alexandre.torgue@foss.st.com, brgl@kernel.org,
 bigeasy@linutronix.de, clrkwllms@kernel.org, rostedt@goodmis.org,
 linux@armlinux.org.uk, ast@kernel.org, daniel@iogearbox.net, hawk@kernel.org,
 john.fastabend@gmail.com, sdf@fomichev.me, fancer.lancer@gmail.com,
 andrew@lunn.ch, netdev@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 linux-stm32@st-md-mailman.stormreply.com,
 linux-arm-kernel@lists.infradead.org, linux-rt-devel@lists.linux.dev,
 bpf@vger.kernel.org
Date: Sat, 26 Dec 2026 04:43:09 +0000
Message-ID: <179826018922.179043.3885607930829545927@kernel.org>
In-Reply-To: <20261222-stmmac-safety-fixes-v8-1-b9c81659dd5d@oss.qualcomm.com>
References: <20261222-stmmac-safety-fixes-v8-1-b9c81659dd5d@oss.qualcomm.com>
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] The commit message does not give the real root cause, and it
  understates what the patch changes.

--

net: stmmac: dwmac-qcom-ethqos: fix DMA reset timeout after safety error

This commit adds a pre_reset callback to plat_stmmacenet_data, and
stmmac_reset() calls it before the DMA soft reset. The Qualcomm ETHQOS
glue driver implements it to enable the SGMII TX-to-RX loopback and set
RGMII_CONFIG_FUNC_CLK_EN. This gives the DMA reset a clock when the
external PHY is not providing one.

> After a functional safety error (TXUES), stmmac_reset_subtask() performs
> dev_close()/dev_open(). During dev_close(), serdes_powerdown() shuts down
> the SerDes. When dev_open() calls stmmac_reset() shortly after
> serdes_powerup(), the external PHY has not yet recovered its CDR lock,
> so the GMAC4 RX clock domain has no clock and the DMA soft reset hangs.

[Severity: Low]
This explains why the PHY RX clock is missing. Could the message also say
why the loopback workaround from commit 3c466d6537b9 was not active at
reset time? That looks like the actual root cause.

ethqos_mac_finish_serdes() clears the loopback on every phylink major
config:

drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c:ethqos_mac_finish_serdes() {
	...
	qcom_ethqos_set_sgmii_loopback(ethqos, false);
	...
}

Before this patch, the only runtime path that turned it back on was
ethqos_clks_config(true). That runs only at probe and on runtime resume:

drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c:ethqos_clks_config() {
	...
		qcom_ethqos_set_sgmii_loopback(ethqos, true);
		ethqos_set_func_clk_en(ethqos);
	...
}

stmmac_release() drops its runtime PM reference with an asynchronous
pm_runtime_put(). stmmac_open() takes it back with
pm_runtime_resume_and_get().

stmmac_reset_subtask() closes and reopens back to back:

	dev_close(priv->dev);
	dev_open(priv->dev, NULL);

In that case the device normally never runtime suspends, so the loopback
is never turned back on. The reopen then reaches stmmac_reset() through
stmmac_hw_setup()->stmmac_init_dma_engine(), with the loopback still
cleared from the previous link up.

Nothing in that sequence depends on the safety error. Any quick
close/open on SGMII or 2500BASE-X boards with needs_sgmii_loopback set
would reach the reset with the loopback off. The fix covers those cases
too, because the hook sits in stmmac_reset().

Should the subject and description cover that wider scope?

> Add a new pre_reset hook to plat_stmmacenet_data, and assign callback
> in Qualcomm ETHQOS glue driver implementing pre-reset setup (SGMII loopback
> and function clock enable), and performing the pre-reset check in
> stmmac_reset() before the actual DMA reset in stmmac core.

The phrase "performing the pre-reset check" does not match the code.
qcom_ethqos_dma_pre_reset() only writes registers and does not check
anything.

The message also leaves out two things:

  - qcom_ethqos_probe() installs plat_dat->pre_reset for every qcom-ethqos
    compatible, including the RGMII-only ones.
  - The hook runs before every DMA reset (open, resume, MTU change, reset
    subtask), not only when recovering from a safety error.

On RGMII variants the extra FUNC_CLK_EN write looks like a no-op.
qcom_ethqos_probe() and ethqos_fix_mac_speed_rgmii() already set that
bit.

Could the message mention this, since stable backporters will use it to
judge the scope of a Fixes-tagged change?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261222-stmmac-safety-fixes-v8-0-b9c81659dd5d%40oss.qualcomm.com

