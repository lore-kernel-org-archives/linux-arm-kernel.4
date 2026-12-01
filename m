Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43521606A320
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 13:20:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hsCh0ZCx;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=tg0sz1W3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=KDTnj7+Aw2W2F6tnDXtAGfUU0KSZQ9Oy9xwJ/nArbck=; b=hsCh0ZCxLyP6JS
	p3CR2eEsaZdCbRwA0BbL9WRXAh07DbQ9mhy2z9DQRdSW6cDdAqLEdH+fsMqNisGY69RTXVgt+iM0w
	/5bsk0W6hB0E4+Vz25zNBm5p9IDUBXXoKvp7sLqS8yFNtUwPjTrVqSWmglCCu0dho7w4MCX5r10d7
	sH8h4dOiMNCGTMtihFrYzSplXjpjeJ95PD3Z1A1590uL92Ktmbzrq9bEPo45ljRwLxn0LLYefbdoi
	CR2lacLB6KXRcjmSXHUHp4MQAvV1b6GZepUNTCehUm1uBrwmc6MVoC75c22nFjlZwB4f/eRSe4Hmh
	FsoFemq9y21+cl70jJKA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYNm0-00000008Dsc-32Dt;
	Tue, 01 Dec 2026 13:19:56 +0000
Received: from mail-ej1-x634.google.com ([2a00:1450:4864:20::634])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYNlu-00000008Dgy-3JY3
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 13:19:52 +0000
Received: by mail-ej1-x634.google.com with SMTP id a640c23a62f3a-c51d158acc6so675140266b.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 05:19:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796131189; x=1796735989; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KDTnj7+Aw2W2F6tnDXtAGfUU0KSZQ9Oy9xwJ/nArbck=;
        b=tg0sz1W3RsuSgl4ohClxrZ8g6ekgtMMrNpBAg16NaPPRw0gTT1cq3nLePT/FMQK1Qs
         kVh80OQANr21HqldH+fr+Xp3Z8Xw49ZLAQLtYBZ4/9PbjEzUbl+HNuWP2fOjClz0hgJ6
         zcv1ZTTe98CMbluFkFwO2YHT3AcrS/09fym/OJ76XvxBEcDDZgzTAzTsRGLzW9vQNaoi
         YvBZrplvygrif9QHtGqSCf6Zl1gR/ZHTb8KqMXReksS8at9QXsnjEKxTM94/4fj308hA
         cbKymf6jN/Cf31AE/ehoQ+3z16NNmpw5BXIWOsX4EUbXkRieUV2OZyhDhN37CUqtTE8P
         utUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796131189; x=1796735989;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KDTnj7+Aw2W2F6tnDXtAGfUU0KSZQ9Oy9xwJ/nArbck=;
        b=1XUr0fCwNMq+j1SovL1uX0YgndrXEASY0jLxiiBOv+QzEPonod6c5cpPvCxVECMK8T
         HiNQZ5teGR02sBBGA4WjkpT95SbX4YWcwNJhX+rfKct+P1T/h7NepLo2voNEi3hxIygq
         SR+XfMs3PqpElme3L8Mck2/nI2bNqLNQ6OSSEsey/xgGxpXv+yOJrxGAUJcBAVF3+p+a
         E5jMjkr2/edRTtmwF8wDm9AdqEdkw6mkrsPZnUaHHSurJgBk+2NmLNgp0TI/AlHa0yb0
         NNtR4u1txcwwB/T6B12CixOkQ6z4GVcSPSaGSRzU/0JAonQwPuXoBzEJA47izqmjSuIb
         k75w==
X-Forwarded-Encrypted: i=1; AL+hErG1pQZruQoOBca8SoXNeZINxKswTZmL1WF9K/8TbEQB3LwMkoaEPMMHQnIfUZhDHHhL7i0ghSTeZ2jTNKWe3W3c@lists.infradead.org
X-Gm-Message-State: APuU4Z8wQtf8OCxKD9hcmuhGvGlN+7VsLZE+TK0IWY2KHbllJM9tniwS
	8BbVcGrwjsgvWJz7oyQzt1IBhYzSCh5O2uTaMFQkDnjmDrfzrp+jGEo8aQSlBSC3N+8=
X-Gm-Gg: AZFdTZeGra64J5aKlwl8/y2/+Or76NCphP89EhUrt8jO32/3+7jsKgZDKfKmC0pZcJz
	9XrB34arsWUXEkcAyUhySud86bxOgRQET/ruMzxJulcj7H3yWbh2b1xpMv1vzrG21uTRq6LmcjM
	em4AfiBv50SZ8M5l+9IUy7ThkJopHz35hri2uj3PbfB6zx8WD5nx9x7u8V0CSHeTt4uQtNSVIRu
	wsBnn0kQfH25r/FvWkFdmjasInQw/yUBRh0g3aSKAvkWw125+ZfqRF6uML4byBOX/wnX9eVqjH3
	bkHTxsP7xZ3t9Jp1Y6lJEbxOvyit6s9gI+ZlnuH9jBQzE8dF7qRCaILw9vn1Jmf6nG8M17mxNVC
	HKZIiwxtu87iCt83mCTcHDCJQW0RZCpM1dvpLkW0pFkPO85Evrkz19HSBqnLybqFeNUmk8eyzTX
	J+RO1uccwteDMcI31anHtIM/EM/OUzzBJdaY3Q0vNoTuuHbdhirM7Z/Ncfk0/Yj2IIteZmr9C4M
	ltKxXAMT4EbyFhsXTqDwZJDLowc5bZIl2wG2e9tjH9bbzqNatwNTozyX7PtfWWzbKs+MfayBFmr
	CQ/IBnbXoJ2ah/kSb0fzz3DMT0ubwp7Kb2ol8P4Rl2lqT2AKM6+NMd8hVCIZJ0P44potAEOSTY0
	EDnu4W/bWOAV+lH6kbZlwx8CDNqS2cf1+EGGo+6s=
X-Received: by 2002:a17:906:640d:b0:c50:6bfa:3235 with SMTP id a640c23a62f3a-c513aade1d2mr2430377966b.45.1796131188747;
        Tue, 01 Dec 2026 05:19:48 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afc6fb3sm1243292966b.62.2026.12.01.05.19.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 05:19:48 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Tue, 01 Dec 2026 13:19:47 +0000
Subject: [PATCH 3/4] firmware: samsung: acpm: add TMU set_hysteresis op
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261201-b4-acpm-tmu-irq-storm-v1-3-265039ee23d5@linaro.org>
References: <20261201-b4-acpm-tmu-irq-storm-v1-0-265039ee23d5@linaro.org>
In-Reply-To: <20261201-b4-acpm-tmu-irq-storm-v1-0-265039ee23d5@linaro.org>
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
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
X-Mailer: b4 0.14.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_051950_882986_6F471669 
X-CRM114-Status: GOOD (  14.80  )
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
index a575caf871b9..2080f0267061 100644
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
2.56.1.839.g22a8290db9-goog


