Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74B98606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 08:52:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uSblE4RJ;
	dkim=pass (2048-bit key) header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=IcRBz6H+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=DhUAXsZ8GIb1fV5v/dlPtpgoSBNVB5vTdcU2/ZDwX5w=; b=uSblE4RJNsyhcr
	d4iySoPbHayB1UEECreBI6mvoVOfSYSQitJpSmWIe1u1L2Qme7Zn9A4gYyZwapMsyAZgCJRLIdr/+
	mRAFoc/LzQzkvY46cgXmS5LDvrCzEDJ3++vHBeQ9F/nDHlJrMORAL9DUuLaGe9zABKjNVYCfnvL1t
	h51lcghhJGuU9YsyfF57p+yKinKOuKTkICrbSmnmg45Jm8JuRu5kbXPcZuR7ft0NTg4bfyCcat8V9
	8NwoDq3s2OVAIFK2WSXT1NThX15XLQZNYT6FBHs8voD6dh7l/8xcVUrbIJ8hCQKGs2pjyPo9nkBSy
	YdRoCoHvqLHBDc+uuqbA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbZt5-0000000EEop-3K2l;
	Thu, 10 Dec 2026 08:52:27 +0000
Received: from stravinsky.debian.org ([2001:41b8:202:deb::311:108])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbZt1-0000000EEnn-40SV
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 08:52:25 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=debian.org;
	s=smtpauto.stravinsky; h=X-Debian-User:Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=DhUAXsZ8GIb1fV5v/dlPtpgoSBNVB5vTdcU2/ZDwX5w=; b=IcRBz6H+J6rJ/+yth9S/sdPjKf
	9jneCJSOCjh3k7jZox+NGtqsk4vUXloozNR6+2n1SWmokEjQuTvWMcjvQZLJSiEIxcoLzP0u3ikym
	oQozHH4rC5NN8h+ApevEFHq02O9NY2IKF4bIV7fJ/B+n3CSbco+pj3UYQVqP1QL/9lwXzf26vevy3
	rMqmvq9hQmaCJCXyCCInnzcMt74P3lUIP4QbgA2UHRCyeRmfiq2Jw2VaGuMoxNQn0BUuDadu1oaiC
	daSWv9IrH3SQ2Wp7tmryObcJIJ38guZJQXuBJcX4HNcYy8+9y5FhVqYU/EmRmsIg5ohl2BUV7Ax/Q
	REoQYwnw==;
Received: from authenticated-user
	by stravinsky.debian.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
	(Exim 4.96)
	(envelope-from <emfox@debian.org>)
	id 1xbZsr-000Pon-2s;
	Thu, 10 Dec 2026 08:52:15 +0000
From: Emfox Zhou <emfox@debian.org>
To: Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>
Cc: Daniel Palmer <daniel@thingy.jp>,
	Romain Perier <romain.perier@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-watchdog@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/2] dt-bindings: watchdog: add the MStar M7642 watchdog
Date: Thu, 10 Dec 2026 16:51:54 +0800
Message-ID: <20261210085155.7-2-emfox@debian.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261210085155.7-1-emfox@debian.org>
References: <20261210085155.7-1-emfox@debian.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Debian-User: emfox
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_005223_993988_EF3249DB 
X-CRM114-Status: GOOD (  12.44  )
X-Spam-Score: -4.4 (----)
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

The watchdog built into the MStar M7642 (MediaTek MT9652) TV SoC runs off
the 12 MHz crystal; the timeout is a 32-bit tick count split across two
16-bit registers and the current count cannot be read back.

Signed-off-by: Emfox Zhou <emfox@debian.org>
---
 .../bindings/watchdog/mstar,m7642-wdt.yaml    | 38 +++++++++++++++++++
 MAINTAINERS                                   |  1 +
 2 files changed, 39 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/watchdog/mstar,m7642-wdt.yaml

diff --git a/Documentation/devicetree/bindings/watchdog/mstar,m7642-wdt.yaml b/Documentation/devicetree/bindings/watchdog/mstar,m7642-wdt.yaml
new file mode 100644
index 000000000000..379defd165ac
--- /dev/null
+++ b/Documentation/devicetree/bindings/watchdog/mstar,m7642-wdt.yaml
@@ -0,0 +1,38 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/watchdog/mstar,m7642-wdt.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: MStar M7642 watchdog
+
+maintainers:
+  - Emfox Zhou <emfox@debian.org>
+
+description: |
+  The watchdog built into the MStar M7642 (MediaTek MT9652) TV SoC.  It runs
+  off the 12 MHz crystal, the timeout is programmed as a 32-bit tick count and
+  the current count cannot be read back.
+
+allOf:
+  - $ref: watchdog.yaml#
+
+properties:
+  compatible:
+    const: mstar,m7642-wdt
+
+  reg:
+    maxItems: 1
+
+required:
+  - compatible
+  - reg
+
+additionalProperties: false
+
+examples:
+  - |
+    watchdog@1f006000 {
+        compatible = "mstar,m7642-wdt";
+        reg = <0x0 0x1f006000 0x0 0x40>;
+    };
diff --git a/MAINTAINERS b/MAINTAINERS
index 2f49dfb82fa2..964739c08ede 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -3336,6 +3336,7 @@ F:	drivers/clk/mstar/
 F:	drivers/clocksource/timer-msc313e.c
 F:	drivers/gpio/gpio-msc313.c
 F:	drivers/rtc/rtc-msc313.c
+F:	drivers/watchdog/mstar_wdt.c
 F:	drivers/watchdog/msc313e_wdt.c
 F:	include/dt-bindings/clock/mstar-*
 F:	include/dt-bindings/gpio/msc313-gpio.h

base-commit: 36727e33dc6a7655d52370afb22696a0b418d70c

