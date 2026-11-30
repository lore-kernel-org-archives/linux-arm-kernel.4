Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1977606A327
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 01:30:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HuXdJfvW;
	dkim=pass (2048-bit key) header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=QANpcQFo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=MA5x3PHY/2tsJdcpsk2dSqOmTriXkHFwFYAAHbLRrDw=; b=HuXdJfvWaVWGs5
	dE/qhrkJb47WK0ZIgYjgFYbZM3rHq0x5VMqYXN+mHSM2LdeoVP6a2SvlH8TZ56OSPpK4oyI6iW7j/
	/MERBaU5eBxOq1VhKUuwzKJrDE2uwocP/MOr0jZOSm4rxFFuu2mDB+WaZB8SLNccRbXN6RYv/IGWD
	1OgDbKkJx7Onzoq7Z5QOjtMh7DwSkqx/2AD0JJTt/sPo00I4Qo4WUae5KDOE9BPm2HWfHqa7nsDEd
	V36jgfH+vCqFBeHvt4dkqtr1ePaqSV7+KVjeB4+3UH4sFwOyhqxr0nKyayhgulevtp6LwwrLaQ+dS
	OFOlTXOA7a1DJy8kOdiQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXqDv-00000002pf5-2yEB;
	Mon, 30 Nov 2026 01:30:31 +0000
Received: from watt.d-silva.org ([119.15.109.137] helo=www.nmnhosting.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXqDr-00000002pdl-3Vd9
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 01:30:30 +0000
Received: from Hawking.lan (hawking.lan [10.0.1.4])
	by www.nmnhosting.com (Postfix) with ESMTP id 5E11145857;
	Mon, 30 Nov 2026 12:30:17 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=d-silva.org; s=2025a;
	t=1796002217;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=MA5x3PHY/2tsJdcpsk2dSqOmTriXkHFwFYAAHbLRrDw=;
	b=QANpcQFoJEuD1bwlIw/2ltzpEgrHXovT+gut1rF6O/pI2ymDU88Xsnwgg2JAfiaYMem64n
	2Iq9tXBJw9Pl8cNPWg3bomqHliKiIH8YZV7zVrqtuTdwQzahzhHogy2RWu3QTwstPN+XKX
	L22/zvVGJTDQbyxgVf6fj6peX1VrthXxWB+5+dCXIfVn02KiSOi78nF/znR1ae2s/Re8XA
	zyvC1T0ZyFJdU7ToCc4G1lMDPm5TyYuR5gkNGRN3iaxWA30/+SUpETNC4c9XK6WOtwRfpe
	dNf6XlFAJWEMefqaG2Ux2KK+UWvUjXLaTsNgeuLeqgXyCA62VN8Mhz94YDOGwg==
X-GPT-Reason: This email is classified as legitimate personal/professional
	correspondence. The sender (alastair@d-silva.org) exactly matches
	the intended recipient mailbox (alastair@d-silva.org), and the
	content is a technical software patch related to hardware drivers
	(Allwinner A733 SoC). There are no phishing indicators, no external
	links, no sense of urgency, and the technical subject matter is
	consistent with a developer's workflow.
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
Subject: [PATCH v2 2/7] dt-bindings: net: allwinner,sun8i-a83t-emac: Add A733 MSI-Lite0 clocks
Date: Mon, 30 Nov 2026 12:29:57 +1100
Message-ID: <20261130013002.3513695-3-alastair@d-silva.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130013002.3513695-1-alastair@d-silva.org>
References: <20261130013002.3513695-1-alastair@d-silva.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_173028_261212_939C7224 
X-CRM114-Status: UNSURE (   9.88  )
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

On the Allwinner A733 SoC, GMAC0 sits behind the shared MSI-Lite0 bus
fabric, which is gated by ahb-msi-lite0 and mbus-msi-lite0. Without
consumers holding references to these gates, clk_disable_unused() shuts
down the shared fabric and breaks GMAC0 link-up and DMA.

Allow ahb-msi-lite0 and mbus-msi-lite0 as additional clocks on
allwinner,sun60i-a733-gmac210 so masters behind MSI-Lite0 can reference
them directly instead of marking the clocks critical in the CCU driver.

Assisted-by: LLM
Signed-off-by: Alastair D'Silva <alastair@d-silva.org>
---
 .../devicetree/bindings/net/allwinner,sun8i-a83t-emac.yaml  | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/net/allwinner,sun8i-a83t-emac.yaml b/Documentation/devicetree/bindings/net/allwinner,sun8i-a83t-emac.yaml
index 7ff467dbeab9..28ca217157fe 100644
--- a/Documentation/devicetree/bindings/net/allwinner,sun8i-a83t-emac.yaml
+++ b/Documentation/devicetree/bindings/net/allwinner,sun8i-a83t-emac.yaml
@@ -71,7 +71,7 @@ properties:
 
   clocks:
     minItems: 1
-    maxItems: 3
+    maxItems: 5
 
   clock-names:
     minItems: 1
@@ -79,6 +79,8 @@ properties:
       - const: stmmaceth
       - const: mbus
       - const: ptp_ref
+      - const: ahb-msi-lite0
+      - const: mbus-msi-lite0
 
   phy-supply:
     description: PHY regulator
@@ -335,8 +337,10 @@ allOf:
           minItems: 4
         clocks:
           minItems: 3
+          maxItems: 5
         clock-names:
           minItems: 3
+          maxItems: 5
         resets:
           minItems: 2
         reset-names:
-- 
2.53.0


