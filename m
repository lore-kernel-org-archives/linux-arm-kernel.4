Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD77A606A329
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 22:34:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XhIHioJq;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=LBmilesL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=B4BL8rSwY6dkkk2r2HV/YZpPTZ76bXZWzrEmaNVTiis=; b=XhIHioJqDd3N6W
	07dUdb8Y7MM+qgsIQatzROWStALsB72y+PzCi8AFkpCK3htwQNUS39HTOmjW95j/X1u9utiLGsyq3
	T4ObxVMXTrcQoPQKZ3yTeBJOQT+0Q/1RyQI2OWvYw1A6gSTV3C5x3aqhu2V7uFE36DocaHyQXE2rf
	zTTkt9pLu7SHAJnBg/qdXFgwbf7RCPpuiquaX/3nerM2nN/6GSezIBN9qCyDlaXA2ZoVdawAxZ7tl
	/7wA+zuHuHqGzOD9k5PUkFWv0OsPDdFPUY7ekMwm+vkI6pXTArNhowUpavRy8pUV5S0kgcqU9gOrd
	82d2dmePITbpkw8pe5WQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeK3J-00000000c5c-14qH;
	Thu, 17 Dec 2026 22:34:21 +0000
Received: from mail-ej1-x633.google.com ([2a00:1450:4864:20::633])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeK3D-00000000by1-37BM
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 22:34:16 +0000
Received: by mail-ej1-x633.google.com with SMTP id a640c23a62f3a-c516a574bffso236115566b.3
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 14:34:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797546854; x=1798151654; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=B4BL8rSwY6dkkk2r2HV/YZpPTZ76bXZWzrEmaNVTiis=;
        b=LBmilesL9MbrSCp+hQOx2mCoGD4KaFwtN4soyPrPavCO2USEOf2ZcMGaobaB9dSCrJ
         ZFsc9fi56uUNHyrXIYsmeLZtRkTSD57kJQeuYM3JmFcILAdsZHYVs4KgdNyAszOeAzqM
         jL8rEdaPHrwdDFmYii8CQH9HSJzGVeZerrdKZ9ypqf3fn7Du5CT0+Diy75JfZlJ77dC8
         WoEyiFzzUUDXTj9xsphCRlS2/bfvGf5OYj3WqmWrAO5uD1+U2FdksAK5VbBzgXpB/ztH
         mU2WSW1YlQHRESPkYGDC/X+xEC/RRrwHAREifDdolE1dPddhjHpEAjiWCA4lR9ePgCqz
         xkmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797546854; x=1798151654;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=B4BL8rSwY6dkkk2r2HV/YZpPTZ76bXZWzrEmaNVTiis=;
        b=E5Nfynx61+Hk3UTRITOeor9Nn+5tURiR4T2Jdm6SAjQm3A+exk3WHBkz40KXYiecVG
         jPagRxGWUwBUPepaxyMoI4VIG2AtyP6RVO9BqMVAv8GbxoXPDKOHsC0bm5PrqZ/qE7p1
         OfNDmFEiWdQtUvXX+uzUutHOwGwUL+vSxE0gg5/O6hdmkihINe20aKLlWPnp9QwP3LHU
         t5HRw4B6vZnjIv00cIgksx09WQilMnlm6RsK5md2zOnr2UbyE1YCNkKYsj8wVsyE5Brr
         ubNTD4uHoDAzGo3HsFxZfSWR78fmogudDN+nNK2e/yh/TSBNW0/jy+nJJQVrpgyY93Nd
         4dow==
X-Forwarded-Encrypted: i=1; AL+hErFy47CqvnSRU2HO2GXFoE4gHj96UkzsNQOAE5CEraBgYLqaBGJjeChjY3VvzpJxJBmuM2OsGcC45+lSwfRtJDFb@lists.infradead.org
X-Gm-Message-State: AB4q+uFnUVFxurpYWhBuXKrhZ8U591+K4ADvFQCcWNlLTa4qpzGnoUuk
	uU8wA++gppPImS39Q/xavam+ImDIkOGUkJgWsgM3xsfQsfZ1taLSw5jW08I8acbsHWI=
X-Gm-Gg: AZFdTZccRFqk7FEbMiyQRDvA9aUMfuXscUvr9e4EIlq1jeWfpfV3v4k+vvB/bXhgROw
	VtVCr4nqO1Cvxau7nDPZm1c0iCXPZoDIEsXZCpn8gB/xt/r1HKZoi5+O3TTgrB73L+gHBdAtH+q
	LalN7PEkf9Nv1mi3guYC5fmGSRNBvk8sVOw5SFUhP89MW/UXxPNwWHnibUwsAyKYcXKiKc2vdOd
	3rQWTFh4FF1git70mv0lxCCBINh5PR9awZo76UDwTCsh+Uqu66DinY5e+ilBtVEdKjJoYvphpu0
	eWvwD4kymcTrRCOqVGIIDYpLVq5OiTxVBPqKRxZdC1isRI7WJ+eKZ37kSU5CvaPHyIWzOIyut3V
	PWHRhU9YKC9MDsIqrxoIFMcOtliZkx0Lu8aISaLA+VRQ6GSTb3n/OHPubsPqpSU8ybLa1hyTmo8
	Gq4u6ut+eFWw7cP22M2wdLDFKC+GAwqLl7/EQfFKOwRUgIBHyRBXqB1Jw835/Jp1aTGlRA15ic+
	uB6EXBfwql/7/e3+jk8CyWtfzA97UZS+pC1jbGpgXr41fee/6V/VpwQ1rZyjVIZQbi1WbO55q89
	rHKI1KVrtqC+mVA1nFczZkEfZ6xzYvJkobtIDPtvpslGDRzqIWgnlNt2q3X2ZdCRqFyU1DjPMWi
	iVGOVufPV9bC65919HMxbSx8bOhsphrObLtVVKC8=
X-Received: by 2002:a17:907:3f04:b0:c55:4633:c206 with SMTP id a640c23a62f3a-c56a36fbaddmr236906766b.31.1797546853946;
        Thu, 17 Dec 2026 14:34:13 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670cada4esm219559566b.4.2026.12.17.14.34.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 14:34:12 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Thu, 17 Dec 2026 22:34:09 +0000
Subject: [PATCH v2 08/18] iio: adc: s2mpg10-meter: apply DSM offset trim
 workaround
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261217-s2mpg1x-odpm-v2-8-662d53412758@linaro.org>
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
X-CRM114-CacheID: sfid-20261217_143415_836683_71357C45 
X-CRM114-Status: GOOD (  17.75  )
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

On S2MPG10, the downstream driver adds 28 (saturated at 127) to an
undocumented 8-bit signed delta-sigma modulator (DSM) offset trim split
across S2MPG10_METER_DSM_TRIM_OFFSET[5:0] and
S2MPG10_METER_BUCK_METER_TRIM3[7:6]. On oriole and raven, the boot
values read -26 and -23 respectively (with idle modem and RFFE shunt
readings clipped to zero), and each trim step shifts non-zero S2MPG10
external shunt current by about 1 LSB while leaving voltages and
internal rails unchanged.

Apply the same +28 offset on probe and restore the original value on
unbind and shutdown so rebinding or kexec does not apply the shift
twice.

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/iio/adc/s2mpg10-meter.c | 79 +++++++++++++++++++++++++++++++++++++++--
 1 file changed, 77 insertions(+), 2 deletions(-)

diff --git a/drivers/iio/adc/s2mpg10-meter.c b/drivers/iio/adc/s2mpg10-meter.c
index 3bdb4bc1ee60..2929c02472f3 100644
--- a/drivers/iio/adc/s2mpg10-meter.c
+++ b/drivers/iio/adc/s2mpg10-meter.c
@@ -17,6 +17,7 @@
 #include <linux/device.h>
 #include <linux/device-id/of.h>
 #include <linux/errno.h>
+#include <linux/limits.h>
 #include <linux/lockdep.h>
 #include <linux/math.h>
 #include <linux/math64.h>
@@ -105,6 +106,18 @@
  */
 #define S2MPG10_METER_VOLTAGE_FS_MV		(S2MPG10_METER_VBUS_FS_UV / MILLI)
 
+/*
+ * S2MPG10 DSM offset trim: an 8-bit signed value split across
+ * S2MPG10_METER_DSM_TRIM_OFFSET[5:0] and S2MPG10_METER_BUCK_METER_TRIM3[7:6].
+ * The downstream driver adds 28 (saturated at 127) as an S2MPG10 power-meter
+ * offset workaround; on oriole and raven each step shifts non-zero S2MPG10
+ * external shunt current by about 1 LSB without affecting voltages or internal
+ * rails.
+ */
+#define S2MPG10_METER_DSM_TRIM_LOW		GENMASK(5, 0)
+#define S2MPG10_METER_DSM_TRIM_HIGH		GENMASK(7, 6)
+#define S2MPG10_METER_DSM_TRIM_OFFSET_WA	28
+
 struct s2mpg10_meter_input {
 	u8 id;
 	u8 muxsel;
@@ -139,9 +152,11 @@ struct s2mpg10_meter {
 	unsigned int num_rails;
 	struct s2mpg10_meter_volt volts[S2MPG10_METER_MAX_VOLTS];
 	unsigned int num_volts;
-	/* Protects hardware register sequences and @shutdown */
+	/* Protects hardware register sequences and state below */
 	struct mutex lock;
 	bool shutdown;
+	bool dsm_trim_applied;
+	u8 dsm_trim_orig;
 };
 
 #define S2MPG10_METER_CMS_BUCK \
@@ -333,6 +348,60 @@ static int s2mpg10_meter_start(struct s2mpg10_meter *st,
 	return ret;
 }
 
+static int s2mpg10_meter_dsm_trim_init(struct s2mpg10_meter *st)
+{
+	unsigned int lo, hi;
+	u8 orig, adjusted;
+	s8 trim;
+	int ret;
+
+	lockdep_assert_held(&st->lock);
+
+	ret = regmap_read(st->regmap, S2MPG10_METER_DSM_TRIM_OFFSET, &lo);
+	if (ret)
+		return ret;
+
+	ret = regmap_read(st->regmap, S2MPG10_METER_BUCK_METER_TRIM3, &hi);
+	if (ret)
+		return ret;
+
+	orig = (hi & S2MPG10_METER_DSM_TRIM_HIGH) |
+	       (lo & S2MPG10_METER_DSM_TRIM_LOW);
+	trim = orig;
+	adjusted = min(trim + S2MPG10_METER_DSM_TRIM_OFFSET_WA, S8_MAX);
+
+	ret = regmap_update_bits(st->regmap, S2MPG10_METER_DSM_TRIM_OFFSET,
+				 S2MPG10_METER_DSM_TRIM_LOW, adjusted);
+	if (ret)
+		return ret;
+
+	ret = regmap_update_bits(st->regmap, S2MPG10_METER_BUCK_METER_TRIM3,
+				 S2MPG10_METER_DSM_TRIM_HIGH, adjusted);
+	if (ret) {
+		regmap_update_bits(st->regmap, S2MPG10_METER_DSM_TRIM_OFFSET,
+				   S2MPG10_METER_DSM_TRIM_LOW, orig);
+		return ret;
+	}
+
+	st->dsm_trim_orig = orig;
+	st->dsm_trim_applied = true;
+	return 0;
+}
+
+static void s2mpg10_meter_dsm_trim_restore(struct s2mpg10_meter *st)
+{
+	lockdep_assert_held(&st->lock);
+
+	if (!st->dsm_trim_applied)
+		return;
+
+	regmap_update_bits(st->regmap, S2MPG10_METER_DSM_TRIM_OFFSET,
+			   S2MPG10_METER_DSM_TRIM_LOW, st->dsm_trim_orig);
+	regmap_update_bits(st->regmap, S2MPG10_METER_BUCK_METER_TRIM3,
+			   S2MPG10_METER_DSM_TRIM_HIGH, st->dsm_trim_orig);
+	st->dsm_trim_applied = false;
+}
+
 static void s2mpg10_meter_stop_action(void *data)
 {
 	struct s2mpg10_meter *st = data;
@@ -340,6 +409,7 @@ static void s2mpg10_meter_stop_action(void *data)
 	guard(mutex)(&st->lock);
 
 	s2mpg10_meter_stop(st);
+	s2mpg10_meter_dsm_trim_restore(st);
 }
 
 static int s2mpg10_meter_hw_init(struct s2mpg10_meter *st)
@@ -360,7 +430,11 @@ static int s2mpg10_meter_hw_init(struct s2mpg10_meter *st)
 		return ret;
 
 	/* Accumulate power on all slots */
-	return regmap_write(st->regmap, S2MPG10_METER_CTRL3, 0);
+	ret = regmap_write(st->regmap, S2MPG10_METER_CTRL3, 0);
+	if (ret)
+		return ret;
+
+	return s2mpg10_meter_dsm_trim_init(st);
 }
 
 static int s2mpg10_meter_read_single(struct s2mpg10_meter *st,
@@ -731,6 +805,7 @@ static void s2mpg10_meter_shutdown(struct platform_device *pdev)
 
 	st->shutdown = true;
 	s2mpg10_meter_stop(st);
+	s2mpg10_meter_dsm_trim_restore(st);
 }
 
 static const struct of_device_id s2mpg10_meter_of_match[] = {

-- 
2.98.0.rc1.299.g237ac43ce3-goog


