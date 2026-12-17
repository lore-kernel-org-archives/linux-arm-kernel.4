Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50D72606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 22:35:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=I4sGZBoG;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=M3R+Wz7w
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=DuR2SN4GA403HbaecG7KBwGmHc2neEUhlWzltPcrbMM=; b=I4sGZBoG28X0OI
	c7gm1sKuoVz78VbhjjX2Bhy9EyCb/l//jrAQTC/BT9TdzkkCCyuXnppvWtBffD9OBpl2sPVzC/652
	jvbFHdyrLi9XTreYIZvThKsO79NIa8naUPKn+zIvyJOyOYe9b2EBOhhD0YFaN/8ow2fxCYjdl5o2q
	GPL89BlEklazF9lvfHzP9DngOU0mK4ZZx3heKYFXP0S+xoroPvfgGFehXL1i0UvaWAKsxkGVktFje
	9JEo/MNPSEDcYEHvJqr/Szi8MbDDske/SSNkqBe2pfghE5Yr5jrTSRrrtCb2l7ILIUV8jXLc5hKiX
	dONqOMXwp3v7lXyVJIJw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeK4B-00000000clT-3M06;
	Thu, 17 Dec 2026 22:35:15 +0000
Received: from mail-ej1-x632.google.com ([2a00:1450:4864:20::632])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeK3G-00000000bza-1E2f
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 22:34:23 +0000
Received: by mail-ej1-x632.google.com with SMTP id a640c23a62f3a-c56ac34384bso160294566b.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 14:34:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797546856; x=1798151656; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DuR2SN4GA403HbaecG7KBwGmHc2neEUhlWzltPcrbMM=;
        b=M3R+Wz7wYGiwtpp9cJQ5XiUJxuWgM+jfoSwNfH0Uiw0hUZZc0tuXUuexbw2LgET3MU
         AhF5AewHOr6EMuvM8zWHpof2irxtrFN66cJxvkQ2LccGQSYKc58N0YVaBSbZ6QPKGaHo
         ZWHga7DJhihrbilbjfzDnGXgxE55yhd/9GWEFAYVIlc9i2+jhLu+uXgtfmwhpMfBAw23
         NMlqYd7te0Sb8EO6oFsM6swCPirlcLYUOEtwHfXSgRYt8P/oOeacfSTCSG5LtQ0N4YAg
         kSFrtIeK6ZjyhwnXRf3FQJQglkhKzye7PePJhYQo2mf+PfIvURe1s1U5y12ea1T6VVyL
         1kcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797546856; x=1798151656;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DuR2SN4GA403HbaecG7KBwGmHc2neEUhlWzltPcrbMM=;
        b=dR4gN3mBW8nMyxAJkNnNnjj2joSmKsObKu5SOjsBX03TF6l+Zs5V039s2mbTx2HTyv
         7xUf8LcHQH+fkFuE6uKlIqNyi0YXNKXAAyeZ80ACGULoCuMVLQziY+nJS0Zcys2buyT8
         IyGM+nlyzJDSy+Z1vGfuixTabsg1EGEpOt6ZHDqMz29bYc4dw0s2bXK9HDNCu0GfMBJu
         hhAmKL1wIGFQAAb7ISiGVhHhAjH4hxTPubGwwBZ/rFho9SH73t0lyXlqlaSiDBG8OOp8
         dYsTPngRwz6AvBMB2P7xzEs9xzt4BBwVXem/98GjIIc0ZDEGbNWtxJSN/6Ox5HWorP+b
         Yklg==
X-Forwarded-Encrypted: i=1; AL+hErFZbErKOrqcE6NA+7dXR3QfVmZYyBxVlYp/4hIel11gyUrbPgPgw8ONrOWcKs1fpm6xYsfh+cs4VwXt1oeYchM2@lists.infradead.org
X-Gm-Message-State: AB4q+uGLgwZfeWS4B6GtzZwL+xINpirXVHrQyYlrAy2NYzqptlslIfkf
	jZFAXR0KXDpQl0qrBHxujir7lSZrVPYkC19URfqjsyG15y+S/9OqyDYIrib/oDaVbYQ=
X-Gm-Gg: AZFdTZdC02MoyXvFyVV5rY4AkrOoLd0YhBJBsAqwlVqiKUSodyK1etQVdGrqJld4Jrg
	zzWRbQq/OIomtuqrEEfi5PuoA48Qv8oNC0J1P/z69tZ9J5AwumfN5Oj6FvNmy889Gn7XzvC68Px
	lu8+/SSGzdn28iM+rM0eluvVR3/neTy50rq2HAjblFfo8BY9oqfjw79lufRm2Z5gGo/rMjpfZXg
	unjCBMmdUhm4E7bjs/pREsySwrjHgTzpGEk0bH/kmIDBDUHL62yMTGiYesqE7DvFOsUzrsZlYca
	3Vx3rH10Gecu7RLWE6H++XsJENPv2HFno3mkuPxhrcZ7xe7l/Ut+PK5//HhCu7Z3qppbhh0c6hY
	x+HDRHg7UUgROffErlZ91GRumGjLnOIfKEdLjkXB2RdGW8G9uSVwyRbihehxEpYC5SeJp07rK4F
	AaxtQNZ8nzibRucTwhndgkaw5b+n17NWF252dXcE1PJG7rdfJdnggfDB6eC7jps7WjtmseOFv7r
	TiKKFvD0A2V9cZtMeWzm0KIgNQC4Ao0y5zTWVXIIcJqq18gzj2kBrhztOC/1mdHZwCrpCA3JmSW
	ijXpnZM71G33Nxns6CtXlB8U0eXu2WwpmLIVhAXEJvybTsjXb8crYQbY52FJqSDJ3C9wL2LxLBb
	Ed7uVo3HyuPysi6mARSIZhiErIIM6c1a2huhDlKM=
X-Received: by 2002:a17:907:9626:b0:c55:7292:d6e5 with SMTP id a640c23a62f3a-c56a379bd26mr228553466b.46.1797546856185;
        Thu, 17 Dec 2026 14:34:16 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670cada4esm219559566b.4.2026.12.17.14.34.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 14:34:15 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Thu, 17 Dec 2026 22:34:12 +0000
Subject: [PATCH v2 11/18] iio: adc: s2mpg10-meter: add accumulated energy
 channels
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261217-s2mpg1x-odpm-v2-11-662d53412758@linaro.org>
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
X-CRM114-CacheID: sfid-20261217_143420_891730_C3533F7D 
X-CRM114-Status: GOOD (  28.01  )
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

Expose the PMIC's hardware power accumulators as buffered-only
IIO_ENERGY scan elements, accumulated from the time the buffer is
enabled.

A delayed work latches the accumulators halfway through the 20-bit
sample counter to prevent overflow. Because the PMIC sample clock can
be several percent off nominal (-5.9 % to +7.7 % measured across six
PMICs on Pixel 6/6 Pro), derive the sample period from the sample
counter and elapsed monotonic time between snapshots instead of the
nominal sampling frequency.

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/iio/adc/Kconfig         |   4 +-
 drivers/iio/adc/s2mpg10-meter.c | 304 ++++++++++++++++++++++++++++++++++++----
 2 files changed, 281 insertions(+), 27 deletions(-)

diff --git a/drivers/iio/adc/Kconfig b/drivers/iio/adc/Kconfig
index 704b5b892736..3741b05d001a 100644
--- a/drivers/iio/adc/Kconfig
+++ b/drivers/iio/adc/Kconfig
@@ -1675,8 +1675,8 @@ config S2MPG10_METER
 	select IIO_TRIGGERED_BUFFER
 	help
 	  Say yes here to build support for the power meter of the Samsung
-	  S2MPG10 PMIC. It measures the current and power of the PMIC's
-	  regulator outputs and of external rails.
+	  S2MPG10 PMIC. It measures the current, power and energy of the
+	  PMIC's regulator outputs and of external rails.
 
 	  To compile this driver as a module, choose M here: the module will
 	  be called s2mpg10-meter.
diff --git a/drivers/iio/adc/s2mpg10-meter.c b/drivers/iio/adc/s2mpg10-meter.c
index eb75d273d805..0c4624e4f1cc 100644
--- a/drivers/iio/adc/s2mpg10-meter.c
+++ b/drivers/iio/adc/s2mpg10-meter.c
@@ -8,6 +8,7 @@
  * Samsung S2MPG10 PMIC power meter driver
  */
 
+#include <linux/align.h>
 #include <linux/array_size.h>
 #include <linux/bitfield.h>
 #include <linux/bitops.h>
@@ -15,11 +16,14 @@
 #include <linux/build_bug.h>
 #include <linux/cleanup.h>
 #include <linux/compiler.h>
+#include <linux/container_of.h>
 #include <linux/delay.h>
 #include <linux/device.h>
 #include <linux/device-id/of.h>
+#include <linux/devm-helpers.h>
 #include <linux/errno.h>
 #include <linux/irqreturn.h>
+#include <linux/jiffies.h>
 #include <linux/limits.h>
 #include <linux/lockdep.h>
 #include <linux/math64.h>
@@ -33,9 +37,11 @@
 #include <linux/string.h>
 #include <linux/sysfs.h>
 #include <linux/time64.h>
+#include <linux/timekeeping.h>
 #include <linux/types.h>
 #include <linux/unaligned.h>
 #include <linux/units.h>
+#include <linux/workqueue.h>
 
 #include <asm/byteorder.h>
 
@@ -52,12 +58,17 @@
 #define S2MPG10_METER_CTRL1_METER_EN		BIT(0)
 
 /* METER_CTRL2 */
+#define S2MPG10_METER_CTRL2_ASYNC_RD		BIT(7)
 #define S2MPG10_METER_CTRL2_EXT_CH_EN		GENMASK(5, 3)
 #define S2MPG10_METER_CTRL2_EXT_SAMP_RATE	GENMASK(2, 0)
 
 #define S2MPG10_METER_LPF_C0_BYPASS		0x80
 
 #define S2MPG10_METER_NUM_SLOTS			8
+#define S2MPG10_METER_ACC_BYTES			6
+#define S2MPG10_METER_ACC_MASK			GENMASK_ULL(40, 0)
+#define S2MPG10_METER_ACC_COUNT_MASK		GENMASK(19, 0)
+#define S2MPG10_METER_ACC_COUNT_BYTES		3
 #define S2MPG10_METER_LPF_BYTES			3
 #define S2MPG10_METER_LPF_MASK			GENMASK(20, 0)
 /*
@@ -78,8 +89,12 @@
 /* VSEN_P of each external rail, and VBAT */
 #define S2MPG10_METER_MAX_VOLTS			(S2MPG10_METER_NUM_EXT + 1)
 
+#define S2MPG10_METER_ASYNC_RD_US		320
+#define S2MPG10_METER_ASYNC_RD_TIMEOUT_US	(10 * USEC_PER_MSEC)
+
 #define S2MPG10_METER_INT_RATE_DEFAULT		3	/* 62.5 Hz */
 #define S2MPG10_METER_EXT_RATE_DEFAULT		3	/* 61.025 Hz */
+#define S2MPG10_METER_INT_RATE_MAX		7	/* 1000 Hz */
 #define S2MPG10_METER_INT_SETTLE_PERIODS	2UL
 #define S2MPG10_METER_INT_RATE_INC_SETTLE_US	(140UL * USEC_PER_MSEC)
 #define S2MPG10_METER_EXT_SETTLE_BASE_US	(150UL * USEC_PER_MSEC)
@@ -161,13 +176,23 @@ struct s2mpg10_meter {
 	unsigned int num_rails;
 	struct s2mpg10_meter_volt volts[S2MPG10_METER_MAX_VOLTS];
 	unsigned int num_volts;
+	struct delayed_work refresh_work;
 	/*
 	 * Protects the hardware sequences and all members below.
 	 * Lock order vs IIO core: info_exist_lock -> mlock -> st->lock.
 	 */
 	struct mutex lock;
+	/*
+	 * Slots [0, num_energy_slots) accumulate energy, slots
+	 * [first_lpf_slot, num_slots) are sampled.
+	 */
 	struct s2mpg10_meter_slot slots[S2MPG10_METER_NUM_SLOTS];
+	unsigned int num_energy_slots;
+	unsigned int first_lpf_slot;
 	unsigned int num_slots;
+	u64 energy[S2MPG10_METER_NUM_SLOTS];
+	/* Time of the last accumulator snapshot */
+	u64 latch_ns;
 	bool buffered;
 	bool running;	/* Written under @lock; read via READ_ONCE() */
 	bool shutdown;
@@ -176,7 +201,8 @@ struct s2mpg10_meter {
 	u8 int_rate;	/* Written under @lock; read via READ_ONCE() */
 	u8 ext_rate;	/* Written under @lock; read via READ_ONCE() */
 	u8 hw_int_rate;
-	IIO_DECLARE_BUFFER_WITH_TS(u32, scan, S2MPG10_METER_NUM_SLOTS);
+	/* Record layout: see s2mpg10_meter_cur_base() */
+	IIO_DECLARE_BUFFER_WITH_TS(u32, scan, 3 * S2MPG10_METER_NUM_SLOTS);
 };
 
 #define S2MPG10_METER_CMS_BUCK \
@@ -294,6 +320,79 @@ static unsigned int s2mpg10_meter_period_us(const int freq[2])
 	return DIV64_U64_ROUND_UP(PICO, s2mpg10_meter_freq_uhz(freq));
 }
 
+static unsigned long s2mpg10_meter_refresh_delay(const struct s2mpg10_meter *st)
+{
+	unsigned int shift = S2MPG10_METER_INT_RATE_MAX - READ_ONCE(st->int_rate);
+
+	/* Latch halfway through the 20-bit sample counter to prevent overflow */
+	return msecs_to_jiffies(((S2MPG10_METER_ACC_COUNT_MASK + 1UL) / 2) << shift);
+}
+
+static int s2mpg10_meter_latch(struct s2mpg10_meter *st, bool discard)
+{
+	u8 acc_buf[S2MPG10_METER_NUM_SLOTS * S2MPG10_METER_ACC_BYTES];
+	u8 cnt[S2MPG10_METER_ACC_COUNT_BYTES];
+	u64 elapsed_ns, now;
+	unsigned int val;
+	u32 count;
+	int ret;
+
+	lockdep_assert_held(&st->lock);
+
+	ret = regmap_set_bits(st->regmap, S2MPG10_METER_CTRL2,
+			      S2MPG10_METER_CTRL2_ASYNC_RD);
+	if (ret)
+		return ret;
+
+	now = ktime_get_ns();
+	fsleep(S2MPG10_METER_ASYNC_RD_US);
+
+	ret = regmap_read_poll_timeout(st->regmap, S2MPG10_METER_CTRL2, val,
+				       !(val & S2MPG10_METER_CTRL2_ASYNC_RD),
+				       100, S2MPG10_METER_ASYNC_RD_TIMEOUT_US);
+	if (!ret && !discard)
+		ret = regmap_bulk_read(st->regmap, S2MPG10_METER_ACC_COUNT_1,
+				       cnt, sizeof(cnt));
+	if (ret || discard) {
+		/* ASYNC_RD has already cleared the hardware accumulators */
+		st->latch_ns = now;
+		return ret;
+	}
+
+	/*
+	 * The PMIC sample clock can be several percent off the nominal
+	 * sampling frequency, so take the sample period from the elapsed time
+	 * and sample count since the previous non-zero snapshot. After a
+	 * closely spaced snapshot the count can be 0; leave latch_ns unchanged
+	 * so that interval is included in the next snapshot.
+	 */
+	count = get_unaligned_le24(cnt) & S2MPG10_METER_ACC_COUNT_MASK;
+	if (!count)
+		return 0;
+
+	elapsed_ns = now - st->latch_ns;
+	st->latch_ns = now;
+
+	ret = regmap_bulk_read(st->regmap, S2MPG10_METER_ACC_DATA_CH0_1, acc_buf,
+			       st->num_energy_slots * S2MPG10_METER_ACC_BYTES);
+	if (ret)
+		return ret;
+
+	for (unsigned int i = 0; i < st->num_energy_slots; i++) {
+		const u8 *p = &acc_buf[i * S2MPG10_METER_ACC_BYTES];
+		u64 acc = (get_unaligned_le32(p) |
+			   (u64)get_unaligned_le16(p + 4) << 32) &
+			  S2MPG10_METER_ACC_MASK;
+
+		/* Energy in units of the power LSB times 1 ms */
+		st->energy[i] += mul_u64_u64_div_u64(acc, elapsed_ns,
+						     (u64)count *
+						     NSEC_PER_MSEC);
+	}
+
+	return 0;
+}
+
 static int s2mpg10_meter_stop(struct s2mpg10_meter *st)
 {
 	static const u8 zero[2];
@@ -306,6 +405,7 @@ static int s2mpg10_meter_stop(struct s2mpg10_meter *st)
 				S2MPG10_METER_CTRL1_EXT_METER_EN);
 
 	r = regmap_clear_bits(st->regmap, S2MPG10_METER_CTRL2,
+			      S2MPG10_METER_CTRL2_ASYNC_RD |
 			      S2MPG10_METER_CTRL2_EXT_CH_EN);
 	if (!ret)
 		ret = r;
@@ -371,6 +471,7 @@ static int s2mpg10_meter_start(struct s2mpg10_meter *st,
 
 	/* Never write CTRL1/CTRL2 whole: preserve NTC_SAMP_RATE / trigger bits */
 	ret = regmap_update_bits(st->regmap, S2MPG10_METER_CTRL2,
+				 S2MPG10_METER_CTRL2_ASYNC_RD |
 				 S2MPG10_METER_CTRL2_EXT_CH_EN |
 				 S2MPG10_METER_CTRL2_EXT_SAMP_RATE,
 				 FIELD_PREP(S2MPG10_METER_CTRL2_EXT_CH_EN,
@@ -516,6 +617,31 @@ static int s2mpg10_meter_hw_init(struct s2mpg10_meter *st)
 	return s2mpg10_meter_dsm_trim_init(st);
 }
 
+static void s2mpg10_meter_refresh_work(struct work_struct *work)
+{
+	struct s2mpg10_meter *st = container_of(work, struct s2mpg10_meter,
+						refresh_work.work);
+	unsigned long delay;
+	int ret;
+
+	guard(mutex)(&st->lock);
+
+	if (!st->running || !st->num_energy_slots)
+		return;
+
+	ret = s2mpg10_meter_latch(st, false);
+	if (ret) {
+		dev_err_ratelimited(st->dev,
+				    "failed to latch accumulators: %d\n", ret);
+		/* Retry quickly before the 20-bit sample counter can wrap */
+		delay = HZ;
+	} else {
+		delay = s2mpg10_meter_refresh_delay(st);
+	}
+
+	schedule_delayed_work(&st->refresh_work, delay);
+}
+
 static int s2mpg10_meter_read_single(struct s2mpg10_meter *st,
 				     struct iio_chan_spec const *chan, int *val)
 {
@@ -558,6 +684,9 @@ static int s2mpg10_meter_read_raw(struct iio_dev *indio_dev,
 
 	switch (mask) {
 	case IIO_CHAN_INFO_RAW: {
+		if (chan->type == IIO_ENERGY)
+			return -EINVAL;
+
 		IIO_DEV_ACQUIRE_DIRECT_MODE(indio_dev, claim);
 		if (IIO_DEV_ACQUIRE_FAILED(claim))
 			return -EBUSY;
@@ -581,12 +710,19 @@ static int s2mpg10_meter_read_raw(struct iio_dev *indio_dev,
 			*val = div_u64_rem(r->current_lsb_pa, NANO, &rem);
 			*val2 = rem;
 			return IIO_VAL_INT_PLUS_NANO;
+		case IIO_ENERGY:
+			r = &st->rails[chan->address];
+			iio_val_s64_decompose(r->power_lsb_pw, val, val2);
+			return IIO_VAL_DECIMAL64_FEMTO;
 		default:
 			return -EINVAL;
 		}
 	case IIO_CHAN_INFO_SAMP_FREQ: {
 		const int *freq;
 
+		if (chan->type == IIO_ENERGY)
+			return -EINVAL;
+
 		if (s2mpg10_meter_is_ext_power(chan)) {
 			const int *int_freq =
 				s2mpg10_meter_int_freqs[READ_ONCE(st->int_rate)];
@@ -630,7 +766,8 @@ static int s2mpg10_meter_write_raw(struct iio_dev *indio_dev,
 	bool ext = s2mpg10_meter_is_ext_current(chan);
 	int idx;
 
-	if (mask != IIO_CHAN_INFO_SAMP_FREQ || s2mpg10_meter_is_ext_power(chan))
+	if (mask != IIO_CHAN_INFO_SAMP_FREQ || chan->type == IIO_ENERGY ||
+	    s2mpg10_meter_is_ext_power(chan))
 		return -EINVAL;
 
 	if (ext)
@@ -673,7 +810,8 @@ static int s2mpg10_meter_read_avail(struct iio_dev *indio_dev,
 				    const int **vals, int *type, int *length,
 				    long mask)
 {
-	if (mask != IIO_CHAN_INFO_SAMP_FREQ || s2mpg10_meter_is_ext_power(chan))
+	if (mask != IIO_CHAN_INFO_SAMP_FREQ || chan->type == IIO_ENERGY ||
+	    s2mpg10_meter_is_ext_power(chan))
 		return -EINVAL;
 
 	if (s2mpg10_meter_is_ext_current(chan)) {
@@ -703,7 +841,11 @@ static int s2mpg10_meter_read_label(struct iio_dev *indio_dev,
 
 /*
  * Scan layout, scan_index == channel array index: power of all rails, current
- * of all rails, all voltages, timestamp.
+ * of all rails, all voltages, energy of all rails, timestamp. Each element of
+ * a buffer record is aligned to its own size. With all 32-bit elements before
+ * the 64-bit energy elements, a record has at most one 4-byte gap, before the
+ * first energy, and up to eight 32-bit values and eight energies fit into
+ * s2mpg10_meter::scan.
  */
 static unsigned int s2mpg10_meter_cur_base(const struct s2mpg10_meter *st)
 {
@@ -715,20 +857,31 @@ static unsigned int s2mpg10_meter_volt_base(const struct s2mpg10_meter *st)
 	return 2 * st->num_rails;
 }
 
-/* Returns the number of slots needed, or -EINVAL. @slots may be NULL. */
-static int s2mpg10_meter_assign_slots(const struct s2mpg10_meter *st,
-				      const unsigned long *mask,
-				      struct s2mpg10_meter_slot *slots)
+static unsigned int s2mpg10_meter_energy_base(const struct s2mpg10_meter *st)
 {
-	unsigned int vbase = s2mpg10_meter_volt_base(st);
+	return 2 * st->num_rails + st->num_volts;
+}
+
+/*
+ * Adds a slot for each rail in @mask that has energy selected or not
+ * (@energy), and power or current selected or not (@sampled). Returns the new
+ * number of slots, or -EINVAL.
+ */
+static int s2mpg10_meter_assign_rails(const struct s2mpg10_meter *st,
+				      const unsigned long *mask, bool energy,
+				      bool sampled,
+				      struct s2mpg10_meter_slot *slots,
+				      unsigned int num)
+{
+	unsigned int ebase = s2mpg10_meter_energy_base(st);
 	unsigned int cbase = s2mpg10_meter_cur_base(st);
-	unsigned int num = 0;
 
 	for (unsigned int rail = 0; rail < st->num_rails; rail++) {
 		bool cur = test_bit(cbase + rail, mask);
 		bool power = test_bit(rail, mask);
 
-		if (!power && !cur)
+		if (test_bit(ebase + rail, mask) != energy ||
+		    (power || cur) != sampled)
 			continue;
 
 		/* One slot reports either the power or the current of a rail */
@@ -747,6 +900,43 @@ static int s2mpg10_meter_assign_slots(const struct s2mpg10_meter *st,
 		num++;
 	}
 
+	return num;
+}
+
+/*
+ * Returns the number of slots needed, or -EINVAL. @slots, @first_lpf and
+ * @num_energy may be NULL. Slot order: rails with energy only, rails with
+ * energy and power or current, rails with power or current only, voltages.
+ * The accumulators to read are then in slots [0, *num_energy), and the
+ * samples in slots [*first_lpf, number of slots).
+ */
+static int s2mpg10_meter_assign_slots(const struct s2mpg10_meter *st,
+				      const unsigned long *mask,
+				      struct s2mpg10_meter_slot *slots,
+				      unsigned int *first_lpf,
+				      unsigned int *num_energy)
+{
+	unsigned int vbase = s2mpg10_meter_volt_base(st);
+	int num;
+
+	num = s2mpg10_meter_assign_rails(st, mask, true, false, slots, 0);
+	if (num < 0)
+		return num;
+
+	if (first_lpf)
+		*first_lpf = num;
+
+	num = s2mpg10_meter_assign_rails(st, mask, true, true, slots, num);
+	if (num < 0)
+		return num;
+
+	if (num_energy)
+		*num_energy = num;
+
+	num = s2mpg10_meter_assign_rails(st, mask, false, true, slots, num);
+	if (num < 0)
+		return num;
+
 	for (unsigned int v = 0; v < st->num_volts; v++) {
 		if (!test_bit(vbase + v, mask))
 			continue;
@@ -772,7 +962,7 @@ static bool s2mpg10_meter_validate_scan_mask(struct iio_dev *indio_dev,
 {
 	struct s2mpg10_meter *st = iio_priv(indio_dev);
 
-	return s2mpg10_meter_assign_slots(st, mask, NULL) >= 0;
+	return s2mpg10_meter_assign_slots(st, mask, NULL, NULL, NULL) >= 0;
 }
 
 static int s2mpg10_meter_update_scan_mode(struct iio_dev *indio_dev,
@@ -780,16 +970,20 @@ static int s2mpg10_meter_update_scan_mode(struct iio_dev *indio_dev,
 {
 	struct s2mpg10_meter_slot slots[S2MPG10_METER_NUM_SLOTS];
 	struct s2mpg10_meter *st = iio_priv(indio_dev);
+	unsigned int first_lpf, num_energy;
 	int num;
 
 	/* The IIO core does not call validate_scan_mask on compound masks */
-	num = s2mpg10_meter_assign_slots(st, scan_mask, slots);
+	num = s2mpg10_meter_assign_slots(st, scan_mask, slots, &first_lpf,
+					 &num_energy);
 	if (num < 0)
 		return num;
 
 	guard(mutex)(&st->lock);
 
 	memcpy(st->slots, slots, num * sizeof(*slots));
+	st->num_energy_slots = num_energy;
+	st->first_lpf_slot = first_lpf;
 	st->num_slots = num;
 
 	for (unsigned int i = 0; i < st->num_rails; i++)
@@ -825,6 +1019,9 @@ static int s2mpg10_meter_fwnode_xlate(struct iio_dev *indio_dev,
 	case S2MPG10_METER_CURRENT:
 		type = IIO_CURRENT;
 		break;
+	case S2MPG10_METER_ENERGY:
+		type = IIO_ENERGY;
+		break;
 	case S2MPG10_METER_VOLTAGE:
 		type = IIO_VOLTAGE;
 		break;
@@ -867,8 +1064,22 @@ static int s2mpg10_meter_postenable(struct iio_dev *indio_dev)
 	if (ret)
 		return ret;
 
+	if (st->num_energy_slots) {
+		ret = s2mpg10_meter_latch(st, true);
+		if (ret) {
+			s2mpg10_meter_stop(st);
+			return ret;
+		}
+
+		memset(st->energy, 0, sizeof(st->energy));
+	}
+
 	st->buffered = true;
 	WRITE_ONCE(st->running, true);
+
+	if (st->num_energy_slots)
+		schedule_delayed_work(&st->refresh_work,
+				      s2mpg10_meter_refresh_delay(st));
 	return 0;
 }
 
@@ -876,6 +1087,8 @@ static int s2mpg10_meter_predisable(struct iio_dev *indio_dev)
 {
 	struct s2mpg10_meter *st = iio_priv(indio_dev);
 
+	cancel_delayed_work_sync(&st->refresh_work);
+
 	guard(mutex)(&st->lock);
 
 	if (st->shutdown)
@@ -906,12 +1119,22 @@ static void s2mpg10_meter_capture_sample(struct s2mpg10_meter *st,
 		return;
 
 	/*
-	 * Capture right before the LPF reads so the timestamp aligns with the
-	 * bus read without lock-wait or transfer jitter.
+	 * Capture right before ASYNC_RD/LPF reads so the timestamp aligns
+	 * with the accumulator latch without fsleep/bus-read jitter.
 	 */
 	ts = iio_get_time_ns(indio_dev);
 
-	for (unsigned int slot = 0; slot < st->num_slots;
+	if (st->num_energy_slots) {
+		ret = s2mpg10_meter_latch(st, false);
+		if (ret) {
+			dev_err_ratelimited(st->dev,
+					    "failed to latch accumulators: %d\n",
+					    ret);
+			return;
+		}
+	}
+
+	for (unsigned int slot = st->first_lpf_slot; slot < st->num_slots;
 	     slot += S2MPG10_METER_LPF_SLOTS_PER_READ) {
 		unsigned int n = min(st->num_slots - slot,
 				     S2MPG10_METER_LPF_SLOTS_PER_READ);
@@ -936,9 +1159,17 @@ static void s2mpg10_meter_capture_sample(struct s2mpg10_meter *st,
 		unsigned int slot = chan->type == IIO_VOLTAGE ?
 				    st->volts[chan->address].slot :
 				    st->rails[chan->address].slot;
-		const u8 *p = &lpf[slot * S2MPG10_METER_LPF_BYTES];
 
-		st->scan[w++] = get_unaligned_le24(p) & S2MPG10_METER_LPF_MASK;
+		if (chan->type == IIO_ENERGY) {
+			w = ALIGN(w, sizeof(u64) / sizeof(u32));
+			memcpy(&st->scan[w], &st->energy[slot], sizeof(u64));
+			w += sizeof(u64) / sizeof(u32);
+		} else {
+			const u8 *p = &lpf[slot * S2MPG10_METER_LPF_BYTES];
+
+			st->scan[w++] = get_unaligned_le24(p) &
+					S2MPG10_METER_LPF_MASK;
+		}
 	}
 
 	iio_push_to_buffers_with_ts(indio_dev, st->scan, sizeof(st->scan), ts);
@@ -1103,13 +1334,14 @@ static int s2mpg10_meter_build_channels(struct s2mpg10_meter *st,
 {
 	long lpf_sep = BIT(IIO_CHAN_INFO_RAW) | BIT(IIO_CHAN_INFO_SCALE) |
 		       BIT(IIO_CHAN_INFO_SAMP_FREQ);
+	unsigned int ebase = s2mpg10_meter_energy_base(st);
 	unsigned int vbase = s2mpg10_meter_volt_base(st);
 	unsigned int cbase = s2mpg10_meter_cur_base(st);
 	long freq_avail = BIT(IIO_CHAN_INFO_SAMP_FREQ);
 	struct iio_chan_spec *chans;
 	unsigned int num_chans;
 
-	num_chans = vbase + st->num_volts + 1;
+	num_chans = ebase + st->num_rails + 1;
 	chans = devm_kzalloc_objs(st->dev, *chans, num_chans);
 	if (!chans)
 		return -ENOMEM;
@@ -1150,6 +1382,21 @@ static int s2mpg10_meter_build_channels(struct s2mpg10_meter *st,
 			.info_mask_separate = lpf_sep,
 			.info_mask_separate_available = freq_avail,
 		};
+
+		chans[ebase + i] = (struct iio_chan_spec) {
+			.type = IIO_ENERGY,
+			.indexed = 1,
+			.channel = r->id,
+			.address = i,
+			.scan_index = ebase + i,
+			.scan_type = {
+				.sign = 'u',
+				.realbits = 64,
+				.storagebits = 64,
+				.endianness = IIO_CPU,
+			},
+			.info_mask_separate = BIT(IIO_CHAN_INFO_SCALE),
+		};
 	}
 
 	for (unsigned int v = 0; v < st->num_volts; v++) {
@@ -1220,6 +1467,11 @@ static int s2mpg10_meter_probe(struct platform_device *pdev)
 					     "failed to initialize meter\n");
 	}
 
+	ret = devm_delayed_work_autocancel(dev, &st->refresh_work,
+					   s2mpg10_meter_refresh_work);
+	if (ret)
+		return ret;
+
 	ret = s2mpg10_meter_build_channels(st, indio_dev);
 	if (ret)
 		return ret;
@@ -1243,13 +1495,15 @@ static void s2mpg10_meter_shutdown(struct platform_device *pdev)
 {
 	struct s2mpg10_meter *st = platform_get_drvdata(pdev);
 
-	guard(mutex)(&st->lock);
+	scoped_guard(mutex, &st->lock) {
+		st->shutdown = true;
+		st->buffered = false;
+		WRITE_ONCE(st->running, false);
+		s2mpg10_meter_stop(st);
+		s2mpg10_meter_dsm_trim_restore(st);
+	}
 
-	st->shutdown = true;
-	st->buffered = false;
-	WRITE_ONCE(st->running, false);
-	s2mpg10_meter_stop(st);
-	s2mpg10_meter_dsm_trim_restore(st);
+	disable_delayed_work_sync(&st->refresh_work);
 }
 
 static const struct of_device_id s2mpg10_meter_of_match[] = {

-- 
2.98.0.rc1.299.g237ac43ce3-goog


