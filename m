Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E56B8606A33F
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 13:54:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QR2pVQxn;
	dkim=pass (2048-bit key) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=abfGK9Qw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=mGlJu4VYXN8oKZEv97NewrOvTBBstZBLZZftJPtBnxY=; b=QR2pVQxnmT1uxn
	JPfoa8MVm5Rna+VNIETLfMNa+MarLAjXsB6v+cDH52U734oOTY3G+aqs+MLPahhSY2Gj6S3V/vNQ0
	hHADzS0mQBbJutOkW6Ia5pwkYJobUjCd8gbbQlhSZ/5RnxIT6exeEfG+GTnsA2ebG7VCcU5ZsAEPN
	6vBzVGiMre4ynfmVQ7S9odpuAGbFln9+DR11AFZ6XfT6oJMyQn8PBpjD8mZKfyS7RThZHLKXSdZfU
	FaMKTIzqQvjd0Czb9XRAlVnN1hfXmuIj40P0Arr52nwacQFXVNhRbJy93yLDvf4K7+0uN8A4WClnR
	NzKG/gcQg2yLs99skofQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZTjf-00000000ULy-2cuv;
	Fri, 04 Dec 2026 13:54:03 +0000
Received: from gloria.sntech.de ([185.11.138.130])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZTjR-00000000UGR-1qVq;
	Fri, 04 Dec 2026 13:53:50 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Transfer-Encoding:Content-Type:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=mGlJu4VYXN8oKZEv97NewrOvTBBstZBLZZftJPtBnxY=; b=abfGK9QwJySozyCZ+gPtTDJUyx
	jVZH+1WkrnNslFGUqZiK2jjjxtkBRUet7dHqWpbXeHGtHuR5o9xpSRI/XWKef1vkev9MoUJ2ydqGx
	8/mTON1fINGy/3SKfuUGzTthol4OzqeHONo2ODDuO4ubK4hFNQ0bhFwcvDcAkkE48brmSZrdaIVg+
	m6uVrMKvaeq0wBYpjK6Po7pLeLAy44yaQojgMRur/5UnlHhb7y1kRQH0mDDytk0sToXLzcv67RQ5C
	hzYhIdnNKFg7YYetaveCkZjDp9p3yDCZcKi7oejDjELoK5JBKf7IMiSUByLMU2r1iMrUizODlJPkb
	vZCsb0pQ==;
From: Heiko Stuebner <heiko@sntech.de>
To: Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Elaine Zhang <zhangqing@rock-chips.com>,
	Cunhao Lu <1579567540@qq.com>
Cc: Heiko Stuebner <heiko@sntech.de>,
	Jonas Karlman <jonas@kwiboo.se>,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: Re: [PATCH v7 0/5] clk: rockchip: Add RK3572 clock and reset support
Date: Fri,  4 Dec 2026 14:53:23 +0100
Message-ID: <179639229711.1423707.2150369194659059917.b4-ty@b4>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261123-add-board-ok3572-c-clk-v7-0-16f6860191a9@qq.com>
References: <20261123-add-board-ok3572-c-clk-v7-0-16f6860191a9@qq.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_055349_721064_EC3354A6 
X-CRM114-Status: GOOD (  11.71  )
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


On Mon, 23 Nov 2026 17:58:59 +0800, Cunhao Lu wrote:
> This is one of the subsystem submissions for RK3572 support.
> 
> This series adds the CRU binding, clock and reset IDs, an internal
> Rockchip 24-bit fractional divider helper, a composite clock macro with
> mux-table support, and the RK3572 clock and reset driver. The shared
> helpers precede the driver that uses them.
> 
> [...]

Applied, thanks!

[1/5] dt-bindings: clock: rockchip: Add RK3572 CRU
      commit: b01a6ccb223592aca34f202fe5b93b96689b5635
[2/5] clk: rockchip: Add 24-bit fractional divider support
      commit: 4ab989b18af92181cf0384cb909f4ea632d4e2e2
[3/5] clk: rockchip: Add composite clock macro with mux table
      commit: 38e34b7d7a898d0e1e5304388e18235dc15321b3
[5/5] clk: rockchip: Add RK3572 clock and reset support
      commit: bedc70d021f709a3eb76188656259cbb5aaef17b

I've dropped patch4 (clk: rockchip: Return errors from
rockchip_clk_of_add_provider(). If the provider addition fails during
init of the system-clock controller, we have so massive problems
that the system won't really run at all anyway.


Best regards,
-- 
Heiko Stuebner <heiko@sntech.de>

