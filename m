Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC720606A330
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 13:54:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WXOv5VpW;
	dkim=pass (2048-bit key) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=nK9lg/ul
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=WVc/bATpzcC3rAdDG5SXsSbrren8sRecfzU0YaE+5oA=; b=WXOv5VpW0Bj5Ua
	HRCoi68mnGcwpL/bjd8/lxKOHC1Woo2tcGuc8agwqr4nJuaQezZAZYG3d38tf82YXWPkWMY4jFuRV
	KUa2LY9K/z4rGE4Ca4v+WOoX/SfpRBK1Cxj/yIz7sDfqeFdCKA4QUj3eFZO/+1klnbzOMw+F4CVxr
	j0JQWtnHnhx6vZR5QGmL/IYXwz5k+DDVKigXT0ZQ6xfsd1TWRpMQhR7BkxJ34KZcuelcnM46LB4if
	KTWFEMY8O0+d39r8n6U0tlJLrLYhQhOHY6uHDVP47ven+QHlBV4njtpS+c17ge86FbXmuMKYOxZ4v
	BxvqcgYo9Q9dR5C0kr0A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZTjS-00000000UHP-1a4u;
	Fri, 04 Dec 2026 13:53:50 +0000
Received: from gloria.sntech.de ([185.11.138.130])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZTjK-00000000UFi-1wqP;
	Fri, 04 Dec 2026 13:53:49 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Transfer-Encoding:Content-Type:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=WVc/bATpzcC3rAdDG5SXsSbrren8sRecfzU0YaE+5oA=; b=nK9lg/ullyN1TWtCvVWKGDa/so
	1ipwT1nNyNPIkmrydIfv3S/NylVYg/eaHnWoA7qSyU021uevM27pwp0tRxoq3d+qkmh3iInVeFjmk
	MMhj/KwtAKI2JxPkaqfJwQbKB33dPCpLrHTRQp5lPUoFXB09XjlkIEqE0S44d8r/aNe/HQT7sR88W
	btRpSeP83XKdtg3eC5jmjsujWjeKpg1Y8s+/MqzNYvxdn1cHV4trbMP2Nmj/g9f5ZG3qzA4Disjp0
	kipA8HfAtgF+E2clXz6TUHLARgWKoQ2VQLi9iCHinADCd5+bzkxYqJI205i8z1L+uYVW0+IlsJ8MM
	y1g0OFlA==;
From: Heiko Stuebner <heiko@sntech.de>
To: Stephen Boyd <sboyd@kernel.org>,
	Dustin Lundquist <dustin@null-ptr.net>
Cc: Heiko Stuebner <heiko@sntech.de>,
	Jonas Karlman <jonas@kwiboo.se>,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Jagan Teki <jagan@edgeble.ai>,
	Elaine Zhang <zhangqing@rock-chips.com>
Subject: Re: [PATCH] clk: rockchip: pass the mux mask, not its width, for table muxes
Date: Fri,  4 Dec 2026 14:53:24 +0100
Message-ID: <179639229708.1423707.10803507705453788086.b4-ty@b4>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <e3be928630ea2c4f8b97c744cc1ae9380087252f.camel@null-ptr.net>
References: <e3be928630ea2c4f8b97c744cc1ae9380087252f.camel@null-ptr.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_055347_938984_165D4B4F 
X-CRM114-Status: GOOD (  10.54  )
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
X-Spam-Status: No, score=-9.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Mon, 30 Nov 2026 20:26:05 -0800, Dustin Lundquist wrote:
> rockchip_clk_register_branches() passes the mux width to
> clk_register_mux_table(), whose argument is a mask. A 2-bit table mux
> therefore gets mask 0b10, and because Rockchip muxes use HIWORD write
> enables, bit 0 of the field is never written.
> 
> The only MUXTBL user is RV1126's rgmii_mode_clk (CRU_GMAC_CON[3:2],
> table { 2, 3, 0, 1 }). Selecting the /5 parent for 100 Mbit/s RGMII
> writes 0b11, which lands as 0b10, the /50 parent. The clock framework
> reports 25 MHz while the MAC's TX clock runs at 2.5 MHz, so at
> 100 Mbit/s the link comes up and receives, but nothing sent arrives.
> 1000 Mbit/s (0b00) and 10 Mbit/s (0b10) are unaffected.
> 
> [...]

Applied, thanks!

[1/1] clk: rockchip: pass the mux mask, not its width, for table muxes
      commit: fd87367af7d8d13d7b2469d968ef77be5badb51d

Best regards,
-- 
Heiko Stuebner <heiko@sntech.de>

