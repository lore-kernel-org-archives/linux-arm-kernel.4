Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF67C606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 12:58:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HyRUGV3B;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=nydanDUK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=/DednWtx5/15+B8OI+MtKKhIBDfBbctJH8JMVZ891Yk=; b=HyRUGV3Bif0aHK
	/sG9DcJYGiTJmLcIW/PkcTRyNyvW1DLZK/xu7d9z0Fev8KwaLhWjFsHnMCS1nv80OvI7cQ3eaibw4
	QWXA7I0OZnxqL7rdm9nRqVnlp4obCOaMCiFs+6QpViNkVXFBz00US/6gdeJa2iEOb6tZdnVYDJGzz
	lki4/O/6XJfefydVCj28WkZxHd4ZtSEdjpeXLuWb9VjNuBdyajE4D+oagLP+DW21Di/WvANLOwy0v
	EwrTr52Ds8GEtbLhW2QxTYfzY4fFwGlur+aCjfRbAlQie6JoKgsnWYBcw637+e40W/EOawAhkOKqH
	q81BhDv+nZfVyMsCvhXQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdS6G-0000000AZbX-37zF;
	Tue, 15 Dec 2026 12:57:48 +0000
Received: from mail-ed1-x529.google.com ([2a00:1450:4864:20::529])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdS61-0000000AZUJ-3EmJ
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 12:57:35 +0000
Received: by mail-ed1-x529.google.com with SMTP id 4fb4d7f45d1cf-6b88d143160so697379a12.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 04:57:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797339452; x=1797944252; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/DednWtx5/15+B8OI+MtKKhIBDfBbctJH8JMVZ891Yk=;
        b=nydanDUKBwxezQ1ZMFFMVv2/eM3JfRYHFjSc3jgvEF2A8z+SlqvZq27rC/hsbUz04G
         +0J+BJyExOSyCnMyI5h578nyigQR89tH6wez/B2/fK1vP/0wnZP5YrJd9IsXMm/nuvQo
         lRzw3uZI/kb766PlNVFR9gfsEOGdyzhoznbP6jITYlmJNliIWO5Li6X0LKOsAmwPALUa
         VnQX5SI1Dg7fat925OaU5g/jyXmxOCS0E0C1V0Q2SWKdxG8R+G3m/dedIKK8Z4BxQu53
         aFMIMLsd9nrGkPLTCNurUr2nQdnGkThKW3L57f0m0ZaWxSfNsUHczkGnS2ZXTleyvwC7
         oIsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797339452; x=1797944252;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/DednWtx5/15+B8OI+MtKKhIBDfBbctJH8JMVZ891Yk=;
        b=XXfjtc8LRgz73s6IYAomlauxyE79TwaFmHtGcQq68irAsm2NqPToxKWHCDtO5EosRW
         mA1QbxiGTbJvPNSyntAEXX74DC4XOZvsBAh4UA1LpJq2qLXjPH7CwKj8HtsFSK0rWVkH
         IyLRWwE0TyphQjn/ZenUBgTENfJDNDRGmG5cEdrD5rtMwKEqpU6Y0WT/9RVDWP/lF5mI
         I7SB1EPLWQdlbmSNtbYyBBd7vBojIYcqOz5donAxBb1LXu9SakzkJvZ0hy6lzCrlialv
         8hmWq/7NDfNa3Tfa+2tV7WgZuACUnRCVblKpWHUuIrnsk+5wtcFzKhcSpiiD3yjgHsev
         9ifw==
X-Forwarded-Encrypted: i=1; AL+hErGa1Chp7/KPRIgsqDNna2mO+eg7cCq12YZxtfpPhrz/UmtT47wTVF7aBkFL5qikN3rbk1lVO24lXk5XEpBjBzRR@lists.infradead.org
X-Gm-Message-State: AB4q+uFQFa1eEls82EOP3SQlki2WV1NhWkGbMeJR5AUCZD2hyLqrEZAV
	48m9xIPpV7vcKUFLZ679aIyhD3yFUHBolrOtTDC5k1QpmFWLST+6J/91KVL+6p8Sgt8=
X-Gm-Gg: AZFdTZdR4UV+dKIr+DUohndtjwmy10fB5OsiHv6jipHz2aT2sx16OAVf/D85WysOmxS
	RrzAhej7s+/ZtAAhA+h3LLbu1/GKMcETfPerw4pmOvOGuurEuR3xo5tc4RcF+omrDLONpNdHfwf
	wHilDtOK2l22rqDIhheK3VHOLfGDjfafceV3haLEGu8nUxrmIN6sgJh3AuJZpcZFURq3xDHEhzV
	2fMiaG8icQ9+HHuf04NHG+NNG5zdcQCqr742kJQXdkqD09Xfac7Q0uOLprt00tDICd3uisTReRS
	keYoyngWoCo7ubD6IrM8NwBupPS/19oFVOMsL7FH8p0+nrNcammRP5UHFl9PFhIVvytqHK+NJqt
	rqTXSngqQNDKq+kwUc9cKnjSS74vvzMq8u7xoBgAXzBeFQjptZOo+fcCKObrz6a5SHVQ7LvIJuW
	/J8zu/BgHLJ1Bw7kCJyNXxmKcgR4Z9fZ1eLWFS4o0y5zvuLjikNHpuJbPZbsPq2V38kvu8o27cn
	sCCY1S23rF7YsQB2ysUxRPF8yOS81ymrwIaR/qVbS5zWOT+ey8ProhscgXvSDezRRkHzlIywTZa
	WYnYgh+/hMoPK02/+oRnP8mtKrQMQoG5weQf8R+nuDOaMJEK087ca/uTSoaKsHP1rg7LTA7kdFs
	X1H2AHjjq571Pan3QEHf4woJaDUMURzTQM2OCY9g=
X-Received: by 2002:a05:6402:28c9:b0:6ba:b1ea:398f with SMTP id 4fb4d7f45d1cf-6c3c5aee06bmr5265443a12.10.1797339451494;
        Tue, 15 Dec 2026 04:57:31 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805650f89sm617405a12.12.2026.12.15.04.57.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 04:57:31 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Tue, 15 Dec 2026 12:57:27 +0000
Subject: [PATCH v4 2/7] firmware: samsung: acpm: add TMU set_hysteresis op
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261215-b4-acpm-tmu-irq-storm-v4-2-46402d9fa4d8@linaro.org>
References: <20261215-b4-acpm-tmu-irq-storm-v4-0-46402d9fa4d8@linaro.org>
In-Reply-To: <20261215-b4-acpm-tmu-irq-storm-v4-0-46402d9fa4d8@linaro.org>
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
 Juan Yescas <jyescas@google.com>, kernel-team@android.com, 
 linux-samsung-soc@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-pm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
X-Mailer: b4 0.14.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_045734_071405_CA3EC6C3 
X-CRM114-Status: GOOD (  14.71  )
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

The ACPM TMU protocol has no helper for the ACPM_TMU_HYSTERESIS (0x16)
command, so all eight threshold slots of a zone keep the firmware's
default hysteresis of 5 K.

When a zone is enabled, the firmware programs the falling comparator of
each slot to threshold - hysteresis. A client enabling a slot's
interrupt therefore always gets a falling interrupt 5 K below its
threshold and cannot adjust it.

Add acpm_tmu_set_hysteresis() and expose it through struct acpm_tmu_ops.
"thermal/drivers/samsung: acpm-tmu: fix IRQ storm" uses it.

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
2.56.1.987.g2ec0ab4260-goog


