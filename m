Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 795CE606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 08:37:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=k/Bzqy8d;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=pTll7W3C
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=hZ2ZL8EEf/M7qDCwmqDsCtVriy6ACbbQtqSvD2h4aU8=; b=k/Bzqy8dC3JxRh
	ejRH3VjbzhjIndi4ktFgLyAWRFLKXnxb3ZGDP/IYjh4JQeSAbdnZAB7aB8pPaQfg1oa3KbIkYQRBs
	hNwOdv2hdgHZFVkDCLgRUghExj0Hzby+Vhp108hiehLz9+kPA+jpK35CDMmnk0Kyrm/5X3r8jF1US
	JT7+jHnd4CHrPtiBKwx0dZN617KzgfC8YBq4gK25R2fuHeiqIpvE4XBFhwns4CF0cs7/brOkMl0Gj
	VdLmSzEE6J1jZUzrU9HHiBjTRWsvDvaJ3h2T0RRrJTeDvqK4uVEv7bAEH68k05h9RRW1cDFjpNaN8
	ynE+w2G+YpvuPQu0hSng==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYfpq-0000000AgAo-0It3;
	Wed, 02 Dec 2026 08:37:06 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYfpg-0000000Ag7c-3Kq7
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 08:37:03 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 421D31682;
	Wed,  2 Dec 2026 00:36:49 -0800 (PST)
Received: from e121740.manchester.arm.com (e121740.arm.com [10.33.8.69])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id B068D3F86F;
	Wed,  2 Dec 2026 00:36:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796200612; bh=mxcDXXpKyU7qVbpzDNLGD+9lX5Ieg66YpgH4nAkW0BE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=pTll7W3CP2mGGMz8dSAxR4vKP9cQ/5ox42UXyEvu+F7Af2CDKVkbdy/Lt9Cdnrs4F
	 QKv4AaqoBwaFUlUYjkM21xJjUlC3fy+l1TqiBV+XOpHDJlq7E9sQHbVBc2OebYAcwV
	 j2Ldj2oygLQ6JZuI6ieCduWqtIFTNwCbB6ND8U2A=
From: Philip Radford <philip.radford@arm.com>
To: linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	arm-scmi@vger.kernel.org
Cc: sudeep.holla@arm.com,
	cristian.marussi@arm.com,
	Philip Radford <philip.radford@arm.com>,
	Sashiko <sashiko-bot@kernel.org>
Subject: [PATCH v1 1/1] powercap: arm_scmi: Keep protocol ops private to each zone
Date: Wed,  2 Dec 2026 08:36:35 +0000
Message-Id: <20261202083635.619055-2-philip.radford@arm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261202083635.619055-1-philip.radford@arm.com>
References: <20261202083635.619055-1-philip.radford@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_003701_757613_6913BE21 
X-CRM114-Status: GOOD (  11.94  )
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

Store the SCMI powercap protocol ops pointer in each registered zone
instead of a global scope. This avoids corruption for any previous
zones' callbacks upon failure of a new zone being probed.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/bug/linux-060984a3-ef4a-4e64-96d3-91788c93c300
Fixes: b55eef5226b7 ("powercap: arm_scmi: Add SCMI Powercap based driver")
Signed-off-by: Philip Radford <philip.radford@arm.com>
---
 drivers/powercap/arm_scmi_powercap.c | 19 ++++++++++---------
 1 file changed, 10 insertions(+), 9 deletions(-)

diff --git a/drivers/powercap/arm_scmi_powercap.c b/drivers/powercap/arm_scmi_powercap.c
index 63a956cf8d2b..f4cab6e566d4 100644
--- a/drivers/powercap/arm_scmi_powercap.c
+++ b/drivers/powercap/arm_scmi_powercap.c
@@ -17,8 +17,6 @@
 #define to_scmi_powercap_zone(z)		\
 	container_of(z, struct scmi_powercap_zone, zone)
 
-static const struct scmi_powercap_proto_ops *powercap_ops;
-
 struct scmi_powercap_zone {
 	bool registered;
 	bool invalid;
@@ -26,6 +24,7 @@ struct scmi_powercap_zone {
 	struct device *dev;
 	struct scmi_protocol_handle *ph;
 	const struct scmi_powercap_info *info;
+	const struct scmi_powercap_proto_ops *ops;
 	struct scmi_powercap_zone *spzones;
 	struct powercap_zone zone;
 	struct list_head node;
@@ -62,7 +61,7 @@ static int scmi_powercap_get_power_uw(struct powercap_zone *pz,
 	if (!spz->info->powercap_monitoring)
 		return -EINVAL;
 
-	ret = powercap_ops->measurements_get(spz->ph, spz->info->id, &avg_power,
+	ret = spz->ops->measurements_get(spz->ph, spz->info->id, &avg_power,
 					     &pai);
 	if (ret)
 		return ret;
@@ -78,14 +77,14 @@ static int scmi_powercap_zone_enable_set(struct powercap_zone *pz, bool mode)
 {
 	struct scmi_powercap_zone *spz = to_scmi_powercap_zone(pz);
 
-	return powercap_ops->cap_enable_set(spz->ph, spz->info->id, mode);
+	return spz->ops->cap_enable_set(spz->ph, spz->info->id, mode);
 }
 
 static int scmi_powercap_zone_enable_get(struct powercap_zone *pz, bool *mode)
 {
 	struct scmi_powercap_zone *spz = to_scmi_powercap_zone(pz);
 
-	return powercap_ops->cap_enable_get(spz->ph, spz->info->id, mode);
+	return spz->ops->cap_enable_get(spz->ph, spz->info->id, mode);
 }
 
 static const struct powercap_zone_ops zone_ops = {
@@ -130,7 +129,7 @@ static int scmi_powercap_set_power_limit_uw(struct powercap_zone *pz, int cid,
 
 	scmi_powercap_normalize_cap(spz, power_uw, &norm_power);
 
-	return powercap_ops->cap_set(spz->ph, spz->info->id, norm_power, false);
+	return spz->ops->cap_set(spz->ph, spz->info->id, norm_power, false);
 }
 
 static int scmi_powercap_get_power_limit_uw(struct powercap_zone *pz, int cid,
@@ -140,7 +139,7 @@ static int scmi_powercap_get_power_limit_uw(struct powercap_zone *pz, int cid,
 	u32 power;
 	int ret;
 
-	ret = powercap_ops->cap_get(spz->ph, spz->info->id, &power);
+	ret = spz->ops->cap_get(spz->ph, spz->info->id, &power);
 	if (ret)
 		return ret;
 
@@ -179,7 +178,7 @@ static int scmi_powercap_set_time_window_us(struct powercap_zone *pz, int cid,
 
 	scmi_powercap_normalize_time(spz, time_window_us, &norm_pai);
 
-	return powercap_ops->pai_set(spz->ph, spz->info->id, norm_pai);
+	return spz->ops->pai_set(spz->ph, spz->info->id, norm_pai);
 }
 
 static int scmi_powercap_get_time_window_us(struct powercap_zone *pz, int cid,
@@ -189,7 +188,7 @@ static int scmi_powercap_get_time_window_us(struct powercap_zone *pz, int cid,
 	int ret;
 	u32 pai;
 
-	ret = powercap_ops->pai_get(spz->ph, spz->info->id, &pai);
+	ret = spz->ops->pai_get(spz->ph, spz->info->id, &pai);
 	if (ret)
 		return ret;
 
@@ -422,6 +421,7 @@ static int scmi_powercap_probe(struct scmi_device *sdev)
 	struct scmi_powercap_zone *spz;
 	struct scmi_protocol_handle *ph;
 	struct device *dev = &sdev->dev;
+	const struct scmi_powercap_proto_ops *powercap_ops;
 
 	if (!sdev->handle)
 		return -ENODEV;
@@ -466,6 +466,7 @@ static int scmi_powercap_probe(struct scmi_device *sdev)
 		spz->dev = dev;
 		spz->ph = ph;
 		spz->spzones = pr->spzones;
+		spz->ops = powercap_ops;
 		INIT_LIST_HEAD(&spz->node);
 		INIT_LIST_HEAD(&pr->registered_zones[i]);
 
-- 
2.34.1


