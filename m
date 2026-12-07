Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A640606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 00:07:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ycO6nVnR;
	dkim=pass (2048-bit key) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=TDWZMCqW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=4KinvBmvOWtQXJYAKQD4EI9RBPxWHXRSTXDo5uO8nlw=; b=ycO6nVnRYD5sYR
	QQnqvocCxFBY3oRJBvKf83LVxzEErv7aGF0+8OYeTiSSqDGHiO0/p/M9ZQb+SbRHC9jdwe5l/2GIx
	Ae5uSE9L0mfcOzg0EucjW2ClRq0cCB6D8xhSdyFl4SU0hd7EyGcxREmPchw/Z1x9or3NslZ1VzrEx
	SGzEEILc/bQZc/jmvBsPUuX0PZ7pXzm/SzrDcySnwiKpYBKp/9G79BhECdw1o3Hb27HOW8ltaBxT7
	G1uw44hFdd+37pPuL/OTjXuOGjQ3sNBVsihVbUcgFUNQte8eNaduKke5jUlfl/SsUz1L5P6W8BxW9
	74zXNYUidY1attq13qLg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaijt-00000007nIb-10UG;
	Tue, 08 Dec 2026 00:07:25 +0000
Received: from gloria.sntech.de ([185.11.138.130])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaijg-00000007nBe-1pK3;
	Tue, 08 Dec 2026 00:07:18 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Transfer-Encoding:Content-Type:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=4KinvBmvOWtQXJYAKQD4EI9RBPxWHXRSTXDo5uO8nlw=; b=TDWZMCqWQQR+VnbtKOIFS5XQHa
	q2jZ5iN9K/rxBu6SduE9C3eZG6g7PxqJWQmbuhiqJfhlT2UV0I/mx+AugOJ8o3O3tQ3sjgCopYBxe
	LGNtTuP4VTwCMIjTiQkl3eeYriPSL19SkffmQrppklhJpbWmhOqr/k8ZQTV2NBm2orpF+/bNeaB58
	0mza5GxcSKul7Q2N3PcD7O4FSIfzIEimZ2HPID59VJmtSpSOf+btY6mWzbgNnWdhmDqszFmg/4FBs
	xEs3S7hmBGhiXnotghCP6jWlAqdctA4jGPtYDyDo3//UP6lQVMflHVFpTVHYtpeyjrIxWcf9OfHLd
	vx8IlaNg==;
From: Heiko Stuebner <heiko@sntech.de>
To: Stephen Boyd <sboyd@kernel.org>,
	Tim Surber <me@timsurber.de>
Cc: Heiko Stuebner <heiko@sntech.de>,
	Rob Herring <robh@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	devicetree@vger.kernel.org,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Elaine Zhang <zhangqing@rock-chips.com>,
	Sebastian Reichel <sebastian.reichel@collabora.com>,
	linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] clk: rockchip: rk3588: Allow I2S5 TX and I2S6 RX frac to set parent rate
Date: Tue,  8 Dec 2026 00:41:30 +0100
Message-ID: <179668688590.2247511.8412639278047481315.b4-ty@b4>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261207215723.847452-1-me@timsurber.de>
References: <20261207215723.847452-1-me@timsurber.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_160712_483922_F5509D81 
X-CRM114-Status: GOOD (  10.04  )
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
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Mon, 07 Dec 2026 22:57:17 +0100, Tim Surber wrote:
> All RK3588 audio fractional dividers except clk_i2s5_8ch_tx_frac and
> clk_i2s6_8ch_rx_frac are registered with CLK_SET_RATE_PARENT. Without
> it, the divider cannot raise the rate of its *_src parent again once the
> parent has been lowered, so e.g. 176.4 kHz playback on HDMI0 after a
> 192 kHz stream runs at about 54% speed.
> 
> Add CLK_SET_RATE_PARENT to both dividers, as on all other RK3588 I2S
> and SPDIF fractional dividers and in the vendor kernel.
> 
> [...]

Applied, thanks!

[1/1] clk: rockchip: rk3588: Allow I2S5 TX and I2S6 RX frac to set parent rate
      commit: 705d87c7001913324bc963f79f4168f16a26a4fb

Best regards,
-- 
Heiko Stuebner <heiko@sntech.de>

