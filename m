Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C44E3606A327
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 13:08:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4aWbCAmI;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sAFFFRl9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=fnkZ3lyA62cvtlmHF+J+UVAW7GwxGvgVLshC2tCJgfk=; b=4aWbCAmIdfGc+w
	hDw9TumVnYgHgCRGwnmqCxQVIuSZ58UJpTtF+zejJYkdLXqY/uHpvLs+QufFrt6kImj4eWy+1bMje
	qOUHeFX5eOqiSlxkuDx3FZw4azyIti/BngVuX8CzPRZiJpyLYreX6jFlzdC182oFviQwgADWBsDdE
	OwXSNIrhe2KZlbmmxBUMlssAFWJH9SVIERonHRZtmfPshWzBan5fXPmY9BLAjBBoXUsqRDTX7TV4x
	QsXGZOwGvSkdgbIGu8Habihqt8pLTi1zJn/6BWx4HcBR3BuwL227zSx+7feok1plN9tsReFdACj3O
	eu0yxTTHrSsjxI0kv95w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbdsy-0000000FB00-2kXi;
	Thu, 10 Dec 2026 13:08:36 +0000
Received: from mail-wm1-x336.google.com ([2a00:1450:4864:20::336])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbdsq-0000000FArq-2GLn
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 13:08:32 +0000
Received: by mail-wm1-x336.google.com with SMTP id 5b1f17b1804b1-4bc1c8e8e73so3897275e9.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 05:08:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796908106; x=1797512906; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fnkZ3lyA62cvtlmHF+J+UVAW7GwxGvgVLshC2tCJgfk=;
        b=sAFFFRl98kZkH2cPxwZDvknVwFHsEeZPNHPe7SkAMV6TUyXCTU/BUgVGZ3aid6y+J+
         mUrGRxfGGXOksaMkKM6jOR7sMXpbkOdSbu+qBm7m2zLRW52CvTbIszxTBhfXhUZrd6e8
         9kURQpGOUndlka6whcln0qIC4J41rHwU71Wjc8RrYU3md9Eo2woaSIHOC2HJZ7UlC5Yk
         B+XLtZYcPHa3DUaPp81W8KC25Kw9LIeCuBZKh6qET9siu7ExpUSDKGdyHpXeDIx6jMJh
         dlVoEprABzHWLPPBaY/TakqcpIRkblCNZTKHBfquaujkTQEIQ52d3ao0Ly0ufJWoWKni
         bbYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796908106; x=1797512906;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fnkZ3lyA62cvtlmHF+J+UVAW7GwxGvgVLshC2tCJgfk=;
        b=w76NSHxfALuM1mPnnj5GZNtuny/dSajkwOdMlC1o8Xka0flIX+3bCB6MaUpVLvFsGI
         Q1mHMkoGN4W+1QeiZa7AoJbtCbyfGCbLAXYSnIIBAHEL0uBA1eXbZqlBLg3jdxsF3q/g
         UyS5V++2LsklR6WeDFFKoPeqntp8B+qbxY5hhzq2TMllPzA5z9RZH1kmJBtE9S1qQGOP
         Enz97p+OKvssaVcTSd7s67ytcloBRWi2Z6kt+wDyGJGZOsND/LHKPDqOlvSPsYIKyPze
         bc7NB9F01klRcnWODGOAeuLTosC09wecneuNP3m2NuM752Dijg7udDW6hoGPU+4smMIX
         ZLEw==
X-Forwarded-Encrypted: i=1; AL+hErEtDpZzUfmWB6EgMlwadmWp5N3lBSLwAjbF+ACMihSwZ9oAsEJMaUDJCTlVMSseVO5dpwewvt83gp9a8MK1tew9@lists.infradead.org
X-Gm-Message-State: APuU4Z85nPGFcc8oz5d/4HbYridCXyEHB9i5o4cWlAfgft48W+Cd+tur
	vbuPyCSbkQXg0Pyw+MOZPp8Uw/Cbo4qU83I/a1YzfRZnnPAtSexHpwEM
X-Gm-Gg: AZFdTZenFa+FwaJy9KLqs7T2u1YR/m/3DkY5SVJYqiaZDXj7dN8AkAxw+YcK7AQAQul
	wOhddCYym0zHIqveULoEXrjYMMHZ6LAAoVChuSj2Iodw/XKSbMtSnRXvNsbnn32CgSMcB0cGNEi
	NUXT6eHWwUuC8wXaV44dse3pwD09W3aqgWqvmE3Hivix1YiQUtPCB1Dl7ic8VpyhkLZIJNeWZFQ
	WRizIODQZZEDA+v4I5Gfx5MoDXmGPPEUwracL282r4dDpE4tYnn8KGXY+YoQIzhgu9umzZ8ZsQK
	v+QfnIz/u39nRCteAg3VQmur04/BVNGv6RKL2Rjq5H3y0wgztSn+as83Hub9Z3wF9p+cE4JOUnj
	7lff0aQvfdW+1rd0b3mDSQ6kfFsgEgSvuD239OeNxshaTZowM9jfrnjOD0ru3Ufh+Y8UEwrfR2Z
	ojRsDnsv5Eb1hQjk6a0LThWA/G4N/4EoCfahSclr71sfiyY5ASekfQ7Ib+YLHZf7at5At/Xj6s0
	yNoOL7xhKQOdGrqQHs2P555gZnXdc10pkhiIzuMiWta1qLOuknFwnlXRcraMGlzvykZD1d/3n14
	lLgNYpvfM55Qo2yzabDajMVu+VvV+rc3Fux5uFzS0J1IbtCj3BE=
X-Received: by 2002:a05:600c:6d56:b0:4bb:c483:ecaf with SMTP id 5b1f17b1804b1-4bc0ecc7b1emr76082355e9.4.1796908105760;
        Thu, 10 Dec 2026 05:08:25 -0800 (PST)
Received: from angelo-Precision-7550 ([2.58.136.216])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1b4e5613sm80900785e9.15.2026.12.10.05.08.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 05:08:25 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Heiko Stuebner <heiko@sntech.de>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Weihong Guan <weihong.guan@gmail.com>,
	Simon Glass <sjg@chromium.org>,
	Jonas Karlman <jonas@kwiboo.se>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>
Subject: [PATCH 1/2] dt-bindings: arm: rockchip: Add Luckfox Pico Mini A
Date: Thu, 10 Dec 2026 14:08:20 +0100
Message-ID: <20261210130821.2029783-2-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261210130821.2029783-1-angelo.compagnucci@gmail.com>
References: <20261210130821.2029783-1-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_050828_608822_3F5FB6E9 
X-CRM114-Status: GOOD (  10.11  )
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

Add the compatible for the Luckfox Pico Mini A, the Pico Mini B
without the SPI NAND.

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
 Documentation/devicetree/bindings/arm/rockchip.yaml | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/Documentation/devicetree/bindings/arm/rockchip.yaml b/Documentation/devicetree/bindings/arm/rockchip.yaml
index 2f72170516bc4..ab3781dab363b 100644
--- a/Documentation/devicetree/bindings/arm/rockchip.yaml
+++ b/Documentation/devicetree/bindings/arm/rockchip.yaml
@@ -852,9 +852,11 @@ properties:
           - const: luckfox,core3576
           - const: rockchip,rk3576
 
-      - description: Luckfox Pico Mini B
+      - description: Luckfox Pico Mini A/B
         items:
-          - const: luckfox,pico-mini-b
+          - enum:
+              - luckfox,pico-mini-a
+              - luckfox,pico-mini-b
           - const: rockchip,rv1103
 
       - description: Lunzn FastRhino R66S / R68S
-- 
2.53.0


