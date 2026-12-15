Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4F52606A326
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 15:44:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=aSxGIo4M;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=OzzHu3H7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=n/Z1idUwY/sNqG32PdCk/3AURffxPQA+v8ghUaJOIEY=; b=aSxGIo4MHonCOi
	LDZV6BvxoTaH2zQcJ6Czj7nXXOPodypuf2pm7myLvDlC+T1exWy1chmH8XQiyfCwu9PhsOCirzZQb
	ebDOBHJ3NTbkFLiK1/ALDcyCq+Ayiou7GwvPMKoVw2LjSPjJYGnU7KBb4kvDV0m1riyjlQ34YrE1X
	JNhrjxsxOk5bMwBnC5TaeI6iN6/jimm43tzJANDO/8nwCO2bT2HrCnVacCYRx6rokgNqjwqSYhymO
	P4oxcLwxF5pBTL0/+JfABVzftOicczMCGkdp1meekzlwyE3VpXCN0e0T0HA04DkA/kCAb1ZXSoKyb
	kTb6NYTi+m7IdzKVT1pQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdUhb-0000000B2nj-1m0H;
	Tue, 15 Dec 2026 15:44:31 +0000
Received: from mail-ej1-x634.google.com ([2a00:1450:4864:20::634])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdUhY-0000000B2lS-0QI6
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 15:44:29 +0000
Received: by mail-ej1-x634.google.com with SMTP id a640c23a62f3a-c55b2b09e44so131711266b.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 07:44:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797349466; x=1797954266; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=n/Z1idUwY/sNqG32PdCk/3AURffxPQA+v8ghUaJOIEY=;
        b=OzzHu3H7q8EB+ERYjRMeSS/qeEZ07e49GGu8socxP5jBnVSPkC9MY37hhb/t8VSDuJ
         RhAmu25i0GTM4TIhffTAVoDWfU8mSSPaRpm/M9XaDDBeWWlwwcnGm2pgGeV2s9bf5sX+
         U/KCVmCQmoIQSQsgmDpUF5X836zLmaVQIxgQI4AOA1rWXT63aNKWPcQT75zCB08LHfjM
         JsFyz8QSs2G96E/9nnLNhgWkiS+2OZSnJwRSjJPXLKSmt5SgUyylsiOouvwuJxVj0cML
         7htiGuByoHh+Y+rI5nXx88KLy7AJT0rOcFKRkLLogoQRVeERGl68Ps4t5xsTPUHlrpYz
         7s5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797349466; x=1797954266;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=n/Z1idUwY/sNqG32PdCk/3AURffxPQA+v8ghUaJOIEY=;
        b=mirdHmpSV8g3eXCefG4OVNNt0q2jMu9u9Iya/1bjjRQZT5BHmU9yVZpado2o3RiUUW
         MnivX97vT+aVKa6gURb1DLone6MWxlE1zI8oDSmURJoLtmMvk+4uQbj2BfxL3BT1/p2c
         j9R3oLhqmpbP1ZBer6u6lwhBqO0o8pkWVIMnmlRsremXevGTE25UGeh+nmStKoTSSjyp
         /v4VcMT0QgaWA7wN/YBj0lf8VTWyF1G7bDn9IKZeVSsrv2Jg9egWyn5SxMCXhiyk2egc
         gbQ5MF1XOzdDT/YCmWkTLEHODLmiFiqCRVwdQ3Oyx6d/JW8r+Vqyspc8yCNi+vzVyuKb
         Pa7w==
X-Forwarded-Encrypted: i=1; AL+hErEee3/9WYlvO9Yv6UftA/L8HuvA77L051WgF0mnu1e0RrYrJyGE4FR2gg+ScK/kjXI6hB/09s7Jqu2GmV0Uxs8E@lists.infradead.org
X-Gm-Message-State: APuU4Z8+dBAf7jORdY02uamW9iCAenudMPp8ceVZzmajy8iwGiOHozDg
	yjXpXClkDeupS7/AtjiqAgT8HoEC5dJS4IjZuvrNdw5xbWWYLIZ4abLU1UE/jmAHsts=
X-Gm-Gg: AZFdTZcwKRrtaD6ua2t1zOejm0T2485XrXwzUZ9zESCkIJeyRuKDMv9SuVkJlAvIjqr
	bo5i3kluAk3TbgnacoPwj2yvmcVLk9oYsnC5vx3pR3TQaUOBQ1Np6PSGx0tLzTGM8jqmyLutVao
	iUwJBgb2NF18hU5mV/tfrwEoQVSM27VY9/Y1fC+KWCrjr2hEicbI4cbQLeJzPtBcEmxc+3qhH7X
	5pgiUivR5If4Uz8xEnLionOdqdQrgLa9Qg0KKsUPZHNHHuNrP2eVPtPtCooPRs+iNpc1h7H9T4a
	O9/AGffrAE6WenowWRZ01HCP1m7morXGGUrY3FeHu8v/2EQiXJFlRoePCNO4A6Vxp0APzcl9g7K
	K5ucXHkASHosKutphoxRrtibvFlk73rs1kgrfpcaHEpRG6CN70tq2Ofttnq9U8XMLscmhVVnEYC
	VYNsunJ1hhRc0VvRO0Jj9+isi4RrAbG6vf05mKSiAgQtOlws8mQG0XEqszYO7Ibq8GA0hJ/6x7l
	Xt8G5egw7qeGT75ml1aC6w78We4zIKWC7S7Oos8NUXRvt5WF9e2UANdrqXrS9vubBDFFS71iVBT
	q5SJIer1p74aHHdVn33IkaERf/fnzSxANDynYit8abb1dT+vayTX7xtGPNpjz+glelWZJ2QmCSp
	ukrAegw3lEcJIr8ZQahQqu0bfqvBHWqf85TWFNyc=
X-Received: by 2002:a17:907:d40e:b0:c50:5d6f:df2 with SMTP id a640c23a62f3a-c55f3c07568mr647341366b.45.1797349465653;
        Tue, 15 Dec 2026 07:44:25 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c565783eeccsm74907666b.39.2026.12.15.07.44.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 07:44:25 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Tue, 15 Dec 2026 15:44:11 +0000
Subject: [PATCH 01/11] mfd: sec: Mark s2mpg1x METER_CTRL2 as volatile
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261215-s2mpg1x-odpm-v1-1-4e28d6b77caf@linaro.org>
References: <20261215-s2mpg1x-odpm-v1-0-4e28d6b77caf@linaro.org>
In-Reply-To: <20261215-s2mpg1x-odpm-v1-0-4e28d6b77caf@linaro.org>
To: Lee Jones <lee@kernel.org>, Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>
Cc: Juan Yescas <jyescas@google.com>, kernel-team@android.com, 
 linux-samsung-soc@vger.kernel.org, mfd@lists.linux.dev, 
 linux-iio@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 Vincent Guittot <vincent.guittot@linaro.org>, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
 stable@vger.kernel.org
X-Mailer: b4 0.14.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_074428_189809_76A0C36E 
X-CRM114-Status: GOOD (  12.34  )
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
X-Spam-Status: No, score=-20.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The meter regmaps of the S2MPG10 and S2MPG11 cache the METER_CTRL2
register. METER_CTRL2 contains the ASYNC_RD and ONESHOT_RD bits though.
Setting one of them makes the PMIC transfer measurement data into the
readable data registers, and the PMIC clears the bit afterwards.

With the register cached, regmap doesn't notice that the PMIC has
cleared the bit: it skips the write when the bit is set a second time,
and reads return the stale cached value. Measurement data can therefore
be latched only once.

Mark METER_CTRL2 as volatile.

Fixes: 5338709089b7 ("mfd: sec: Add support for S2MPG10 PMIC")
Fixes: 3a17ba6557e2 ("mfd: sec: Add support for S2MPG11 PMIC via ACPM")
Cc: stable@vger.kernel.org
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/mfd/sec-acpm.c | 18 ++++++++++++++----
 1 file changed, 14 insertions(+), 4 deletions(-)

diff --git a/drivers/mfd/sec-acpm.c b/drivers/mfd/sec-acpm.c
index dfba9e08e09e..b62372235a88 100644
--- a/drivers/mfd/sec-acpm.c
+++ b/drivers/mfd/sec-acpm.c
@@ -187,6 +187,11 @@ static const struct regmap_range s2mpg10_meter_ro_registers[] = {
 	regmap_reg_range(0x40, 0x8a), /* Meter data */
 };
 
+static const struct regmap_range s2mpg10_meter_volatile_registers[] = {
+	regmap_reg_range(0x01, 0x01), /* METER_CTRL2 (self-clearing bits) */
+	regmap_reg_range(0x40, 0x8a), /* Meter data */
+};
+
 static const struct regmap_access_table s2mpg10_meter_wr_table = {
 	.yes_ranges = s2mpg10_meter_registers,
 	.n_yes_ranges = ARRAY_SIZE(s2mpg10_meter_registers),
@@ -200,8 +205,8 @@ static const struct regmap_access_table s2mpg10_meter_rd_table = {
 };
 
 static const struct regmap_access_table s2mpg10_meter_volatile_table = {
-	.yes_ranges = s2mpg10_meter_ro_registers,
-	.n_yes_ranges = ARRAY_SIZE(s2mpg10_meter_ro_registers),
+	.yes_ranges = s2mpg10_meter_volatile_registers,
+	.n_yes_ranges = ARRAY_SIZE(s2mpg10_meter_volatile_registers),
 };
 
 static const struct regmap_config s2mpg10_regmap_config_meter = {
@@ -336,6 +341,11 @@ static const struct regmap_range s2mpg11_meter_ro_registers[] = {
 	regmap_reg_range(0x40, 0x9c), /* Meter data */
 };
 
+static const struct regmap_range s2mpg11_meter_volatile_registers[] = {
+	regmap_reg_range(0x01, 0x01), /* METER_CTRL2 (self-clearing bits) */
+	regmap_reg_range(0x40, 0x9c), /* Meter data */
+};
+
 static const struct regmap_access_table s2mpg11_meter_wr_table = {
 	.yes_ranges = s2mpg11_meter_registers,
 	.n_yes_ranges = ARRAY_SIZE(s2mpg11_meter_registers),
@@ -349,8 +359,8 @@ static const struct regmap_access_table s2mpg11_meter_rd_table = {
 };
 
 static const struct regmap_access_table s2mpg11_meter_volatile_table = {
-	.yes_ranges = s2mpg11_meter_ro_registers,
-	.n_yes_ranges = ARRAY_SIZE(s2mpg11_meter_ro_registers),
+	.yes_ranges = s2mpg11_meter_volatile_registers,
+	.n_yes_ranges = ARRAY_SIZE(s2mpg11_meter_volatile_registers),
 };
 
 static const struct regmap_config s2mpg11_regmap_config_meter = {

-- 
2.56.1.987.g2ec0ab4260-goog


