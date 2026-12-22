Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02287606A338
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 13:45:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=aHfa91gH;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Xt43Ytff
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=562zGfT2OhOt13aLTpsJiMqud7A6tyeF+hvQgteAIvI=; b=aHfa91gHzZsmdR
	DyEeaoO8MrBYtv4kGEfczbXEbLvAcRnlggx1AJD687vt/Vm15c68+DYGdGVHtTZ5aD0R72n+4prf8
	nVVXqMqkeOI9RnueXLh6KqmJVUaFF0qx69KoMmVQLYbcYEbS6mpdKP0LOhjJz4Polbfa7ymuqZawy
	uocULv0KJXYqmg5OQILlL1c9jZ94QGtKwGb9SHeDNZec77iENzRq/uxFVGOl6aasXbOLSjS7ARNZZ
	uOP71/FK6qoe2ZEbXfWV1NVG7iwmgtWtiL3YNHtGo7v5LgWK9wbf6ztoiLA0OwZ/boylBps1BpJUF
	olkT/6WXZ9zC+NsYkgrw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg0Ay-0000000AnBH-0zXJ;
	Tue, 22 Dec 2026 13:45:12 +0000
Received: from mail-wr1-x436.google.com ([2a00:1450:4864:20::436])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg0AZ-0000000Amey-0QVK
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 13:44:48 +0000
Received: by mail-wr1-x436.google.com with SMTP id ffacd0b85a97d-4efa36da9ccso502824f8f.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 05:44:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797947085; x=1798551885; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=562zGfT2OhOt13aLTpsJiMqud7A6tyeF+hvQgteAIvI=;
        b=Xt43Ytff8BLPv8k3YdOFd6O8K85mzFatpWotNHsyzRBk6kqMIjznJlCju0cb1oQLIQ
         L4QAJoyRVaMaIYF5EKilO6j1OiYzHt79OgbKPXnx7Sv/+WeZ2Fugwy4RZJpVoUUVT0Hf
         YvPwPoCQ/v6xg2J8nppLU7Bi6nfnNOWPzldupxwdaZozbFYvfkmFFs6olnkAz9Kyi6AY
         f7AUO0Oss9x0mI4dytvunRqoOl1TZhPARH3r/fFWsmIv2fYr8oJOFY2aCPgBPG8ff1h5
         DLY1ZU5LdBEMvc51j4HCnHOhdX2VmZ8YIZOGWdNDRBqvyg1bepskvpCOdoruXHDx6hA1
         hLhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797947085; x=1798551885;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=562zGfT2OhOt13aLTpsJiMqud7A6tyeF+hvQgteAIvI=;
        b=TjpKbj8GbNSYeGdpTTJVjIx7n19hzixSzJ8i8ovnDSjxtCU+2aNigFRwOrBR0IycVf
         TMFKEkSzUFbtnhaaQ4lHe8auqAYUxmij6hkB2xRdL3Rj7NPrzfkoQoSzhq7Q3WB3SpMS
         fUQXNCy37kVoOf2cZEQugMfO3vvJRbAWh0Y70MxXadVmJUvVSmw2kKfKyeo+nS0l+pbz
         cTkjCBXqocdta2diTk+lgAoguo1UyL3c7mxIDiT9uKbCzukkFnEwrxwBonJWCrQJvw3T
         +0CKGHzZcjcU4Kkqi3lTxlpNO8Hc6DspJGTwYsk9tFSFX4Ki83cCMA4c/GjTCK+xMnqu
         lSOQ==
X-Forwarded-Encrypted: i=1; AL+hErGCiOJzV+8ULOfQn1uIqgmxZwN4c7U6aGy+3I1in8LzwvhAvr+AgNaOv92HdOTqwzPouEnVZs5uy4Y3+AkbyKxe@lists.infradead.org
X-Gm-Message-State: AB4q+uHNOLB9ok1+wvBM0nwhTcFdTz21pslC1P1Zh6IJNSTBV3EefWXr
	yGSrFJaT3wkrUAoj+/UA6/33B7fuYFmounryaTVJhtwI/YQQ+LeHHE+l
X-Gm-Gg: AZFdTZeCuLgWX2URVCtYx2d0vHYCipMdtKHCfZ76DiN/hoDBtOMInI+d6idqVx6XvuH
	H+4KntuBYOMDYDvwyMVb1bc4y5eDYlhL7/7k/41Fux6ujEMBIM/htzbGJ1byq79hxbF/iUtfSz9
	eozCmHNxw1FWSoYTRYl3RnsXqi0ppER9GsSkPTbsw4OJIRxOg3kX1yCo/SwcZ5IybqGkOU0l6qw
	sPeKaaT3mcOeBnjxvpjfdF2QLgHxXn1g7IO65alztQIyMeRThtQWJWiBWrd6IxXyYndzXyJ5ffG
	CcP4iyRu2ARAI99xsyY2MbCwh8w1xwBuE/ShsmEuBNEIFKk+2S7SWk3QfXBv+JUCQj2GMGm1nZH
	XfsvgMur9UnKQxR6GBgldhipZ7Jr6cfw5ak5N3ttmv/UetlmLlH+8SI4w/LERrg/xib5zW9CU1I
	b6fofJHBoOPBDhDz2QTTGPJ5qAmyPGZko4ognzjA5sM8mjRjki0gaj3iXdDK5gfi1tzF7VxIf0j
	cwEpqr3x1LB8jP/HhfPGXwXWrqFdiHGeyD/bpcBC4e6/6XcWI1zYuJ/IEz8Rx7dPUQO2752lVXC
	pZVYWVrrqyv+51SKK1D3nslxBHTUvrg0zhpvcLB3C0+3CbkSEz0T0ouxjLGGq1QRG/sLQsi49kL
	WCgYSfmYuvdr+BEOx/Wvv
X-Received: by 2002:a05:6000:26ca:b0:4ef:a2fa:44ec with SMTP id ffacd0b85a97d-4f00e0e0c94mr4074012f8f.39.1797947085342;
        Tue, 22 Dec 2026 05:44:45 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef9d2c7288sm19280295f8f.58.2026.12.22.05.44.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 05:44:44 -0800 (PST)
From: Midgy BALON <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: Heiko Stuebner <heiko@sntech.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Jonas Karlman <jonas@kwiboo.se>,
	Midgy BALON <midgy971@gmail.com>,
	Conor Dooley <conor.dooley@microchip.com>
Subject: [PATCH v13 01/05] dt-bindings: npu: rockchip,rk3588-rknn-core: Add RK3568
Date: Tue, 22 Dec 2026 14:44:39 +0100
Message-Id: <20261222134443.120120-2-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261222134443.120120-1-midgy971@gmail.com>
References: <20261222134443.120120-1-midgy971@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_054447_165589_202067E6 
X-CRM114-Status: GOOD (  10.43  )
X-Spam-Score: -1.9 (-)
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

The RK3568 carries a single core of the same NVDLA-derived NPU IP as
the RK3588.  Add its compatible.

The RK3568 NPU has no dedicated SRAM rail, so sram-supply is required
only on RK3588 and disallowed on RK3568.  NPU power gating and NoC
bus-idle are already handled by the RK3568_PD_NPU power domain, so no
rockchip,pmu phandle is added to the binding.

Acked-by: Conor Dooley <conor.dooley@microchip.com>
Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 .../bindings/npu/rockchip,rk3588-rknn-core.yaml   | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/npu/rockchip,rk3588-rknn-core.yaml b/Documentation/devicetree/bindings/npu/rockchip,rk3588-rknn-core.yaml
index caca2a490..e5d093dad 100644
--- a/Documentation/devicetree/bindings/npu/rockchip,rk3588-rknn-core.yaml
+++ b/Documentation/devicetree/bindings/npu/rockchip,rk3588-rknn-core.yaml
@@ -21,6 +21,7 @@ properties:
 
   compatible:
     enum:
+      - rockchip,rk3568-rknn-core
       - rockchip,rk3588-rknn-core
 
   reg:
@@ -75,7 +76,19 @@ required:
   - resets
   - reset-names
   - npu-supply
-  - sram-supply
+
+allOf:
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: rockchip,rk3588-rknn-core
+    then:
+      required:
+        - sram-supply
+    else:
+      properties:
+        sram-supply: false
 
 additionalProperties: false
 
-- 
2.39.5


