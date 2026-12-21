Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27153606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 09:17:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0QW6ior/;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=kbGrRviK;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A/Bqtf7d
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=562zGfT2OhOt13aLTpsJiMqud7A6tyeF+hvQgteAIvI=; b=0QW6ior/xE3NQt
	WqnfMHCBDN06UYjUqQjmJNL0iCv3SLu5ZDKYmorx5fcf/InXGH6oinJivEoyXxW6wowSFKSBG/WjB
	A+7q2C/L8DYKof1EwaDb03oH0ZSW/nB7UEWTVWk92GZ0IPV7gYXJTbFQn3hkbMCQTRSMts9AxxJTO
	6RxjPx/FzpDsOX6O7pCvRkilVaeOaHmD5pwfwvkmkypKJ7mTGHdxFVn2kDfEdGmIpNT36NC2lDqUm
	3hfgvYs9ZRnN6lOlJppO5Ny29+TVLHfOqUjo45tHDz5d96jJswqKCc0haOR9RaAvsKOfkF8EmS5PU
	diGOPi/fHWnkDrLTSiJw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfZVs-00000007ZfV-3QWz;
	Mon, 21 Dec 2026 09:17:00 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfZUs-00000007Yl4-3v73
	for linux-arm-kernel@bombadil.infradead.org;
	Mon, 21 Dec 2026 09:15:59 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=562zGfT2OhOt13aLTpsJiMqud7A6tyeF+hvQgteAIvI=; b=kbGrRviKTMNEwHgd2UKdNNZApz
	qRGmvjVFsYyzu9VG06lUtYq4yJoyNo1HnlZWvh5Tvu5HptAwaLx31r2UC51O1Ey45R7IRq6Gmy0d+
	TC7NKOedkMFMn7cs5CX1jE1/j5CB92DMbh+f+gAHZwspVMPpmjNmE+J5PxxlXfLbAHesRZIoXEuVp
	Ec1yHvC1VleCGdW7wfjsy9tz7eKLdproaL050uV7V0saiGa0rGhm6faNOiJtguFizXrK5q7vNDf7w
	WSH8ZzAQcLmAuEzu3rGJRhzh5qE96Xfetx56uFJX8v8jY0jdstZOjx5nw4B5KBzM13sNNniV0Q2q/
	cLKbVuNA==;
Received: from mail-wr1-x42c.google.com ([2a00:1450:4864:20::42c])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfZUn-0000000AJk6-3jMX
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 09:15:56 +0000
Received: by mail-wr1-x42c.google.com with SMTP id ffacd0b85a97d-4ef523ef9aeso1250367f8f.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 21 Dec 2026 01:15:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797844551; x=1798449351; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=562zGfT2OhOt13aLTpsJiMqud7A6tyeF+hvQgteAIvI=;
        b=A/Bqtf7dA2iQRoVaWbFvQijaqZO7gXThU3lmfmpFPHzdR5rd8ABWokaNxsLRwjVNsa
         ZyqrlgvsY/sL5T/Kow0hoUlDv1lhMZ+QOmb2FhOq31VYUkeBWdAZIazevPaFE7yrOn8M
         zbFMIVvI9h/RSWP+FYYbjkYGDrY7ReVNRmIxO4m/BKdd9lGuhXFRH+7VdYMW2/okHWC0
         cFFLS+ZS/yD0uspXGleCv9vpekD1WAZ3J4KTsFP3NmNvjewA9SpAFXiNpEQLvq1z1N+D
         dCM1R/GLzVFyElzxHa4Q9/VNBgilaU0Qe5F9B0yB+yj05Mgrvd88v31aolnzkYkf70qq
         ZWIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797844551; x=1798449351;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=562zGfT2OhOt13aLTpsJiMqud7A6tyeF+hvQgteAIvI=;
        b=INZ8ZtD7mX0NcYDWBwPPZnweinFd8or5gxrfw7DuGbP9xcuISkNOdAiC3g3Lajx3nj
         8dg/fIOdSaHZDE7AThTO6izHR6NcPOxucBJXfsRzetgnV8LWtEDNwPWXyAtE1/kyDYgR
         +skCJTDw9H0GUgjWXUTk+4DbO/DaiJ4hiVkcJhCTq5Q07s1EuhrwAQdgfxr7kSFY43aj
         S4gEIfyX+y0LQVbCGbzDP2AoVLaJltJFSi3Wq2WbJAvQbIEGJHWOmTkeAWNBEE8EDMCm
         S7k5H9FoIPwUQBhXvpT6D2iROMrBxFc2/hA+slm/weOlbkjK7iN+eAUkMh9RSKKkqqi3
         /pFQ==
X-Forwarded-Encrypted: i=1; AL+hErHindQpOc/i6tlzVJQgNs29NXUfaM/KpEnpdejxLZ82FwaPPw7NOXqDp7F/ztlvNM3hOYWvN22ZeHTAfzHca96u@lists.infradead.org
X-Gm-Message-State: AB4q+uHwBSwpLyG2z4RvCO9ISPKyyHC/Z7Srnvc9yvYUstDxfQiP3Jkj
	s6vKupFAWt+aVoM7Uf+LUMAZJ+WtxuCE317rnWDKeCjzk2wG4zfqcM9W
X-Gm-Gg: AZFdTZfb9orSgPzLFItCeeDHErcgcd1BvIB3hKRpTSZcSR+Rly0eiGFtM00DZE4vuVx
	xk/NRoAp1sVN+3ifIacqinfJWp965JTClozJPLQGYEaZ8vNG/pB5S75uu2u44WF1Bi+75zi0Ojr
	1EOVib58HqSUS8GgMYB8tvO+OUnSKYFJmfwxqNsDtdMm+HGH2fNyyNE8PQ6ZOeOYCZCLF/02c+R
	/XwNmHty54z1TW9iMCAf6kJ9UKfbxoMGC95quansNDqx8YUo95QxQD1VtL9QTGOIDioZYjmDKHT
	NRXLOY43YHLbrc0BE9n5lMT4yvWDUd0+VlyQyosef4pG9A9j+d63chT697hCP2mTaG0MxwNfy6+
	0vfWEW+2P+P/3xelZtaJETeUo8c6GF7VCF9fvEd9ZvOZHq5A3PLxb+UqRo6P2IlJuZn5yaiTiJc
	jHZQbLKAnBhsm0tmDwmTON78LWq931fuKK5jDyzYBmuNaxKx3cSfyg+1cdmnPeifT5vZdL2gCZI
	jlOqjuqL7bUvbh2+DN8ZSFlTpm5373IUrC3yk4xoFOl2RbPS3iSuhTZwiY2Vl7t7XM44o0RWXa9
	9d0w+VFY+nBk/E3YqlNEuXE6Gx4QVLFdDbm82ABfEkZkjSxv7fWtf7sSGs/oCyYMBV99UH7498R
	1OsypTV2qD73KX0UhxtLc
X-Received: by 2002:a05:6000:288d:b0:4a5:ba8b:e00e with SMTP id ffacd0b85a97d-4eee4625ceamr11265593f8f.45.1797844551177;
        Mon, 21 Dec 2026 01:15:51 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efd74898d5sm7793469f8f.25.2026.12.21.01.15.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 01:15:50 -0800 (PST)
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
Subject: [PATCH v10 01/05] dt-bindings: npu: rockchip,rk3588-rknn-core: Add RK3568
Date: Mon, 21 Dec 2026 10:15:45 +0100
Message-Id: <20261221091549.17221-2-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261221091549.17221-1-midgy971@gmail.com>
References: <20261221091549.17221-1-midgy971@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_091554_452990_7D864F8F 
X-CRM114-Status: GOOD (  10.88  )
X-Spam-Score: 0.1 (/)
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


