Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5AF8606A334
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 11:58:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zBF0uiA3;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jkotw8gc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=562zGfT2OhOt13aLTpsJiMqud7A6tyeF+hvQgteAIvI=; b=zBF0uiA36DRweN
	EOl2Ly0eQDToEe8iUMPdFMqCGy6uaTQHB4vOgk8uJEz7j8VLfEyTIwrlqDmKDMCC0hKMmhJreTXCH
	u+bj2BkAEusYekSmdjQgENjAZo5/r87pNZvVqR5Ji8vfEDLe97hm8uxArxg+q0k4IaYTeINS6Wsyn
	P1DTpCJePSPSqeYKbnxPlUTyMA/DNgy3WsH9G9JP4AsfRkOurGnavO9olmNbozt2ZrBkyqZdK6XqQ
	ziURzGs60O8ujWhLW3yr389LU7V+C4hQmoGJIQCM6lJ4gmTs0pOu+0Sxqz7lepdvNgWzX0CFINSNl
	VjA1oaRCQvqkF9ndGM4A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfc2I-00000007uPh-2Gw6;
	Mon, 21 Dec 2026 11:58:38 +0000
Received: from mail-wm1-x32f.google.com ([2a00:1450:4864:20::32f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfc11-00000007t7k-0Izb
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 11:57:21 +0000
Received: by mail-wm1-x32f.google.com with SMTP id 5b1f17b1804b1-4bd8d604435so36356105e9.3
        for <linux-arm-kernel@lists.infradead.org>; Mon, 21 Dec 2026 03:57:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797854237; x=1798459037; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=562zGfT2OhOt13aLTpsJiMqud7A6tyeF+hvQgteAIvI=;
        b=jkotw8gchx5YsCrHuupaEHPcGeUrgevyoLlsGNnVTtIV9JBpp5UONqvoTA4Un5btOS
         tBbefxnxeEWDRE+t6/qGSTlcAnvfYXp26RuAGk37LwuCdbYbcYmBH/U0sgQAEvEFfZwi
         8C8A55lYy4fO/szBa1C0CN4EPhtIGTrrgRzoxUlpAjjclaogS8RK/AE+xa4/FZGOo0YD
         pCJMzT2GXd2qwHvXvBshhdqTRPhAloHJFlMW6sCsUKshDROctXiwP2grzpEwsP5UgHV/
         rWfhVL4RvoPeLxGILZQN4SeJEGp06z0HoDjzX54krLqrApYyL6zBDOc7/xGTK2mBCq0i
         Yq0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797854237; x=1798459037;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=562zGfT2OhOt13aLTpsJiMqud7A6tyeF+hvQgteAIvI=;
        b=XfCsFFzYnfGsgPzrJBFvlbIWLwXqBxnND8wHsIL2kAV4r0EFNOyL8AP5n+fYRXSLrD
         +RSu6nnIaolxWoXAkvr66cs1ABus/jWyd8zjlF+qDH/OgjCfSHA2tu7cs2f/lRMFX7aj
         kXLeP6L1dIJ6AqyM5KEro8NEaEMmL/rTeX+3Boj5XZY2ENF0bX2eoB9M1SBGi4iEnFAd
         wm8KhJNCz/lSZFUSqbEU7bGK9FdZv9SuONsJcBsBmJSl9q/C+smpZbKFur94zSQINqQm
         NBYNordLHAdN4gMg3Q7D5eWBirwF3X5pcIME2gimJ4ccqIviGCD5EZiJaHjXPlL1H3hV
         k9xQ==
X-Forwarded-Encrypted: i=1; AL+hErEI7kSMTnVssN2NzIJud9foIR5x1kL+EUdw9k7ZSYKF5PC7DHuR7SjuEXNo50kBVjVgBCUaT4W64plyqiAbQrVk@lists.infradead.org
X-Gm-Message-State: AB4q+uHYot5pphgLoKZuUBdnXpgJ9qIO1MAjOGhnnFJHiDFjIuuj49/b
	MQ3mIMq7zGT+c424eBJqOXzdRL5amoZkosTDoMQkr779QmZJz4lmvlw5
X-Gm-Gg: AZFdTZdfwf9lzzOb1QSGeE7NpMexhzZB/P49oLBu2fK+wSC3UR6ZMexIQYCPL8DT7+G
	lBsAoh8CHAura8OQSnHivqu4Ow0lZTz0xLv7QQ2nvbe8VN7stVl8AZ96mawOnt1w/oK3ZVRwQgr
	Pm6UdvKW7IS2GykB31njh5MzJSPpYx9S/mNnn8s2UpeUCGK0Qh8Phr3EdSKwrWO3mhcgbb0JcKF
	FyCIPy2AAZ2h0FjpxHl9XNSDyCmEinmHJFQtAz+p9+XvHxTGqdrHVIeUspimfNhbDJzY+62hU+I
	jWpkvgtk6mAfsntS+/fdhApFyBObR+A2roljCi3cqTT3er8q5tz/qVab6uvAMZjHlSNbFAyEMQP
	F93PFOUKaZIOzmQZe9pe+54cELVpaw7dpgW6gHR72CiUSULJSlbxwvy8lJVnflwTlYB9+0C4Nn/
	mWlQbITthGAGbULDau/s5yTQpbRIylrY0A4t+lWPDfkAeqe7nst/u9Hm5+ZXzMdM14pepskA9MF
	vpedf3nocKdWy9wlDFN/LIbAxMVbhSy/h0J4G8pMdRrRcV1tFHXP4kryOfZjcfUIUPIKtIXhDXR
	t6DWKHKQpiIwEKGXwceMNBocBqN508cUNjOhlhawuvfe66qHtKHnixuRUUDdcyrkh6FPuJ3Of0h
	qFD8pJNCsd1ayR0ZBbL4a
X-Received: by 2002:a05:600d:82c6:b0:4bd:bb06:c60a with SMTP id 5b1f17b1804b1-4bdbb06ca40mr67709825e9.7.1797854237019;
        Mon, 21 Dec 2026 03:57:17 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4edd25sm210194635e9.11.2026.12.21.03.57.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 03:57:16 -0800 (PST)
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
Subject: [PATCH v11 01/05] dt-bindings: npu: rockchip,rk3588-rknn-core: Add RK3568
Date: Mon, 21 Dec 2026 12:57:10 +0100
Message-Id: <20261221115714.99826-2-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261221115714.99826-1-midgy971@gmail.com>
References: <20261221115714.99826-1-midgy971@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_035719_149671_41149550 
X-CRM114-Status: UNSURE (   9.97  )
X-CRM114-Notice: Please train this message.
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


