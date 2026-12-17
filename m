Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CA3F606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 00:45:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=e7UTeimF;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=MGGpbKwz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=W7dEu2ER4VOzIoDSl45ONsiqZcfAsOsPAuDj0AFdee4=; b=e7UTeimFVcUvh8
	j4L274TglNOkVRoV4gdkCXSptgsvPcsaHh0TlKAaqLb1J43sUXXka7V3Krp4KgfYgglfSzWSk5yjY
	SeLxF4MOdt0Lw/OX2IHzUR5dBjuveNiBQl+vTDfH1rpot892q/Q62hLwFxHPRRxHQMVYaDZ64ZXwk
	48nZ56GzTPuhHeG5bAS48CP87ZfnI3OX8722XqmLD6ZA0PRWCF1bv2C8DjhFnEJD5g8w3za05rUGZ
	mSq/Su24f1tJug0Fzc+FEJwK5RvHHmn5Grwqo0TfKAA5LfelQd4gqvz4tMSN4Ke6sv/dLyyeYZplX
	mQ1yIxD959Pd9OaxGpeQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeK4B-00000000cl8-2MKw;
	Thu, 17 Dec 2026 22:35:15 +0000
Received: from mail-ej1-x633.google.com ([2a00:1450:4864:20::633])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeK3I-00000000c3C-14hB
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 22:34:21 +0000
Received: by mail-ej1-x633.google.com with SMTP id a640c23a62f3a-c55ee895fc8so191436166b.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 14:34:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797546859; x=1798151659; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=W7dEu2ER4VOzIoDSl45ONsiqZcfAsOsPAuDj0AFdee4=;
        b=MGGpbKwzbddXovNq/dec5sVYPXMFnCazSUv+p5Iwp4JWE5RnUR4H7JEhzGFllNZrZk
         hi5LDnd8OZy0n+B+uTGVD6As/UmIn+RE43FGcKcODLkOXrGIBGt/XVlCzjxTjSleTPkK
         LjZFNx22esD8X0YFpSG9SuKcRvsULTuP3z+6iJMrP9LXW79ZUiOen+Zy5tLU8Uxit2Px
         WsYmBWpRqIod7YH9WlmU/Eu9CnvUG/UG46goQT8GA7BpMmqp+BMDRvIJcXEx0KUf9WnC
         1MZdD6hcqGzYst5Mfua0k8oGynScHwVA7BDFDogwrUvZErrwTnZmy61aQdPK+t057s6T
         Q+kA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797546859; x=1798151659;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=W7dEu2ER4VOzIoDSl45ONsiqZcfAsOsPAuDj0AFdee4=;
        b=TENYh1oatPUIg+fkkqihVdUxBivsBetWk5+AAIzTG3SaXZnWnPzC5HZKlRaH2m7vxG
         ZxF7guDcdIWxaVTHzH8nTPzUcH8wA7TToYzniKs4H1Ii1YeF2NiCG4FuFiw5feFwQTWD
         B2C4+1tP3HSyDGlpqHlMwIV85qrpekJrt3XFk1EmcPy9eBCoY1dCY6CJfGCnfh5AGoLO
         vZNsz9NBPT6yR6gjoeESgFkAcgFTIdTbstx2fCYdSgOIsxNEx4Q+lzXTDfOx1GtjXN+A
         AJZw6awlfWzhKhHi9LYWZaTg3HMxuc6Hi2g+PYhGJ+qNDOTAJmzu75LVuVS7L+soJcTC
         Ul1Q==
X-Forwarded-Encrypted: i=1; AL+hErGgO2aV3rarMDFuTxn5fQ+pYAH/0pSYX75zywq6N44YmgWzSITwqhJ2a1KvNzTxXzS/Ku3ea/8xxdiOFSvA/CRX@lists.infradead.org
X-Gm-Message-State: AB4q+uEOPm0IFv/DbRIs+K8TIEXZHIP6dCZGqR936m8WVUL4TtU4btkB
	rIAAVLa/1hvu3ECr6grLMaBhe1VVDBvYsnYoLL/21gybKLy8vlwZGkaNb1qn5QJ+9Lg=
X-Gm-Gg: AZFdTZe4Jn2eMTqLnqDc5/Jeyu76vdlbOL+P0eGMgbaHYVrFyG8JOUGrFj1a91SuQr4
	Zzl+340xoTEjvlFXIdc4Xl3+6WaQZXF2TsEqxWx1LJ/d1nZoNiCXANLUNBHemS/YhTdl+r6Ftcm
	zZ9sCvgc2K1yLH3yVGbxJWQ4el9vNquYymXS4Ysq5RfusqTN6lkIYMjxDkcdcl4VgPcixPi2fxA
	gRnEwYoAF3EbnKg4xlF5d4lJhDwTGwd3ORwHwNwu0/+0JArXTmEwlJ/33YINirzEgokE8Phswe8
	Nb/H96DSiZeo3+ZpoAHEFUb4jzOeDUFoKNbkUWFFEBxMDBCIORQluJoUB0hwlrGaKVn4ve7cMnL
	U0au6oe571rKO35BYjDekg4NQydZ6lZusjuYelJVeH+4zRJQjVJ38R3tnmGhgi92QxHBhbgNZJr
	mweW91doGqJmCEY6rscsPtcpoz8pni0qEqpl2Hw/1SeaZLhGeYGLhb5oVxlBr7nK86957g33Msw
	nYTcmMKailuJtJCVqsYiWn38HaZJ7vy1q3TlgaYq4ERaXE0AhYoCruAZx54P1fLGoErNwqmDvHq
	4yOWVK9EZghq+bgeGZ3FnhZjPUBwPWiPqRw0vb5WChSFJBaJEDQ2KFTPuC133G5V5B+FzOe+mPD
	HochjUWk64NPVudb8ppBM+TCcra7OFPA62/iwsUQ=
X-Received: by 2002:a17:907:3f98:b0:c55:854c:3735 with SMTP id a640c23a62f3a-c56a3583a3bmr230775766b.9.1797546858635;
        Thu, 17 Dec 2026 14:34:18 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670cada4esm219559566b.4.2026.12.17.14.34.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 14:34:17 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Thu, 17 Dec 2026 22:34:14 +0000
Subject: [PATCH v2 13/18] iio: adc: s2mpg10-meter: add chip info structure
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261217-s2mpg1x-odpm-v2-13-662d53412758@linaro.org>
References: <20261217-s2mpg1x-odpm-v2-0-662d53412758@linaro.org>
In-Reply-To: <20261217-s2mpg1x-odpm-v2-0-662d53412758@linaro.org>
To: Lee Jones <lee@kernel.org>, Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>
Cc: Joshua Crofts <crofts@kernel.org>, Juan Yescas <jyescas@google.com>, 
 Vincent Guittot <vincent.guittot@linaro.org>, kernel-team@android.com, 
 linux-samsung-soc@vger.kernel.org, mfd@lists.linux.dev, 
 linux-iio@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
X-Mailer: b4 0.15.2
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_143420_349680_689ECF0F 
X-CRM114-Status: GOOD (  21.11  )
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Move S2MPG10-specific regulator inputs, external rail names, register
addresses and DSM trim offset into a chip info structure matched via OF
or platform device ID data, preparing the driver for additional S2MPG
variants.

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/iio/adc/s2mpg10-meter.c | 89 +++++++++++++++++++++++++++++------------
 1 file changed, 64 insertions(+), 25 deletions(-)

diff --git a/drivers/iio/adc/s2mpg10-meter.c b/drivers/iio/adc/s2mpg10-meter.c
index 0a3fc465315f..b92e9c3ac076 100644
--- a/drivers/iio/adc/s2mpg10-meter.c
+++ b/drivers/iio/adc/s2mpg10-meter.c
@@ -146,6 +146,19 @@ struct s2mpg10_meter_input {
 	u32 power_lsb_pw;
 };
 
+struct s2mpg10_meter_info {
+	const char *name;
+	const struct s2mpg10_meter_input *inputs;
+	unsigned int num_inputs;
+	const char * const *ext_names;
+	u8 reg_acc_mode;
+	u8 reg_lpf_mode;
+	u8 reg_bucken;
+	u8 reg_muxsel;
+	u8 reg_lpf_coeff;
+	u8 dsm_trim_offset;
+};
+
 struct s2mpg10_meter_rail {
 	const char *label;
 	u64 current_lsb_pa;
@@ -173,6 +186,7 @@ struct s2mpg10_meter_slot {
 struct s2mpg10_meter {
 	struct device *dev;
 	struct regmap *regmap;
+	const struct s2mpg10_meter_info *info;
 	struct s2mpg10_meter_rail *rails;
 	unsigned int num_rails;
 	struct s2mpg10_meter_volt volts[S2MPG10_METER_MAX_VOLTS];
@@ -289,6 +303,19 @@ static const char * const s2mpg10_meter_ext_names[] = {
 	"vsen1", "vsen2", "vsen3",
 };
 
+static const struct s2mpg10_meter_info s2mpg10_meter_info = {
+	.name = "s2mpg10",
+	.inputs = s2mpg10_meter_inputs,
+	.num_inputs = ARRAY_SIZE(s2mpg10_meter_inputs),
+	.ext_names = s2mpg10_meter_ext_names,
+	.reg_acc_mode = S2MPG10_METER_CTRL3,
+	.reg_lpf_mode = S2MPG10_METER_CTRL4,
+	.reg_bucken = S2MPG10_METER_BUCKEN1,
+	.reg_muxsel = S2MPG10_METER_MUXSEL0,
+	.reg_lpf_coeff = S2MPG10_METER_LPF_C0_0,
+	.dsm_trim_offset = S2MPG10_METER_DSM_TRIM_OFFSET_WA,
+};
+
 static const int s2mpg10_meter_int_freqs[][2] = {
 	{ 7, 812500 }, { 15, 625000 }, { 31, 250000 }, { 62, 500000 },
 	{ 125, 0 }, { 250, 0 }, { 500, 0 }, { 1000, 0 },
@@ -417,7 +444,7 @@ static int s2mpg10_meter_stop(struct s2mpg10_meter *st)
 	if (!ret)
 		ret = r;
 
-	r = regmap_bulk_write(st->regmap, S2MPG10_METER_BUCKEN1, zero,
+	r = regmap_bulk_write(st->regmap, st->info->reg_bucken, zero,
 			      sizeof(zero));
 	if (!ret)
 		ret = r;
@@ -461,17 +488,17 @@ static int s2mpg10_meter_enable_hw(struct s2mpg10_meter *st,
 			ext_en = S2MPG10_METER_EXT_CH_ALL;
 	}
 
-	ret = regmap_bulk_write(st->regmap, S2MPG10_METER_MUXSEL0, mux,
+	ret = regmap_bulk_write(st->regmap, st->info->reg_muxsel, mux,
 				sizeof(mux));
 	if (ret)
 		goto err_stop;
 
-	ret = regmap_write(st->regmap, S2MPG10_METER_CTRL4, lpf_mode);
+	ret = regmap_write(st->regmap, st->info->reg_lpf_mode, lpf_mode);
 	if (ret)
 		goto err_stop;
 
 	bucken_le = cpu_to_le16(bucken);
-	ret = regmap_bulk_write(st->regmap, S2MPG10_METER_BUCKEN1,
+	ret = regmap_bulk_write(st->regmap, st->info->reg_bucken,
 				&bucken_le, sizeof(bucken_le));
 	if (ret)
 		goto err_stop;
@@ -578,7 +605,7 @@ static int s2mpg10_meter_dsm_trim_init(struct s2mpg10_meter *st)
 
 	lockdep_assert_held(&st->lock);
 
-	if (st->dsm_trim_applied)
+	if (!st->info->dsm_trim_offset || st->dsm_trim_applied)
 		return 0;
 
 	ret = regmap_read(st->regmap, S2MPG10_METER_DSM_TRIM_OFFSET, &lo);
@@ -592,7 +619,7 @@ static int s2mpg10_meter_dsm_trim_init(struct s2mpg10_meter *st)
 	orig = (hi & S2MPG10_METER_DSM_TRIM_HIGH) |
 	       (lo & S2MPG10_METER_DSM_TRIM_LOW);
 	trim = orig;
-	adjusted = min(trim + S2MPG10_METER_DSM_TRIM_OFFSET_WA, S8_MAX);
+	adjusted = min(trim + st->info->dsm_trim_offset, S8_MAX);
 
 	ret = s2mpg10_meter_dsm_trim_write(st, adjusted, orig);
 	if (ret)
@@ -650,13 +677,13 @@ static int s2mpg10_meter_hw_init(struct s2mpg10_meter *st)
 	st->hw_int_rate = FIELD_GET(S2MPG10_METER_CTRL1_INT_SAMP_RATE, val);
 
 	memset(lpf_coeff, S2MPG10_METER_LPF_C0_BYPASS, sizeof(lpf_coeff));
-	ret = regmap_bulk_write(st->regmap, S2MPG10_METER_LPF_C0_0,
+	ret = regmap_bulk_write(st->regmap, st->info->reg_lpf_coeff,
 				lpf_coeff, sizeof(lpf_coeff));
 	if (ret)
 		return ret;
 
 	/* Accumulate power on all slots */
-	ret = regmap_write(st->regmap, S2MPG10_METER_CTRL3, 0);
+	ret = regmap_write(st->regmap, st->info->reg_acc_mode, 0);
 	if (ret)
 		return ret;
 
@@ -1322,10 +1349,11 @@ static irqreturn_t s2mpg10_meter_trigger_handler(int irq, void *p)
 	return IRQ_HANDLED;
 }
 
-static int s2mpg10_meter_find_input_idx(u32 reg)
+static int s2mpg10_meter_find_input_idx(const struct s2mpg10_meter_info *info,
+					u32 reg)
 {
-	for (unsigned int i = 0; i < ARRAY_SIZE(s2mpg10_meter_inputs); i++) {
-		if (s2mpg10_meter_inputs[i].id == reg)
+	for (unsigned int i = 0; i < info->num_inputs; i++) {
+		if (info->inputs[i].id == reg)
 			return i;
 	}
 
@@ -1360,7 +1388,7 @@ static int s2mpg10_meter_init_ext_rail(struct s2mpg10_meter *st,
 	r->id = reg;
 	r->muxsel = S2MPG10_METER_MUXSEL_EXT_FIRST + idx;
 	r->slot = -1;
-	r->label = s2mpg10_meter_ext_names[idx];
+	r->label = st->info->ext_names[idx];
 
 	return 0;
 }
@@ -1372,22 +1400,21 @@ static int s2mpg10_meter_parse_dt(struct s2mpg10_meter *st)
 	u64 seen_int = 0;
 
 	st->rails = devm_kzalloc_objs(dev, *st->rails,
-				      ARRAY_SIZE(s2mpg10_meter_inputs) +
-				      S2MPG10_METER_NUM_EXT);
+				      st->info->num_inputs + S2MPG10_METER_NUM_EXT);
 	if (!st->rails)
 		return -ENOMEM;
 
-	for (unsigned int i = 0; i < ARRAY_SIZE(s2mpg10_meter_inputs); i++) {
+	for (unsigned int i = 0; i < st->info->num_inputs; i++) {
 		st->rails[i] = (struct s2mpg10_meter_rail) {
-			.label = s2mpg10_meter_inputs[i].name,
-			.current_lsb_pa = s2mpg10_meter_inputs[i].current_lsb_pa,
-			.power_lsb_pw = s2mpg10_meter_inputs[i].power_lsb_pw,
-			.id = s2mpg10_meter_inputs[i].id,
-			.muxsel = s2mpg10_meter_inputs[i].muxsel,
+			.label = st->info->inputs[i].name,
+			.current_lsb_pa = st->info->inputs[i].current_lsb_pa,
+			.power_lsb_pw = st->info->inputs[i].power_lsb_pw,
+			.id = st->info->inputs[i].id,
+			.muxsel = st->info->inputs[i].muxsel,
 			.slot = -1,
 		};
 	}
-	st->num_rails = ARRAY_SIZE(s2mpg10_meter_inputs);
+	st->num_rails = st->info->num_inputs;
 
 	device_for_each_child_node_scoped(dev, child) {
 		struct s2mpg10_meter_rail *r;
@@ -1413,7 +1440,7 @@ static int s2mpg10_meter_parse_dt(struct s2mpg10_meter *st)
 			if (ret)
 				return ret;
 		} else {
-			int idx = s2mpg10_meter_find_input_idx(reg);
+			int idx = s2mpg10_meter_find_input_idx(st->info, reg);
 
 			if (idx < 0)
 				return dev_err_probe(dev, -EINVAL,
@@ -1561,12 +1588,23 @@ static int s2mpg10_meter_build_channels(struct s2mpg10_meter *st,
 
 static int s2mpg10_meter_probe(struct platform_device *pdev)
 {
+	const struct s2mpg10_meter_info *info;
 	struct device *dev = &pdev->dev;
 	struct iio_dev *indio_dev;
 	struct s2mpg10_meter *st;
 	struct regmap *regmap;
 	int ret;
 
+	info = device_get_match_data(dev);
+	if (!info) {
+		const struct platform_device_id *id = platform_get_device_id(pdev);
+
+		if (id)
+			info = (const struct s2mpg10_meter_info *)id->driver_data;
+	}
+	if (!info)
+		return -ENODEV;
+
 	regmap = dev_get_regmap(dev->parent, "meter");
 	if (!regmap)
 		return dev_err_probe(dev, -ENODEV,
@@ -1579,6 +1617,7 @@ static int s2mpg10_meter_probe(struct platform_device *pdev)
 	st = iio_priv(indio_dev);
 	st->dev = dev;
 	st->regmap = regmap;
+	st->info = info;
 	st->int_rate = S2MPG10_METER_INT_RATE_DEFAULT;
 	st->ext_rate = S2MPG10_METER_EXT_RATE_DEFAULT;
 
@@ -1615,7 +1654,7 @@ static int s2mpg10_meter_probe(struct platform_device *pdev)
 	if (ret)
 		return ret;
 
-	indio_dev->name = "s2mpg10";
+	indio_dev->name = info->name;
 	indio_dev->info = &s2mpg10_meter_iio_info;
 	indio_dev->modes = INDIO_DIRECT_MODE;
 
@@ -1801,13 +1840,13 @@ static const struct dev_pm_ops s2mpg10_meter_pm_ops = {
 };
 
 static const struct of_device_id s2mpg10_meter_of_match[] = {
-	{ .compatible = "samsung,s2mpg10-meter" },
+	{ .compatible = "samsung,s2mpg10-meter", .data = &s2mpg10_meter_info },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, s2mpg10_meter_of_match);
 
 static const struct platform_device_id s2mpg10_meter_id[] = {
-	{ "s2mpg10-meter" },
+	{ "s2mpg10-meter", (kernel_ulong_t)&s2mpg10_meter_info },
 	{ }
 };
 MODULE_DEVICE_TABLE(platform, s2mpg10_meter_id);

-- 
2.98.0.rc1.299.g237ac43ce3-goog


