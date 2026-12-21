Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18FBE606A33E
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 13:28:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=w2PMAJKE;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aWO/Th0s
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=xmMjmUMGhVdb4IMzVypahJ+1wAxEA5Ae8WPv2H6DC1w=; b=w2PMAJKEsziB5j9LHls/frTOeX
	h6GeXazXJs4LF7iFobv/HSjgiE/uLs9dHbMyHbHBwo1GG0ELDEiHEjUS1348Ta8pMkou/mA0ZfnsG
	YqeS89jKZRO2HG1pfV5aJsgpxy1RMu0AyCKJx4xacJMH8FtflJoz0tH309YEP9cjbk3eMBadx0cwN
	KPBYC1qAxwcB7YWKRjoR2yzgj3yYAomO0deM7c3xWLCmoZAb0/3ZhvCskXNPBihyDWjlUBQKqrJ3u
	B0ho7Y/I1eqhSZoaq/x0DFoRIOSqddPCMvpqu3gb6c2tibXCInW9xtartGt0k/KOOtmiQbCVUhdPf
	91AX7VBA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfdQv-0000000885g-2Hmw;
	Mon, 21 Dec 2026 13:28:09 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfdQX-000000087le-1J57;
	Mon, 21 Dec 2026 13:27:45 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id DB66B44FCF;
	Mon, 21 Dec 2026 13:27:44 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797859664;
	b=l9CyJ3j+AjBWR3IMVMy1OOfubw/aYfuwqsvFr7aZm40WtVS8yeElln37X1FWHq4PdmcO
	 kN1nZZelyFl53ZrpdyQWIyn+cBmYB30+1jud/ReMMyUObqoX0RlEEwKYpVW1WXU+O8R1o
	 6OgSeJX0DMB8dlo+LBOKYHzSBrjkKMQ4KBgs56H4hNtx7rAOdnKqtBr0UZwnLw0+VBuad
	 J/AeCJxacpoVZ1/X8FQ6F8gXA893t+SnXYrzk9b+VS2e4P2qCJj8bvblCeTahgf8P8K5v
	 xt03uaBjb2NTsOqz9U7Hn16dYnwj88aKi7ba/ryKSJsQR6y7l6KOb6BslAj+OtQIkrg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797859664;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=xmMjmUMGhVdb4IMzVypahJ+1wAxEA5Ae8WPv2H6DC1w=;
	b=s3qvnKRS4MVxjEwYLqQJhyVeJQkLmCyvSgEUdWkzs7eXJq6sZH3To5emAeZjBDZ2W0Vv
	 BFG+EKPlwg3h4lAXoo2t04hHRKmAYfuwAQjf7rb40u5BekCkikKCB7B6g0QUxF1UGKf5R
	 hIbeFOnjq12f01wmPz6i5qvQq6x6qKZttwNY0PkF2AvP8ac3n9P4UVAYavk+u9mUl1dGt
	 YJ9s3pKbYwh0r9hwaBcasOcXhqutWfyWnp4WOQMMojgaPXi5XE7X/xQ5/asZ4uzTD70fO
	 Ne08KeR9JJdl8sdIgVr0hd0qmfzkP3JBCJZUBZMt4j7dW0v7DUKlebB8PxCxoSfNyzg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8BD651F000DD;
	Mon, 21 Dec 2026 13:27:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797859664;
	bh=xmMjmUMGhVdb4IMzVypahJ+1wAxEA5Ae8WPv2H6DC1w=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=aWO/Th0sge+kVXPPjX+uQnJNdVrGvb6EACEk5hkE6DsHXWCG3kzcYyU7enV5Seobs
	 LPTJdRW+uKjuL1/pQjf4r0kNFdHOk1rqW83y9QLVkDtNEdtl37kw4s6o3I4+I/AGsR
	 7XtiJjVafZXzaQ42/FOD+scn5v90nBS9V9HK8e/Pz6gRJE+ZXQ5XkrWkxC5BPyq4NU
	 HindhLXhr4MEhOYAg73OR2quN9e0F7x8S2VDb8TvNayi6hrvLs2vD3sNNvSqVTdp5X
	 S9+/9ceDn6bsaYGQlPXNQCdRBhQF0eLetGUyQXNtMsJhUJqhPfztxKdgPJUw8K4p+i
	 F7bwHyluXJrOg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1C591562A5;
	Mon, 21 Dec 2026 13:27:43 +0000 (UTC)
From: Jiang Tianyou via B4 Relay <devnull+jiangtianyou189.gmail.com@kernel.org>
Date: Mon, 21 Dec 2026 13:27:42 +0000
Subject: [PATCH v4 1/5] dt-bindings: phy: samsung,usb2-phy: Describe
 Exynos7420 HSIC
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261221-phy-samsung-usb2-exynos7420-hsic-v4-1-322e6107aad7@gmail.com>
References: <20261221-phy-samsung-usb2-exynos7420-hsic-v4-0-322e6107aad7@gmail.com>
In-Reply-To: <20261221-phy-samsung-usb2-exynos7420-hsic-v4-0-322e6107aad7@gmail.com>
To: robh@kernel.org, s.nawrocki@samsung.com, krzk+dt@kernel.org, 
 vkoul@kernel.org, conor+dt@kernel.org, peter.griffin@linaro.org
Cc: linux-kernel@vger.kernel.org, alim.akhtar@samsung.com, 
 m.szyprowski@samsung.com, mani@kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, 
 linux-phy@lists.infradead.org, devicetree@vger.kernel.org, 
 neil.armstrong@linaro.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797859661; l=3695;
 i=jiangtianyou189@gmail.com; s=default; h=from:subject:message-id;
 bh=Fl3Ob7EInx1cfaAA8RFmneEARUJUo9L4OjpZIGYmX0I=;
 b=74s+DxPB3pQINQMKQ7SH6cNyHaiJMmlsbTs8WBxx4wRkYU7kt3QeOAQe675Y5AYjPe4mkFtvB
 6ovL7nNVgNyCECxbTzXFq5wt2L54i7KFxwI0I/Fh55+Esx40wfRT35O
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
X-Spam-Status: No, score=-18.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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

Samsung's exynos7420.dtsi lists the AHB, AHB-to-AXI and AXI upsizer
gates on both the host and the PHY. The PHY sequence also accesses
the EHCI interface before the host can use the link. Keep the bus
path available throughout PHY power-up and power-down.

Signed-off-by: Jiang Tianyou <jiangtianyou189@gmail.com>
---
 .../devicetree/bindings/phy/samsung,usb2-phy.yaml  | 53 +++++++++++++++++++++-
 1 file changed, 51 insertions(+), 2 deletions(-)

diff --git a/Documentation/devicetree/bindings/phy/samsung,usb2-phy.yaml b/Documentation/devicetree/bindings/phy/samsung,usb2-phy.yaml
index 7db7605..8c7e20e 100644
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
+        clocks = <&host_aclk>, <&hsic_ref>, <&ahb>, <&ahb2axi>, <&axius>,
+                 <&hsic_480m>, <&host_48m>, <&freeclk>, <&phyclk>;
+        clock-names = "phy", "ref", "ahb", "ahb2axi", "axius",
+                      "hsic", "usbhost", "free", "hsic_phy";
+        samsung,pmureg-phandle = <&pmu_system_controller>;
+    };

-- 
2.56.1



