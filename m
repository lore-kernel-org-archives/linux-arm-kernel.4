Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5890B606A692
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 08:54:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=j3V5KVg6;
	dkim=pass (2048-bit key) header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=ZGfZk8nu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=W/XYCIN8fhq0+mcrtZle8D2yifv5ZpRKuAi1cAjVb4I=; b=j3V5KVg6DHOzvk
	8BiuesITDOnZoHH+IhKXL0ipH1wwGgVbhqcByBqn+N+eVveZ2sgQTNkdP/EzCeQ4iudvwiJ0qG3Bi
	qSe9iCCe/F4SpgOKIWcUMLB1iSZYWYkJq4+QUav/qpIMiOOPnAmVBL/JPWO8jjq7I3eu5udq6Ky4g
	6cyz1apzZwM4yyAVhC7d4/0NUe5vzfgfA8LbKtf+Any7JfYG7s2C8Za1yprB8zKUH93YsNwaM1g4I
	x8nj32xYM5cNafdBjAui0UFYuBx3HTeO1DQ7MFlodhH2Nz/lBCpnBjpgB8t7I9vZUfR9nn1j+U2EZ
	jMHfD5G/OzoH7T6mnL3A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbwOy-000000007LC-21Wc;
	Fri, 11 Dec 2026 08:54:52 +0000
Received: from watt.d-silva.org ([119.15.109.137] helo=www.nmnhosting.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbwOv-000000007Jv-035D
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 08:54:50 +0000
Received: from Hawking.lan (hawking.lan [10.0.1.4])
	by www.nmnhosting.com (Postfix) with ESMTP id D5047407A6;
	Fri, 11 Dec 2026 19:54:40 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=d-silva.org; s=2025a;
	t=1796979280;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=W/XYCIN8fhq0+mcrtZle8D2yifv5ZpRKuAi1cAjVb4I=;
	b=ZGfZk8nuL2X1wDMiHrPr/Q9uy8AU0UGheXba6udyNJ84TBEs+4HaL4R3+nwo50Pkr/L291
	67PAftgMbm6GG5Sdu+5AX43UsHCEPCPT8gtvbaYutD9qJ5BGm01NwxN7O14Th8z4s0JyIZ
	RutE34kIjfYn8inwVn0sVH6T6m7VWkXsyizC7qaC0OgCZHjhCftZCrPQixZqOl0BoewgXD
	EU7pbtJeJ7gUENQlRasebWDRz0i8Ifn2FXih4GRGfIsTj+GCGZwSNa8SJ7c7IFBHmzZTiG
	7cpbnbZA5N+hqaKAMbU8R3AoTrMUZMBR+Ib0g4XMYphJ7xQ6hr8KhbnyzqdqPg==
X-GPT-Reason: legitimate personal/professional correspondence;
	the email is a technical patch submission (Linux kernel style)
	regarding "dt-bindings: arm: sunxi" which is highly relevant to
	the personal/professional domain of the recipient; the sender "alastair@d-silva.org" perfectly
	matches the personal mailbox "alastair@d-silva.org" provided in
	the environment context; there are no phishing indicators, no urgent
	scare tactics, and the content is a standard technical contribution
	with a clear "Signed-off-by" and "Acked-by" (robh@kernel.org)
	structure.
From: Alastair D'Silva <alastair@d-silva.org>
To: Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Andre Przywara <andre.przywara@arm.com>,
	Enzo Adriano <enzo.adriano.code@gmail.com>,
	Maxime Ripard <mripard@kernel.org>,
	Alastair D'Silva <alastair@d-silva.org>
Subject: [PATCH v4 1/2] dt-bindings: arm: sunxi: Add Xunlong OrangePi 4 Pro
Date: Fri, 11 Dec 2026 19:54:29 +1100
Message-ID: <20261211085430.3084217-2-alastair@d-silva.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211085430.3084217-1-alastair@d-silva.org>
References: <20261211085430.3084217-1-alastair@d-silva.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_005449_271635_FED55430 
X-CRM114-Status: UNSURE (   8.40  )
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Document the Xunlong OrangePi 4 Pro board compatible.

Signed-off-by: Alastair D'Silva <alastair@d-silva.org>
Acked-by: Rob Herring (Arm) <robh@kernel.org>
---
 Documentation/devicetree/bindings/arm/sunxi.yaml | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/sunxi.yaml b/Documentation/devicetree/bindings/arm/sunxi.yaml
index cd97a0886dee..51be4b6e5be9 100644
--- a/Documentation/devicetree/bindings/arm/sunxi.yaml
+++ b/Documentation/devicetree/bindings/arm/sunxi.yaml
@@ -1036,6 +1036,11 @@ properties:
           - const: xunlong,orangepi-4a
           - const: allwinner,sun55i-t527
 
+      - description: Xunlong OrangePi 4 Pro
+        items:
+          - const: xunlong,orangepi-4-pro
+          - const: allwinner,sun60i-a733
+
       - description: Xunlong OrangePi Lite
         items:
           - const: xunlong,orangepi-lite
-- 
2.53.0


