Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 126D5606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 13:59:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XfddwRdH;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=00euC2tW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=wAfhTkJKtKfZKV5P7/YKNwxLOw/dJTSTyj1UnsoIw4o=; b=XfddwRdHYKA+pW
	T0H4O0GF641Y/VbKZ0aWVbkbXScufIzW2RCHd1H+yHyzopVSs6e6dfk4j+5qrUXemTaSem/m3SWCU
	kfcRbXJW7F9AWacprpahdzMEwx8um96mVWFHGNI1B/Mbw1iGoHYTivJQBw0o+PQhysQ0NzgEZ2220
	J5e66mVLYz8A/BhIslJTUErKU14kbfebKzIX0Pb4QovrnOWYMBMP+V7f3Z0LDgTfojUtbI9S8F3Ao
	UCltgiSb4ZWYl1r8MsSeu4WBw0Qn5OrehRYLN9gDckZGG+xo9QNV3iTCWUALgyghDUP3aEn7LDakY
	U52dArlXwE6BOQUhC+CQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc19A-00000000tY2-0wSq;
	Fri, 11 Dec 2026 13:58:52 +0000
Received: from mail-wm1-x335.google.com ([2a00:1450:4864:20::335])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc196-00000000tUO-0X4R
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 13:58:49 +0000
Received: by mail-wm1-x335.google.com with SMTP id 5b1f17b1804b1-4a5b2be99a8so8233475e9.2
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 05:58:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796997526; x=1797602326; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wAfhTkJKtKfZKV5P7/YKNwxLOw/dJTSTyj1UnsoIw4o=;
        b=00euC2tW5YG85VI59U0BuASh3D2VwxoRyATCpWs6o431tF7cr8wxq+dnxvm0Cm/tiE
         ICokK6kpgEwiSMOYZ0uJRUtyF2wOYJyEutEtUaERHsOyVg6z0GJ+L2U1NakDvd3Zov9c
         TZ6FqHpwdceqyjzfEUeF91oNzRa1h0e4Z5QVkw8u/P6bm92yqkMXsP1+wS0pHr6Vgc/X
         oKzkB90VvAswa3t4WTlwFPO1OBLnipprl/Wmuh7Ak3jVTf/yxEKQ26NN/od3cCUq80pW
         qCDeNFlMNefpENr+4KN/z7c9tOBh/GecAP85WaGczhoCES+XRrQaZcga80Zqcun7O5gB
         sO1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796997526; x=1797602326;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wAfhTkJKtKfZKV5P7/YKNwxLOw/dJTSTyj1UnsoIw4o=;
        b=hLFQgZIoHGeDg2wFl6kw8bcmR0zP7xG6YsMG6cIryCD1hI7kb7YfS7meXY1b4CyTzv
         Rdn4O+YdMJTNgvff7Kzv1EvGaecBU5hnFZppPoxSvbE7tpHwCQ7pTte26IKX65knexbs
         lPi+614lxS6UU3rol2XMeV2O0gLnvgC8m5Gkld8VVrihcBIQAaSpWkVbNAMAukkvc7C/
         /zN/Iu507rAqjbnMnvI5AIxzFs5WYt18153X10b6NFyyHtR8wzhPI3kWyrcpYt5XmJIA
         uMjlKLrOELb0LIr9mPeH0NzfbfanQhUg6HRBA/R4BaZd2KxdnLueCJGnGvXCIbpHzxQY
         96UA==
X-Forwarded-Encrypted: i=1; AL+hErGXpGCLeIfyPepy2yDw8QQuAPwkuWMHaqtYTRHyDj8dpK2iVWuu5pPvArdNsEP06VNaKWZTvull71BKol2jdDiX@lists.infradead.org
X-Gm-Message-State: APuU4Z8dg26yRJRWd1JpRW2/nS+ekANronlmjc/NjMWQ7HL/U5KFnKBh
	cqPE9l2zImACEhTEZLGSvC69BMpUCvFtnXKWvEvoaj2/cPUxAPzXsNQp
X-Gm-Gg: AZFdTZeaqR0gguMQDplW20YvxuHvyimC4efdmeTJrW6/c1iZOWs8pl9+pAect8ANMgj
	CJPZu5tH5kn01342OK3rPvbT5U3h78SSM5lYint194o4AyQUsmCo+69xwizWpS2dlvCwf/qs2VW
	Z7+DwFll7g8wDXDVebAkJM7SfOcmRvgXXPiVdDFnEg6w+TXcZEmK3xTPXTOogXriK7eKHb7gB3l
	v6RCIem90YgaP0Li5zAwHIgzTA/Kun/OXHkYD+SPXOYsTYcZKlA3pjO74wZIeNo3W0d0Rl0MCyX
	pmEcEemNo2ez01Ueb8CM3/pftsFUfE+qqdD/1r7OfCnq4OyOvpOZHjKdqfNhlOnZYDX5R9yuoRA
	wcpDithmS0Rz1EQua7EUtk+n426UhBB3JjfqNiYEpkClplonocZlv7sI1BjDm37f+sV/6llKyzr
	wCBoJJ8+uOgVm7YfkOjscjbs0el3XBxM1GCkGZppD0qkEr2yuLG7yp8bY+Sol/8qkNul0TIc7dF
	TnuZ0BThxtCbwWrzUXlb+WauBRyuqOmmQv1CZEesz1TbqVSew1aFf888ntxybzPr/1/fmOkppbM
	0rhfARmVN6SF6lXvv7P+7t6wYGgU/92+eAMjlX+IyC+Nx2LcpXU=
X-Received: by 2002:a05:600c:3111:b0:4bc:309d:86a8 with SMTP id 5b1f17b1804b1-4bc309d88b2mr163985e9.9.1796997526070;
        Fri, 11 Dec 2026 05:58:46 -0800 (PST)
Received: from angelo-Precision-7550 ([2.58.136.216])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28b2dfe1sm42448275e9.4.2026.12.11.05.58.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:58:45 -0800 (PST)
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
Subject: [PATCH v3 3/9] ARM: dts: sigmastar: breadbee: Correct LED names
Date: Fri, 11 Dec 2026 14:58:31 +0100
Message-ID: <20261211135837.1216279-4-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211135837.1216279-1-angelo.compagnucci@gmail.com>
References: <20261211135837.1216279-1-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_055848_203030_1BA51BDC 
X-CRM114-Status: GOOD (  11.67  )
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

The dt validation stuff whats the names of the leds to match
a regexp.

Prefix the names with "led-" to make the validation happy.

Signed-off-by: Daniel Palmer <daniel@0x0f.com>
Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
 .../boot/dts/sigmastar/mstar-infinity-breadbee-common.dtsi    | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/arm/boot/dts/sigmastar/mstar-infinity-breadbee-common.dtsi b/arch/arm/boot/dts/sigmastar/mstar-infinity-breadbee-common.dtsi
index 99f5a5603dc7d..71da10d9228f7 100644
--- a/arch/arm/boot/dts/sigmastar/mstar-infinity-breadbee-common.dtsi
+++ b/arch/arm/boot/dts/sigmastar/mstar-infinity-breadbee-common.dtsi
@@ -33,11 +33,11 @@ vcc_io: regulator-io {
 
 	leds {
 		compatible = "gpio-leds";
-		red {
+		led-red {
 			gpios = <&gpio MSC313_GPIO_SR_IO16 GPIO_ACTIVE_HIGH>;
 			linux,default-trigger = "activity";
 		};
-		yellow {
+		led-yellow {
 			gpios = <&gpio MSC313_GPIO_SR_IO17 GPIO_ACTIVE_HIGH>;
 			linux,default-trigger = "heartbeat";
 		};
-- 
2.53.0


