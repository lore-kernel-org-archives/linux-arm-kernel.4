Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1F91606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 23:42:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4FGSCeyT;
	dkim=pass (2048-bit key) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=C+ctl3uF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=NVO0ndbCPi793kJWzYy/DlInPO+7hbf0ip4vKwdt8L0=; b=4FGSCeyTDsMRJY
	0Xrud8+cf2rVmErZXitlim4IMaSBXJEUpbvmPs4teQsO6R9VephZ/RZ25TWstzm1hYsahL/sDYn9z
	tjYDDFbgsLXlvV35l67jIeT4LGUTyocKcoV17Um48VJdhyJBuFoNdqdoOkHnJJjYTvG+QZE93Eos1
	hufGoo1wzC55S10RhZIj3antCQFUdT6pkSuBMC8G3BueHwSAtHikwHRwrx5r1hrU7Rh3qZ+o95LPy
	GQOXp3RwdwXQF+JdldbEUjQt04qptC0scgZe6fTwR2IE1J027SHpTdwIZTUlWgtj4VZklpL0d0qsw
	7pbbsBPq/h8kaTJQIiGg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaiLK-00000007kqe-3j9N;
	Mon, 07 Dec 2026 23:42:02 +0000
Received: from gloria.sntech.de ([185.11.138.130])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaiLA-00000007kdD-36Yj;
	Mon, 07 Dec 2026 23:41:54 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Transfer-Encoding:Content-Type:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=NVO0ndbCPi793kJWzYy/DlInPO+7hbf0ip4vKwdt8L0=; b=C+ctl3uFDm22ZDwnbdMXJs2sVB
	gxfuwzNfaoz+VVT+SoJKXXsDfObuzqeRHe/WCYW5BZc4LDpkvkCfTQQMwOdT8cNOC4XGfWYAz5MCN
	JLAiJQljIBtqjqTO6OLjcm3ni8wxOcKOzynPrs+o69v7QF21Niy9VZjZc3TIZLqOe1UqT0Z+Yt9WC
	BFxDSsm8VISjBNQq5le7KYj5topddMlecWKXTHH0l8HOVZtrfiaw5Z8qyX7kmku7R64/eRLxfV9pr
	3rGI8gslVrBIMkEr9SWkGzhwYnVzYDwrCybcHTPGfV7qKh/keW7gF6g+AkpsVLrTttZmd9dAQW60m
	8QJ8nL7A==;
From: Heiko Stuebner <heiko@sntech.de>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Daniele Briguglio <hello@superkali.me>
Cc: Heiko Stuebner <heiko@sntech.de>,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/3] arm64: dts: rockchip: yy3588: LED colors, power domain supplies, codec MCLK
Date: Tue,  8 Dec 2026 00:41:25 +0100
Message-ID: <179668688570.2247511.5740228128156782513.b4-ty@b4>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261202-yy3588-dts-fixes-v1-0-3a6316af5df3@superkali.me>
References: <20261202-yy3588-dts-fixes-v1-0-3a6316af5df3@superkali.me>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_154152_777922_C5C62D44 
X-CRM114-Status: GOOD (  13.03  )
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


On Wed, 02 Dec 2026 10:21:08 +0100, Daniele Briguglio wrote:
> Three changes for the Youyeetoo YY3588 that came up while checking its
> DTS against the schematic and the other RK3588 boards.
> 
> Patches 1 and 2 fix the board as added in v7.3. Patch 3 does not depend
> on them and can wait for the next merge window.
> 
> Tested on the board with Linux 7.3.6. The LEDs show up as green:status
> and red:heartbeat and light in those colors. Forcing the GPU and NPU
> domains on and off switches their regulators with them, and panthor
> comes back after an unbind/bind. Headphone playback works with the
> codec holding the MCLK output gate.
> 
> [...]

Applied, thanks!

[1/3] arm64: dts: rockchip: fix LED colors on yy3588
      commit: 8b0816baa618652729f6ece18fc3653f74789f9f
[2/3] arm64: dts: rockchip: add GPU and NPU power domain supplies on yy3588
      commit: 399e46ea9364bbc1dd5974063f7736926031b02a
[3/3] arm64: dts: rockchip: use the I2S0 MCLK output gate for the yy3588 codec
      commit: 4a8e87eca56c366a7bf1554256d60bfa64e83a95

Best regards,
-- 
Heiko Stuebner <heiko@sntech.de>

