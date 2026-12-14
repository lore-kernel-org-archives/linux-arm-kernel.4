Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4248606A681
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 13:11:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0Eoo3TP7;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=pSKw+eg7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=o9IS12R9srBIP8Kk4AWDV+JEWT8UX0btnVR6E50y0gc=; b=0Eoo3TP7gX61+s
	VCMVAgsAv3NXcj10wHV/uvcMTnbA+GNupFQvIx0WaM8wHv9s6no8z0+srSa4WeJ8kAsLgRWb1A4Ol
	OzyeRmUfQsGMLRpJiUN8jQJ0XdUzF5qJbabFzVf9H+vQdWjZHZXzKIY8ZeqtSqxrCJeupCQrnJRl2
	9NVYmpjnk7q8TqvPR/gN6mV6A5UpScBhTgjjMnnwe9fcO/Okn3o5x5rD3ysMyv/TyWLtEolc2ESuQ
	h0bQx7fYHTv/UAoTjuwvVe3Ah44oBMmMKjWid808vMen2OzEukzvKtAufPcZHzZWJL4/zlwwERuJ4
	PJy5CDbhDUKrnstbWeKA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd5pt-00000007bRx-3Euk;
	Mon, 14 Dec 2026 13:11:25 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd5pj-00000007bKl-2Skv
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 13:11:17 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id DD7601476;
	Mon, 14 Dec 2026 05:11:11 -0800 (PST)
Received: from e121740.manchester.arm.com (e121740.arm.com [10.33.8.69])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id E8FA93F632;
	Mon, 14 Dec 2026 05:11:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797253874; bh=JrGUdhIvWnk5Zn8zcGpAQWscClwMdWDznF9+tC41wA4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=pSKw+eg7gzu+yO/lPaPkGXoMJTNyAmdYGtxQJz5ur8D0vhmuQrxW2y9G8it5Yt/IL
	 UaW5zoLHIK9EmojdWAP815NYl6pxYmRUJVa71p9Izf1J63Zzok1tHknPDFOOqXnTeH
	 R25qr5coI12vU6GaXguMv5R881C2cJqkLJop8+EE=
From: Philip Radford <philip.radford@arm.com>
To: linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	arm-scmi@vger.kernel.org,
	linux-pm@vger.kernel.org
Cc: sudeep.holla@arm.com,
	james.quinlan@broadcom.com,
	f.fainelli@gmail.com,
	vincent.guittot@linaro.org,
	etienne.carriere@st.com,
	peng.fan@oss.nxp.com,
	michal.simek@amd.com,
	quic_sibis@quicinc.com,
	dan.carpenter@linaro.org,
	d-gole@ti.com,
	souvik.chakravarty@arm.com,
	Philip Radford <philip.radford@arm.com>
Subject: [PATCH v11 01/14] powercap: arm_scmi: Manage zone memory outside devres
Date: Mon, 14 Dec 2026 13:10:39 +0000
Message-Id: <20261214131052.272954-2-philip.radford@arm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261214131052.272954-1-philip.radford@arm.com>
References: <20261214131052.272954-1-philip.radford@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_051115_712484_2DF07CAA 
X-CRM114-Status: GOOD (  16.13  )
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SCMI powercap zones embed a struct powercap_zone which is tied to
the powercap class device release path. Although powercap_unregister_zone
drops the device reference, the final actual release might not happen
straight away if userspace still has a sysfs reference.

Allocate SCMI root and zone storage and keep them alive with a kref
until all registered powercap zones have run their release callbacks.

Signed-off-by: Philip Radford <philip.radford@arm.com>
---
 drivers/powercap/arm_scmi_powercap.c | 59 ++++++++++++++++++++++------
 1 file changed, 48 insertions(+), 11 deletions(-)

diff --git a/drivers/powercap/arm_scmi_powercap.c b/drivers/powercap/arm_scmi_powercap.c
index 63a956cf8d2b..1265c0e799b2 100644
--- a/drivers/powercap/arm_scmi_powercap.c
+++ b/drivers/powercap/arm_scmi_powercap.c
@@ -6,6 +6,7 @@
  */
 
 #include <linux/device.h>
+#include <linux/kref.h>
 #include <linux/math.h>
 #include <linux/limits.h>
 #include <linux/list.h>
@@ -26,22 +27,38 @@ struct scmi_powercap_zone {
 	struct device *dev;
 	struct scmi_protocol_handle *ph;
 	const struct scmi_powercap_info *info;
+	struct scmi_powercap_root *root;
 	struct scmi_powercap_zone *spzones;
 	struct powercap_zone zone;
 	struct list_head node;
 };
 
 struct scmi_powercap_root {
+	struct kref kref;
 	unsigned int num_zones;
 	struct scmi_powercap_zone *spzones;
 	struct list_head *registered_zones;
 	struct list_head scmi_zones;
 };
 
+static void scmi_powercap_root_release(struct kref *kref)
+{
+	struct scmi_powercap_root *pr;
+
+	pr = container_of(kref, struct scmi_powercap_root, kref);
+
+	kfree(pr->registered_zones);
+	kfree(pr->spzones);
+	kfree(pr);
+}
+
 static struct powercap_control_type *scmi_top_pcntrl;
 
 static int scmi_powercap_zone_release(struct powercap_zone *pz)
 {
+	struct scmi_powercap_zone *spz = to_scmi_powercap_zone(pz);
+
+	kref_put(&spz->root->kref, scmi_powercap_root_release);
 	return 0;
 }
 
@@ -268,9 +285,13 @@ static void scmi_powercap_unregister_all_zones(struct scmi_powercap_root *pr)
 		if (!list_empty(&pr->registered_zones[i])) {
 			struct scmi_powercap_zone *spz;
 
-			list_for_each_entry(spz, &pr->registered_zones[i], node)
+			list_for_each_entry(spz, &pr->registered_zones[i], node) {
+				if (!spz->registered)
+					continue;
+				spz->registered = false;
 				powercap_unregister_zone(scmi_top_pcntrl,
 							 &spz->zone);
+			}
 		}
 	}
 }
@@ -309,6 +330,7 @@ static int scmi_powercap_register_zone(struct scmi_powercap_root *pr,
 				   parent ? &parent->zone : NULL,
 				   &zone_ops, 1, &constraint_ops);
 	if (!IS_ERR(z)) {
+		kref_get(&pr->kref);
 		spz->height = scmi_powercap_get_zone_height(spz);
 		spz->registered = true;
 		list_move(&spz->node, &pr->registered_zones[spz->height]);
@@ -432,26 +454,33 @@ static int scmi_powercap_probe(struct scmi_device *sdev)
 	if (IS_ERR(powercap_ops))
 		return PTR_ERR(powercap_ops);
 
-	pr = devm_kzalloc_obj(dev, *pr);
+	pr = kzalloc_obj(*pr, GFP_KERNEL);
 	if (!pr)
 		return -ENOMEM;
 
+	kref_init(&pr->kref);
+
 	ret = powercap_ops->num_domains_get(ph);
 	if (ret < 0) {
 		dev_err(dev, "number of powercap domains not found\n");
-		return ret;
+		goto err_put_root;
 	}
 	pr->num_zones = ret;
 
-	pr->spzones = devm_kzalloc_objs(dev, *pr->spzones, pr->num_zones);
-	if (!pr->spzones)
-		return -ENOMEM;
+	pr->spzones = kcalloc(pr->num_zones, sizeof(*pr->spzones), GFP_KERNEL);
+	if (!pr->spzones) {
+		ret = -ENOMEM;
+		goto err_put_root;
+	}
 
 	/* Allocate for worst possible scenario of maximum tree height. */
-	pr->registered_zones = devm_kzalloc_objs(dev, *pr->registered_zones,
-						 pr->num_zones);
-	if (!pr->registered_zones)
-		return -ENOMEM;
+	pr->registered_zones = kcalloc(pr->num_zones,
+				       sizeof(*pr->registered_zones),
+				       GFP_KERNEL);
+	if (!pr->registered_zones) {
+		ret = -ENOMEM;
+		goto err_put_root;
+	}
 
 	INIT_LIST_HEAD(&pr->scmi_zones);
 
@@ -465,6 +494,7 @@ static int scmi_powercap_probe(struct scmi_device *sdev)
 
 		spz->dev = dev;
 		spz->ph = ph;
+		spz->root = pr;
 		spz->spzones = pr->spzones;
 		INIT_LIST_HEAD(&spz->node);
 		INIT_LIST_HEAD(&pr->registered_zones[i]);
@@ -491,11 +521,17 @@ static int scmi_powercap_probe(struct scmi_device *sdev)
 	 */
 	ret = scmi_zones_register(dev, pr);
 	if (ret)
-		return ret;
+		goto err_unregister;
 
 	dev_set_drvdata(dev, pr);
 
 	return ret;
+
+err_unregister:
+	scmi_powercap_unregister_all_zones(pr);
+err_put_root:
+	kref_put(&pr->kref, scmi_powercap_root_release);
+	return ret;
 }
 
 static void scmi_powercap_remove(struct scmi_device *sdev)
@@ -504,6 +540,7 @@ static void scmi_powercap_remove(struct scmi_device *sdev)
 	struct scmi_powercap_root *pr = dev_get_drvdata(dev);
 
 	scmi_powercap_unregister_all_zones(pr);
+	kref_put(&pr->kref, scmi_powercap_root_release);
 }
 
 static const struct scmi_device_id scmi_id_table[] = {
-- 
2.34.1


