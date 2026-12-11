Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AA03606A32E
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 13:59:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PafmrgNO;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HWW+lBvv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=6AwZbUg9Oq8HJ6GZjPE+8+uFXsTj/kt7D6Y2b/88fK4=; b=PafmrgNOOJkfAe
	5Ge1Pj9nBPbODcH+4wZPSLK+pRHpNyaM1b3hKucB4BQQmIJzE6nJd6Sm9hL97WmRg5fvcDqdubxS+
	qt4kfuGB7RzKhbuBTJ6xVNJIU1xCG00xHfe7rYOBWPKWoWTk9tlXUx0/+3ZmsDL47oMbtHc9kbX2G
	y+gaVoCAN17ho8XR9cbWWHt7EHyKW5YzJEl3wyNQFu3GfzS5bJCWcEI/GSTxHsPhbwc/2ezfBpKJt
	yExzgdbZidWubS9QrAQhCv33knzY/VlncQ7KVDfu7K++nUfvMbZGG0cg3XRenDEV5swOqx8uzLlZ9
	8aGl+KPpHmYxeHp4wEZQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc19V-00000000tpF-0Q2G;
	Fri, 11 Dec 2026 13:59:13 +0000
Received: from mail-wm1-x32f.google.com ([2a00:1450:4864:20::32f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc199-00000000tWT-0FeT
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 13:58:52 +0000
Received: by mail-wm1-x32f.google.com with SMTP id 5b1f17b1804b1-4bc1c1fd5bfso8551715e9.1
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 05:58:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796997529; x=1797602329; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6AwZbUg9Oq8HJ6GZjPE+8+uFXsTj/kt7D6Y2b/88fK4=;
        b=HWW+lBvvRyA4VqdL6dGVjD8Ri/V+A5bPEM0UlXKV/atgKJzGDmkxK4Los7usDcBauf
         +en2L1GyAQvGYLECr2m/YigZvrEkDPWAVnghYI+jDdok3ImxkC956LKNckG3wP6dVA9Z
         RJu86iqLZ+kyaAbbFEdlx6AwyZC5uGYpV1spFWp2PtVfLmHXG2x8Eh3YVstHpJQUduNh
         ePjGKUEXsBBzIP08GK3b6q/abWZOI7+2+CYMlb/tsLK/b2WDmjOrhPc9K2ecJhR0QXJb
         UJtxSDHV+cQvip6qMbGb2ZIgb8ULF166kNSw2e8YbgDig0VV9wiBZYSMs8vJ6S6AGpM4
         4Mgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796997529; x=1797602329;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6AwZbUg9Oq8HJ6GZjPE+8+uFXsTj/kt7D6Y2b/88fK4=;
        b=GkrxLDzBInHnzIWVKmxj56t4qlC91b+Vq2ALCfkhRgQwJwZAH+YYkn+4rj3sh3Urgo
         y2yAw7WZJPBg2ZioPc1zNQjKlEpPLoNF4AyWyIbzFW2QL5FFnrXTdt58NRqpVGuGR7jx
         Oz+O0hOS/2UJzN/ys7ClOEMaMag4VTsYQ2ygTAaplfG3XrcypekMMd/6JHWBLIEyVm4o
         zjm93pkJUrNC5m/QBw2rHZln2UV5ESip+ARHziq81ldiMccEiMTGNyI+lQH0aUFBudUq
         +U0EonRpkrR4ij/j+jStyXSJIvnrXPBPDrjaZmJAOLzwYPvUogjSgPo/2X5JWk/pLYqH
         5HZQ==
X-Forwarded-Encrypted: i=1; AL+hErEwY7WqCHqqkMPS3/ulqqRvXUdrQfr0v3Sp8QrTmFQX0UJSRwHl/3jl8Jw89hXTpJvbN8H6NAjpzDZV0IWquT5D@lists.infradead.org
X-Gm-Message-State: APuU4Z+iV3Nb6X1/irF9a/xLjeyQkjnRMqFKPvbPmZGeiPal9GyeTapg
	oSXy7Rcrw4dPJDL+0mWoQRumt8+MNJVvehQGhtQcqkaFAo/6GsMb0GiY
X-Gm-Gg: AZFdTZfwodKNwYA8No/Q1F05ae7pHWq9GdYV5PiFTBM0Bqq7xO44wiCSdXU4V9Unbsy
	+tjWNsHAWaphb+kcPAXrrnFNgP9N9qWTHA+I4j3u++KOtsJ0WKfiJc3GLqzx/OMCY7g2H13VPOL
	3MIJHohMfmBZVACTMZTor8u1iLL/qh4rvaqc985Lw6Ub49aMCa3CBB7JGySW/rE27duYhb6oG2W
	79BfoUdrbrRmf0T8kp1ygtXQlU90KoZ2ewEpjgsOI6eEKVVC6zgsHgvDv9CYhSnM28wvvsuLEtT
	PGnUPyFNqDySnDohxgao0bF9Viv1IQuNJe4jEjT/2WPGqtWrEL+xKzFoGVXpT+XdUODpMxc2Ukt
	0zpvhEUtc3xwH0F0zCPoTnk7lXbr4wmhshzI1RlPT4EfYVBtDMBu9sTegRjS5+kRHInY9QnRn8T
	xWxoNHqbeC2D97rHNW9TpKvHRRjJ70Hh+T9xpv42qL8XIJm4jghkeictEEsh2g+XF1deDkTHBOs
	6ZlOKzkhOjs18JSIrNw28dUspuMu8/YXvw0Ezq/IJetua7Cc2SHGvtOOcJlCZz1hk0cRPZ/BRFR
	YpMs5EWl2XTy1skDB2f+Pp1fl1yJH3lrM/Bs86mVtdMIpqjggD8=
X-Received: by 2002:a05:600c:c4a4:b0:4bb:6c71:b269 with SMTP id 5b1f17b1804b1-4bc27bdc454mr50167445e9.28.1796997529473;
        Fri, 11 Dec 2026 05:58:49 -0800 (PST)
Received: from angelo-Precision-7550 ([2.58.136.216])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28b2dfe1sm42448275e9.4.2026.12.11.05.58.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:58:49 -0800 (PST)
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
Subject: [PATCH v3 5/9] ARM: dts: sigmastar: infinity: Correct opp table name
Date: Fri, 11 Dec 2026 14:58:33 +0100
Message-ID: <20261211135837.1216279-6-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211135837.1216279-1-angelo.compagnucci@gmail.com>
References: <20261211135837.1216279-1-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_055851_115543_686AF27C 
X-CRM114-Status: GOOD (  13.30  )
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

The dt validation stuff expects the name of the opp table
to match a regexp and it currently doesn't.

Update the name to match the regexp.

Signed-off-by: Daniel Palmer <daniel@0x0f.com>
Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
 arch/arm/boot/dts/sigmastar/mstar-infinity.dtsi | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm/boot/dts/sigmastar/mstar-infinity.dtsi b/arch/arm/boot/dts/sigmastar/mstar-infinity.dtsi
index 441a917b88baf..40e38d9955421 100644
--- a/arch/arm/boot/dts/sigmastar/mstar-infinity.dtsi
+++ b/arch/arm/boot/dts/sigmastar/mstar-infinity.dtsi
@@ -9,7 +9,7 @@
 #include <dt-bindings/gpio/msc313-gpio.h>
 
 / {
-	cpu0_opp_table: opp_table0 {
+	cpu0_opp_table: opp-table {
 		compatible = "operating-points-v2";
 		opp-shared;
 
-- 
2.53.0


