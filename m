Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65991606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 23:01:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=39lZa9ji
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=4Q9EH1yqI1RD/QeiQhYJT5x1MxBpUE0lb5m3aOiGK9o=; b=39lZa9jiBbPOOP
	nhwMKsW5jQpC1J9Zjq5rHQbY52FS7qQhE2cWVWTrrDb+tqDjJxO0O2Omq59SG9UazUGAk5zAxy+je
	SxlDBnZFBJ8xB/krUiGOD3CJiszxkZ7jRf59ab5KLb4VZv+wIH5YVxf6GLtgfHmnEszgsC+ZsSGYw
	3j0iydtKKnuWpEQACLIOd0gIgzvIg9K0QB1g9F6i0gVuDMCjMjQC48VyzFDH5f96ZFvoFtkGtjIok
	MQSgisIKlPSp+CFlLipGCE4sUXtgFArzgrbylBlxJnWJubUwGl/gf/waYfFvNYEUzX3cvCP/bNW5W
	18KvSxfw4MRloQqAWh5w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdbW1-0000000BnJz-0XID;
	Tue, 15 Dec 2026 23:01:01 +0000
Received: from mail-wm1-f45.google.com ([209.85.128.45])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdbVm-0000000BmyM-0gJQ
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 23:00:48 +0000
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so11988975e9.2
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 15:00:45 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797375644; x=1797980444;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4Q9EH1yqI1RD/QeiQhYJT5x1MxBpUE0lb5m3aOiGK9o=;
        b=GK6uoF/Bwx94ID1OxPRbTL90+qt3aRsLWNmqLkShtg4g+GD717h1gVRCEKoC/xE9Pc
         9jF9VtuH2AHmjcEivTahnBJ1xLraGpTzdj5ijaj0UgqnuhDbBg5lXE8pgNiGScV/Itwr
         gwHdR7LsAxtyFm6+ALbK3RGXj3CwVbL6wbhY723dypbczHcX0JMTuMshlTgQXHhpzjq+
         jyDK09/TruZ6JWuG71qySnRPJpHgJb6ogK7XpPW2/9oIrxUs6T2TmZpa+mD3v0XQ+opJ
         +Pf5zszRYahYy0Iz3/YzMIcb3hDuCntiXAfqbrIIPIiA+rvNw5H9JVF6P9XI9xfdAxsS
         xO5g==
X-Forwarded-Encrypted: i=1; AL+hErE+lvFEO7dJgt1cRvy3PRtdYUEXUx/6gHEEcl9rfkUMNWrPJ1j6oxuaaUkBLfKL17CefqS/c8vpSQdDzEkWQNh5@lists.infradead.org
X-Gm-Message-State: AB4q+uGciGSzbfzaJ5KH1haa88jzxNCl4MPMcGnBvrevY+02QAlFkAfO
	jQPs5Xfq6Xa65YmAk7OPdj21e+DDQFQMeVWWc4BBCnAMnaVbVI73TNp2
X-Gm-Gg: AZFdTZemCaEeIBwlTgd2e/SW8NPSOef1raj8Nlem9XQLUjvcXzL3IZh24fREVq2hR/e
	MPNGn2PwKT4Jk+fDyDB6ctVrrAsad26txhv+jTKqZMpZUEYsi/tSss0uknkr6yWnNlYpQUDeYkn
	XBXO6K/pNCw2lEgY99J/ke5TS+PVCR6HvjnBgpFdQcq+lvZbRsGooGpojFKu4sM1e/UWwSZXooq
	VqsXf7nKSUzo+EOrHUEr/0UHGxx4xOPK4gJ+5B7ExltHLY+z1SstLTllv7hrfvKwwSpn3wiIOxl
	FbGHyIvnBFfd62ioUfAEpSrGXw7mr6rXhab2+qK8zqRemIS99gT43g22Jv3gOklWhhJOXre5198
	odopmfNh9No6W+/HrZ/cG6Bdr7TJ3yRTyfFX7gHNox7OJA5BlSF+V193Zu8eULZbWHFGxDOmK5O
	F+Huy/CUQIDBdImn/xLynJMbaaIhog8Q5nkaX9d0581IzxHyB5DUR+kYZI2QarA3pl/r8CVJH71
	EdnQnijvVs3zBYGhJjJZpQyVOsuvqKRpcjNghJ3jYmhvjP0xkIFoVtWRs1pmAdkNIAW0ja/hZUw
	wtOshyY6LpgLpOGiV/6mggz1O1q2eYS+wImzbQHll6E2eff4ixGquF94DqFj3mo1Y1p4+q/+Uoq
	KvrGmT6MWIxcCmZK9JhtSpX6ydG1vP365ImifdkQSGToEvw==
X-Received: by 2002:a05:600d:3:b0:4bb:7581:2bb9 with SMTP id 5b1f17b1804b1-4bd936b9fcbmr6082225e9.22.1797375644322;
        Tue, 15 Dec 2026 15:00:44 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd9348ec04sm8638465e9.4.2026.12.15.15.00.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:00:43 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Lorenzo Pieralisi <lpieralisi@kernel.org>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Vinod Koul <vkoul@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Yue Wang <yue.wang@Amlogic.com>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Jian Hu <jian.hu@amlogic.com>,
	Igor Velkov <iav@iav.lv>,
	linux-pci@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-phy@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	linux-clk@vger.kernel.org
Subject: [PATCH 2/7] dt-bindings: phy: amlogic,meson-axg-pcie: add T7
Date: Tue, 15 Dec 2026 23:00:32 +0000
Message-ID: <20261215230037.460215-3-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215230037.460215-1-tanure@linux.com>
References: <20261215230037.460215-1-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_150046_212890_F4D0EE0A 
X-CRM114-Status: GOOD (  10.18  )
X-Spam-Score: -1.0 (-)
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
X-Spam-Status: No, score=-18.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The T7 PCIe PHY has the same registers as the AXG one, but T7 has no
separate analog PHY in front of it, so it has nothing to put in phys.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 .../bindings/phy/amlogic,meson-axg-pcie.yaml  | 21 ++++++++++++++++---
 1 file changed, 18 insertions(+), 3 deletions(-)

diff --git a/Documentation/devicetree/bindings/phy/amlogic,meson-axg-pcie.yaml b/Documentation/devicetree/bindings/phy/amlogic,meson-axg-pcie.yaml
index 40fbf8ac3271..5a06b8fa8c15 100644
--- a/Documentation/devicetree/bindings/phy/amlogic,meson-axg-pcie.yaml
+++ b/Documentation/devicetree/bindings/phy/amlogic,meson-axg-pcie.yaml
@@ -11,7 +11,9 @@ maintainers:
 
 properties:
   compatible:
-    const: amlogic,axg-pcie-phy
+    enum:
+      - amlogic,axg-pcie-phy
+      - amlogic,t7-pcie-phy
 
   reg:
     maxItems: 1
@@ -31,11 +33,24 @@ properties:
 required:
   - compatible
   - reg
-  - phys
-  - phy-names
   - resets
   - "#phy-cells"
 
+allOf:
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: amlogic,axg-pcie-phy
+    then:
+      required:
+        - phys
+        - phy-names
+    else:
+      properties:
+        phys: false
+        phy-names: false
+
 additionalProperties: false
 
 examples:
-- 
2.56.1


