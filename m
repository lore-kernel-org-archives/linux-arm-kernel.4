Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE157606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 29 Nov 2026 20:22:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mD4bM93x;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=tDcOMzuk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=mPZ2Ha1AWvl9g4pHPh/vvjbx+gDIzd6ahTB0Vz/Tvso=; b=mD4bM93xG07bnkKYfpCfUHER4/
	gUaXuZmDdTrZQiJvdsrWgQVKgrivTBSHzF0/yzSdxuDS689FdPCVbK30kpLWi48ieiHgDfWQvZJx+
	eX3iTh1rA9ElEKETOYoDpjawAZpM+v0wCegdwL/KGr5Wvu04OVntjaJyNEM+C4jOsinlJU0Ud6l5b
	4mAkXBBC1rPRjozyBEmr4apE/42tG5vxTZZb653h/KgfB1D3k4W1cI+JSZFnSlCQ1fWUZWDcSqO8d
	UNnFJ8maXokEFZ2bJcKw8I4oLoN9e7B1KvgrcV0Gck9Zvkumhk1hmrO0kT/QWtCdGkq/tpk+5Ppm+
	ZQvzJMqQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXkio-00000002PeJ-2GT2;
	Sun, 29 Nov 2026 19:38:02 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXkil-00000002PcV-0uK2
	for linux-arm-kernel@lists.infradead.org;
	Sun, 29 Nov 2026 19:38:00 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 13FD11575;
	Sun, 29 Nov 2026 11:37:55 -0800 (PST)
Received: from pluto (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 0D2E63F86F;
	Sun, 29 Nov 2026 11:37:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1795981077; bh=zc+NZIEkcSQl49HE9Tzk/R/R12aJv0sv+qhF2M0R8dc=;
	h=From:To:Cc:Subject:Date:From;
	b=tDcOMzukv1NMkthhQdajrSaLHaYZVcjB1RSTItfwDdZ9GDhoM9XXmYx6aZIHE39YU
	 ypQ1pDG8neb4sCqnbWI8ddlLiTnFKggdsQP7u3mzLFOs03eNF6JreUCZPuzqU1/hLX
	 Dtwbn+u1y32rn7L7KGTJiHxbcqVSrNf3hvGqCy1A=
From: Cristian Marussi <cristian.marussi@arm.com>
To: linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	arm-scmi@vger.kernel.org
Cc: sudeep.holla@kernel.org,
	philip.radford@arm.com,
	tanure@linux.com,
	Cristian Marussi <cristian.marussi@arm.com>
Subject: [RFC PATCH v2] firmware: arm_scmi: quirk: Allow CLOCK_ATTRIBUTES with missing latency
Date: Sun, 29 Nov 2026 19:37:02 +0000
Message-ID: <20261129193702.3730319-1-cristian.marussi@arm.com>
X-Mailer: git-send-email 2.54.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_113759_344614_0626C3D7 
X-CRM114-Status: GOOD (  12.11  )
X-Spam-Score: -4.4 (----)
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

Allow for out-of-spec CLOCK_ATTRIBUTES replies with missing latency field.

Reported-by: Lucas Tanure <tanure@linux.com>
Closes: https://lore.kernel.org/arm-scmi/CAJX_Q+21a1UVE1CCXEGQc4-pdgu_fu32ohxspg5h=Sw7zPdKdQ@mail.gmail.com/
Signed-off-by: Cristian Marussi <cristian.marussi@arm.com>
---
RFC since it ahas to be tested on AMLOGC affected devices and maybe the quirk
matching rules updated.

v1 --> v2
 - also access to the field MUST not be attempted, as reported by Sashiko
---
 drivers/firmware/arm/scmi/clock.c  | 20 ++++++++++++++++++++
 drivers/firmware/arm/scmi/quirks.c |  2 ++
 drivers/firmware/arm/scmi/quirks.h |  1 +
 3 files changed, 23 insertions(+)

diff --git a/drivers/firmware/arm/scmi/clock.c b/drivers/firmware/arm/scmi/clock.c
index ed93970c3b87..08f0db58661a 100644
--- a/drivers/firmware/arm/scmi/clock.c
+++ b/drivers/firmware/arm/scmi/clock.c
@@ -355,6 +355,19 @@ scmi_clock_get_permissions(const struct scmi_protocol_handle *ph, u32 clk_id,
 	return ret;
 }
 
+#define QUIRK_CLK_ATTRIBUTES_LATENCY_MISSING				 \
+({									 \
+	/* Ignore clock_enable_latency, always missing in the reply */	 \
+	if (PROTOCOL_REV_MAJOR(ph->version) >= 0x2)			 \
+		rx_size = offsetof(struct scmi_msg_resp_clock_attributes,\
+				   clock_enable_latency);		 \
+})
+
+#define QUIRK_CLK_ATTRIBUTES_LATENCY_IGNORED	\
+({						\
+	clk->enable_latency = U32_MAX;		\
+})
+
 static int scmi_clock_attributes_get(const struct scmi_protocol_handle *ph,
 				     u32 clk_id, struct clock_info *cinfo)
 {
@@ -368,6 +381,8 @@ static int scmi_clock_attributes_get(const struct scmi_protocol_handle *ph,
 	if (PROTOCOL_REV_MAJOR(ph->version) < 0x2)
 		rx_size -= sizeof(attr->clock_enable_latency);
 
+	SCMI_QUIRK(clock_attributes_latency_missing,
+		   QUIRK_CLK_ATTRIBUTES_LATENCY_MISSING);
 	ret = ph->xops->xfer_get_init(ph, CLOCK_ATTRIBUTES,
 				      sizeof(clk_id), rx_size, &t);
 	if (ret)
@@ -386,6 +401,9 @@ static int scmi_clock_attributes_get(const struct scmi_protocol_handle *ph,
 		if (PROTOCOL_REV_MAJOR(ph->version) >= 0x2)
 			latency = le32_to_cpu(attr->clock_enable_latency);
 		clk->enable_latency = latency ? : U32_MAX;
+
+		SCMI_QUIRK(clock_attributes_latency_missing,
+			   QUIRK_CLK_ATTRIBUTES_LATENCY_IGNORED);
 	}
 
 	ph->xops->xfer_put(ph, t);
@@ -1014,6 +1032,8 @@ scmi_clock_config_get(const struct scmi_protocol_handle *ph, u32 clk_id,
 	if (PROTOCOL_REV_MAJOR(ph->version) < 0x2)
 		rx_size -= sizeof(resp->clock_enable_latency);
 
+	SCMI_QUIRK(clock_attributes_latency_missing,
+		   QUIRK_CLK_ATTRIBUTES_LATENCY_MISSING);
 	ret = ph->xops->xfer_get_init(ph, CLOCK_ATTRIBUTES,
 				      sizeof(clk_id), rx_size, &t);
 	if (ret)
diff --git a/drivers/firmware/arm/scmi/quirks.c b/drivers/firmware/arm/scmi/quirks.c
index 9ed5ce4feded..f07de6b9b7f4 100644
--- a/drivers/firmware/arm/scmi/quirks.c
+++ b/drivers/firmware/arm/scmi/quirks.c
@@ -172,6 +172,7 @@ struct scmi_quirk {
 /* Global Quirks Definitions */
 DEFINE_SCMI_QUIRK(clock_rates_triplet_out_of_spec, NULL, NULL, NULL);
 DEFINE_SCMI_QUIRK(perf_level_get_fc_force, "Qualcomm", NULL, "0x20000-");
+DEFINE_SCMI_QUIRK(clock_attributes_latency_missing, "AMLOGIC", NULL, "0x0");
 
 /*
  * Quirks Pointers Array
@@ -182,6 +183,7 @@ DEFINE_SCMI_QUIRK(perf_level_get_fc_force, "Qualcomm", NULL, "0x20000-");
 static struct scmi_quirk *scmi_quirks_table[] = {
 	__DECLARE_SCMI_QUIRK_ENTRY(clock_rates_triplet_out_of_spec),
 	__DECLARE_SCMI_QUIRK_ENTRY(perf_level_get_fc_force),
+	__DECLARE_SCMI_QUIRK_ENTRY(clock_attributes_latency_missing),
 	NULL
 };
 
diff --git a/drivers/firmware/arm/scmi/quirks.h b/drivers/firmware/arm/scmi/quirks.h
index d8ba60b95652..11b57ffb2d4d 100644
--- a/drivers/firmware/arm/scmi/quirks.h
+++ b/drivers/firmware/arm/scmi/quirks.h
@@ -48,5 +48,6 @@ static inline void scmi_quirks_enable(struct device *dev, const char *vend,
 /* Quirk delarations */
 DECLARE_SCMI_QUIRK(clock_rates_triplet_out_of_spec);
 DECLARE_SCMI_QUIRK(perf_level_get_fc_force);
+DECLARE_SCMI_QUIRK(clock_attributes_latency_missing);
 
 #endif /* _SCMI_QUIRKS_H */
-- 
2.54.0


