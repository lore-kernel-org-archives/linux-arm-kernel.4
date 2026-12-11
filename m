Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 065BC606A699
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 13:58:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=p6mTE318;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HFSBw6n0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=FTz9g0K9rsVuG6Q6wNhHeGQwqXUzdYb3Q0NYNGAW8FI=; b=p6mTE318ilCZoe
	fBbQ6dwEsvp0uoTmyA8/eWdyFThdKt5LsZPODJ0X4X9EvrqL3B7V+ui22kMOlcG5XvWCpPI4lKM9f
	DuAme/WzDZ3v5aGCCB2+KL4kZCgSr+PDoFpddlVtDGccydak2yW+1y4tKmF8KpxP96I57S/D8nlMt
	TMiCU63u1CcewGsTNatPP69hPHX3fieT78aMQUOI7yOb1CsTqzQq+wMxParuYuW1BYYocBvnnXxq7
	w7rD2AWYyO7ba7VRZ7u4vSbFV9iBX/Q+LxIn45dYUPGjZiRCsMfk3IeKncq2mO15rPr78grZ0MRvk
	LQzMb3wrAChkgv4vB6iA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc199-00000000tXU-3xgP;
	Fri, 11 Dec 2026 13:58:51 +0000
Received: from mail-wm1-x336.google.com ([2a00:1450:4864:20::336])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc192-00000000tSi-20g6
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 13:58:46 +0000
Received: by mail-wm1-x336.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so7269645e9.0
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 05:58:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796997523; x=1797602323; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FTz9g0K9rsVuG6Q6wNhHeGQwqXUzdYb3Q0NYNGAW8FI=;
        b=HFSBw6n0hw1MLRjRoX+4KQ0bkYjnuEmmLWHhsE8Yw8OX9MmBg55LS4jSymYoZ2wMco
         rtSnl5Vlny/G0qjRbTNy86lMYPbEHIUCyZ3oaZZVMQBlSKjZITSYHcL4ZWQCN6jQUFzu
         c724tSIz1xK46jyLPFOuKrB5f/l9gVLaOSXFx+faS4YsRI5gvmdIlPmXMdUa6GgADUNi
         QVEewibkJ3e0lfJmzufXWqXPQLKlimfl5UjnuhUCzqeXAG4DAi7gnjHoyrdD/VYOm53W
         Lju4j06G4X8YzqbQWXV9z4U4Mlo65w2L1FVzhznA6WugUnXY0+Dz3kaXFDEGGCt7Rq8t
         LlVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796997523; x=1797602323;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FTz9g0K9rsVuG6Q6wNhHeGQwqXUzdYb3Q0NYNGAW8FI=;
        b=Yrdr+kHcWlgxLDaMjZFlQ/5IBv9HuXPfLu14+zgC9NuI7peS0Dp/7ldDtMzazgH26x
         ZttYWw9fJz/QHE/J9trOjtU9hSFVjUH1GrYduP4kC2qlCl1VG3Jr0TEsmD2FUgVRtATs
         cBV9dJcCx2QJoyJJilB6kLIDSnIlcF7iSdNNymt1Tci2pKJiMnMSXxMOAt6taIKKTl7b
         evTRZvO2HJbje9E0VGQ3g33OsRI4BNyEyPsSq2yBQ7z6VH57fCqwkBhmKIV6UGlOq39a
         154rKop8DeE6HwEsAEa7DVagublyysXPUJGFGRaNB1dvqvTWqxgd62PUyca28fpN8YrZ
         pKFA==
X-Forwarded-Encrypted: i=1; AL+hErH9vTj2gYUqmG9vahdXp5S/e13Oc4aIZTgrbm8MuWkskQzGENmfqoCltgKVJzZECLf1W/Q6n/mx3aedmY+yzMm9@lists.infradead.org
X-Gm-Message-State: APuU4Z/kdTDjPnA8+zT1pvn1yua4Kn3V9BZsgybR+RrJbcTS5y2WN28A
	iyXRCZm0vrtbvN2+/9kFuv/E/IXRyXnHFi/sc1nl61ZfruDzuMf7afqC
X-Gm-Gg: AZFdTZcASnu73pBFzK2m6B5JT/pejRaAp/2aE5wzSY65+k7dUjYI3CBmlXo2gtJP4ag
	18zaa3TeDjVx30gZhNk3bNcUW50wOhIycMZb8nwtMnSo43WFUq8N4K+3VUWD77PgJZeASVrInkM
	6VOSRv3ftoehbrHVLNDiBBMT/GL+wFzUWjIXN9dkh+L0lu3LDhYnVI0xpbKeq6MwPSAE/6Y6G6P
	A+Gs6RmmFFzM9O1EuYd94Ehlu9TZTTQ+uNxswV2TL/Gm4aj99p7Bm/fPYyyMbewLW80TbEKX5zA
	aVrEzT/SvUbqiAhSvJgv+Xf3vrTbjNHrs3nERsbjU89AhQarSxm8ZRi1pkEN3ZHSdjoW4AY1OmN
	VObbIR5rITwf9X9e805kx70HbBjNcjHgT3eaN6gE9J+cBmg1a6dLjrM62g75ckLPA9sJfwgh7CI
	z8ogs9xbyrlycK6bhGrw4CWmuMTzwR5UWDessgUZXLYnuhGoEcz0oI88qbmiG8PmJPT7aE82E9m
	PcfIkgACKwl6VsMFTI2ob87LqwYydLoQXAFVO6hsOZkNQ5UsQZIQq8F6EehuXJDMqcmv29QZ3cP
	ACJDvjvSBxPhvJuA5lN8UUJPrH98kjnc8uTjwIv0cqPDPnGjpQM=
X-Received: by 2002:a05:600c:6d05:b0:4bb:8711:fcb9 with SMTP id 5b1f17b1804b1-4bc27b5187bmr34999675e9.33.1796997522620;
        Fri, 11 Dec 2026 05:58:42 -0800 (PST)
Received: from angelo-Precision-7550 ([2.58.136.216])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28b2dfe1sm42448275e9.4.2026.12.11.05.58.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:58:42 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Daniel Palmer <daniel@thingy.jp>,
	Romain Perier <romain.perier@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Daniel Palmer <daniel@0x0f.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Russell King <linux@armlinux.org.uk>,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>
Subject: [PATCH v3 1/9] dt-bindings: clock: mstar,msc313-cpupll: Fix #clock-cells
Date: Fri, 11 Dec 2026 14:58:29 +0100
Message-ID: <20261211135837.1216279-2-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211135837.1216279-1-angelo.compagnucci@gmail.com>
References: <20261211135837.1216279-1-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_055844_531380_2AE59A37 
X-CRM114-Status: GOOD (  14.99  )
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

From: Daniel Palmer <daniel@0x0f.com>

The CPU PLL has a single output, so #clock-cells should be 0.

The driver registers the output with of_clk_hw_simple_get(), which
ignores the clock specifier. The cpupll node in mstar-v7.dtsi has used
the value 0 since commit 6979b5fedb92 ("ARM: mstar: Add cpupll to base
dtsi"), and its consumers reference it as <&cpupll>. Only the binding
says 1, so dtbs_check warns on every MStar Armv7 board.

Changing the value breaks the binding but not any user of it:
- every in-tree DT already uses 0;
- a DT that followed the binding and used 1 still works, because the
  driver ignores the cell.

Fixes: c952e5075de1 ("dt-bindings: clk: mstar msc313 cpupll binding description")
Signed-off-by: Daniel Palmer <daniel@0x0f.com>
Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---

Notes:
    v3:
    - Explain why #clock-cells is 0 and what the change breaks
      [Krzysztof Kozlowski]
    - Keep the include that the example needs (dt_binding_check failure)
      [Rob Herring]
    - Add a Fixes: tag, use the "dt-bindings: clock:" subject prefix

 .../devicetree/bindings/clock/mstar,msc313-cpupll.yaml        | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/Documentation/devicetree/bindings/clock/mstar,msc313-cpupll.yaml b/Documentation/devicetree/bindings/clock/mstar,msc313-cpupll.yaml
index a9ad7ab5230c0..21f3f9a5ff923 100644
--- a/Documentation/devicetree/bindings/clock/mstar,msc313-cpupll.yaml
+++ b/Documentation/devicetree/bindings/clock/mstar,msc313-cpupll.yaml
@@ -18,7 +18,7 @@ properties:
     const: mstar,msc313-cpupll
 
   "#clock-cells":
-    const: 1
+    const: 0
 
   clocks:
     maxItems: 1
@@ -40,6 +40,6 @@ examples:
     cpupll: cpupll@206400 {
         compatible = "mstar,msc313-cpupll";
         reg = <0x206400 0x200>;
-        #clock-cells = <1>;
+        #clock-cells = <0>;
         clocks = <&mpll MSTAR_MSC313_MPLL_DIV2>;
     };
-- 
2.53.0


