Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C531606A695
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 23:41:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=iVAMoLoc;
	dkim=pass (2048-bit key) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=z7kEwbwn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=4ldnrV7omiC51q5lhxLFPhYPWw7T9Y2KM3brn43K+AI=; b=iVAMoLocqPvIJN
	JWAYWDYafsQRVgcfigTnNRFLDpNrW2yjVXLI9CGTqcy3/6VE902MVHl+0B3VvHHlaIxuOvFBblauV
	44AWH5qa75w1j+r4SuPzRAGZ4oI/9AjBmnW5BHQJGHuv7xsIfbyURDNEARLXl2jcv11dEJKfEtTYM
	8yEABx7W+1RJx3Kq/tg/uOy1nJ53USLbcBGH4HB6WwCuUkkyi5Td8kjONLo6BNWpc2YEjmL/zfi8M
	VmBlS/P0tEjH0rKsOx3GOqCS9ShyH7wte6bVNtEYJLuBwd/LZaP81liJrcYUc9kBu1XxW62O6EaGJ
	88fZkXIOA/ql8j7Q+YsA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaiL9-00000007kdE-2OoV;
	Mon, 07 Dec 2026 23:41:51 +0000
Received: from gloria.sntech.de ([185.11.138.130])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaiL6-00000007kc0-3mR0;
	Mon, 07 Dec 2026 23:41:49 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Transfer-Encoding:Content-Type:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=4ldnrV7omiC51q5lhxLFPhYPWw7T9Y2KM3brn43K+AI=; b=z7kEwbwnKbRE9gtAFWC6vJaVUe
	ClwPyRVDP9j4/5rQs9BTSSAdu4OgBlwj88pU2rG/uU03B/n/NYtsFf3iAMyFJR1v5S08wWapDMiga
	RgLL3PS9VkIL/fqup/OSzMV2bV4+aW1MmYF8rRtYBpKf4YbOix3/7VGM0Eg7E3zIcvRI4eRfaB4H4
	R0ipTyhayDWIt9UoBrcMYVVIMU0/BwH06mVgCaPQZI8YWKmnBFUomcPBvTezOIM/tCizup+3A7NRt
	nbeL+FtNo3nlwb4X+x1e403lbCJu5Y0LQEtDlO+oS0pndg0oMqiL6xojXuBMVMp6OH810PrKonwbQ
	7F4OF8bA==;
From: Heiko Stuebner <heiko@sntech.de>
To: Cenk Uluisik <cenk.uluisik@googlemail.com>
Cc: Heiko Stuebner <heiko@sntech.de>,
	Rob Herring <robh@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	devicetree@vger.kernel.org
Subject: Re: [PATCH] arm64: dts: rockchip: Enable Wi-Fi and Bluetooth on Orange Pi 5B
Date: Tue,  8 Dec 2026 00:41:19 +0100
Message-ID: <179668688586.2247511.13811014121980627414.b4-ty@b4>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261123105358.640680-1-cenk.uluisik@googlemail.com>
References: <20261123105358.640680-1-cenk.uluisik@googlemail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_154148_945900_1790200B 
X-CRM114-Status: UNSURE (   9.50  )
X-CRM114-Notice: Please train this message.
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


On Mon, 23 Nov 2026 11:53:58 +0100, Cenk Uluisik wrote:
> The Orange Pi 5B carries an AP6275P module: a BCM43752 Wi-Fi chip on
> PCIe plus a companion Bluetooth chip on UART9.
> 
> Describe the Wi-Fi side below the pcie2x1l2 controller. The module's
> WL_REG_ON line (GPIO0_PD0) is modelled as a fixed regulator and used
> as the PCIe 3.3V supply, and the PCIe reset line (GPIO3_PD1) gets its
> pinctrl group.
> 
> [...]

Applied, thanks!

[1/1] arm64: dts: rockchip: Enable Wi-Fi and Bluetooth on Orange Pi 5B
      commit: 4c84946616ce8776c703d107e3beab23e9d3a173

Best regards,
-- 
Heiko Stuebner <heiko@sntech.de>

