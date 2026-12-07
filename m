Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFD25606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 00:07:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=at1B6VAp;
	dkim=pass (2048-bit key) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=wV72/2xh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=DkCTt9hro9T0hPk9/YzO28FiUid/igWKJaUGw2Pn8bY=; b=at1B6VApOhG97Y
	JhIx0qiMHT1a5MSKl+EIciMnbAl0oMujEOPTozDHcl6px7qHpOB8Q2QPbHGfefRsUIBR1Ub0OsVxQ
	6wbMyX8mpW6W1HdXFGYxC+USNtv7WeLKXEw5ik2TxMcv+xvCKX3yZ4+ikTK4sU43C3yh+RIvOX3R+
	BH9skC4YlRhbTD8CQhmLGUTe5I3HipqtNBKW3/QOEJLzC1njYuwdMF4eVfWg4JHBGqKrmbt8g+Up2
	BxQ8c81Lpi71O0FVztL93cBDw43Zn7bCOqn6W3LS5Ff5s8snMt8dUNz9tvMeV4k+v0vXNIIjGyJ49
	diViwZ9jelMAhFdOun3g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaikJ-00000007ndW-2hGl;
	Tue, 08 Dec 2026 00:07:51 +0000
Received: from gloria.sntech.de ([185.11.138.130])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaikF-00000007nah-2yd1;
	Tue, 08 Dec 2026 00:07:50 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Transfer-Encoding:Content-Type:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=DkCTt9hro9T0hPk9/YzO28FiUid/igWKJaUGw2Pn8bY=; b=wV72/2xhBV4mFCcqJp47nDYH/2
	XTOmRW1M8pxrwGet93yHCySGkuZwJF6pquZjdNpnQnIp4XIZ8uwL43I0ceZZOsBx5WTSYf86wkh5w
	Po/1tgmbjW0JL+8dDBhUchY6lOq0K4PWQKOX99P5YJ57c4xUMan5DP31JTZhRFl1U6I2VjR/P4GKh
	3xLoIlvthknetnDIyveR2z9uuYaHhlKz7tRJ7gGRWiHt2VyxAq20V4oMSlJC3LFFXLhHtOHRyWMyl
	GXBitgMZkMwQgm4Y7b44mZGrfXNO1ativ812ij6KgaY77AlIABKyHIXZVdcEcR4PYcVEmPBepFZzM
	xzgwCAZA==;
From: Heiko Stuebner <heiko@sntech.de>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Cunhao Lu <1579567540@qq.com>,
	Chris Morgan <macromorgan@hotmail.com>,
	Sebastian Reichel <sebastian.reichel@collabora.com>
Cc: Heiko Stuebner <heiko@sntech.de>,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	kernel@collabora.com,
	stable@vger.kernel.org
Subject: Re: [PATCH v2 00/11] arm64: dts: rockchip: USB-C DP AltMode support
Date: Tue,  8 Dec 2026 00:41:32 +0100
Message-ID: <179668688592.2247511.12156764275960334665.b4-ty@b4>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261127-rockchip-usb-c-dp-altmode-v2-0-77ee78869307@collabora.com>
References: <20261127-rockchip-usb-c-dp-altmode-v2-0-77ee78869307@collabora.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_160747_765673_027832B2 
X-CRM114-Status: GOOD (  11.05  )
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


On Fri, 27 Nov 2026 11:51:37 +0100, Sebastian Reichel wrote:
> The current upstream situation for Rockchip USB-C is quite messy. Many
> boards got upstreamed using the vendor-style bindings, a missunderstood
> version of the upstream binding (before it landed upstream), or
> something weird in between. This fixes the worst offenders to properly
> describe their USB-C port incl. DP AltMode. Getting DP AltMode working
> requires three more patch series for the kernel, which do not affect the
> DT binding (so this series has no dependencies):
> 
> [...]

Applied, thanks!

[01/11] arm64: dts: rockchip: Fix USB-C DP AltMode vdo
        commit: bae5a2d5c6a546e02ff3612e8c7dad4ed3c3a4d0
[02/11] arm64: dts: rockchip: Fix USBDP ports for LubanCat 5IO board
        commit: 54aff360e86cb117704da60e17c3800f17f6c8fe
[03/11] arm64: dts: rockchip: Fix USBDP ports for Indiedroid Nova
        commit: 3c42d8c12b4fca492baaf1fc019180b1ebf75c71
[04/11] arm64: dts: rockchip: Add USB-C DP AltMode for RK3588 EVB1
        commit: f7f92b0a724819721465f16c99ea6fc25af5d688
[05/11] arm64: dts: rockchip: Add USB-C DP AltMode for ROCK 5B family
        commit: 43abd94b4f4c9d39a39b8a95fe271ae1ad9a0109
[06/11] arm64: dts: rockchip: Add USB-C DP AltMode for ArmSom Sige5
        commit: d26874f2e73d8dcb2af02e849de0ff91e86fe7bc
[07/11] arm64: dts: rockchip: Add USB-C DP AltMode for Gameforce Ace
        commit: 1d59ddfec17add8530a265f13466bb6b33de488a
[08/11] arm64: dts: rockchip: Add USB-C DP AltMode for RG-Vita-Pro
        commit: b89c677289c92ce968cc3cf6920dcd003fa2bc1f
[09/11] arm64: dts: rockchip: Add USB-C DP AltMode for CM5-IO
        commit: f2332b2f6d62bd8dae7e5ff92b55a052670d8327
[10/11] arm64: dts: rockchip: Add USB-C DP AltMode for Firefly ITX 3588J
        commit: 62e8792017da7ce7457a07eef7551d4c4aebad5d
[11/11] arm64: dts: rockchip: Add USB-C DP AltMode for RK3588 Jaguar
        commit: 1fe61c1fe3e2cbc365a87eeccb03dcbb9677bb09

Best regards,
-- 
Heiko Stuebner <heiko@sntech.de>

