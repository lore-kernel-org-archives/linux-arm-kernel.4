Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93F13606A322
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 16:53:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=URH6+DQ8;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=MVG4Y3cL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=nu4ymHyKef7yNnw1EVIF5WdsATqwOR3tHHntKKPYH/s=; b=URH6+DQ8NI9n9C
	vtT+fkMXoGF1xo8uynsUcChCorBA9U3D9iO1ah2yi4Zl+WES39Xor90rqy9xzSZpKCbJS1YvEnJ0C
	vz5Yo36O/7XlIkY1G9KIPty3GqzstG+YnuhimTt/sj9o1wgcXACikEUbEGqTDPvIzkdorUnA27HR+
	iXBmE/UW0oivSbq/s2OzxcchskZ0roRH0izdUksRgU8OT4qjiXutLCgfqBplVlEcPDTtHaDBsluu8
	CFstU92WuH6naScpNRLptIOCLApKRa01G0hJ/QVhbuWbI9tPqvy8Xk40ElHecOl7dD3HU3XlGB0+b
	jjoLptg/lhcCzUs+euaQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xabxk-00000006XQk-0hPv;
	Mon, 07 Dec 2026 16:53:16 +0000
Received: from mail-ed1-x52b.google.com ([2a00:1450:4864:20::52b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xabxh-00000006XP1-0UoY
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 16:53:14 +0000
Received: by mail-ed1-x52b.google.com with SMTP id 4fb4d7f45d1cf-6ba12b00c76so3719356a12.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 08:53:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796662391; x=1797267191; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nu4ymHyKef7yNnw1EVIF5WdsATqwOR3tHHntKKPYH/s=;
        b=MVG4Y3cLT/hTzNcaX0dKA85igNW7Xk9YgT4G9M40D5tBZb481QgfG+OwG86gu+ZGwS
         VXrSmvucJGQeu/hrGA/EnFkDvTo81n91eS6epcM01cJfA52fbMk8tfz/7Q9wsDJpjfWS
         gaDf9sQlsVXK04asWPG4vo5gJvXvq4X80BMXwqkxRQgo8Mr01T6Tl7ErUxGMPeSZ8Sts
         0/bt7i0uYF2KA98PsWri06ZohD24FthjfnlXuthVXrKtTgPturPkwuO2xOBSO8lOilnO
         lKlNbhLpY9OjlYKzEK5rfGOh6nX4lk+6JmEHIOTm5pgQcyWDZ/PQez0p0EXlNrr+liro
         3ZXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796662391; x=1797267191;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nu4ymHyKef7yNnw1EVIF5WdsATqwOR3tHHntKKPYH/s=;
        b=gUoeTKIZn5VFW7l+nDk4CDCsLLcf1/PRi/E8WFjpLQLBIxgi8TymGWTbgAJsNzkuOh
         FZV2qzf9Y7hxGlt7CxF+SryLYV3fPMYG2tmqmhBYGt5xCQ/E4E7tKRr0UibaDAfar94C
         i1hx/u2stcUv09Qpc14WcuT2eHbtcCHoCtMluZ18pqoWT9l3MEJUJyUbDZw6/hZHcIpc
         ArV/aCe8ibWNznkCDjj++RDwoOfy4Gg4rpxj5Ql8vJJ6mxrqKd2V7/eSTZPN5oTWTekH
         wpTQa5mwpG5jlB0sgJzq5NvqIeiHHaaQBVf5vARhFF31ETQIvobMjv/S5e0vTl7o7EIo
         JA7g==
X-Forwarded-Encrypted: i=1; AL+hErGAjU9RQxComXcX48wGJZ+1nP37MaFM66ET5MeWAYImkPmFMTP//INPG+MRHyXSVxNetYoWU4zrJu/+/xHFnJoH@lists.infradead.org
X-Gm-Message-State: AB4q+uGsOY7A0Og/OhRqBxjvuQ+0QUVHDrIbZlzdUTBjMRCsFC0HFQ4U
	C6sq4gJpdsPakK+LxUGlU6haGzwLPR2ONA4+IHU+xQBjbQb+nkDNr4ruzrgXtPkfWp8=
X-Gm-Gg: AZFdTZcXvD/ymAeucEzTXYrl9gFS+g9heycNWbuO6b4FDyDHsyGFj6CtxxJECkQYzcb
	3l4TzsfUQTMOIthPu6SB/r5PU/yeZjTvXotxJ9foxtLrKayVJUPzbioRXzjQCPGgFp1rVv3L7vu
	YOUpB7lAscf5lAJblA5YgY/SqF3V4Uj0T4aC7H2JOuutSQe5aKgiROdMhn5GGoTxDXtbzacUQ+t
	Cnx+PSsMxVsHof7XU9NAnEs4MJAd+s5wGx0oQiuSLSTVl/vi7PmRMTJ0ZlEen068klIlL89fWp5
	FU/WKMry3DRJQGnlZrjm/QOupx94d6a7CIr4LajaA3HJ2DFguxSTEg+7GbqwKfIFBqXuSRgfAEm
	zzZ+Q2+MOxUocCybGGru7g7whBsXFP0T8ryXaCe24u6Qhte2V/fAXBt1LXWO7NMft3JZCNoHeU0
	BRssiP5hJ6PKASBTs+f5jRm1EJyKzBKjiQJXXs51hZa4ZGzxC9FkofOqAhYHSLfaL7T7RMkEFlk
	D2nTe7IljeJ17SRAd+HQxAwpARiD6aXcnWHoedWh71comXM4PQLYuNNKE05UNxHq2WcaGL2CJSx
	1TTXzH+dYLWCjspJY1zM6P871L98ZdkDUC8Wy0u3ptvT7MIg76pq6ubKsXutkPFCv0pgaFOsw6Y
	DEy2GUoDeIPtvanGKJQ==
X-Received: by 2002:a05:6402:4443:b0:6bc:550e:f9ae with SMTP id 4fb4d7f45d1cf-6bcc1645d72mr6251335a12.19.1796662391081;
        Mon, 07 Dec 2026 08:53:11 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbc00ed87sm3419771a12.34.2026.12.07.08.53.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:53:09 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Mon, 07 Dec 2026 16:53:03 +0000
Subject: [PATCH v3 3/7] firmware: samsung: acpm: add TMU set_hysteresis op
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261207-b4-acpm-tmu-irq-storm-v3-3-cf7a288d17cb@linaro.org>
References: <20261207-b4-acpm-tmu-irq-storm-v3-0-cf7a288d17cb@linaro.org>
In-Reply-To: <20261207-b4-acpm-tmu-irq-storm-v3-0-cf7a288d17cb@linaro.org>
To: Tudor Ambarus <tudor.ambarus@linaro.org>, 
 Krzysztof Kozlowski <krzk@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, 
 Bartlomiej Zolnierkiewicz <bzolnier@gmail.com>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
 Lukasz Luba <lukasz.luba@arm.com>, Alexey Klimov <alexey.klimov@linaro.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Christian Loehle <christian.loehle@arm.com>, 
 linux-samsung-soc@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-pm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
 stable@vger.kernel.org
X-Mailer: b4 0.14.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_085313_199819_771A0BBF 
X-CRM114-Status: GOOD (  15.33  )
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The ACPM TMU protocol has no helper for the ACPM_TMU_HYSTERESIS (0x16)
command, so all eight threshold slots of a zone keep the firmware's
default hysteresis of 5 K.

When a zone is enabled, the firmware programs the falling comparator of
each slot to threshold - hysteresis. A client enabling a slot's
interrupt therefore always gets a falling interrupt 5 K below its
threshold and cannot adjust it.

Add acpm_tmu_set_hysteresis() and expose it through struct acpm_tmu_ops.
"thermal/drivers/samsung: acpm-tmu: fix IRQ storm" needs it, so this is
marked for stable as well.

Cc: stable@vger.kernel.org
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/firmware/samsung/exynos-acpm-tmu.c         | 29 +++++++++++++++++-----
 drivers/firmware/samsung/exynos-acpm-tmu.h         |  3 +++
 drivers/firmware/samsung/exynos-acpm.c             |  1 +
 .../linux/firmware/samsung/exynos-acpm-protocol.h  |  3 +++
 4 files changed, 30 insertions(+), 6 deletions(-)

diff --git a/drivers/firmware/samsung/exynos-acpm-tmu.c b/drivers/firmware/samsung/exynos-acpm-tmu.c
index c68d60b4c0b3..c92ab9a00e2a 100644
--- a/drivers/firmware/samsung/exynos-acpm-tmu.c
+++ b/drivers/firmware/samsung/exynos-acpm-tmu.c
@@ -26,6 +26,7 @@
 #define ACPM_TMU_INTEN		0x12
 #define ACPM_TMU_CONTROL	0x13
 #define ACPM_TMU_IRQ_CLEAR	0x14
+#define ACPM_TMU_HYSTERESIS	0x16
 
 #define ACPM_TMU_TX_DATA_LEN	8
 #define ACPM_TMU_RX_DATA_LEN	7
@@ -115,20 +116,20 @@ int acpm_tmu_read_temp(struct acpm_handle *handle, unsigned int acpm_chan_id,
 	return 0;
 }
 
-int acpm_tmu_set_threshold(struct acpm_handle *handle,
-			   unsigned int acpm_chan_id, u8 tz,
-			   const u8 temperature[8], size_t tlen)
+static int acpm_tmu_set_data(struct acpm_handle *handle,
+			     unsigned int acpm_chan_id, u8 type, u8 tz,
+			     const u8 *data, size_t len)
 {
 	union acpm_tmu_msg msg = {0};
 	struct acpm_xfer xfer;
 	int ret;
 
-	if (tlen > ACPM_TMU_TX_DATA_LEN)
+	if (len > ACPM_TMU_TX_DATA_LEN)
 		return -EINVAL;
 
-	msg.tx.type = ACPM_TMU_THRESHOLD;
+	msg.tx.type = type;
 	msg.tx.tzid = tz;
-	memcpy(msg.tx.data, temperature, tlen);
+	memcpy(msg.tx.data, data, len);
 
 	acpm_set_xfer(&xfer, msg.data, ARRAY_SIZE(msg.data), acpm_chan_id,
 		      true);
@@ -140,6 +141,22 @@ int acpm_tmu_set_threshold(struct acpm_handle *handle,
 	return acpm_tmu_to_linux_err(msg.rx.ret);
 }
 
+int acpm_tmu_set_threshold(struct acpm_handle *handle,
+			   unsigned int acpm_chan_id, u8 tz,
+			   const u8 temperature[8], size_t tlen)
+{
+	return acpm_tmu_set_data(handle, acpm_chan_id, ACPM_TMU_THRESHOLD,
+				 tz, temperature, tlen);
+}
+
+int acpm_tmu_set_hysteresis(struct acpm_handle *handle,
+			    unsigned int acpm_chan_id, u8 tz,
+			    const u8 hysteresis[8], size_t hlen)
+{
+	return acpm_tmu_set_data(handle, acpm_chan_id, ACPM_TMU_HYSTERESIS,
+				 tz, hysteresis, hlen);
+}
+
 int acpm_tmu_set_interrupt_enable(struct acpm_handle *handle,
 				  unsigned int acpm_chan_id, u8 tz, u8 inten)
 {
diff --git a/drivers/firmware/samsung/exynos-acpm-tmu.h b/drivers/firmware/samsung/exynos-acpm-tmu.h
index 8b89f29fda67..960bbc86afc8 100644
--- a/drivers/firmware/samsung/exynos-acpm-tmu.h
+++ b/drivers/firmware/samsung/exynos-acpm-tmu.h
@@ -17,6 +17,9 @@ int acpm_tmu_read_temp(struct acpm_handle *handle, unsigned int acpm_chan_id,
 int acpm_tmu_set_threshold(struct acpm_handle *handle,
 			   unsigned int acpm_chan_id, u8 tz,
 			   const u8 temperature[8], size_t tlen);
+int acpm_tmu_set_hysteresis(struct acpm_handle *handle,
+			    unsigned int acpm_chan_id, u8 tz,
+			    const u8 hysteresis[8], size_t hlen);
 int acpm_tmu_set_interrupt_enable(struct acpm_handle *handle,
 				  unsigned int acpm_chan_id, u8 tz, u8 inten);
 int acpm_tmu_tz_control(struct acpm_handle *handle, unsigned int acpm_chan_id,
diff --git a/drivers/firmware/samsung/exynos-acpm.c b/drivers/firmware/samsung/exynos-acpm.c
index 15d2f708b0c7..383b27235eb9 100644
--- a/drivers/firmware/samsung/exynos-acpm.c
+++ b/drivers/firmware/samsung/exynos-acpm.c
@@ -689,6 +689,7 @@ static const struct acpm_ops exynos_acpm_driver_ops = {
 		.init = acpm_tmu_init,
 		.read_temp = acpm_tmu_read_temp,
 		.set_threshold = acpm_tmu_set_threshold,
+		.set_hysteresis = acpm_tmu_set_hysteresis,
 		.set_interrupt_enable = acpm_tmu_set_interrupt_enable,
 		.tz_control = acpm_tmu_tz_control,
 		.clear_tz_irq = acpm_tmu_clear_tz_irq,
diff --git a/include/linux/firmware/samsung/exynos-acpm-protocol.h b/include/linux/firmware/samsung/exynos-acpm-protocol.h
index c6b35c0ff300..8d4d3f5a33a8 100644
--- a/include/linux/firmware/samsung/exynos-acpm-protocol.h
+++ b/include/linux/firmware/samsung/exynos-acpm-protocol.h
@@ -41,6 +41,9 @@ struct acpm_tmu_ops {
 	int (*set_threshold)(struct acpm_handle *handle,
 			     unsigned int acpm_chan_id, u8 tz,
 			     const u8 temperature[8], size_t tlen);
+	int (*set_hysteresis)(struct acpm_handle *handle,
+			      unsigned int acpm_chan_id, u8 tz,
+			      const u8 hysteresis[8], size_t hlen);
 	int (*set_interrupt_enable)(struct acpm_handle *handle,
 				    unsigned int acpm_chan_id, u8 tz, u8 inten);
 	int (*tz_control)(struct acpm_handle *handle, unsigned int acpm_chan_id,

-- 
2.56.1.915.g69d5ec7298-goog


