Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D07DA606A330
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 21:59:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cbucdlO+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=oOuElDqqoVJ9uu3UV6Zuc+pvGJ1Bz1/7oRj/BB6CtKw=; b=cbucdlO+/en23lXTyxocahSPRL
	HJApfejlF6hcESkwZkpiYmmnidvielVLcgMJaENwLepfFXNFF6RoeH4k4YF2I92mfB2EEmj7m7BXR
	GfjdUnfCBcyVTodnRrGlvPoQgBpdMp0xK7PgFtHQ5BK4iKb9SipdCS1Yvuzo4P9VqQQ4v23DEcuGH
	LznpHLE8x+GZZP2zjSNNAAP70wgFEm1zGFmgr3XwBRZG/J2L6N4tClIiQsgg9drTUhyiRIygiZHFL
	E2utTxVjGsyccoLl3/LompO/IoqoSH8VpvjsuoZc/+DX4EEO9bKEX1rp5kdAY2TLLMDcxtWzO6Byt
	tJ49uxLg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xflPD-00000009H56-3Iwp;
	Mon, 21 Dec 2026 21:58:55 +0000
Received: from mail-wm1-f46.google.com ([209.85.128.46])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xflPA-00000009H4J-3HYg
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 21:58:54 +0000
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bdb10988eeso1714955e9.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 21 Dec 2026 13:58:52 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797890331; x=1798495131;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oOuElDqqoVJ9uu3UV6Zuc+pvGJ1Bz1/7oRj/BB6CtKw=;
        b=bTrtXw+UXhw4CX1SxeWDPVPImWDXgu+TtiOWsuKMhiMd9qZ8ovuEOarbimEsriWP2a
         gE0niugmkrv8kQ33cWvLN5igYekY5DhJlEThsf0bi4xj0vEYhrWPJyh9tGIN/xwUXxc2
         V83MxXTfhKmQ7ZRwoTMalUni5N7ilL5sRhNRIP5k3nd+Lo8Fcb2IHk+u/ZCgI7gCON4+
         lTKKkKfEZq+kL5H1UVSoWA4mu0PIewVhacs8UN2UklQmAoJMSTwwiWiomsKP1zoL+3+1
         M/PPqCNEBfSICJ77uOGyU0wZFMTARp6aAJUR+zsqX5ZzGDnjK6Y2dBLirgFw63Ehss4c
         sXBA==
X-Forwarded-Encrypted: i=1; AL+hErGcdpiuHmZmnF1xw/lqNcuwT+NAU4k4scEGDGD4bCyyNgf3UENcahXjysSkeiDP73ucptzVN1bUGrQVNT0EBOvv@lists.infradead.org
X-Gm-Message-State: AB4q+uHMPwkhhw7r4mKgn1VRO/V3BOvuFoCUOAtzqpGpYhGtuLmtmV+i
	slRdpgl6bN2rUb5B3nARXNh1/UGvpB8Sa25RkPqsrSfe1AS0RVL26hjE
X-Gm-Gg: AZFdTZc6eOMG9PUYMtiW462SkfkRmjN3iFWLsoQiCWe7evSQGv12XbhojLr3GSB4u1E
	r+bMXLc26FjHyfltLQ2lPTDTM+OXBC670Jmv4tyATpp5LJ3859t1J8cscS1lngOnJPK6Xxy9nw4
	s8bfWa2RTDeSgE40P2R7v4smtGWXi0L6HVFrpEuzkGO6ofmmLDDfPPMXX3jPnJuRuhIpUQr9t5Y
	JL6u8R/xBpHRHXxFIo4g79Fe4hdmbqVhT+lt20FHWYwODFg0pWIXZIitC3jpHTeuUMnaxqef340
	vk8n4SpcOoEmQ+9l/QqOW/cTqC+6CNoXGjh0N5oduoLDUpgvERXzFaJaj5kGMKpXBbhyQeaMEU1
	4nzjd0rTHzDA5WUOoRm7kGrUw+cJZe6/txeaJy0JUwx/waZ/y0KLmCSZO79y+9xwHNpWQnGGs2h
	wP9SuNXmHC/kOYeOX3NvyFDAsjGVgrlC+X8dfrzpRss+LS1GRXiODmZmtm0j0b1P8W4TGoq4v1S
	7I8znk6aIVe71pdeiODDDI8Khnc9gyEjfKICYBCl+q90isjGSHPruWhcIn3O2lusdMmqH9ctKU3
	cJFnoX5dxiHAJrqiLO8otZJ7qvrgbZxj3Q/sQ/xsl4+tkYeRUuEW/fos8mW8lEGz8WFJ2K77i7K
	Z2YLTt0qMIDOah9e8pvTqCZKp3rdd1Xq7zzqRONmeRn4TfZqsNgUnpv2+s/d+a9GPZ28=
X-Received: by 2002:a05:600c:34d3:b0:4bd:c114:f2a6 with SMTP id 5b1f17b1804b1-4bdcf8cc1a8mr2209735e9.16.1797890330595;
        Mon, 21 Dec 2026 13:58:50 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2f8c51sm244292515e9.6.2026.12.21.13.58.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 13:58:50 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Sudeep Holla <sudeep.holla@kernel.org>,
	Cristian Marussi <cristian.marussi@arm.com>
Cc: arm-scmi@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] firmware: arm: scmi: quirk: Read all clock rates on Amlogic
Date: Mon, 21 Dec 2026 21:58:48 +0000
Message-ID: <20261221215848.1182615-1-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_135852_860414_8CA9A54C 
X-CRM114-Status: GOOD (  17.27  )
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
X-Spam-Status: No, score=-18.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The kernel reads only the first rates of a clock and then the last one,
which should be the maximum. When asked for only the last rate, the
Amlogic T7 firmware returns a wrong one: 1704 MHz instead of 2208 MHz
for the CPU clocks. The CPUs are then limited to 1704 MHz.

Reading the full list returns the correct rates.

Fixes: 26d04d592a47 ("firmware: arm_scmi: Use bound iterators to minimize discovered rates")
Signed-off-by: Lucas Tanure <tanure@linux.com>
---

Tested on the Khadas VIM4 (Amlogic T7), where the kernel log says:
SCMI Protocol v2.0 'AMLOGIC:' Firmware version 0x0

Maximum rate of the two CPU clocks, as seen by the kernel:
- before: 1704 MHz
- after: 2208 MHz

The full list has 15 rates, from 100 MHz to 2208 MHz, in ascending
order. 1704 MHz is the 11th one. With this patch the Cortex-A73 cores
run at 2204 MHz, measured with a cycle loop.

sparse reports errors for quirks.c. They are not new: sparse does not
support the __VA_OPT__ already used in that file.

 drivers/firmware/arm/scmi/clock.c  | 11 ++++++++++-
 drivers/firmware/arm/scmi/quirks.c |  2 ++
 drivers/firmware/arm/scmi/quirks.h |  1 +
 3 files changed, 13 insertions(+), 1 deletion(-)

diff --git a/drivers/firmware/arm/scmi/clock.c b/drivers/firmware/arm/scmi/clock.c
index 08f0db58661a..273ed8d864b5 100644
--- a/drivers/firmware/arm/scmi/clock.c
+++ b/drivers/firmware/arm/scmi/clock.c
@@ -624,11 +624,17 @@ scmi_clock_describe_rates_get_lazy(const struct scmi_protocol_handle *ph,
 	return ret;
 }
 
+#define QUIRK_CLK_RATES_LAST_INDEX_WRONG	\
+({						\
+	lazy = false;				\
+})
+
 static int
 scmi_clock_describe_rates_get(const struct scmi_protocol_handle *ph,
 			      u32 clk_id, struct clock_info *cinfo)
 {
 	struct scmi_clock_desc *clkd = &cinfo->clkds[clk_id];
+	bool lazy = PROTOCOL_REV_MAJOR(ph->version) > 0x1;
 	int ret;
 
 	/*
@@ -636,7 +642,10 @@ scmi_clock_describe_rates_get(const struct scmi_protocol_handle *ph,
 	 * be discovered in ascending order, lazy enumeration cannot be use for
 	 * SCMI Clock v1.0 protocol.
 	 */
-	if (PROTOCOL_REV_MAJOR(ph->version) > 0x1)
+	SCMI_QUIRK(clock_rates_last_index_wrong,
+		   QUIRK_CLK_RATES_LAST_INDEX_WRONG);
+
+	if (lazy)
 		ret = scmi_clock_describe_rates_get_lazy(ph, clkd);
 	else
 		ret = scmi_clock_describe_rates_get_full(ph, clkd);
diff --git a/drivers/firmware/arm/scmi/quirks.c b/drivers/firmware/arm/scmi/quirks.c
index f07de6b9b7f4..bef79a014492 100644
--- a/drivers/firmware/arm/scmi/quirks.c
+++ b/drivers/firmware/arm/scmi/quirks.c
@@ -173,6 +173,7 @@ struct scmi_quirk {
 DEFINE_SCMI_QUIRK(clock_rates_triplet_out_of_spec, NULL, NULL, NULL);
 DEFINE_SCMI_QUIRK(perf_level_get_fc_force, "Qualcomm", NULL, "0x20000-");
 DEFINE_SCMI_QUIRK(clock_attributes_latency_missing, "AMLOGIC", NULL, "0x0");
+DEFINE_SCMI_QUIRK(clock_rates_last_index_wrong, "AMLOGIC", NULL, "0x0");
 
 /*
  * Quirks Pointers Array
@@ -184,6 +185,7 @@ static struct scmi_quirk *scmi_quirks_table[] = {
 	__DECLARE_SCMI_QUIRK_ENTRY(clock_rates_triplet_out_of_spec),
 	__DECLARE_SCMI_QUIRK_ENTRY(perf_level_get_fc_force),
 	__DECLARE_SCMI_QUIRK_ENTRY(clock_attributes_latency_missing),
+	__DECLARE_SCMI_QUIRK_ENTRY(clock_rates_last_index_wrong),
 	NULL
 };
 
diff --git a/drivers/firmware/arm/scmi/quirks.h b/drivers/firmware/arm/scmi/quirks.h
index 11b57ffb2d4d..bb08fdac4f5a 100644
--- a/drivers/firmware/arm/scmi/quirks.h
+++ b/drivers/firmware/arm/scmi/quirks.h
@@ -49,5 +49,6 @@ static inline void scmi_quirks_enable(struct device *dev, const char *vend,
 DECLARE_SCMI_QUIRK(clock_rates_triplet_out_of_spec);
 DECLARE_SCMI_QUIRK(perf_level_get_fc_force);
 DECLARE_SCMI_QUIRK(clock_attributes_latency_missing);
+DECLARE_SCMI_QUIRK(clock_rates_last_index_wrong);
 
 #endif /* _SCMI_QUIRKS_H */

base-commit: 1c7085b7b1c1af7a491a7c8275f02acb853e4045
-- 
2.56.1


