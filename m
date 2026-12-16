Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A243E606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 16:13:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uu/yHkI6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=UlibIamAEI7F+rUK+O4rmmzr38tGs0CKvqXfVEOYTwQ=; b=uu/yHkI6LTeTlB
	9cbYbX+AtftLXTOfhUurAWjlOAd63IBu9VY8qNg7U0KCxC3LT5Zw0IzDOwn10qjnaJh8MDdIv573u
	+CmG4VlqwycetP0x0y2j9ZienRNeHP0RA4+jhqhMBveBCSEHYjaOcTckP8kKtMv8lL5NWWj5MTaBC
	PosBtTKjz1K98LuKk+gryqY7P/Q+6rcnBPoc13OmHxZxQSxEx1x+AQEEYsCj1WvMu6FV1mZec4OJu
	ne9/Vz0kuzGPe1+FklWHBmtFuEugo2ox5XC8MfeiC1QRfjK2gBoDU5osuAxfleVos9ZVpw3Y+KzRp
	E6FOjjgjUm1dMMwUrjUw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdrcv-0000000EKG7-3akX;
	Wed, 16 Dec 2026 16:13:13 +0000
Received: from mail-wr1-f49.google.com ([209.85.221.49])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdrco-0000000EKAu-3EJm
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 16:13:08 +0000
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4a42b34e930so1740514f8f.2
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 08:13:06 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797437585; x=1798042385;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UlibIamAEI7F+rUK+O4rmmzr38tGs0CKvqXfVEOYTwQ=;
        b=A8GYNffg4e3jNc/YxrN5Y3H6UBb0WBHxY9MBf5lazidfFtRYO4Z6Da7jQRdo4jo3zY
         CW7LxJEYZUqGXmj+Urbbp89Jl5WaO1zAMPxdVKK6szylnpeuYfwpsIATZWyjAW6JZEXK
         40/szDCA/sV4gsGF6mFtOyxEI1AEAiNpAoc5/G32jj78BGgc5QULIPwYttKi7tpz4Uoo
         2Hvgu//sK5XLx4AzC+F6H7InN9J5Qcrb4nLk6sSo+Tu5ORJOHhl8m+X0s9ov0muuhzgT
         yaBSUWiHaXN/S6f26nMp840B6dGgYyVY5W9KG+mzOioxPv3RlvY/krenHC1dTuOgTwfM
         9lSw==
X-Forwarded-Encrypted: i=1; AL+hErGzj4VoUCRlTMfllzBG7tndQFN1WeatFDDd4PHOzqqR8y85MPq6+j60+fTk7JLjkn5gU3f9bGhOvYHPq74aNvDz@lists.infradead.org
X-Gm-Message-State: AB4q+uETVgGUyqB47ntEYMMs/2JOidrkd5sAqlSGwVUuoU3alMn6CPGu
	5fg9jcMH0jgKZ8Tx1lVuJcxhX2TD6u4h9XbA+B6LhFbJ8t5H9F5clEfO
X-Gm-Gg: AZFdTZdSRiJ8S+5aiuo5oFZ4aQLsmGhnTjC8B1+HI5HcgrGvRLfrVLwJJf6aESWGmRP
	z/PCMIZPNxiuOIh5+hYL4lP/rRey8scjJCqRequUxqR3WQwRAfUufAuK0Hi7FtOZHRQ6mMihphV
	MtrQb/2MMeLn/f3T6pdEbI38XKOfolZYCIa7IBxjcXjTK/EF/qwKDpAQY004IO2bHpmsv5+KJFg
	JPIaBQo/qtt7U9mG7PRElCQiHVgoP763IzO9jGUi8liMbqYv3UxjHXUd23Ny1ju2GlMBOpAOiIO
	qgaWf5TXWOaY1cjq/sVGiDgVLS1CwQA0ieb8kNjiFhP3YZKjA0AS9ZL8k5YKPWUQS3+5oCGHYUv
	agT0UTWK3oXAbCekhWzObelJRboDbWeSOI+r/cNqpUTM/gyxulE5/UP3Gp9aqu1lC34OUSZaeXj
	AjgvD1MnUF09i/gBol8Gxxuvb9BENtMtGxYihDnA7gt6nPtrr/bOJ/36RBLNEJ0qMKeBtqrXGOK
	K7VtOEMXG/IdqEC8tpP7gjg/bUloGKoj6DyHD28AAzGAHsNotYVLNpU3OtNrH861BLWAG8GotAi
	iIT5KDS1DNi9AER8gyPV4CMjuu3gwBWKsa0nSg0Ks/WJscK/yCTxksUYtTOzi9O1OPp1d2f8/qL
	kVhw7tgJuj2HyGB52NfOYoCUHrm8NI4NoXKnX14ExFEJ/INs=
X-Received: by 2002:a05:600c:4e88:b0:4bd:828c:22fc with SMTP id 5b1f17b1804b1-4bd92c7787emr59921455e9.3.1797437584467;
        Wed, 16 Dec 2026 08:13:04 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8968fc11sm146677675e9.0.2026.12.16.08.13.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 08:13:04 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org
Subject: [PATCH 3/3] arm64: dts: amlogic: t7: add the clock measurer bus clock
Date: Wed, 16 Dec 2026 16:12:58 +0000
Message-ID: <20261216161258.1715473-4-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216161258.1715473-1-tanure@linux.com>
References: <20261216161258.1715473-1-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_081307_124681_0CEFD614 
X-CRM114-Status: UNSURE (   8.99  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.0 (-)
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
X-Spam-Status: No, score=-18.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The clock measurer node has no clock, so its bus clock gate is turned
off at the end of boot. After that, every clock in
/sys/kernel/debug/meson-clk-msr reads 0 Hz.

Fixes: d0a92020bb87 ("arm64: dts: amlogic: t7: Add clk measure support")
Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi b/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
index aacdd0db1ca2..a44fdab1cd97 100644
--- a/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
+++ b/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
@@ -738,6 +738,7 @@ pwm_ao_gh: pwm@32000 {
 			clock-measurer@48000 {
 				compatible = "amlogic,t7-clk-measure";
 				reg = <0x0 0x48000 0x0 0x1c>;
+				clocks = <&clkc_periphs CLKID_SYS_MSR_CLK>;
 			};
 
 			pwm_ab: pwm@58000 {
-- 
2.56.1


