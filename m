Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD2B4606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 00:07:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CS8ZBhli;
	dkim=pass (2048-bit key) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=WhOZ9xYC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ZFuib/9sc7hu1VEfOkOgOXPWQbA2ntPtfaPBGsTsGgs=; b=CS8ZBhliW0he64
	4SaMgxw82AYtY2SH8EzdEN2MHwDTjC02oJELIKe8dUM5FIvBK7AWKZ2+C9HFZMRTmgwIU1Bj+H9tw
	zPEQ0cPunLHi5xaB1CEdreHjsVl3T8vF1r7w3HYQdN5WsoWKbjLwAjPC0k/roNPztn5u2Iq0DewmI
	QPSnBNWm609ao5XlUJYEpEc7tlpZTxNYKgaTT24SanKTZ12bT3k2A65ENK+TO+pocw5CLlaSaXFMs
	d7QBs+bPP/ZFo5G1YjOQ2NV42qCYFgZfwSed2VwxwKOxkA5lUDbtm5nZOIlL9CiGEosEVw5bLonUI
	ALpYfTzWrR2ItHnlw87Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaijw-00000007nLv-3gBx;
	Tue, 08 Dec 2026 00:07:28 +0000
Received: from gloria.sntech.de ([185.11.138.130])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaiju-00000007nIW-1qZI;
	Tue, 08 Dec 2026 00:07:27 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Transfer-Encoding:Content-Type:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=ZFuib/9sc7hu1VEfOkOgOXPWQbA2ntPtfaPBGsTsGgs=; b=WhOZ9xYC7Zo6pnTJo9cyBsBrj/
	pz2nTbUiTjxB0xGEFfMldvRqRckfY/7Mm+hZ+noY65JUmiz5lILXPVCQbXlFyIkaM9rxvwngMukMv
	CjCmWAbiC9jvU3nq6aCC7rtsd4iuaNODDLydRmmMtLkGgAwOugjXQl75XOmaCEWztVlJ/NHqfLOBD
	HVJGF9KABlZibkq7K/qL7YfkcX0cKutmpuxB1LVwNWXjwEnKEuX7txduroJYYpiccOMO443Fhi1ov
	ttfJyDXLPNSVyDq8VrM1UML31n9KOkcia5qkQzxb9zDABKr1JQsLvfv2hP4IV/tvUnkM0//cR8zQF
	rY+4OiAw==;
From: Heiko Stuebner <heiko@sntech.de>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jonas Karlman <jonas@kwiboo.se>
Cc: Heiko Stuebner <heiko@sntech.de>,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	devicetree@vger.kernel.org
Subject: Re: [PATCH v2 0/2] ARM: dts: rockchip: Add ArmSoM Forge1 board
Date: Tue,  8 Dec 2026 00:41:29 +0100
Message-ID: <179668688564.2247511.9574251529478070034.b4-ty@b4>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261126192746.1595707-1-jonas@kwiboo.se>
References: <20261126192746.1595707-1-jonas@kwiboo.se>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_160726_493663_7535FA89 
X-CRM114-Status: UNSURE (   9.74  )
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


On Thu, 26 Nov 2026 19:27:43 +0000, Jonas Karlman wrote:
> This series adds initial support for ArmSoM Forge1 [1].
> 
> ArmSoM Forge1 is an industrial-grade product powered by the RK3506J
> triple-core Cortex-A7 application processor. It is specifically designed
> for industrial gateways, HMIs, PLCs, handheld POS devices, and home
> appliance display/control applications.
> 
> [...]

Applied, thanks!

[1/2] dt-bindings: arm: rockchip: Add ArmSoM Forge1
      commit: 8fc25141492193349ecd334ca92005d6b22703b1
[2/2] ARM: dts: rockchip: Add ArmSoM Forge1 board
      commit: a470c5756affb7b347974cbb625d7a14f34a02d6

Best regards,
-- 
Heiko Stuebner <heiko@sntech.de>

