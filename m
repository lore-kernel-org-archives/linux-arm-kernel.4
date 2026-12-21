Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A51B5606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 05:09:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wtPTwKh1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:CC:To:In-Reply-To:References
	:Message-ID:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=EuT1PCVB1w4X6GqXOftIKJq8qLWxX23TcrCYBiyqL+0=; b=wtPTwKh1wGZjgg
	CQasZ1SMEK0vmna1+C7EoatGf8XqO8ZOWz+XhrRl/4rUpMLaLHL8MP7zsf2YgJ0hs4orVZojp6pNm
	9DEFPjtYuR0KF1UX9cWkD+tShmknPIvCVyB3YBmryBsOg3RZRMXG3D6rv0ShpY9ken7BXJnOWUBjK
	JF+5h7Zdf/f/fP8HzhPKZ48wR/YU90Kxfwox9WVt8oTPMgs7sWOGn9gizoarSI4yVQjyxmpU9XfQR
	B6iwpIqi5oRtNtAXLpb3U7wKeofsdALJ/eLSZ20x/5sCIZVCH0k9UCvKIP7CUXx2WoeYKqL5wphaT
	9FjXKHNAjOR1XAz6htQg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfVeY-00000007Bx3-2yQD;
	Mon, 21 Dec 2026 05:09:42 +0000
Received: from mail.aspeedtech.com ([211.20.114.72] helo=twmbx01.aspeedtech.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfVeQ-00000007Bu5-0aGS
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 05:09:35 +0000
Received: from TWMBX01.aspeed.com (192.168.0.62) by TWMBX01.aspeed.com
 (192.168.0.62) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.1748.39; Mon, 21 Dec
 2026 13:09:20 +0800
Received: from [127.0.1.1] (192.168.10.13) by TWMBX01.aspeed.com
 (192.168.0.62) with Microsoft SMTP Server id 15.2.1748.39 via Frontend
 Transport; Mon, 21 Dec 2026 13:09:20 +0800
From: Jacky Chou <jacky_chou@aspeedtech.com>
Date: Mon, 21 Dec 2026 13:09:19 +0800
Subject: [PATCH 1/3] ARM: dts: aspeed: ast2400: Drop redundant
 faraday,ftgmac100 fallback
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261221-b4-fix-ftgmac100-compat-v1-1-a29287f9f764@aspeedtech.com>
References: <20261221-b4-fix-ftgmac100-compat-v1-0-a29287f9f764@aspeedtech.com>
In-Reply-To: <20261221-b4-fix-ftgmac100-compat-v1-0-a29287f9f764@aspeedtech.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Joel Stanley <joel@jms.id.au>, "Andrew
 Jeffery" <andrew@codeconstruct.com.au>, Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>
CC: <devicetree@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>,
	<linux-aspeed@lists.ozlabs.org>, Jacky Chou <jacky_chou@aspeedtech.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797829759; l=1851;
 i=jacky_chou@aspeedtech.com; s=20251031; h=from:subject:message-id;
 bh=3aq4OMXlhpaABTq2fvgzcaAgD3fhRG6wxuO2UCno4zg=;
 b=lsM8HJlDx/+VvvEpBzLgugexcf0HWdv3mT+LX40ZD/NwpMfsdYwfMiclP43YUwMFtXAwq1KKR
 qs3fZnmGc4dC04CR+0gVOnLZWnCHxrY97S5V3sSayBGT5uWhqkZUj5P
X-Developer-Key: i=jacky_chou@aspeedtech.com; a=ed25519;
 pk=8XBx7KFM1drEsfCXTH9QC2lbMlGU4XwJTA6Jt9Mabdo=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_210934_183335_7726C99A 
X-CRM114-Status: GOOD (  10.40  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-18.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The two AST2400 MAC nodes are still declared with the generic
"faraday,ftgmac100" string paired alongside "aspeed,ast2400-mac".
ftgmac100_of_match[] has had a dedicated AST2400 entry since commit
03a2aba50b2c ("net: ftgmac100: List all compatibles"), so the fallback
has not been needed to bind these nodes for a long time.

A pending dt-bindings change makes each Aspeed compatible standalone
and drops the two-string form from the schema, since it also adds
per-compatible clocks/clock-names constraints that cannot be expressed
cleanly while straddling the generic fallback. Once that change lands,
dtbs_check will flag these nodes for having too long a compatible
list.

Drop the redundant fallback now so this file stays clean against the
new binding.

Link: https://lore.kernel.org/r/20261208135455.GA3751271-robh@kernel.org
Signed-off-by: Jacky Chou <jacky_chou@aspeedtech.com>
---
 arch/arm/boot/dts/aspeed/aspeed-g4.dtsi | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/arm/boot/dts/aspeed/aspeed-g4.dtsi b/arch/arm/boot/dts/aspeed/aspeed-g4.dtsi
index c3d4d916c69b..201982055113 100644
--- a/arch/arm/boot/dts/aspeed/aspeed-g4.dtsi
+++ b/arch/arm/boot/dts/aspeed/aspeed-g4.dtsi
@@ -129,7 +129,7 @@ cvic: interrupt-controller@1e6c2000 {
 		};
 
 		mac0: ethernet@1e660000 {
-			compatible = "aspeed,ast2400-mac", "faraday,ftgmac100";
+			compatible = "aspeed,ast2400-mac";
 			reg = <0x1e660000 0x180>;
 			interrupts = <2>;
 			clocks = <&syscon ASPEED_CLK_GATE_MAC1CLK>;
@@ -137,7 +137,7 @@ mac0: ethernet@1e660000 {
 		};
 
 		mac1: ethernet@1e680000 {
-			compatible = "aspeed,ast2400-mac", "faraday,ftgmac100";
+			compatible = "aspeed,ast2400-mac";
 			reg = <0x1e680000 0x180>;
 			interrupts = <3>;
 			clocks = <&syscon ASPEED_CLK_GATE_MAC2CLK>;

-- 
2.34.1


