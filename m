Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E861606A698
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 13:58:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=UkOu09BS;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EB6z69XE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=WyinFRh9L1jqz6Iow/5b0Bjlu3MhhFMMHaVOrtT7rU8=; b=UkOu09BS7CEZri
	Mm727rIO33q1Umu5HfjYIOPBzXib5TW8cQwCyRB/gntijJnRyAHF5n/vXzsnv6YXVx5Y0U+bE4Yk5
	I2qxYJ51c84aDSCprv29KP7oJXx4L5TuTvx/6d77LVh/wWTE6B/hBJzYycUDHEH3A7mdEs9OUQz23
	bZ4aMSBRWAE5fnn/ijvY1n7y46ORwAgTbF68FPcS2qXcXzNVahvYgz8PGUm0w+Lm5cHrP44DBxtJn
	0Bv1FvZvZRFWe5Pbf0gFU9drbH+HVFQR9xtAdE7EMpWPxINSEKq8UUk1XQvnrqfQYcViM4Iynqiw3
	Cn18Mn62ArrzoCa927YQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc19A-00000000tXe-07yf;
	Fri, 11 Dec 2026 13:58:52 +0000
Received: from mail-wm1-x32f.google.com ([2a00:1450:4864:20::32f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc194-00000000tTS-1EOY
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 13:58:47 +0000
Received: by mail-wm1-x32f.google.com with SMTP id 5b1f17b1804b1-4bc254f61cdso6280735e9.2
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 05:58:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796997524; x=1797602324; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WyinFRh9L1jqz6Iow/5b0Bjlu3MhhFMMHaVOrtT7rU8=;
        b=EB6z69XEE9lYIGog5h4U09yWmRmu3nv+bimin5JfFWNrSZpA96TU7JKPO+05d8HwwP
         73Gv8I1Er15PY6Sun/LkiLBLGeSytjj8hnmpU7n+9kWS4Vsg/5xEzeZzKfNNjNeFggD2
         pdhox62nU8j1/aYLKQ7P66T9BBRjPkeq0M9wbnF0zf4WjFEiem9HCI7d7nocDSjO3hwM
         nqLzf9Q6inMiywWFDQSE3wZ4S9qIXRloXNrSqFcOsxajRrqiYL2WLVwW3VN0s+W+bCIt
         15ylf5eJBvsryB/xNwgbT86lRluvAcKUZC8qjo1OSzYFHNFJs5cv5qh71e9IOpGgIXy1
         4i+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796997524; x=1797602324;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WyinFRh9L1jqz6Iow/5b0Bjlu3MhhFMMHaVOrtT7rU8=;
        b=ozDYuKATHARhILk65yy0fgcGTR6uprK3O7XD1OZ2u+71gvHatPYOr/YHN+NppNr+ox
         TTqPHjhGOpxLEVGxuEa64XhB42H+MC3st5DJZR5Mrj7ZqA0C2xGcxMF/mfQ6JETtJ/96
         MNhsmVPpHq1hM354dejmyLolwoYg+9VbXnWSNmG3JdPAr8AZt5EE2RjZh0oNl8rlwWW8
         Ri1R/QCs3yn4HykK4+KtQ+FJjPwT8ejr02H1Iq8XdpP+ybMzbi5UYOpGn1LQTy8ydXsL
         lf1G4lL8o/k4JrBYrTAZqPxdOhMWwT3hxwtVmFs4lOfKtC+5w4Jn+EtKzJuyvYBO8FwJ
         6dYA==
X-Forwarded-Encrypted: i=1; AL+hErHhsEOHYhKMANqIjX01fNq4+FN/zYL7AsKqXGRMrMe1UQ8PtiOujT9XS0Ptor+dDZHg3UBoY2C5XsGT8zySCQlC@lists.infradead.org
X-Gm-Message-State: APuU4Z8njQ5osAE3NsdKmFf1sFUtzQQoxvvfc1rUowDADYdvkq4p9U0M
	0qpjg2OCMzg2DmcBsvxOhBDgpGUq8XrVyNHD0k7cLrSuYnVzbPLz3AdT
X-Gm-Gg: AZFdTZdv29Z2BfuUWBPjTD/XLp5Q7fn0g64iQLLDO/pgjW2cp5la5xWF3b8FxnebWCh
	raUMiYJh32AHi0UwEDYEqHnUuThjqVa2xmdPrUgShg/VQ8FH+3kxbMT4zWhTdpg9ABFRL634Wkq
	mEEeHduL1L8LWnh/9sHiQFTUP+N9Ygm08IGDKAS0iezHclc1L+eKHMnMkHnT53dQEVB8JFXMp9V
	vsfnPGA1WscJutjNBGLUsuHDQQgRPi9QmIYQLs5LF+Bq8NiU9CZ/zwYrdVvYDhzfqgOnSzTVxcQ
	pUQqeqDRtjzjdAs70M4B01o+eN/cql9hQyWtD5ZLRTPjcst+D+4d0w2L79qEO0jv6dGG0EWYtjh
	EpmJeclBGcGcpYU/izvCEkaUoURXpUYFbOaf4qna1ACrOcRO6fgWm82W9QddMPx0lZHgHxaLTOT
	70U843gBri3V+AwQ/9yy16lnEuGmbXzQPUuFOk7OIsSqWh8VHnXalz7LlxoYUmE1HD0xSdUAyGo
	+OPnLQwU/0vmm8MrXJfJpsBgD970c9Ow8FcWt4djYjfLaKC81waA8BXiaQRd5K7IlJSD0zvenxu
	NSQb84sRgFPIEFAHzQb9n66co62wt5RJ6qGm/iGtFQiAVzleGFs=
X-Received: by 2002:a05:600c:46c6:b0:4bb:efbd:20fb with SMTP id 5b1f17b1804b1-4bc27baadd5mr53452105e9.32.1796997524307;
        Fri, 11 Dec 2026 05:58:44 -0800 (PST)
Received: from angelo-Precision-7550 ([2.58.136.216])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28b2dfe1sm42448275e9.4.2026.12.11.05.58.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:58:43 -0800 (PST)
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
Subject: [PATCH v3 2/9] ARM: dts: sigmastar: breadbee: Correct regulator names
Date: Fri, 11 Dec 2026 14:58:30 +0100
Message-ID: <20261211135837.1216279-3-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211135837.1216279-1-angelo.compagnucci@gmail.com>
References: <20261211135837.1216279-1-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_055846_348542_246E543A 
X-CRM114-Status: GOOD (  12.83  )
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

The regulator names had a "@<n>" in them so the dt validation
stuff wanted a reg property. Fix the names to match what the regulator
is for and remove the "@<n>" bit.

Signed-off-by: Daniel Palmer <daniel@0x0f.com>
Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
 .../boot/dts/sigmastar/mstar-infinity-breadbee-common.dtsi  | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/arch/arm/boot/dts/sigmastar/mstar-infinity-breadbee-common.dtsi b/arch/arm/boot/dts/sigmastar/mstar-infinity-breadbee-common.dtsi
index 507ff2fba8372..99f5a5603dc7d 100644
--- a/arch/arm/boot/dts/sigmastar/mstar-infinity-breadbee-common.dtsi
+++ b/arch/arm/boot/dts/sigmastar/mstar-infinity-breadbee-common.dtsi
@@ -7,7 +7,7 @@
 #include <dt-bindings/gpio/gpio.h>
 
 / {
-	vcc_core: fixedregulator@0 {
+	vcc_core: regulator-core {
 		compatible = "regulator-fixed";
 		regulator-name = "vcc_core";
 		regulator-min-microvolt = <1000000>;
@@ -15,7 +15,7 @@ vcc_core: fixedregulator@0 {
 		regulator-boot-on;
 	};
 
-	vcc_dram: fixedregulator@1 {
+	vcc_dram: regulator-dram {
 		compatible = "regulator-fixed";
 		regulator-name = "vcc_dram";
 		regulator-min-microvolt = <1800000>;
@@ -23,7 +23,7 @@ vcc_dram: fixedregulator@1 {
 		regulator-boot-on;
 	};
 
-	vcc_io: fixedregulator@2 {
+	vcc_io: regulator-io {
 		compatible = "regulator-fixed";
 		regulator-name = "vcc_io";
 		regulator-min-microvolt = <3300000>;
-- 
2.53.0


