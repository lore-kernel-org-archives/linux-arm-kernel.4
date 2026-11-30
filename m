Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9253606A329
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 01:31:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QQIiNmfS;
	dkim=pass (2048-bit key) header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=KfX+gaOF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=9m25Xgdr6LPPLapZY+oEIfCUerDp2RrKHN/r9OCN4nA=; b=QQIiNmfScJREjo
	XER/NAubIzkha22KvRSR6L56MciRnfpYyLXVkyhNThAAXncPLdMBC4vaXzEX2FRFfsgtbSlfLLlTn
	1CeCz/VNAknxV0kcP/7Gi/QXbSfNiCn05tY20YuQysc1QyuB+MPaJocVVXc0/1Qq0ihuU+Qua2MA+
	rUmvUPTWW1lSigZVcuHl4hJlmolZ/tH5olYsIpadVLUPMjHzlZ22S+2KkBB+/P1Ls775El1dgng52
	mhfTXSvkP6vXVfmAp+P1Sqa3QMwJAKKFZ5IWE9qzZLPhaUAxvDhSkqMMRDjh1zONRNXT72Yk2JceO
	rhCaqMpMo/5uFtfa6X5g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXqEH-00000002pnV-3SmM;
	Mon, 30 Nov 2026 01:30:53 +0000
Received: from watt.d-silva.org ([119.15.109.137] helo=www.nmnhosting.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXqDy-00000002pfS-1tIS
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 01:30:35 +0000
Received: from Hawking.lan (hawking.lan [10.0.1.4])
	by www.nmnhosting.com (Postfix) with ESMTP id 442C8411A9;
	Mon, 30 Nov 2026 12:30:26 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=d-silva.org; s=2025a;
	t=1796002226;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=9m25Xgdr6LPPLapZY+oEIfCUerDp2RrKHN/r9OCN4nA=;
	b=KfX+gaOF7Gnzk/X8qTsyQNSafEaWkYVdqiaQ9Rqxarj69mrPtQEHbJt7XqSouqmspQ2Rmw
	a4Od2cdOnIoiAtSZ/q83uuy8hdsq7ISD3uOEty46p0qOehfXnYkV7R0zAb4yacKQT7uzHV
	WUSpiGmyLgtY/nOmuY7FFEAub3KPRPG7UU1Tb/G5eAHINyPhmCfh8SuE8V01fIMUBHalWP
	nxMWXwSSYjjgNaSRQlyy7Tkr/SLOpS+TwS0MC06GERW7tPlp9MRDODOmKpoxKcoV9CZoHT
	FvFj5bXkj/8LfXiCgpL+NkcGou0OxRrSuwCR+i5NFDGGRofQpb0Ii1pnc4KvrA==
X-GPT-Reason: legitimate_personal_business_communication; the email
	is a technical software patch notification which perfectly aligns
	with the sender's identity (alastair@d-silva.org) and the recipient's
	mailbox (alastair@d-silva.org); there are no signs of phishing,
	marketing, or urgency, and the content is highly specific to Linux
	kernel development; the From domain matches the recipient domain,
	and there are no suspicious external URLs or calls to action.
From: Alastair D'Silva <alastair@d-silva.org>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Maxime Chevallier <maxime.chevallier@bootlin.com>
Cc: Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Richard Cochran <richardcochran@gmail.com>,
	Maxime Ripard <mripard@kernel.org>,
	Jerome Brunet <jbrunet@baylibre.com>,
	netdev@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-stm32@st-md-mailman.stormreply.com,
	Alastair D'Silva <alastair@d-silva.org>
Subject: [PATCH v2 3/7] net: stmmac: dwmac-sun55i: Support external RGMII TX clock
Date: Mon, 30 Nov 2026 12:29:58 +1100
Message-ID: <20261130013002.3513695-4-alastair@d-silva.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130013002.3513695-1-alastair@d-silva.org>
References: <20261130013002.3513695-1-alastair@d-silva.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_173034_664935_5E305B8A 
X-CRM114-Status: GOOD (  11.15  )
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Select SYSCON_ETCS_EXT_GMII when the "allwinner,rgmii-clk-ext" property
is present in RGMII mode, keeping SYSCON_ETCS_INT_GMII as the default.

Boards that wire the external PHY's 125 MHz CLK_OUT to the MAC (such as
the Orange Pi 4 Pro) stall on 1 Gbps TX with SYSCON_ETCS_INT_GMII,
while boards without that clock wired (such as the Cubie A7A) require
internal GMII TX clocking.

Assisted-by: LLM
Signed-off-by: Alastair D'Silva <alastair@d-silva.org>
---
 drivers/net/ethernet/stmicro/stmmac/dwmac-sun55i.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-sun55i.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-sun55i.c
index 675b83cd52c8..7a3ce92be821 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-sun55i.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-sun55i.c
@@ -158,7 +158,11 @@ static int sun55i_gmac200_setup(struct device *dev,
 	case PHY_INTERFACE_MODE_RGMII_ID:
 	case PHY_INTERFACE_MODE_RGMII_RXID:
 	case PHY_INTERFACE_MODE_RGMII_TXID:
-		reg |= SYSCON_EPIT | SYSCON_ETCS_INT_GMII;
+		reg |= SYSCON_EPIT;
+		if (device_property_read_bool(dev, "allwinner,rgmii-clk-ext"))
+			reg |= SYSCON_ETCS_EXT_GMII;
+		else
+			reg |= SYSCON_ETCS_INT_GMII;
 		break;
 	case PHY_INTERFACE_MODE_RMII:
 		reg |= SYSCON_RMII_EN;
-- 
2.53.0


