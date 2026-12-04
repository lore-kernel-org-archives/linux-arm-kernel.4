Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 930C0606A322
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 11:15:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tYfLSB3s;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=YXdDCZgT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ZtvyXIzs3R+Sxh+oNl57LoJAQzL7MT+snwMsFD96Tus=; b=tYfLSB3suov7C5
	Nv7jPHtSefX8FrOJFexJQKyC8rcSUoQdAn1XJQb8Lbn5ImU80qZ0nHu3qFww4CGJ0/YZOeCNJKBJz
	JqWy/nrCH2V/AxSwn/LEcVVKjZX0Q0q4Hw630dM9gaEM/xn4EMArz5liPYhqjk/VAPldKkbgStjWW
	BNKBmEqryHQ+oGJmwYrxtMHqSUFCowKFNPqM8rUXpj3isrBENxvQ4d4kqywjtaYRZ+GA4NN7txhCM
	h0G+qJpzzREIDiXI1MuuXrFjISKmF1LyZUr8M03YPwKOkKo91S4hSBF6QMSvM2rKnH10hsMnNXKNn
	i3tcUvuO3dfbS/r3LOSA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZRFY-000000006xi-07f5;
	Fri, 04 Dec 2026 11:14:48 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZRFV-000000006wk-0Hb7
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 11:14:47 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 407301655;
	Fri,  4 Dec 2026 03:14:37 -0800 (PST)
Received: from e121740.manchester.arm.com (e121740.arm.com [10.33.8.69])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 162533F99C;
	Fri,  4 Dec 2026 03:14:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796382880; bh=Arjlx6U3JV5MtC6H+GS3u+I224VAJEmvkJIMPS0XQaE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=YXdDCZgTTMTJ+rUNbo1X6k7Nw5DAH1IO7Jnm9D6DvQu77xGfxTPcIxZ5L5AMk2EqH
	 +dNdEAHxhrfHip34Inlaj0qr9kvq88R7Zkdy7tvlItvLV39UM6P+hc/CMB05OeHS6e
	 KzMBJS5ngV1tIA3cJJl7JSaJWyBAn60IfDWln3Mo=
From: Philip Radford <philip.radford@arm.com>
To: linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	arm-scmi@vger.kernel.org
Cc: sudeep.holla@arm.com,
	cristian.marussi@arm.com,
	Philip Radford <philip.radford@arm.com>,
	Sashiko <sashiko-bot@kernel.org>
Subject: [PATCH v1 1/1] firmware: arm_scmi: Lock powercap state updates
Date: Fri,  4 Dec 2026 11:14:28 +0000
Message-Id: <20261204111428.1004885-2-philip.radford@arm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261204111428.1004885-1-philip.radford@arm.com>
References: <20261204111428.1004885-1-philip.radford@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_031445_256126_E7030683 
X-CRM114-Status: GOOD (  17.06  )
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
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add a per-domain mutex to prevent concurrent limit and enable writes
leaving the cached state out of sync during CAP_SET operations.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/bug/linux-1d52cced-b877-4a25-a7eb-fa3de15745f9
Fixes: 758cd5fc13b2 ("firmware: arm_scmi: Add Powercap protocol enable support")
Signed-off-by: Philip Radford <philip.radford@arm.com>
---
 drivers/firmware/arm_scmi/powercap.c | 37 +++++++++++++++++++++++++---
 1 file changed, 33 insertions(+), 4 deletions(-)

diff --git a/drivers/firmware/arm_scmi/powercap.c b/drivers/firmware/arm_scmi/powercap.c
index e6dd18c6a154..144e6435869a 100644
--- a/drivers/firmware/arm_scmi/powercap.c
+++ b/drivers/firmware/arm_scmi/powercap.c
@@ -10,6 +10,7 @@
 #include <linux/bitfield.h>
 #include <linux/io.h>
 #include <linux/module.h>
+#include <linux/mutex.h>
 #include <linux/scmi_protocol.h>
 
 #include <trace/events/scmi.h>
@@ -111,6 +112,8 @@ struct scmi_powercap_meas_changed_notify_payld {
 };
 
 struct scmi_powercap_state {
+	/* Lock protects enabled and last_pcap while changing a domain power cap */
+	struct mutex lock;
 	bool enabled;
 	u32 last_pcap;
 	bool meas_notif_enabled;
@@ -444,6 +447,7 @@ static int scmi_powercap_cap_set(const struct scmi_protocol_handle *ph,
 				 bool ignore_dresp)
 {
 	struct powercap_info *pi = ph->get_priv(ph);
+	int ret;
 
 	/*
 	 * Disallow zero as a possible explicitly requested powercap:
@@ -457,10 +461,18 @@ static int scmi_powercap_cap_set(const struct scmi_protocol_handle *ph,
 		if (!scmi_powercap_dom_info_get(ph, domain_id))
 			return -EINVAL;
 
+		mutex_lock(&pi->states[domain_id].lock);
+
 		if (!pi->states[domain_id].enabled) {
 			pi->states[domain_id].last_pcap = power_cap;
-			return 0;
+			ret = 0;
+		} else {
+			ret = __scmi_powercap_cap_set(ph, pi, domain_id, power_cap,
+						      ignore_dresp);
 		}
+
+		mutex_unlock(&pi->states[domain_id].lock);
+		return ret;
 	}
 
 	return __scmi_powercap_cap_set(ph, pi, domain_id,
@@ -644,13 +656,20 @@ static int scmi_powercap_cap_enable_set(const struct scmi_protocol_handle *ph,
 	if (!scmi_powercap_dom_info_get(ph, domain_id))
 		return -EINVAL;
 
-	if (enable == pi->states[domain_id].enabled)
+	mutex_lock(&pi->states[domain_id].lock);
+
+	if (enable == pi->states[domain_id].enabled) {
+		mutex_unlock(&pi->states[domain_id].lock);
 		return 0;
+	}
 
 	if (enable) {
 		/* Cannot enable with a zero powercap. */
-		if (!pi->states[domain_id].last_pcap)
+		if (!pi->states[domain_id].last_pcap) {
+			mutex_unlock(&pi->states[domain_id].lock);
 			return -EINVAL;
+		}
+
 
 		ret = __scmi_powercap_cap_set(ph, pi, domain_id,
 					      pi->states[domain_id].last_pcap,
@@ -659,8 +678,10 @@ static int scmi_powercap_cap_enable_set(const struct scmi_protocol_handle *ph,
 		ret = __scmi_powercap_cap_set(ph, pi, domain_id, 0, true);
 	}
 
-	if (ret)
+	if (ret) {
+		mutex_unlock(&pi->states[domain_id].lock);
 		return ret;
+	}
 
 	/*
 	 * Update our internal state to reflect final platform state: the SCMI
@@ -671,6 +692,8 @@ static int scmi_powercap_cap_enable_set(const struct scmi_protocol_handle *ph,
 	if (!ret)
 		pi->states[domain_id].enabled = !!power_cap;
 
+	mutex_unlock(&pi->states[domain_id].lock);
+
 	return ret;
 }
 
@@ -688,6 +711,8 @@ static int scmi_powercap_cap_enable_get(const struct scmi_protocol_handle *ph,
 	if (!scmi_powercap_dom_info_get(ph, domain_id))
 		return -EINVAL;
 
+	mutex_lock(&pi->states[domain_id].lock);
+
 	/*
 	 * Report always real platform state; platform could have ignored
 	 * a previous disable request. Default true on any error.
@@ -699,6 +724,8 @@ static int scmi_powercap_cap_enable_get(const struct scmi_protocol_handle *ph,
 	/* Update internal state with current real platform state */
 	pi->states[domain_id].enabled = *enable;
 
+	mutex_unlock(&pi->states[domain_id].lock);
+
 	return 0;
 }
 
@@ -1000,6 +1027,8 @@ scmi_powercap_protocol_init(const struct scmi_protocol_handle *ph)
 	 * formed and correlated by sane parent-child relationship (if any).
 	 */
 	for (domain = 0; domain < pinfo->num_domains; domain++) {
+		mutex_init(&pinfo->states[domain].lock);
+
 		ret = scmi_powercap_domain_attributes_get(ph, pinfo, domain);
 		if (ret)
 			return ret;
-- 
2.34.1


