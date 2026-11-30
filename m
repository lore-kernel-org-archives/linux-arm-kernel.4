Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA2B9606A325
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 01:30:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=b2C8y9pw;
	dkim=pass (2048-bit key) header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=vu3WutAZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=TZXxkVXZTOFbnCNPiy6ws/MamDxJtm2w9eWA0/yYjvg=; b=b2C8y9pwikLWBu
	yqd/WN5InFvDG7FsnFzMBbFWcCqeFdmqAV1RWap2oeYDiMaI/YSccgWNk1Q4slWCBrRbZk8NEkBdh
	dCxWfSqCuDtA02H94UfGfgyZ1WMg2OgpmNMvLDdtNyuOJr9R92i4LyiBEccGSHE/9OA6E+BiLNPqQ
	xQsZnjKD0krN57J9G1W1ydYh2lGuBqw3dwAmlD2ohp0+50GjkAaGUNs9wBGOXPDWSbavAfZiR3Q3y
	WVPMhjeI6AuOc6yxCts1Gb3KiCOHP0oUzKfcEoqGK0h63ybb+BZbyKI5N6JBDn8Ss6lqsusNJ1fRU
	UDnGTlfNmGZy3qM5dEyA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXqDv-00000002pel-01uD;
	Mon, 30 Nov 2026 01:30:31 +0000
Received: from watt.d-silva.org ([119.15.109.137] helo=www.nmnhosting.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXqDi-00000002paY-3gWd
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 01:30:20 +0000
Received: from Hawking.lan (hawking.lan [10.0.1.4])
	by www.nmnhosting.com (Postfix) with ESMTP id 1D41C42A36;
	Mon, 30 Nov 2026 12:30:11 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=d-silva.org; s=2025a;
	t=1796002211;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=TZXxkVXZTOFbnCNPiy6ws/MamDxJtm2w9eWA0/yYjvg=;
	b=vu3WutAZeKjwUbMYQ/AlzwecWNG9jfczfHPFGHUFmyeet2VHSd8CJk3vH9kZYwkwy1AiK4
	s2YvAyZgr8ZRXhjIbIEFFoaxDGSG7cvofWp4tzyC208nm9Xy5LDG2YHiomitBhwLs18JBw
	hnw9V9/1L7zqYkE5yA5qTGNObnUQCc0fVyFTMYhAVi23Z+IRJhxCY3E6k5FHZCLS4A9Edr
	jccdc8u3yzJ/XUJTxNGXBYMwDaNXShsyu67VWgdgyisxF0IGCTdXc4ySpxAdGQS0oEjqsH
	9ka+8oc13OmEpVPJDW5c9tsOMy4ff3AGNn+QA0OGJ7VjxZ42dmGpgVq3jDu3GQ==
X-GPT-Reason: This email is classified as legitimate personal/technical
	correspondence. The sender (alastair@d-silva.org) perfectly matches
	the intended mailbox (alastair@d-silva.org), and the content is
	a technical software patch related to hardware drivers (dt-bindings,
	net: allwinner). There are no phishing indicators, no suspicious
	links, no urgency tactics, and the "Assisted-by: LLM" tag suggests
	a developer workflow rather than a scam.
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
Subject: [PATCH v2 1/7] dt-bindings: net: allwinner,sun8i-a83t-emac: Add allwinner,rgmii-clk-ext
Date: Mon, 30 Nov 2026 12:29:56 +1100
Message-ID: <20261130013002.3513695-2-alastair@d-silva.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130013002.3513695-1-alastair@d-silva.org>
References: <20261130013002.3513695-1-alastair@d-silva.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_173019_065463_1ED3628F 
X-CRM114-Status: UNSURE (   9.18  )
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Boards such as the Orange Pi 4 Pro wire the external PHY's 125 MHz
CLK_OUT to the MAC's RGMII TX clock input rather than using the MAC's
internal GMII TX clock, and stall on 1 Gbps TX unless the glue register
selects external GMII clocking.

Add the boolean allwinner,rgmii-clk-ext property so boards can select
the external RGMII TX clock while preserving internal GMII clocking as
the default.

Assisted-by: LLM
Signed-off-by: Alastair D'Silva <alastair@d-silva.org>
---
 .../devicetree/bindings/net/allwinner,sun8i-a83t-emac.yaml  | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/Documentation/devicetree/bindings/net/allwinner,sun8i-a83t-emac.yaml b/Documentation/devicetree/bindings/net/allwinner,sun8i-a83t-emac.yaml
index fa28df89b48e..7ff467dbeab9 100644
--- a/Documentation/devicetree/bindings/net/allwinner,sun8i-a83t-emac.yaml
+++ b/Documentation/devicetree/bindings/net/allwinner,sun8i-a83t-emac.yaml
@@ -104,6 +104,12 @@ properties:
     description:
       Internal RGMII PHY RX clock delay chain value in ps.
 
+  allwinner,rgmii-clk-ext:
+    type: boolean
+    description:
+      Use the external 125 MHz RGMII TX clock provided by the PHY instead
+      of the internal MAC GMII clock.
+
 required:
   - compatible
   - reg
-- 
2.53.0


