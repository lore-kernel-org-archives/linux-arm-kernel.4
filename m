Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E12DF606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 26 Dec 2026 11:50:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Adbfv+BI;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nu2yRhND
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=dGzg69mK+qvQBsx3agLCUdPsNoYICN0oQDPYY0sQ1Ww=; b=Adbfv+BInwHWWliMbh4umiwWFK
	fgBsPCZA3K6Fq/I9Ko+Dv8KX2+nkhDgAJucFI/+104va3v63GHcFxEdHTkPlShHFdCtE3tz+gSfVW
	T+0Kkv3q9mH0xDozkzsFXtkIU1FuLSU/MLEVSGmbpYk6GeOkrxjNwTUUs1BZexLDbrEokSKVD1y+V
	6SS4KxxeXSs6YZ9E42AHG/b0QOEwIhFjg0275bC3Yt+HSSFqZpg7asP8Zg+Xh+SHumixcNdC0kJUh
	ET51oQbffya1/3H+xsuNcr0WHU0Jbz2Q1s8z55lns0tLGwBuPY8p4V9V2gCZaY1VI7IOndNx0Bdj/
	nZJhfUvw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhQIC-0000000HPIg-3gs1;
	Sat, 26 Dec 2026 11:50:32 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhQHm-0000000HP36-40HK;
	Sat, 26 Dec 2026 11:50:07 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 67B4361200;
	Sat, 26 Dec 2026 11:50:06 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798285806;
	b=FOkUXO4ICG2BHX6cb7XvzVQJCADMjJvoafHvP9nyKsD6PgLkehcoromRfSK/3ks8XJ7L
	 dhhvQmw6itS0MphA8owVJ9q1TmLdptGG0Zb/p/I6TPzWCmEG94DddyC8nFIc7VcE1UoGx
	 u4EVJwGVWEjjopjoYKSFVOZPj9lphcOn/scvxyH/6sxbgqOuz0J9SZGz8kOCE4rPI/L+C
	 qPsm42stBLzpft044GYKam4QiWtHhryh6ur2L6qoDtFAeYLGoDg7vlSUIQFJskF0WbT8V
	 NWMvonn39bsgJKmgad8Er9oaf5a3OjirBfrsh9HbBCMLEwg6IAUvmUVjQRhUYve34kw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798285806;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=dGzg69mK+qvQBsx3agLCUdPsNoYICN0oQDPYY0sQ1Ww=;
	b=S0xavm2No+LRLxPXnx25yVF78BrndtsFV2w302kErYRWB41aDGUP6MJUH4BqAlIw0K8Y
	 PJ+x7qmW0GzA63bR6fmPKvfr385ml3624s6TJdc3tr4NpCuF/5Kc+zOVGx6WRgj/m1Vba
	 WY/W6CeaEMn+qsqsbKSTpQ8aFByhWQiXftoYPXicaP3LF8REQ0pe1CnIc5M+fvk1f4KLE
	 V6/04Dj+qT31sAgmhXS/AO2yOGe/1J4dtOD7qhpZDWgMLKkj4iN+hyd/q9rVMWkhDUEK4
	 D9r1JcwVyWm0tABUkmEbF0i7zc/FsznpvK1/f0TGeBtFtFmZaaq3iwUCEq6751XczYQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 197C41F008B4;
	Sat, 26 Dec 2026 11:50:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798285806;
	bh=dGzg69mK+qvQBsx3agLCUdPsNoYICN0oQDPYY0sQ1Ww=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Nu2yRhNDPs/CXZv3RLkOQgfEb+VtPrJFUJULQJKT5hxPANOoNyBBY010nY58DRMO9
	 1aEUJY0YfarmQltr92U/htftoGNQEWw7TnRi1s0WNYnyxY9v2q1hZKkQCewA6NAdIt
	 dHKigRC/IOUgJ3GDkb9xonni6osfBz+nogQD9rAEkA8gezkRunVKJK52mPd647FmvJ
	 X0KmYtwH/WWlGVripZBOFJrfmMvelqtASiPS9bVLBQy1Nys1Zp0Ap407O/dCOA3Idk
	 w8pLQzG3YhEKxVYvw2ieLoXPSVMwt1I3WVnH/2GCwherv3F/E7v0kqgut8L4A8m9Ay
	 VZM3M6U8ueJtQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 994CC57C98;
	Sat, 26 Dec 2026 11:50:04 +0000 (UTC)
From: Jiang Tianyou via B4 Relay <devnull+jiangtianyou189.gmail.com@kernel.org>
Date: Sat, 26 Dec 2026 11:50:03 +0000
Subject: [PATCH v5 1/5] dt-bindings: phy: samsung,usb2-phy: Describe
 Exynos7420 HSIC
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261226-phy-samsung-usb2-exynos7420-hsic-v5-1-e116e4d745e1@gmail.com>
References: <20261226-phy-samsung-usb2-exynos7420-hsic-v5-0-e116e4d745e1@gmail.com>
In-Reply-To: <20261226-phy-samsung-usb2-exynos7420-hsic-v5-0-e116e4d745e1@gmail.com>
To: robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, 
 vkoul@kernel.org, peter.griffin@linaro.org, s.nawrocki@samsung.com
Cc: m.szyprowski@samsung.com, linux-arm-kernel@lists.infradead.org, 
 neil.armstrong@linaro.org, linux-kernel@vger.kernel.org, 
 linux-samsung-soc@vger.kernel.org, devicetree@vger.kernel.org, 
 alim.akhtar@samsung.com, linux-phy@lists.infradead.org, mani@kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798285802; l=3700;
 i=jiangtianyou189@gmail.com; s=default; h=from:subject:message-id;
 bh=2NedlvrIAUpRh+PBdxlsajd+/7pDlHZvROGUsRVKVqE=;
 b=aAGkyEsUO/YNs7veM5Gfd7/ChTWMb+HHcQ6dfVdGSXoZiKIspu/IkQC8nHByBKnI/m6lyPmu/
 LickTJ4zIOMA08dj0+jpIKAEyilGIJ3hVf2T2OXN4kXSjUpvhrz03PF
X-Developer-Key: i=jiangtianyou189@gmail.com; a=ed25519;
 pk=4uLehdKTyYvyZDq7e33C2k5cY7Jo95krjI//yU5NOKo=
X-Endpoint-Received: by B4 Relay for jiangtianyou189@gmail.com/default with
 auth_id=1914
X-Original-From: Jiang Tianyou <jiangtianyou189@gmail.com>
Content-Transfer-Encoding: 7bit
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Reply-To: jiangtianyou189@gmail.com
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	FREEMAIL_REPLYTO_END_DIGIT,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Jiang Tianyou <jiangtianyou189@gmail.com>

Exynos7420 exposes a single host HSIC PHY at index zero. Describe the
reference and bus clocks, three bridge clocks and four functional
clocks. Isolation uses a PMU bit and there is no mode switch. Keep the
two-clock interface on older SoCs. The internal HSIC link has no VBUS.

Samsung's downstream exynos7420.dtsi lists all nine gates on the EHCI,
OHCI and USB2 PHY nodes. The clock provider IDs live in the separate
Exynos7 FSYS0 clock series. Keep the nine-clock interface here while
downstream clock ownership continues to be reviewed.

Signed-off-by: Jiang Tianyou <jiangtianyou189@gmail.com>
---
 .../devicetree/bindings/phy/samsung,usb2-phy.yaml  | 53 +++++++++++++++++++++-
 1 file changed, 51 insertions(+), 2 deletions(-)

diff --git a/Documentation/devicetree/bindings/phy/samsung,usb2-phy.yaml b/Documentation/devicetree/bindings/phy/samsung,usb2-phy.yaml
index 7db7605..52acb9e 100644
--- a/Documentation/devicetree/bindings/phy/samsung,usb2-phy.yaml
+++ b/Documentation/devicetree/bindings/phy/samsung,usb2-phy.yaml
@@ -20,6 +20,7 @@ description: |
     2 - HSIC0 ("hsic0"),
     3 - HSIC1 ("hsic1"),
   Exynos3250 has only USB device phy available as phy 0.
+  Exynos7420 has only the HSIC PHY available as phy 0.
 
   Exynos4210 and Exynos4212 use mode switching and require that mode switch
   register is supplied.
@@ -32,17 +33,34 @@ properties:
       - samsung,exynos4x12-usb2-phy
       - samsung,exynos5250-usb2-phy
       - samsung,exynos5420-usb2-phy
+      - samsung,exynos7420-usb2-phy
       - samsung,s5pv210-usb2-phy
 
   clocks:
+    minItems: 2
     items:
-      - description: PHY module gate clock.
-      - description: Reference rate clock of PHY module.
+      - description: PHY module gate clock
+      - description: PHY reference clock
+      - description: USB high speed AHB bus clock
+      - description: USB high speed AHB to AXI bridge clock
+      - description: USB high speed AXI upsizer clock
+      - description: HSIC PLL output gate at 480 MHz
+      - description: USB host clock at 48 MHz
+      - description: HSIC free-running clock at 60 MHz
+      - description: HSIC PHY clock at 60 MHz
 
   clock-names:
+    minItems: 2
     items:
       - const: phy
       - const: ref
+      - const: ahb
+      - const: ahb2axi
+      - const: axius
+      - const: hsic
+      - const: usbhost
+      - const: free
+      - const: hsic_phy
 
   "#phy-cells":
     const: 1
@@ -73,6 +91,25 @@ required:
   - samsung,pmureg-phandle
 
 allOf:
+  - if:
+      properties:
+        compatible:
+          const: samsung,exynos7420-usb2-phy
+    then:
+      properties:
+        clocks:
+          minItems: 9
+        clock-names:
+          minItems: 9
+        samsung,sysreg-phandle: false
+        vbus-supply: false
+    else:
+      properties:
+        clocks:
+          maxItems: 2
+        clock-names:
+          maxItems: 2
+
   - if:
       properties:
         compatible:
@@ -100,3 +137,15 @@ examples:
         samsung,sysreg-phandle = <&sysreg_system_controller>;
         samsung,pmureg-phandle = <&pmu_system_controller>;
     };
+
+  - |
+    phy@15530000 {
+        compatible = "samsung,exynos7420-usb2-phy";
+        reg = <0x15530000 0x100>;
+        #phy-cells = <1>;
+        clocks = <&phy_aclk>, <&hsic_ref>, <&ahb>, <&ahb2axi>, <&axius>,
+                 <&hsic_480m>, <&host_48m>, <&freeclk>, <&phyclk>;
+        clock-names = "phy", "ref", "ahb", "ahb2axi", "axius",
+                      "hsic", "usbhost", "free", "hsic_phy";
+        samsung,pmureg-phandle = <&pmu_system_controller>;
+    };

-- 
2.98.0



