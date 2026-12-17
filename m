Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF513606A329
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 22:35:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yTD4oY5H;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=W1LPSxro
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=WvaCkT0D/4RAKWAYEkowK+D+pb0j12P/F5prixg7i/M=; b=yTD4oY5HHyX5Uh
	pE7Wi/15OfXQsr4+YfYsds8ziMrnjdeXI9sixUwBi0YCrQexSRjTlV08fGs16CfClWy0Wp4aJy1Eb
	VxrQ4cIcoY0cjOj7ZDtUKWp74Sbgf6oFWLmzbikOufNy5fEcs3blUMVT1v9vMav0MDQHFzmB1g8CB
	MPCOQxrRtSOhKlPdX/s244fXqhrQpB3E4O90SVvBRUx8fvu3MgqYwvqE92/yEzgH4/7uUsSIlRUoQ
	SVdpKMZSbY/3UhmXfYttJrL2fJkTJwuEl21JO6PgP6XuUyvJGKAFnlD1XAASkPQpNt3/AOxH3caoQ
	L6RvPybJvsX97duq0Bnw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeK4C-00000000cn8-3vMf;
	Thu, 17 Dec 2026 22:35:17 +0000
Received: from mail-ej1-x635.google.com ([2a00:1450:4864:20::635])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeK3J-00000000c4W-278A
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 22:34:23 +0000
Received: by mail-ej1-x635.google.com with SMTP id a640c23a62f3a-c4d28f75d62so201029866b.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 14:34:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797546860; x=1798151660; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WvaCkT0D/4RAKWAYEkowK+D+pb0j12P/F5prixg7i/M=;
        b=W1LPSxroI44jNup+ZcKPIJM4dDvDLcOQUzCZrSAfyI2aDh9taPNpY8gVxvOcyrXBz5
         vqkW9p/I9dCA2b1GKHPtLviFS1cPsUjcI0YfdYBVNJkN/tHS18ahSFd+qgvBtz2SOsB8
         mvDjsl9rqz++k3mLE/XKTFMou/Xs5NSUGOHIEnzP1Agtv9Ny1idCmQLTxttcApg6lbaf
         W9/ujAP+z3MsU+U+q9A6tKjIkLpxf9PA+Bv4TMr83pkQ+ghWhhL7jbLCdxBJz6FJVtMd
         j2hsW/Yy9WyJJIsnehHccDJBWn6nv976dMyvX8zBEaZDcIcGmR4DZZwCD1DjKf6iy5yv
         8BWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797546860; x=1798151660;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WvaCkT0D/4RAKWAYEkowK+D+pb0j12P/F5prixg7i/M=;
        b=iqN8QwFr2qYO8DcFJUaOeUcED1Y63OsLoiI/7UKJhpSEWx1oyL/X0VRbHjd6LUCnBU
         PoGqUurH2Kp8MU9l8m634uIaf8vqrz02l3ddeti7gDONiDXVME+NUcMG8+KK8WZF3I52
         M/TdeNAswiZx/5veCpNcHeL9ZbbrRriyYuy/W+5ttLmvD0/8sB66nlK0QAn+I9vgcc6j
         D5xB+DzGZX9HyCHxuUMbmbII4cgTUXcCxezu6AIfEIoR8DFUxhTy6/Ty7bqmtsVNU9dU
         Y525fxuAGkxJEISaU43WTCAL+l/RrVzZ2pqFEDggzDNfLulLNrC1Cw9js5KwY/xf39gT
         QbIA==
X-Forwarded-Encrypted: i=1; AL+hErFt07Pvuj4XD0ZL8T2NWtzwqduwH3ArZvw3psa7dfPbuZfzPz7b73hkUWjGjyZhr8LxT51tU4dTj4WiD/S2fb/5@lists.infradead.org
X-Gm-Message-State: AB4q+uF2sChUr//dIb2HOqa3Ryif6XttSRQSSAbHoHiT4CLcNl6zjnLg
	45OSKekvpZWAWi9WTtup+Ag0ZWrps9Ne1TZLMmYT0ZTpWipG3SHvyGJ690gA7veNy2I=
X-Gm-Gg: AZFdTZdT7f6JFcuFoyN46yzjJ9H5T1TaGEVG5Qab3Fh1Rg9PQ1R3OwRxA+FkT/Tmd1y
	tM8ENA1X/yhuS1+S3Ew9qZyCEgsO9Q3kKCKA0H8n1LqN2inTHQFhJMp1ixYoevbO3J29dVW+3Lf
	fhIlFx/dX8FTs+QKEIrMxyzi/eBTH28MDZ3sjil7DpK3Vj4t1yF977xBeQwPGkHBIIxwmAHZXWg
	3UHzIrXeHUfIHggxPKQDRSfo2ZoaMaKd2+/KTwx1LiN8yxzYFrJLw2AIuiwI4c9/EWxoo7HuwEM
	ToFcMajTeQFMdz/+iv4pyGa8V8aV+IS8An/nAOv/9qXrv4JkqxX1vZ0d6j8vh0aAEXE8pDQlgi5
	l+APFUjE/VgTd0vA9FwV3NwCjiDxDby9+jl5nqwcPiATUvh1q6UeArso+4QMeMqwHiA1cSbXYGe
	dxsvHKTi9sCUpqtSLlG5MUJi2BV0jlkIe0iLFr2zjxC8Tw1wboqiRlYYHCL7Ph9lTdNReF6Cwmo
	KTTyfkcZ5ry0Xy9vwrqcADYkJP+bv/SVlXl9yIn74y8HV5W7yA/mGVfuwYHIzZPOzelznZFJMNU
	n+q2xtdrr1j5Z6OOcGS1veqEI2l1rX0Lht0H7mjb7DHl+82ouOOwWtZKhogaHjkC1RMrjWW60Cu
	7V1rJcX0cDhCs8VeyFzBzttGgaSc4skHpbOK3RCid
X-Received: by 2002:a17:907:e158:b0:c56:b7ff:1090 with SMTP id a640c23a62f3a-c56b7ff1ea5mr49074666b.20.1797546859859;
        Thu, 17 Dec 2026 14:34:19 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670cada4esm219559566b.4.2026.12.17.14.34.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 14:34:19 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Thu, 17 Dec 2026 22:34:15 +0000
Subject: [PATCH v2 14/18] iio: adc: s2mpg10-meter: add S2MPG11 support
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261217-s2mpg1x-odpm-v2-14-662d53412758@linaro.org>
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
X-CRM114-CacheID: sfid-20261217_143421_646968_42311C86 
X-CRM114-Status: GOOD (  18.37  )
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

Add chip info, regulator input table and match entries for the Samsung
S2MPG11 PMIC power meter.

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/iio/adc/Kconfig         |  8 ++---
 drivers/iio/adc/s2mpg10-meter.c | 76 +++++++++++++++++++++++++++++++++++++++--
 2 files changed, 78 insertions(+), 6 deletions(-)

diff --git a/drivers/iio/adc/Kconfig b/drivers/iio/adc/Kconfig
index 3741b05d001a..dbc3d2dbc1c3 100644
--- a/drivers/iio/adc/Kconfig
+++ b/drivers/iio/adc/Kconfig
@@ -1669,14 +1669,14 @@ config RZT2H_ADC
 	  module will be called rzt2h_adc.
 
 config S2MPG10_METER
-	tristate "Samsung S2MPG10 PMIC power meter"
+	tristate "Samsung S2MPG10/S2MPG11 PMIC power meter"
 	depends on MFD_SEC_CORE || COMPILE_TEST
 	select IIO_BUFFER
 	select IIO_TRIGGERED_BUFFER
 	help
-	  Say yes here to build support for the power meter of the Samsung
-	  S2MPG10 PMIC. It measures the current, power and energy of the
-	  PMIC's regulator outputs and of external rails.
+	  Say yes here to build support for the power meters of the Samsung
+	  S2MPG10 and S2MPG11 PMICs. They measure the current, power and
+	  energy of the PMICs' regulator outputs and of external rails.
 
 	  To compile this driver as a module, choose M here: the module will
 	  be called s2mpg10-meter.
diff --git a/drivers/iio/adc/s2mpg10-meter.c b/drivers/iio/adc/s2mpg10-meter.c
index b92e9c3ac076..b733b5cf30fd 100644
--- a/drivers/iio/adc/s2mpg10-meter.c
+++ b/drivers/iio/adc/s2mpg10-meter.c
@@ -5,7 +5,7 @@
  * Copyright 2026 Linaro Ltd.
  * Author: André Draszik <andre.draszik@linaro.org>
  *
- * Samsung S2MPG10 PMIC power meter driver
+ * Samsung S2MPG10/S2MPG11 PMIC power meter driver
  */
 
 #include <linux/align.h>
@@ -28,6 +28,7 @@
 #include <linux/lockdep.h>
 #include <linux/math64.h>
 #include <linux/mfd/samsung/s2mpg10.h>
+#include <linux/mfd/samsung/s2mpg11.h>
 #include <linux/minmax.h>
 #include <linux/module.h>
 #include <linux/mutex.h>
@@ -138,6 +139,16 @@
 #define S2MPG10_METER_DSM_TRIM_HIGH		GENMASK(7, 6)
 #define S2MPG10_METER_DSM_TRIM_OFFSET_WA	28
 
+/* Registers shared at identical addresses between S2MPG10 and S2MPG11 */
+static_assert((int)S2MPG10_METER_CTRL1 == (int)S2MPG11_METER_CTRL1);
+static_assert((int)S2MPG10_METER_CTRL2 == (int)S2MPG11_METER_CTRL2);
+static_assert((int)S2MPG10_METER_ACC_DATA_CH0_1 ==
+	      (int)S2MPG11_METER_ACC_DATA_CH0_1);
+static_assert((int)S2MPG10_METER_ACC_COUNT_1 ==
+	      (int)S2MPG11_METER_ACC_COUNT_1);
+static_assert((int)S2MPG10_METER_LPF_DATA_CH0_1 ==
+	      (int)S2MPG11_METER_LPF_DATA_CH0_1);
+
 struct s2mpg10_meter_input {
 	u8 id;
 	u8 muxsel;
@@ -230,6 +241,10 @@ struct s2mpg10_meter {
 	.current_lsb_pa = 1953601954, .power_lsb_pw = 12210012
 #define S2MPG10_METER_CMT_BUCK \
 	.current_lsb_pa = 2930402930U, .power_lsb_pw = 18315018
+#define S2MPG10_METER_VM_BUCK \
+	.current_lsb_pa = 976800977, .power_lsb_pw = 12210012
+#define S2MPG10_METER_BB \
+	.current_lsb_pa = 879120879, .power_lsb_pw = 10989011
 #define S2MPG10_METER_150MA_DVS_NLDO \
 	.current_lsb_pa = 36630037, .power_lsb_pw = 228938
 #define S2MPG10_METER_150MA_NLDO \
@@ -242,12 +257,17 @@ struct s2mpg10_meter {
 	.current_lsb_pa = 73260073, .power_lsb_pw = 1831502
 #define S2MPG10_METER_450MA_DVS_NLDO \
 	.current_lsb_pa = 109890110, .power_lsb_pw = 686813
+#define S2MPG10_METER_450MA_NLDO \
+	.current_lsb_pa = 109890110, .power_lsb_pw = 1373626
 #define S2MPG10_METER_800MA_DVS_NLDO \
 	.current_lsb_pa = 195360195, .power_lsb_pw = 1221001
 #define S2MPG10_METER_800MA_NLDO \
 	.current_lsb_pa = 195360195, .power_lsb_pw = 2442002
 #define S2MPG10_METER_800MA_PLDO \
 	.current_lsb_pa = 195360195, .power_lsb_pw = 4884005
+/* From datasheet and downstream driver (not 1000 mA * 5.8 mV / 4095) */
+#define S2MPG10_METER_1000MA_NLDO \
+	.current_lsb_pa = 244200244, .power_lsb_pw = 1418251
 
 #define S2MPG10_METER_INPUT(_id, _mux, _name, _res) \
 	{ .id = S2MPG10_METER_##_id, .muxsel = _mux, .name = _name, _res }
@@ -316,6 +336,56 @@ static const struct s2mpg10_meter_info s2mpg10_meter_info = {
 	.dsm_trim_offset = S2MPG10_METER_DSM_TRIM_OFFSET_WA,
 };
 
+static const struct s2mpg10_meter_input s2mpg11_meter_inputs[] = {
+	S2MPG10_METER_INPUT(BUCK1, 0x01, "buck1s", S2MPG10_METER_CMD_BUCK),
+	S2MPG10_METER_INPUT(BUCK2, 0x02, "buck2s", S2MPG10_METER_CMT_BUCK),
+	S2MPG10_METER_INPUT(BUCK3, 0x03, "buck3s", S2MPG10_METER_CMS_BUCK),
+	S2MPG10_METER_INPUT(BUCK4, 0x04, "buck4s", S2MPG10_METER_CMS_BUCK),
+	S2MPG10_METER_INPUT(BUCK5, 0x05, "buck5s", S2MPG10_METER_CMS_BUCK),
+	S2MPG10_METER_INPUT(BUCK6, 0x06, "buck6s", S2MPG10_METER_CMS_BUCK),
+	S2MPG10_METER_INPUT(BUCK7, 0x07, "buck7s", S2MPG10_METER_VM_BUCK),
+	S2MPG10_METER_INPUT(BUCK8, 0x08, "buck8s", S2MPG10_METER_CMS_BUCK),
+	S2MPG10_METER_INPUT(BUCK9, 0x09, "buck9s", S2MPG10_METER_CMS_BUCK),
+	S2MPG10_METER_INPUT(BUCK10, 0x0a, "buck10s", S2MPG10_METER_CMS_BUCK),
+	S2MPG10_METER_INPUT(BUCKD, 0x0b, "buckd", S2MPG10_METER_VM_BUCK),
+	S2MPG10_METER_INPUT(BUCKA, 0x0c, "bucka", S2MPG10_METER_VM_BUCK),
+	S2MPG10_METER_INPUT(BUCKBOOST, 0x0d, "buckboost", S2MPG10_METER_BB),
+	S2MPG10_METER_INPUT(LDO1, 0x21, "ldo1s", S2MPG10_METER_800MA_DVS_NLDO),
+	S2MPG10_METER_INPUT(LDO2, 0x22, "ldo2s", S2MPG10_METER_150MA_DVS_NLDO),
+	S2MPG10_METER_INPUT(LDO3, 0x23, "ldo3s", S2MPG10_METER_150MA_PLDO),
+	S2MPG10_METER_INPUT(LDO4, 0x24, "ldo4s", S2MPG10_METER_150MA_PLDO),
+	S2MPG10_METER_INPUT(LDO5, 0x25, "ldo5s", S2MPG10_METER_450MA_NLDO),
+	S2MPG10_METER_INPUT(LDO6, 0x26, "ldo6s", S2MPG10_METER_300MA_PLDO),
+	S2MPG10_METER_INPUT(LDO7, 0x27, "ldo7s", S2MPG10_METER_150MA_PLDO),
+	S2MPG10_METER_INPUT(LDO8, 0x28, "ldo8s", S2MPG10_METER_1000MA_NLDO),
+	S2MPG10_METER_INPUT(LDO9, 0x29, "ldo9s", S2MPG10_METER_150MA_NLDO),
+	S2MPG10_METER_INPUT(LDO10, 0x2a, "ldo10s", S2MPG10_METER_300MA_PLDO),
+	S2MPG10_METER_INPUT(LDO11, 0x2b, "ldo11s", S2MPG10_METER_150MA_PLDO),
+	S2MPG10_METER_INPUT(LDO12, 0x2c, "ldo12s", S2MPG10_METER_300MA_PLDO),
+	S2MPG10_METER_INPUT(LDO13, 0x2d, "ldo13s", S2MPG10_METER_150MA_PLDO),
+	S2MPG10_METER_INPUT(LDO14, 0x2e, "ldo14s", S2MPG10_METER_300MA_PLDO),
+	S2MPG10_METER_INPUT(LDO15, 0x2f, "ldo15s", S2MPG10_METER_150MA_PLDO),
+};
+
+/* s2mpg10_meter_parse_dt() tracks the inputs in a u64 */
+static_assert(ARRAY_SIZE(s2mpg11_meter_inputs) <= 64);
+
+static const char * const s2mpg11_meter_ext_names[] = {
+	"vsen4", "vsen5", "vsen6",
+};
+
+static const struct s2mpg10_meter_info s2mpg11_meter_info = {
+	.name = "s2mpg11",
+	.inputs = s2mpg11_meter_inputs,
+	.num_inputs = ARRAY_SIZE(s2mpg11_meter_inputs),
+	.ext_names = s2mpg11_meter_ext_names,
+	.reg_acc_mode = S2MPG11_METER_CTRL4,
+	.reg_lpf_mode = S2MPG11_METER_CTRL5,
+	.reg_bucken = S2MPG11_METER_BUCKEN1,
+	.reg_muxsel = S2MPG11_METER_MUXSEL0,
+	.reg_lpf_coeff = S2MPG11_METER_LPF_C0_0,
+};
+
 static const int s2mpg10_meter_int_freqs[][2] = {
 	{ 7, 812500 }, { 15, 625000 }, { 31, 250000 }, { 62, 500000 },
 	{ 125, 0 }, { 250, 0 }, { 500, 0 }, { 1000, 0 },
@@ -1841,12 +1911,14 @@ static const struct dev_pm_ops s2mpg10_meter_pm_ops = {
 
 static const struct of_device_id s2mpg10_meter_of_match[] = {
 	{ .compatible = "samsung,s2mpg10-meter", .data = &s2mpg10_meter_info },
+	{ .compatible = "samsung,s2mpg11-meter", .data = &s2mpg11_meter_info },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, s2mpg10_meter_of_match);
 
 static const struct platform_device_id s2mpg10_meter_id[] = {
 	{ "s2mpg10-meter", (kernel_ulong_t)&s2mpg10_meter_info },
+	{ "s2mpg11-meter", (kernel_ulong_t)&s2mpg11_meter_info },
 	{ }
 };
 MODULE_DEVICE_TABLE(platform, s2mpg10_meter_id);
@@ -1864,5 +1936,5 @@ static struct platform_driver s2mpg10_meter_driver = {
 module_platform_driver(s2mpg10_meter_driver);
 
 MODULE_AUTHOR("André Draszik <andre.draszik@linaro.org>");
-MODULE_DESCRIPTION("Samsung S2MPG10 PMIC power meter driver");
+MODULE_DESCRIPTION("Samsung S2MPG10/S2MPG11 PMIC power meter driver");
 MODULE_LICENSE("GPL");

-- 
2.98.0.rc1.299.g237ac43ce3-goog


