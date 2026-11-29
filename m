Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB8BB606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 29 Nov 2026 19:22:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FAlaSKMo;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=MFOikbVR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=heIBFNoLstcAo4j9fbNagnO2jDIBY8/hgG0mGeMJ4X8=; b=FAlaSKMovLfLT2EhQnYC3jWi7L
	mgHDgB3DRYBcoqV50TXYdA49+4lKKopw0i0sRLwhVRNxyYdOzyK4mbdtU2JZap9jHT7Ig9C6rNTji
	JGWwU6FPYZCnr8p+IXFCbpgOhcdPtBASTMh8QRXdLcwtAailmdYXRdkv3UVDOL8NjaSvIE7b3uLJv
	sU9/0detuqeDB0xq7INFSxwcbo0m3TbCo7B3big1bQ4nS6RLlDr/GdrPz1eXjqA0VLkvDc5hnl19k
	dohODLSwmcYpu9/V9wet6tyFNtJImjtxisN2CAaXQpVf4VkurkttKSDNEZ58F7ycGNtgGPIuVa+YS
	AJ0F5lBg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXk66-00000002MlW-3UJi;
	Sun, 29 Nov 2026 18:58:02 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXk64-00000002MlB-2Mjd
	for linux-arm-kernel@lists.infradead.org;
	Sun, 29 Nov 2026 18:58:01 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 064EB1575;
	Sun, 29 Nov 2026 10:57:54 -0800 (PST)
Received: from pluto (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id EC2753F632;
	Sun, 29 Nov 2026 10:57:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1795978676; bh=Bf6+fdOyqE0CbTelRsQbe0CpeGzCKlbJIyk7EtDs0bg=;
	h=From:To:Cc:Subject:Date:From;
	b=MFOikbVRcrHt+td9GPjnkU570SDb+tOPG6QVlwQJX2UNwWHF+HJwnAQFfGNlHIzmd
	 xq/SAeASi3dEBx6/tDDkray4vZ+Sc5nOpwi+XsX4ih3AqdKigw6ARhSLKWBDvXZLX7
	 yjLOWuMeFOOsCIKoiKcFau85fZXHuUwROski0Lyc=
From: Cristian Marussi <cristian.marussi@arm.com>
To: linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	arm-scmi@vger.kernel.org
Cc: sudeep.holla@kernel.org,
	philip.radford@arm.com,
	tanure@linux.com,
	Cristian Marussi <cristian.marussi@arm.com>
Subject: [RFC PATCH] firmware: arm_scmi: quirk: Allow CLOCK_ATTRIBUTES with missing latency
Date: Sun, 29 Nov 2026 18:57:38 +0000
Message-ID: <20261129185738.3640567-1-cristian.marussi@arm.com>
X-Mailer: git-send-email 2.54.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_105800_706793_61DA8808 
X-CRM114-Status: GOOD (  11.86  )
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
---
 drivers/firmware/arm/scmi/clock.c  | 12 ++++++++++++
 drivers/firmware/arm/scmi/quirks.c |  2 ++
 drivers/firmware/arm/scmi/quirks.h |  1 +
 3 files changed, 15 insertions(+)

diff --git a/drivers/firmware/arm/scmi/clock.c b/drivers/firmware/arm/scmi/clock.c
index ed93970c3b87..d30da796fdf8 100644
--- a/drivers/firmware/arm/scmi/clock.c
+++ b/drivers/firmware/arm/scmi/clock.c
@@ -355,6 +355,14 @@ scmi_clock_get_permissions(const struct scmi_protocol_handle *ph, u32 clk_id,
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
 static int scmi_clock_attributes_get(const struct scmi_protocol_handle *ph,
 				     u32 clk_id, struct clock_info *cinfo)
 {
@@ -368,6 +376,8 @@ static int scmi_clock_attributes_get(const struct scmi_protocol_handle *ph,
 	if (PROTOCOL_REV_MAJOR(ph->version) < 0x2)
 		rx_size -= sizeof(attr->clock_enable_latency);
 
+	SCMI_QUIRK(clock_attributes_latency_missing,
+		   QUIRK_CLK_ATTRIBUTES_LATENCY_MISSING);
 	ret = ph->xops->xfer_get_init(ph, CLOCK_ATTRIBUTES,
 				      sizeof(clk_id), rx_size, &t);
 	if (ret)
@@ -1014,6 +1024,8 @@ scmi_clock_config_get(const struct scmi_protocol_handle *ph, u32 clk_id,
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


