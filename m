Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F82C606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 09:06:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=q+JX8708;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KFF0FRJ/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Yk+oihyr20S/5UGqENdF1uKWyo9g9BYenIzAqfz6FUk=; b=q+JX8708bxrZ7jISViPeDZC2ru
	RBIZRDZ9irgwQ7REyrqft1QEl6kP5P0a/r8Guse+jDmSbp9KMQ1yGNfLWrXai3AJD/hjrNK0Ffs0B
	YEDmRT64BPKN/zZc9QJXDfjI9WO3dInjNoGUMj0ER8bu1NbhNCPM2k1JIil9j6wlsHaLNaMfjtDe+
	iQdx9CgNJZG4Gq0wBeI5SsU77QgsLTFp8AqFXdJz2H/TKpk5A3ThAFNY5uEyaL1Y1liaiWIZ3V8Rf
	WeshcKqollTt4mKoJxpYqxacsCMOAzqHeW3Pw3guCqtfQSNA8P9sQ1ndreaMTuznM3YED8W+McX1s
	PrAyG2zw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfCrn-00000005tUJ-1hVJ;
	Sun, 20 Dec 2026 09:06:07 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfCrM-00000005tAz-0WuL;
	Sun, 20 Dec 2026 09:05:40 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B055C4140B;
	Sun, 20 Dec 2026 09:05:39 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797757539;
	b=ynFAIqWW4v6vf5IOK8UocPJFxK7L/A86XSJm9UBwrHqf0zR0WS+gPBPCW8ZelnhAWYfa
	 WNEgrRfUfd3OsavyYXlAsvsNQzf7QrykwuA2r1jJVbILABZgYkNNUru430E2EJ36vE6tU
	 Ghd1DpNQN6ytBn6E2MuCoQmb4hDMGf4ASeajabUmOSjY6SU1ovximhZWon7bJIY1AoyjI
	 Aloz4dPmv3dix9+hw0SU5w8Io+A28T8gmEGiZlRt/+QOBdMyoxMy3KjCxiXf5rue+FWp8
	 uZjRcNd+YBC5poAJyqseUug6S1Yslf1Ero+KmQXzaCACPdXD8PkND5uErsV+Z77YFbQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797757539;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Yk+oihyr20S/5UGqENdF1uKWyo9g9BYenIzAqfz6FUk=;
	b=V1NFOBHpdujmZ4QcQbYb8LSxUmgrifmM5KYzSJOfARCaDQ03NmV47yjngrPyzz0dU6rQ
	 W5rIlscbV2tY6rPhoO+jZV1tErvp8TZn77UQz0GW7vgo4Moh5+ZmT5l+Nu3FcJOxUUgAf
	 lguLY+dz5y9hMp3GOUnoj4WOdltOWBHfMp14Ow1TAfzVkveYkG45dVgAch3mgK/JJQ3Ys
	 CM0hgU4IvLUQTNyDAWExIYR8E7vO/H7VG2Vi5E672qDHxFb+jX5JQL5IoD7RxSFSZkwbm
	 Vp4TVQT8fH3tAnaEQp0RM+A0eE6kfRa6TMSBkS2xz+2UGKmDbsdlOeW/o9jGFOcerhg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0E1861F00AEF;
	Sun, 20 Dec 2026 09:05:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797757539;
	bh=Yk+oihyr20S/5UGqENdF1uKWyo9g9BYenIzAqfz6FUk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=KFF0FRJ/sYhikd1IbEtwLfL8S8e+v9ot5lwLv8pnxAt5n1aX4GyW4oOKmA2JeAcJi
	 CsnE+ZdbCZx2sAFXSAwpIoUnUSWgQRVgaSu3Qcb16oSK8NUy/swyr29FfyH83jxe5A
	 qvNCmGQtK00Zif2yST8q+PMO7SzRQLYJx+YUOOddnwzFIm+9m7lYhGe+T/jrPYmFFu
	 SNNtV/u1oI0bHzN8eBRAxBUHP9lKsuofwjU3AFGLKz6qAo7q/fy79OffWU0m1y24I6
	 5OtslhnR1fqbM/3dyCMmuiYU7vZGS+7NPSe4rCqp9gHTTayzijTmsRkZP/5p+3G0EL
	 /wRDfZaPHGbiQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8DDD155C10;
	Sun, 20 Dec 2026 09:05:35 +0000 (UTC)
From: Jiang Tianyou via B4 Relay <devnull+jiangtianyou189.gmail.com@kernel.org>
Date: Sun, 20 Dec 2026 09:05:36 +0000
Subject: [PATCH 3/4] dt-bindings: phy: samsung,usb2-phy: Describe
 Exynos7420 HSIC
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261220-phy-samsung-usb2-exynos7420-hsic-v1-3-42e5517ef001@gmail.com>
References: <20261220-phy-samsung-usb2-exynos7420-hsic-v1-0-42e5517ef001@gmail.com>
In-Reply-To: <20261220-phy-samsung-usb2-exynos7420-hsic-v1-0-42e5517ef001@gmail.com>
To: robh@kernel.org, jbrunet+clk@baylibre.com, krzk+dt@kernel.org, 
 vkoul@kernel.org, sboyd@kernel.org, s.nawrocki@samsung.com, 
 cw00.choi@samsung.com, conor+dt@kernel.org, bmasney+clk@redhat.com, 
 peter.griffin@linaro.org
Cc: neil.armstrong@linaro.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, m.szyprowski@samsung.com, 
 alim.akhtar@samsung.com, linux-clk@vger.kernel.org, mani@kernel.org, 
 linux-phy@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
 linux-samsung-soc@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797757533; l=3393;
 i=jiangtianyou189@gmail.com; s=default; h=from:subject:message-id;
 bh=t2r4oRoPsMFhjjv1TMF3vi3NSTilgoh7VK2CiKUcnFs=;
 b=4nrNqFFjDuR4HFr4OMRGdY75E/qg9+ucSs8xDF2p23WFifn5XSw2Gjb90+IjAZV+Ui1kp/c9f
 uDVyyFfZkc6BA0s3rYwnEiSNeey5klUsT6FySY3Ywkh5gIuYgzHmPZv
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
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
two-clock interface on older SoCs.

Signed-off-by: Jiang Tianyou <jiangtianyou189@gmail.com>
---
 .../devicetree/bindings/phy/samsung,usb2-phy.yaml  | 52 +++++++++++++++++++++-
 1 file changed, 50 insertions(+), 2 deletions(-)

diff --git a/Documentation/devicetree/bindings/phy/samsung,usb2-phy.yaml b/Documentation/devicetree/bindings/phy/samsung,usb2-phy.yaml
index 7db7605..5a6768b 100644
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
+      - description: PHY reference clock (12 MHz on Exynos7420)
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
+      - const: freeclk
+      - const: phyclk
 
   "#phy-cells":
     const: 1
@@ -73,6 +91,24 @@ required:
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
@@ -100,3 +136,15 @@ examples:
         samsung,sysreg-phandle = <&sysreg_system_controller>;
         samsung,pmureg-phandle = <&pmu_system_controller>;
     };
+
+  - |
+    phy@15530000 {
+        compatible = "samsung,exynos7420-usb2-phy";
+        reg = <0x15530000 0x100>;
+        #phy-cells = <1>;
+        clocks = <&host_aclk>, <&hsic_ref>, <&ahb>, <&ahb2axi>, <&axius>,
+                 <&hsic_480m>, <&host_48m>, <&freeclk>, <&phyclk>;
+        clock-names = "phy", "ref", "ahb", "ahb2axi", "axius",
+                      "hsic", "usbhost", "freeclk", "phyclk";
+        samsung,pmureg-phandle = <&pmu_system_controller>;
+    };

-- 
2.56.1



