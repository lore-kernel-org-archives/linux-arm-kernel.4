Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FC60606A321
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 26 Dec 2026 08:19:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RvMyE+am;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=kNa20kOa
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=4Pd+Dmz7ba87nmjDjMJ5WwRgYQHr5vL8P51/A8r7UCg=; b=RvMyE+am8PQ/ah
	8ib1GzT5qLgLRd4Qad2tNkbZWlAxzun3RK68t8GbfWWghe1VmS4skpuz0toQSaFwdnXrD4D7p4R3y
	7alRpNThpYlHUhY4bWlKQ6KpAppIzSFrl1fkphHhP3kGZ2gubrpP8ZAmO3MR1+THN0X6z74YDk+DV
	eeNnWgwriQJICBmm+S5fxxYUCehfk+uy/vHOiOT/bpzdHDDtEf4stIfpEf27n/uBrUN1MQRnaKL11
	ovIGfkcBlE5iNBRZuIY2KB4A9LJQYd4zl2ZIZ4ucg9APx4tj1kY40/sueqBr7afLQBUPFDsVH4Uqk
	980mipc/8f8NR6MCcpaA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhMzm-0000000H9DM-1pJS;
	Sat, 26 Dec 2026 08:19:18 +0000
Received: from mail-ed1-x52d.google.com ([2a00:1450:4864:20::52d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhMzg-0000000H99U-484q
	for linux-arm-kernel@lists.infradead.org;
	Sat, 26 Dec 2026 08:19:15 +0000
Received: by mail-ed1-x52d.google.com with SMTP id 4fb4d7f45d1cf-6b87a1a2babso5548697a12.0
        for <linux-arm-kernel@lists.infradead.org>; Sat, 26 Dec 2026 00:19:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798273151; x=1798877951; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4Pd+Dmz7ba87nmjDjMJ5WwRgYQHr5vL8P51/A8r7UCg=;
        b=kNa20kOaH5BSm6raTa8n2CoYeWSC2EJpxNS4dBsIleUNv+gYZSZe3KloE4UG7MO/9N
         5MIXcEBN2PhgWAQZSCwcjWWndZLQanEAD+bO2xPUURLslV40YZ9Eax+tyuQfkx5qjIwb
         GjdFQjQ27ss/EAJk7jExv7qsB/feLs9kJ8k9EHf438r6dY4VKfghJwkeZJ8CA6llV7Hz
         NtUBgseRdmSIWUfVeyO1Pl8nTqVQ2FguFagizPFSJ6nv0ozk4XizqbbPWvWUa4m7EUoa
         OzfYVdpP7nYjHw8L6gTTY0tL+qtTtggskAZvEzlvmtMso8pDNEljGn4KztXflzlrpmxJ
         lxbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798273151; x=1798877951;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4Pd+Dmz7ba87nmjDjMJ5WwRgYQHr5vL8P51/A8r7UCg=;
        b=rXkwzv+VqBwZrAVXPNrAD7gGRzAZEvb6WBI9pCExIu9MUDIzGJwTgztNaLOiz4Fs3D
         B//UCnSvnt57PZqS0Ra93XfyQbTWk8Rm4pOLHnq7MWp30+RcJ+USYNfCfFyWWYDnn8m7
         GBWV1OyBhXlvwSXLJAHZTbTgNDoiMx6b99cnRmx9sOd2SIG/1/6HtMXhqNfF+ac0ngxa
         t8mNpUKj7tDPAgSHCIEJrqVzD6NeamBuxrtp+E9o9AdEZvO0Ym9osXGtQsgp5XKBRyNj
         WLOWGjypqaE7iyZzwsjmnbYVXLYeOF89O+T3fluMhxjX/XRjcZeRz4luy1+OIg7IhH27
         Pysg==
X-Forwarded-Encrypted: i=1; AL+hErG4b67ymg6QRjGXrlKL5+BDogyyRCBCTt8kNP71eU0LNWa/I7g4ixTIVjv3U029XYLi5paYCP5L71hcPkBVXLIQ@lists.infradead.org
X-Gm-Message-State: AB4q+uFKgPc9liiM2ebFQ5F7cbC+UUHAglen8l+OZZxcC72iua7bE/5i
	hRRQtmzz1WInnnB1ROADmZ1tCCuwxwBSWxNpAYBsP4EbMkBxUkpww2YaDGOJWCdLw4A=
X-Gm-Gg: AZFdTZcpBWqQkofykBMhF8P5Fls2/yZs6j7A4ZA/g48Ijf0bPxju5P9IVE1EeYPqnOX
	nsXYgG+K6YA+bO3KRLS8YhWNZcQX85T5AKktB6Ro18mP7IKmTXEEnhZ6XNMNbDBxrkebrSdtDHA
	0eyiB7aZq8ynVfY/JeMBYnsfzowWN8fTOq2P5TDFQ94VkLuUwUiowiWE4FtdtHrMU7uRQPxn5FW
	yPTlP65BvvL5BVyl6uuJMfaoP2X8Rvb2lgs9c0yF/xNrE7IWIsatmGW91Cn4xEMxB8goi6Mun7A
	YxdkR11ueGyzv0lzxPmU/IcPcjifuv3UGfX+/nNB3h6MgIrg35G+ErXbTY9mgMYlpNSrfUWQiVK
	3r7ONAheMaY2N3tkgnPgbJHT2wxuc2sQ0Az2qWGM9VLCNBPLWq+UjrNC1REgj280V++vtA3vJuR
	231AXMx0bNy0x1N2AtfC7UYLn9kvlwRUSHWDY5ZOFJN8EzhIGbKwANgYdgz5wJpELeS46xeyVt3
	Le5y8atUeiO0VqbY/6d86toFf2GU5kyNP7ZupfMy6j3wDhapBqZPdZKQ2C+i4QQqEUopNzzT1s5
	0IDehk9/4xsZtGewt+Q7VA51R3XrOw0HHkaeFV7293cjOukrNp3EiTBLQ+EWFke/q3sHgDUC0cG
	pJpxHr+pCE4xEjXLSBvXoW78OToS5m2CmmSmiH1s=
X-Received: by 2002:a05:6402:4056:10b0:6bd:73e8:e040 with SMTP id 4fb4d7f45d1cf-6d268092417mr6184997a12.20.1798273151034;
        Sat, 26 Dec 2026 00:19:11 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d47381a24fsm3257975a12.22.2026.12.26.00.19.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 00:19:10 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Sat, 26 Dec 2026 08:18:59 +0000
Subject: [PATCH 01/15] scsi: ufs: dt-bindings: allow multiple interrupts
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261226-blazer-ufs-v1-1-b40144510d55@linaro.org>
References: <20261226-blazer-ufs-v1-0-b40144510d55@linaro.org>
In-Reply-To: <20261226-blazer-ufs-v1-0-b40144510d55@linaro.org>
To: Alim Akhtar <alim.akhtar@samsung.com>, 
 Bart Van Assche <bvanassche@acm.org>, Bean Huo <beanhuo@micron.com>, 
 Stanley Jhu <stanleyjhu@google.com>, 
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
 "Martin K. Petersen" <mkp@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, 
 Pedro Sousa <pedrom.sousa@synopsys.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>
Cc: Juan Yescas <jyescas@google.com>, kernel-team@android.com, 
 google-soc@lists.linux.dev, linux-scsi@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
 Sai Krishna Potthuri <sai.krishna.potthuri@amd.com>, 
 Ajay Neeli <ajay.neeli@amd.com>, Heiko Stuebner <heiko@sntech.de>, 
 Orson Zhai <orsonzhai@gmail.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Chunyan Zhang <zhang.lyra@gmail.com>, Jan Kotas <jank@cadence.com>, 
 Li Wei <liwei213@huawei.com>, Peter Wang <peter.wang@mediatek.com>, 
 Chaotian Jing <chaotian.jing@mediatek.com>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Yoshihiro Shimoda <yoshihiro.shimoda.uh@renesas.com>, 
 Shawn Lin <shawn.lin@rock-chips.com>, Zhe Wang <zhe.wang1@unisoc.com>, 
 Avri Altman <avri.altman@sandisk.com>, linux-rockchip@lists.infradead.org, 
 Manivannan Sadhasivam <mani@kernel.org>, linux-arm-msm@vger.kernel.org
X-Mailer: b4 0.15.2
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261226_001913_163383_D81458DD 
X-CRM114-Status: GOOD (  11.06  )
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

ufs-common.yaml caps interrupts at maxItems: 1, which rejects UFS 4.0
controllers that wire dedicated per-queue MCQ completion interrupt lines
in addition to the main UFSHCI interrupt.

Relax interrupts in ufs-common.yaml to minItems: 1 and maxItems: 33
(one main UFSHCI interrupt plus up to 32 MCQ interrupt aggregation group
lines, matching the 5-bit CQxCFG.IAG field). Add explicit interrupts:
maxItems: 1 constraints to the existing UFS bindings that relied on
ufs-common.yaml so their validation remains unchanged.

Cc: Sai Krishna Potthuri <sai.krishna.potthuri@amd.com>
Cc: Ajay Neeli <ajay.neeli@amd.com>
Cc: Heiko Stuebner <heiko@sntech.de>
Cc: Orson Zhai <orsonzhai@gmail.com>
Cc: Baolin Wang <baolin.wang@linux.alibaba.com>
Cc: Chunyan Zhang <zhang.lyra@gmail.com>
Cc: Jan Kotas <jank@cadence.com>
Cc: Li Wei <liwei213@huawei.com>
Cc: Peter Wang <peter.wang@mediatek.com>
Cc: Chaotian Jing <chaotian.jing@mediatek.com>
Cc: Bjorn Andersson <andersson@kernel.org>
Cc: Yoshihiro Shimoda <yoshihiro.shimoda.uh@renesas.com>
Cc: Shawn Lin <shawn.lin@rock-chips.com>
Cc: Zhe Wang <zhe.wang1@unisoc.com>
Cc: Avri Altman <avri.altman@sandisk.com>
Cc: linux-rockchip@lists.infradead.org
Cc: Manivannan Sadhasivam <mani@kernel.org>
Cc: linux-arm-msm@vger.kernel.org
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 Documentation/devicetree/bindings/ufs/amd,versal2-ufs.yaml       | 3 +++
 Documentation/devicetree/bindings/ufs/cdns,ufshc.yaml            | 3 +++
 Documentation/devicetree/bindings/ufs/hisilicon,ufs.yaml         | 3 +++
 Documentation/devicetree/bindings/ufs/mediatek,ufs.yaml          | 3 +++
 Documentation/devicetree/bindings/ufs/qcom,ufs-common.yaml       | 3 +++
 Documentation/devicetree/bindings/ufs/renesas,ufs.yaml           | 3 +++
 Documentation/devicetree/bindings/ufs/rockchip,rk3576-ufshc.yaml | 3 +++
 Documentation/devicetree/bindings/ufs/samsung,exynos-ufs.yaml    | 3 +++
 Documentation/devicetree/bindings/ufs/snps,tc-dwc-g210.yaml      | 3 +++
 Documentation/devicetree/bindings/ufs/sprd,ums9620-ufs.yaml      | 3 +++
 Documentation/devicetree/bindings/ufs/ufs-common.yaml            | 6 +++++-
 11 files changed, 35 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/ufs/amd,versal2-ufs.yaml b/Documentation/devicetree/bindings/ufs/amd,versal2-ufs.yaml
index 655cd7fa287a..194cc47d7e7b 100644
--- a/Documentation/devicetree/bindings/ufs/amd,versal2-ufs.yaml
+++ b/Documentation/devicetree/bindings/ufs/amd,versal2-ufs.yaml
@@ -31,6 +31,9 @@ properties:
       - const: core
       - const: ref
 
+  interrupts:
+    maxItems: 1
+
   power-domains:
     maxItems: 1
 
diff --git a/Documentation/devicetree/bindings/ufs/cdns,ufshc.yaml b/Documentation/devicetree/bindings/ufs/cdns,ufshc.yaml
index 835e17269d2d..df46b109c87a 100644
--- a/Documentation/devicetree/bindings/ufs/cdns,ufshc.yaml
+++ b/Documentation/devicetree/bindings/ufs/cdns,ufshc.yaml
@@ -43,6 +43,9 @@ properties:
       - const: phy_clk
       - const: ref_clk
 
+  interrupts:
+    maxItems: 1
+
   power-domains:
     maxItems: 1
 
diff --git a/Documentation/devicetree/bindings/ufs/hisilicon,ufs.yaml b/Documentation/devicetree/bindings/ufs/hisilicon,ufs.yaml
index 4432bfa0cbc7..77d710354bb9 100644
--- a/Documentation/devicetree/bindings/ufs/hisilicon,ufs.yaml
+++ b/Documentation/devicetree/bindings/ufs/hisilicon,ufs.yaml
@@ -48,6 +48,9 @@ properties:
       - description: UFS register address space
       - description: UFS SYS CTRL register address space
 
+  interrupts:
+    maxItems: 1
+
   resets:
     maxItems: 1
 
diff --git a/Documentation/devicetree/bindings/ufs/mediatek,ufs.yaml b/Documentation/devicetree/bindings/ufs/mediatek,ufs.yaml
index 15c347f5e660..5c7d89bbdb05 100644
--- a/Documentation/devicetree/bindings/ufs/mediatek,ufs.yaml
+++ b/Documentation/devicetree/bindings/ufs/mediatek,ufs.yaml
@@ -31,6 +31,9 @@ properties:
   reg:
     maxItems: 1
 
+  interrupts:
+    maxItems: 1
+
   vcc-supply: true
 
   mediatek,ufs-disable-mcq:
diff --git a/Documentation/devicetree/bindings/ufs/qcom,ufs-common.yaml b/Documentation/devicetree/bindings/ufs/qcom,ufs-common.yaml
index 962dffcd28b4..18bc6867b9f7 100644
--- a/Documentation/devicetree/bindings/ufs/qcom,ufs-common.yaml
+++ b/Documentation/devicetree/bindings/ufs/qcom,ufs-common.yaml
@@ -29,6 +29,9 @@ properties:
       - const: ufs-ddr
       - const: cpu-ufs
 
+  interrupts:
+    maxItems: 1
+
   iommus:
     minItems: 1
     maxItems: 2
diff --git a/Documentation/devicetree/bindings/ufs/renesas,ufs.yaml b/Documentation/devicetree/bindings/ufs/renesas,ufs.yaml
index ac11ac7d1d12..e46e5d08ec1a 100644
--- a/Documentation/devicetree/bindings/ufs/renesas,ufs.yaml
+++ b/Documentation/devicetree/bindings/ufs/renesas,ufs.yaml
@@ -27,6 +27,9 @@ properties:
       - const: fck
       - const: ref_clk
 
+  interrupts:
+    maxItems: 1
+
   power-domains:
     maxItems: 1
 
diff --git a/Documentation/devicetree/bindings/ufs/rockchip,rk3576-ufshc.yaml b/Documentation/devicetree/bindings/ufs/rockchip,rk3576-ufshc.yaml
index e738153a309c..469781b5e29b 100644
--- a/Documentation/devicetree/bindings/ufs/rockchip,rk3576-ufshc.yaml
+++ b/Documentation/devicetree/bindings/ufs/rockchip,rk3576-ufshc.yaml
@@ -37,6 +37,9 @@ properties:
       - const: pclk_mphy
       - const: ref_out
 
+  interrupts:
+    maxItems: 1
+
   power-domains:
     maxItems: 1
 
diff --git a/Documentation/devicetree/bindings/ufs/samsung,exynos-ufs.yaml b/Documentation/devicetree/bindings/ufs/samsung,exynos-ufs.yaml
index 710ce493f3b6..38af8b34c676 100644
--- a/Documentation/devicetree/bindings/ufs/samsung,exynos-ufs.yaml
+++ b/Documentation/devicetree/bindings/ufs/samsung,exynos-ufs.yaml
@@ -56,6 +56,9 @@ properties:
       - const: pclk
       - const: sysreg
 
+  interrupts:
+    maxItems: 1
+
   phys:
     maxItems: 1
 
diff --git a/Documentation/devicetree/bindings/ufs/snps,tc-dwc-g210.yaml b/Documentation/devicetree/bindings/ufs/snps,tc-dwc-g210.yaml
index 671a70d95138..56191543a26f 100644
--- a/Documentation/devicetree/bindings/ufs/snps,tc-dwc-g210.yaml
+++ b/Documentation/devicetree/bindings/ufs/snps,tc-dwc-g210.yaml
@@ -34,6 +34,9 @@ properties:
   reg:
     maxItems: 1
 
+  interrupts:
+    maxItems: 1
+
 required:
   - compatible
   - reg
diff --git a/Documentation/devicetree/bindings/ufs/sprd,ums9620-ufs.yaml b/Documentation/devicetree/bindings/ufs/sprd,ums9620-ufs.yaml
index 36a8ae77949f..7c8fe763c65f 100644
--- a/Documentation/devicetree/bindings/ufs/sprd,ums9620-ufs.yaml
+++ b/Documentation/devicetree/bindings/ufs/sprd,ums9620-ufs.yaml
@@ -28,6 +28,9 @@ properties:
       - const: cfg_eb
       - const: core
 
+  interrupts:
+    maxItems: 1
+
   resets:
     maxItems: 2
 
diff --git a/Documentation/devicetree/bindings/ufs/ufs-common.yaml b/Documentation/devicetree/bindings/ufs/ufs-common.yaml
index cc32e1189d50..c8713640e86e 100644
--- a/Documentation/devicetree/bindings/ufs/ufs-common.yaml
+++ b/Documentation/devicetree/bindings/ufs/ufs-common.yaml
@@ -41,7 +41,11 @@ properties:
     type: object
 
   interrupts:
-    maxItems: 1
+    description:
+      Main UFSHCI interrupt line, optionally followed by per-queue MCQ
+      completion interrupts.
+    minItems: 1
+    maxItems: 33
 
   lanes-per-direction:
     $ref: /schemas/types.yaml#/definitions/uint32

-- 
2.98.0.rc2.307.g244b56dba8-goog


