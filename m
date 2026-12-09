Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8705606A685
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 14:20:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=p81fAkCx;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WyeUeIFW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ZrbVp6Yp50pAGdDpU+FPC8lJzzyXtXPC8LniRJT/SEY=; b=p81fAkCxAfL3Am
	SxuYRlxCSdTYKZEwVhPAP9AvgTONcri376Amx2e0exTmtjJy130tIPUXofgIsnBgCbvPA3fC7ik4L
	y65B+xBFfjQS4KOk08ZRArHJAOdQ1PkSwfXwuGMhXhxGcM7y/BaLDckmd1nH/+RX0Ygr4O/rExwnc
	bCPuYhcFke/Sf8SoFcpWVVt6pQG86qCIJDMHHdAh008yjJQWapv2TdtJt8SiBgE0cl/JpAf5P4fa1
	pMEqVhusj4qWjKL/D3u9KXK2G3hb/OQOrWxyn1kq9/aLPFD3CztEiIDKiL9WntqAIL5TtX941vall
	180O+3sYKIGIYkwpeTFg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbIX6-0000000CExO-2moj;
	Wed, 09 Dec 2026 14:20:36 +0000
Received: from mail-pf1-x429.google.com ([2607:f8b0:4864:20::429])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbIX3-0000000CEu3-2ZN5
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 14:20:35 +0000
Received: by mail-pf1-x429.google.com with SMTP id d2e1a72fcca58-8b271e573adso438815b3a.2
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 06:20:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796826033; x=1797430833; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZrbVp6Yp50pAGdDpU+FPC8lJzzyXtXPC8LniRJT/SEY=;
        b=WyeUeIFWpT43G1WoOX5suLYYPjluJGA2h1zdqXQJ7QoaxdICx8+5Uregy9KC7RVtzF
         rk7sJAtrJjqriHnmryg7rnto4mYrJwhGLettIEOgwWC9JMYfZgnfLiWuazkVfcGh0bgP
         Vs64Pn54XA6cvQm4Jywk2PtIXIJDHT99l0XQnzk10rNYeoKGurXPrgbKbhTw62pmxfjp
         oc0tUvqrnvbzJdGHAck+AXMz1QaCPoP73ZS+VkM3DoYtPnWAta6wFu0/aN1ivMhZw0XI
         9YsWBzS1E5GgmH1H8eoW+oEiUtzRmy94sXomvHdkOZOCB0t1dhuD7gGuAjFMthCfnyZJ
         jHDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796826033; x=1797430833;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZrbVp6Yp50pAGdDpU+FPC8lJzzyXtXPC8LniRJT/SEY=;
        b=qZLRM8QFiEICdmEJC4zd9GPr80VoAS202TU9380oDRELqOJS6REcsnqPXBXtzMxcTn
         70AcceEyE9BxaBwnc3DD0ZbqiS2bZ1hoBh3l8eC9nEQgVcHZkprCWJEh72/Xnh8Mweho
         tpezNCRrI7YpP0JLl48wxfNKumpjKK/KCg91tqgmB2TAYbUHgEqtxK0KSWZIuUF+Tjx/
         xDHACdfElrOuLG0N2gfzk70qZTloEtt5gaKmrI9Mutz13lKA5cPlk0DCdskNHUVqzp4I
         gOylx261ItSBn9RX8L12womqdjefQ+cYeWFp4A8GVAb1NygFb2gAd/EKlAvQSelGwxq5
         LKmA==
X-Forwarded-Encrypted: i=1; AL+hErEFhowtW+sAv7ewY0Ovfne+e5sk0PAEt2NopLapTmxcCHqVF0T1m/ELZFGJiB8k4j+8uZGgHQaqeTY6RJoEOFGM@lists.infradead.org
X-Gm-Message-State: AB4q+uHB73Nk7z+df/V23aHP8Mk54vPxgi3ZGN8Sbsf/gZYXSE/J2YeP
	DR8byGNPBr9b5ty28dVPZJ6O+AlgAvu66Y175oucZHmOxczltWDEGtgG
X-Gm-Gg: AZFdTZe6lU3mc1f5RYNv/mCEVVKnUy55B4gS/dNM/OEllMHP6DgEPxrliA3bAuTuVeq
	uXcP8gR/PzGWCZj+hQgsup5G9/RV8eLj8m2oHwVrO0ap/YhyJ7l6reltDmDHXS/+aotK+P93m6L
	wT/CUrwAexd17qFXaxCqzMewoxKd8Ct5GIZDrCBoBb1TvV+TgJ7DvbetwNY5foBX68PnP2QHOTz
	pIVHXKJ1/7KVZ1OMOz26salEQKoUnanos96/C1k3Lw9n3K+rLmgvdDE0RYDdXR4BgXsujzlzLcS
	EzLsRHO0TKauc53vkVFCP7Fq6vkloKVfYcm+DGy6nKkm4UoCs/NbnDQlMTW//czploGEnEJF57I
	zVdlsihqhmPw8cMDK9Dixu7lElZiooxcFKP4uOONB6j+OrNca9TcHUoT7DxWKaXDwnis/w1jvyZ
	XQVkaXDTHS7VxPdjFKYsY3IyFw/VdAx9D5nR0pPGh9gRux0WQVOhKzfRZXFxQw3HAnpBTnbusr2
	i1FraBtAcWdEngwoFX6HEHsMGgVj9JGUEmlTWRB41j2IUI6VExBJC1YO5D3b4IbB5Csd20MGqNA
	iKmTybDUSn4zu/vsvcsetq+3TnIIQxc1ac+6mpOANskfDKl/84gNJE/ALgZQbwGOpYzolDMATqM
	p8dk+IjBidhbmkw==
X-Received: by 2002:a17:90b:270c:b0:3b4:fa3:36de with SMTP id 98e67ed59e1d1-3b86f73e73cmr3142131a91.51.1796826032465;
        Wed, 09 Dec 2026 06:20:32 -0800 (PST)
Received: from arch.localdomain (ec2-95-41-72-88.ap-east-1.compute.amazonaws.com. [95.41.72.88])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b884cbb83dsm2353790a91.13.2026.12.09.06.20.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:20:31 -0800 (PST)
From: Jun Yan <jerrysteve1101@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>
Cc: devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Jun Yan <jerrysteve1101@gmail.com>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: [PATCH v4 2/3] dt-bindings: arm: rockchip: Add Meibeike BeikeYun P1
Date: Wed,  9 Dec 2026 22:20:14 +0800
Message-ID: <20261209142015.722249-3-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209142015.722249-1-jerrysteve1101@gmail.com>
References: <20261209142015.722249-1-jerrysteve1101@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_062033_682754_DA0DCF4A 
X-CRM114-Status: UNSURE (   8.90  )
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

Document the BeikeYun P1, an RK3328 based set-top box from Meibeike.

Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/arm/rockchip.yaml | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/rockchip.yaml b/Documentation/devicetree/bindings/arm/rockchip.yaml
index 887b0ca640af..b06265c02565 100644
--- a/Documentation/devicetree/bindings/arm/rockchip.yaml
+++ b/Documentation/devicetree/bindings/arm/rockchip.yaml
@@ -893,6 +893,11 @@ properties:
           - const: widora,mangopi-m28k
           - const: rockchip,rk3528
 
+      - description: Meibeike BeikeYun P1
+        items:
+          - const: meibeike,beikeyun-p1
+          - const: rockchip,rk3328
+
       - description: mqmaker MiQi
         items:
           - const: mqmaker,miqi

