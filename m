Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BAFE606A335
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 01:17:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IbkYn5Ai;
	dkim=pass (2048-bit key) header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=2BmT9dRr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=qmFt2y1qFG8Z/f/0OwsJjRke/gX9/7vTLShsOzVks/8=; b=IbkYn5AiaK2li6
	neqD08WpPVJB8wl8n1+D8RMeRFXPguhbonbPZ4f8SFPlP0b5ZrdZQ6alEUGbXQ3HIwwkOznGvUmUh
	ZST+aHiwkhVMS4sqx7PUO4o4Hzc/S2xzZH4XB0+5DJxQnCl7NKadEzu1ak6yG/4gn44ThmKg7IW/z
	HUQKeNO5LTqrYZ0aG65mFyDcgSl9S71qB01Dd26zuW1UbrqYE4YREWW0nclJQ+I4WEtglftJcYfPp
	NzyD6f+0hNy0Etdl/BU5Wnj41S9Cr+pyT4KJ5uqhM6Qy0dNM2Xcwe5rVuvBR72c2FERExAvq7Ceum
	hlHn5tPjhOmy0msvkHbQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXq0s-00000002n6Z-03xL;
	Mon, 30 Nov 2026 01:17:02 +0000
Received: from watt.d-silva.org ([119.15.109.137] helo=www.nmnhosting.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXq0e-00000002mye-3K7p;
	Mon, 30 Nov 2026 01:16:50 +0000
Received: from Hawking.lan (hawking.lan [10.0.1.4])
	by www.nmnhosting.com (Postfix) with ESMTP id 50CB445857;
	Mon, 30 Nov 2026 12:16:37 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=d-silva.org; s=2025a;
	t=1796001397;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=qmFt2y1qFG8Z/f/0OwsJjRke/gX9/7vTLShsOzVks/8=;
	b=2BmT9dRraa/F885E6emM9nf/TpvYL4ESvQxGGWi6qlBa3481arGgHP4NB+/dQRVFwdprR4
	og5xgP+mesfwr7RLLLxwmmH+kFoLXmjj6Ma59eW20W9yfMkNrW1OGL15GWwd645TWUBQDQ
	+1PbajjoGx7iriadM/CoPIJJ5JqZIijq66XUvd6GStjHAmWK3rwyKvLWVAmfI3Efz/CY52
	3fy8mGAdwrTkTli1GN/l6KNSHouwiL5J0PBOgEWUJr4kRdgSTFNkT1WSypItCIxcahnhaj
	iWPyAzsWaWpvZXyBhMN+1z9VerLiMWJBRglPzU8QCuqVX0b3wf4SV4WZqSeiTw==
X-GPT-Reason: legitimate; This is a technical, non-promotional email
	regarding a Linux kernel patch (dt-bindings) that aligns perfectly
	with the recipient's identity (alastair@d-silva.org); the sender's
	domain (d-silva.org) matches the recipient's domain, indicating
	a personal/professional correspondence; the content is highly specific
	technical documentation without any marketing, urgency, or phishing
	indicators; and there are no suspicious links or authentication
	failures shown.
From: Alastair D'Silva <alastair@d-silva.org>
To: Vinod Koul <vkoul@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Alan Stern <stern@rowland.harvard.edu>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>
Cc: Maxime Ripard <mripard@kernel.org>,
	Andre Przywara <andre.przywara@arm.com>,
	Daniel Golle <daniel@makrotopia.org>,
	Enzo Adriano <enzo.adriano.code@gmail.com>,
	Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>,
	linux-phy@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Alastair D'Silva <alastair@d-silva.org>
Subject: [PATCH v2 2/9] dt-bindings: usb: generic-{ehci,ohci}: Add Allwinner A733
Date: Mon, 30 Nov 2026 12:16:16 +1100
Message-ID: <20261130011623.3475209-3-alastair@d-silva.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130011623.3475209-1-alastair@d-silva.org>
References: <20261130011623.3475209-1-alastair@d-silva.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_171649_456186_7C6DE051 
X-CRM114-Status: GOOD (  10.46  )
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

Add the Allwinner A733 EHCI and OHCI compatible strings to the generic
EHCI and OHCI bindings.

The A733 EHCI controller requires 5 clocks (bus EHCI, bus OHCI, OHCI
module, AHB USB SYS, and MBUS MSI-Lite2) and the OHCI controller
requires 4 clocks. Constrain the clock counts for the A733 compatibles.

Signed-off-by: Alastair D'Silva <alastair@d-silva.org>
---
 .../devicetree/bindings/usb/generic-ehci.yaml   | 17 ++++++++++++++++-
 .../devicetree/bindings/usb/generic-ohci.yaml   |  5 ++++-
 2 files changed, 20 insertions(+), 2 deletions(-)

diff --git a/Documentation/devicetree/bindings/usb/generic-ehci.yaml b/Documentation/devicetree/bindings/usb/generic-ehci.yaml
index 908b02d9175e..ae376b8d7c04 100644
--- a/Documentation/devicetree/bindings/usb/generic-ehci.yaml
+++ b/Documentation/devicetree/bindings/usb/generic-ehci.yaml
@@ -21,6 +21,7 @@ properties:
               - allwinner,sun50i-h616-ehci
               - allwinner,sun55i-a523-ehci
               - allwinner,sun5i-a13-ehci
+              - allwinner,sun60i-a733-ehci
               - allwinner,sun6i-a31-ehci
               - allwinner,sun7i-a20-ehci
               - allwinner,sun8i-a23-ehci
@@ -98,7 +99,7 @@ properties:
 
   clocks:
     minItems: 1
-    maxItems: 4
+    maxItems: 5
     description: |
       In case the Renesas R-Car Gen3 SoCs:
         - if a host only channel: first clock should be host.
@@ -217,6 +218,20 @@ allOf:
       required:
         - access-controllers
         - clocks
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: allwinner,sun60i-a733-ehci
+    then:
+      properties:
+        clocks:
+          minItems: 5
+    else:
+      properties:
+        clocks:
+          minItems: 1
+          maxItems: 4
 
 unevaluatedProperties: false
 
diff --git a/Documentation/devicetree/bindings/usb/generic-ohci.yaml b/Documentation/devicetree/bindings/usb/generic-ohci.yaml
index 7a8c3c231815..65d057f247fe 100644
--- a/Documentation/devicetree/bindings/usb/generic-ohci.yaml
+++ b/Documentation/devicetree/bindings/usb/generic-ohci.yaml
@@ -21,6 +21,7 @@ properties:
               - allwinner,sun50i-h616-ohci
               - allwinner,sun55i-a523-ohci
               - allwinner,sun5i-a13-ohci
+              - allwinner,sun60i-a733-ohci
               - allwinner,sun6i-a31-ohci
               - allwinner,sun7i-a20-ohci
               - allwinner,sun8i-a23-ohci
@@ -210,7 +211,9 @@ allOf:
       properties:
         compatible:
           contains:
-            const: rockchip,rk3588-ohci
+            enum:
+              - allwinner,sun60i-a733-ohci
+              - rockchip,rk3588-ohci
     then:
       properties:
         clocks:
-- 
2.53.0


