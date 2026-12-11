Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD2D1606A691
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 17:16:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Vu7VxB1c;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D1nviUJS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=SBVldcJui5ZVanI2MxBuog7Bh+td8l6BCsNDRS+rGgg=; b=Vu7VxB1c/vwLEF
	EsoOm8RiVCMAwg7UhU2UCTkSfg1BdY7dmMi+H5chyVmff+3CFg0OchneJFUIjaskak//ogP09TYrD
	jMp8KAR4nmOPHSfxG1nduU/vc5Jy0EGu44X/VROrLIaOnQr5Tgm3Tp8CozMKy0uFHroD4fBGgUJoh
	qrlFPf3wJ741OPe292XBjqaVg+14GOEQE60ZqtMjoa9DWnjLL22w4cIXKBMlb+Qc+cQG9Sv/cyoxQ
	ibyjSZR542mXO4yl2OO/0iK0yLnurmKYBupfinZeXtraOjYgaptCrZbubyLW49pnkOiO6Srd9XfM9
	iPCguS0zG2rtszZo87Dg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc4E9-00000001PyC-2xlG;
	Fri, 11 Dec 2026 17:16:13 +0000
Received: from mail-wm1-x336.google.com ([2a00:1450:4864:20::336])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc4E3-00000001Pue-0sJd
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 17:16:08 +0000
Received: by mail-wm1-x336.google.com with SMTP id 5b1f17b1804b1-4bc1b6e4ef0so10961395e9.3
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 09:16:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797009365; x=1797614165; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SBVldcJui5ZVanI2MxBuog7Bh+td8l6BCsNDRS+rGgg=;
        b=D1nviUJSiGO97PK5wBVxgiHq/Zf8zSpXdoXBtJaNeBnxAflMctrjJ8WC7kwmulkTbm
         DoQoe4dXjJPI4gy1lYpYpXn4841phnmp05mkSVuMRN2uG1kBFo9t4sfM08heO2Bpeb48
         e5Ev9Zt8Pq0IQD2HTy9SmwZatPKuZtKcUiDRtKT/ABg/29EeQg/DGexn9+nqTjIPAPe4
         Ex10ZBPZfKmboBcSoRKwqhPC35LfCXKJBHFR3xdw549G2LOop4ny1wNgIjldsPZ54tXz
         bhPP3J0klbAwbClmqi3jYOEhbq0qiignY7BvfwOsusGvhr2lhWYHGwBjDgmrYHjbxj1L
         iSeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797009365; x=1797614165;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SBVldcJui5ZVanI2MxBuog7Bh+td8l6BCsNDRS+rGgg=;
        b=BYouaCYoXj84IT1ndH8g8d3Y8qsXf1VJsjiymMTLzVHM+Kq8uejIHaUhB0tIUD/Q5+
         IOhjMNASt70rAOm/J780qHno6P4ilSd9kXrNTUeKPzIg+8sAVThmC4egJv9UYVAWC1Ep
         OHS58vdh6bKx+DK7uF0hSx+PTLmUQ9nEzoAf09hE2MZdy61p2QaiYLm6JJXn210nk+2g
         XkQHd40uBNW71P4sO3lJrxCDM0nOvB3u7u/ViooUjoxxPWPoQqHpCNXs2VMN8DLIOXJC
         RtSUgzw4Gmka2Mr51LeF7LJSakVRXuyMkHL61KB2oy+FTyXtOiYidzeKVjviZk+eAF/v
         gfww==
X-Forwarded-Encrypted: i=1; AL+hErG1mNof04EfXOXWL5x9SA4dWGzCM4ydrXgzcPsZS/BAQAztd0T81ms6pr1LKWZp3lvoijbRzEToNd+xVcwGSAiK@lists.infradead.org
X-Gm-Message-State: APuU4Z9w+w+7484sZ47UfAEGSXsY4m1w+yrb+5kmYBmF81jjKgBzjdgp
	uFlTwhnpTsKKgIp1my11gXXfqYoi6dZ7yxrBFvIb65L5Y0m0Y6PSnBan
X-Gm-Gg: AZFdTZeLk/gzdFyHecDb82gGWpbqa5gDS6Bdhalr5a+2oK+bFfZ6F+GoqVxOFlbVtHp
	TJh/6XLoWS74VDeq5rjnHuEb+fSvQ26E5BLvBRWuhTDq4XSBQ0s3C+P20OF/7eg56cETBN+cSJa
	yrbMsxqfNLvGtm6jQphFm/RKbv1LHVOmzb9GlKkYfejsZzqy2UmG4UObEUqBko37wmDtevxGybq
	/MQUfnU0zX0l8+Y9DxDh2nxLgx+d3fsAv6mcnXiKE+A7ajynvv3zLyf0AUIo3QCEw9nRKlZqMM/
	hkftXfqrKXamD+vzM/xYzSsQCeyFShYRBcroF40wRImBnMWmPicmByTmYX3m+nLTaBq48/5Tea6
	KdrEyVSycGU5labvJPWbYMAGA8rZmu4vtHRT2Wc+oGHpPf8A+IAtQqkvHBdEeJV7kX4IGpLoYQe
	OAWX1XMqLtaEUJRwdRPUl2WEgWcp2tmDDnssdM1tenmPTnV1O1zFzgwmGWdWITfQlG9b6noX+61
	BVVW3vfoDaYc9LRqI4r/in+Ir1J7336cWzV8Bpznnv4wpGXFs3pin5yHCGbp3gVXaJLIRx+IXuK
	yv4/Vsp1kSBby3SyBj03yhQJBArwxG8RcGjy+yCpp7OfsOEzstWQ
X-Received: by 2002:a05:600d:4447:20b0:4bb:d92a:6d9a with SMTP id 5b1f17b1804b1-4bc279f7fe6mr50149115e9.10.1797009365144;
        Fri, 11 Dec 2026 09:16:05 -0800 (PST)
Received: from angelo-Precision-7550 ([2.58.136.216])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a4d7a70sm51405225e9.14.2026.12.11.09.16.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 09:16:04 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Linus Walleij <linusw@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Daniel Palmer <daniel@thingy.jp>,
	Romain Perier <romain.perier@gmail.com>,
	linux-gpio@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/2] dt-bindings: pinctrl: Add SigmaStar SSD20xD pin controller
Date: Fri, 11 Dec 2026 18:16:00 +0100
Message-ID: <20261211171601.2032235-2-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211171601.2032235-1-angelo.compagnucci@gmail.com>
References: <20261211171601.2032235-1-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_091607_280126_C95069D2 
X-CRM114-Status: GOOD (  15.09  )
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add a binding for the pin controller in the CHIPTOP block of the
SigmaStar SSD201 and SSD202D SoCs.

Each peripheral has a mode field that selects one of a few sets of
pads. A function is a peripheral. A group is one value of its mode
field, named like the datasheet field: UART1_MODE = 4 is "uart1_mode4".

Only the modes whose pads are bonded on the SSD20xD package are listed.

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
 .../pinctrl/sstar,ssd20xd-pinctrl.yaml        | 88 +++++++++++++++++++
 1 file changed, 88 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/pinctrl/sstar,ssd20xd-pinctrl.yaml

diff --git a/Documentation/devicetree/bindings/pinctrl/sstar,ssd20xd-pinctrl.yaml b/Documentation/devicetree/bindings/pinctrl/sstar,ssd20xd-pinctrl.yaml
new file mode 100644
index 0000000000000..a59ba5bebb3f1
--- /dev/null
+++ b/Documentation/devicetree/bindings/pinctrl/sstar,ssd20xd-pinctrl.yaml
@@ -0,0 +1,88 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/pinctrl/sstar,ssd20xd-pinctrl.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: SigmaStar SSD20xD pin controller
+
+maintainers:
+  - Angelo Compagnucci <angelo.compagnucci@gmail.com>
+
+description: |
+  The CHIPTOP block of the SigmaStar SSD201 and SSD202D SoCs routes each
+  peripheral to one of a few sets of pads. Every peripheral has a mode
+  field: 0 leaves its pads to the GPIO controller, any other value selects
+  one set of pads.
+
+  A function is a peripheral. A group is one mode of that peripheral and
+  is named <function>_mode<n>, where n is the value of its mode field.
+
+properties:
+  compatible:
+    const: sstar,ssd20xd-pinctrl
+
+  reg:
+    maxItems: 1
+
+patternProperties:
+  '-pins$':
+    type: object
+    $ref: pinmux-node.yaml#
+    additionalProperties: false
+
+    properties:
+      function:
+        enum: [ fuart, uart0, uart1, uart2, pwm0, pwm1, pwm2, pwm3, sdio, i2c0,
+                i2c1, pm_spicz2, spi0, bt1120, ttl, tx_mipi, eth0, eth1, ej,
+                dmic, i2s ]
+
+      groups:
+        maxItems: 1
+        items:
+          enum: [ fuart_mode1, fuart_mode2, fuart_mode3, fuart_mode4,
+                  fuart_mode5, fuart_mode6, fuart_mode7, uart0_mode1,
+                  uart0_mode2, uart0_mode3, uart0_mode4, uart1_mode1,
+                  uart1_mode2, uart1_mode3, uart1_mode4, uart2_mode1,
+                  uart2_mode2, uart2_mode4, pwm0_mode1, pwm0_mode2, pwm0_mode3,
+                  pwm0_mode4, pwm0_mode5, pwm1_mode1, pwm1_mode2, pwm1_mode3,
+                  pwm1_mode4, pwm2_mode1, pwm2_mode2, pwm2_mode4, pwm2_mode5,
+                  pwm2_mode6, pwm3_mode1, pwm3_mode2, pwm3_mode3, pwm3_mode4,
+                  pwm3_mode5, sdio_mode1, sdio_mode2, i2c0_mode2, i2c0_mode3,
+                  i2c0_mode4, i2c1_mode1, i2c1_mode3, i2c1_mode4, i2c1_mode5,
+                  pm_spicz2_mode1, pm_spicz2_mode2, spi0_mode1, spi0_mode2,
+                  spi0_mode3, spi0_mode4, spi0_mode5, spi0_mode6, bt1120_mode1,
+                  bt1120_mode2, ttl_mode1, ttl_mode2, ttl_mode3, ttl_mode4,
+                  ttl_mode5, ttl_mode6, ttl_mode7, ttl_mode8, ttl_mode9,
+                  ttl_mode10, ttl_mode11, ttl_mode12, ttl_mode13, tx_mipi_mode1,
+                  tx_mipi_mode2, eth0_mode1, eth1_mode1, eth1_mode2, eth1_mode3,
+                  eth1_mode4, eth1_mode5, eth1_mode6, eth1_mode7, eth1_mode8,
+                  eth1_mode9, ej_mode1, ej_mode2, ej_mode3, dmic_mode1,
+                  dmic_mode3, dmic_mode4, i2s_mode1, i2s_mode2, i2s_mode3 ]
+
+    required:
+      - function
+      - groups
+
+required:
+  - compatible
+  - reg
+
+additionalProperties: false
+
+examples:
+  - |
+    pinctrl@203c00 {
+        compatible = "sstar,ssd20xd-pinctrl";
+        reg = <0x203c00 0x200>;
+
+        uart1-pins {
+            function = "uart1";
+            groups = "uart1_mode4";
+        };
+
+        sdio-pins {
+            function = "sdio";
+            groups = "sdio_mode1";
+        };
+    };
-- 
2.53.0


