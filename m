Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21E85606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 13:12:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LmVPZg/Z;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=M8I2bf+W
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=fnNOy87k2ugD3s6RDrOoaZCcIV22tIEaaPvsTeHeJUY=; b=LmVPZg/ZpRBSoa
	HdXZBWJ7cWiuYjIPNkkM329ro2lyEqMn8Xi/P8FyVZlk7yb8KFTi3kvXt29hONBGbaQJQTU7jOU5A
	eE9EnOQqSX62Kn3FVkPSHRmemOJY2N4MzK+dWjkQ5h0WDGe2eljyxFnGHFXE0oe25Ox13iCUXFGB1
	rP9wxJF6sc0PTS4ow+d+aRQZ8e8WU6zfomWPrYg+ewi+tOGLgPVMDoiOUMCiCnXcq93x1XQOrjukR
	o9anMeG5atIAi54BgfokNhY1M5vrBXwVQkC+B4qJkHinOVTmiY8TGc4Cq9bnwAMMzroF9hwO0Ss1n
	qYk1OphPOSDdSQS/+cVw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd5qW-00000007cAS-3YHx;
	Mon, 14 Dec 2026 13:12:04 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd5qI-00000007bta-0CyA
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 13:11:51 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 9766E143D;
	Mon, 14 Dec 2026 05:11:46 -0800 (PST)
Received: from e121740.manchester.arm.com (e121740.arm.com [10.33.8.69])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id A177B3F632;
	Mon, 14 Dec 2026 05:11:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797253909; bh=QFdF6kTKfMpRz4FlaXF0bqdd3Ansi+pDS91tNFc+m74=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=M8I2bf+WnYF4oXtJIU/0i1o4wdXSF49KZo4nz0fVOp/sbRiyh4BlLkMKIYJJ/p4L9
	 DLdvSXD4cMIXpIDowYqbAqmaB9BYgJjeXEIhejlICed+zBdXomLm7DW4gib7e58g/t
	 dC+PJkpSRVcjEZJTE1OQRZMlNqMPNI3tE+gIFpsA=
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
Subject: [PATCH v11 12/14] powercap: arm_scmi: Create synthetic parent node for multi-instance
Date: Mon, 14 Dec 2026 13:10:50 +0000
Message-Id: <20261214131052.272954-13-philip.radford@arm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261214131052.272954-1-philip.radford@arm.com>
References: <20261214131052.272954-1-philip.radford@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_051150_209556_E949E947 
X-CRM114-Status: GOOD (  20.33  )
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

An SCMI powercap instance may expose a hierarchy of domains, or even a
forest of multiple domain trees rooted at SCMI_POWERCAP_ROOT_ZONE_ID.
Those hierarchies are valid within the namespace of a single SCMI instance.

Currently, the powercap framework has no notion of SCMI instances. If root
domains from multiple SCMI instances are registered directly under the same
Linux powercap control type, the per-instance boundaries are lost and the
resulting Linux hierarchy becomes a merge of otherwise independent SCMI
topologies.

Add a synthetic top-level powercap zone per SCMI instance and register that
instance's SCMI root domains beneath it. This keeps each instance's SCMI
hierarchy grouped together.

Signed-off-by: Philip Radford <philip.radford@arm.com>
---
V10->V11
- integrated synthetic root with explicit kref lifetime handling
- allocates registered_zones with an extra level for synthetic root
- unregisterds synthetic root after child zones
- fixed synthetic-root probe error paths
- updated zone height calculation for synthetic parent
---
 drivers/powercap/arm_scmi_powercap.c | 104 ++++++++++++++++++++++++---
 1 file changed, 93 insertions(+), 11 deletions(-)

diff --git a/drivers/powercap/arm_scmi_powercap.c b/drivers/powercap/arm_scmi_powercap.c
index 0b72ddc689aa..b3c9c7247910 100644
--- a/drivers/powercap/arm_scmi_powercap.c
+++ b/drivers/powercap/arm_scmi_powercap.c
@@ -19,6 +19,9 @@
 #define to_scmi_powercap_zone(z)		\
 	container_of(z, struct scmi_powercap_zone, zone)
 
+#define to_scmi_powercap_root(z)		\
+	container_of(z, struct scmi_powercap_root, instance_root.zone)
+
 static const struct scmi_powercap_proto_ops *powercap_ops;
 
 struct scmi_powercap_zone {
@@ -42,6 +45,7 @@ struct scmi_powercap_root {
 	struct scmi_powercap_zone *spzones;
 	struct list_head *registered_zones;
 	struct list_head scmi_zones;
+	struct scmi_powercap_zone instance_root;
 };
 
 static void scmi_powercap_root_release(struct kref *kref)
@@ -430,18 +434,60 @@ static const struct powercap_zone_constraint_ops constraint_ops  = {
 	.get_name = scmi_powercap_get_name,
 };
 
+/*
+ * Multi-instance constraints to meet driver requirements due to the fact
+ * that full zone semantics aren't available for the synthetic zone.
+ */
+static int instance_root_release(struct powercap_zone *pz)
+{
+	struct scmi_powercap_root *pr = to_scmi_powercap_root(pz);
+
+	kref_put(&pr->kref, scmi_powercap_root_release);
+	return 0;
+}
+
+static int instance_root_get_power_uw(struct powercap_zone *pz, u64 *v)
+{
+	*v = 0;
+	return 0;
+}
+
+static int instance_root_set_constraint(struct powercap_zone *pz, int cid, u64 v)
+{
+	return -EOPNOTSUPP;
+}
+
+static int instance_root_get_constraint(struct powercap_zone *pz, int cid, u64 *v)
+{
+	return -EOPNOTSUPP;
+}
+
+static const struct powercap_zone_ops instance_root_ops = {
+	.get_max_power_range_uw = scmi_powercap_get_max_power_range_uw,
+	.get_power_uw = instance_root_get_power_uw,
+	.release = instance_root_release,
+};
+
+static const struct powercap_zone_constraint_ops instance_root_const_ops = {
+	.set_power_limit_uw = instance_root_set_constraint,
+	.get_power_limit_uw = instance_root_get_constraint,
+	.set_time_window_us = instance_root_set_constraint,
+	.get_time_window_us = instance_root_get_constraint,
+};
+
 static void scmi_powercap_unregister_all_zones(struct scmi_powercap_root *pr)
 {
 	int i;
 
 	/* Un-register children zones first starting from the leaves */
-	for (i = pr->num_zones - 1; i >= 0; i--) {
+	for (i = pr->num_zones; i >= 0; i--) {
 		if (!list_empty(&pr->registered_zones[i])) {
 			struct scmi_powercap_zone *spz;
 
 			list_for_each_entry(spz, &pr->registered_zones[i], node) {
 				if (!spz->registered)
 					continue;
+
 				spz->registered = false;
 				powercap_unregister_zone(scmi_top_pcntrl,
 							 &spz->zone);
@@ -450,13 +496,16 @@ static void scmi_powercap_unregister_all_zones(struct scmi_powercap_root *pr)
 	}
 }
 
-static inline unsigned int
-scmi_powercap_get_zone_height(struct scmi_powercap_zone *spz)
+static const char *scmi_powercap_parent_name(struct scmi_powercap_root *pr,
+					     struct scmi_powercap_zone *parent)
 {
-	if (spz->info->parent_id == SCMI_POWERCAP_ROOT_ZONE_ID)
-		return 0;
+	if (!parent)
+		return "ROOT";
 
-	return spz->spzones[spz->info->parent_id].height + 1;
+	if (parent == &pr->instance_root)
+		return "INSTANCE ROOT";
+
+	return parent->info->name;
 }
 
 static inline struct scmi_powercap_zone *
@@ -493,11 +542,11 @@ static int scmi_powercap_register_zone(struct scmi_powercap_root *pr,
 				   &zone_ops, nr_constraints, &constraint_ops);
 	if (!IS_ERR(z)) {
 		kref_get(&pr->kref);
-		spz->height = scmi_powercap_get_zone_height(spz);
+		spz->height = parent ? parent->height + 1 : 0;
 		spz->registered = true;
 		list_move(&spz->node, &pr->registered_zones[spz->height]);
 		dev_dbg(spz->dev, "Registered node %s - parent %s - height:%d\n",
-			spz->info->name, parent ? parent->info->name : "ROOT",
+			spz->info->name, scmi_powercap_parent_name(pr, parent),
 			spz->height);
 	} else {
 		list_del(&spz->node);
@@ -505,7 +554,7 @@ static int scmi_powercap_register_zone(struct scmi_powercap_root *pr,
 		dev_err(spz->dev,
 			"Error registering node:%s - parent:%s - h:%d - ret:%d\n",
 			spz->info->name,
-			parent ? parent->info->name : "ROOT",
+			scmi_powercap_parent_name(pr, parent),
 			spz->height, ret);
 	}
 
@@ -564,6 +613,8 @@ static int scmi_zones_register(struct device *dev,
 		struct scmi_powercap_zone *parent;
 
 		parent = scmi_powercap_get_parent_zone(spz);
+		if (!parent)
+			parent = &pr->instance_root;
 		if (parent && !parent->registered) {
 			zones_stack[sp++] = spz;
 			spz = parent;
@@ -604,8 +655,11 @@ static int scmi_powercap_probe(struct scmi_device *sdev)
 	int ret, i;
 	struct scmi_powercap_root *pr;
 	struct scmi_powercap_zone *spz;
+	struct scmi_powercap_zone *ir;
 	struct scmi_protocol_handle *ph;
 	struct device *dev = &sdev->dev;
+	char *instance_name;
+	struct powercap_zone *z;
 
 	if (!sdev->handle)
 		return -ENODEV;
@@ -636,7 +690,7 @@ static int scmi_powercap_probe(struct scmi_device *sdev)
 	}
 
 	/* Allocate for worst possible scenario of maximum tree height. */
-	pr->registered_zones = kcalloc(pr->num_zones,
+	pr->registered_zones = kcalloc(pr->num_zones + 1,
 				       sizeof(*pr->registered_zones),
 				       GFP_KERNEL);
 	if (!pr->registered_zones) {
@@ -644,6 +698,9 @@ static int scmi_powercap_probe(struct scmi_device *sdev)
 		goto err_put_root;
 	}
 
+	for (i = 0; i <= pr->num_zones; i++)
+		INIT_LIST_HEAD(&pr->registered_zones[i]);
+
 	INIT_LIST_HEAD(&pr->scmi_zones);
 
 	for (i = 0, spz = pr->spzones; i < pr->num_zones; i++, spz++) {
@@ -659,7 +716,6 @@ static int scmi_powercap_probe(struct scmi_device *sdev)
 		spz->root = pr;
 		spz->spzones = pr->spzones;
 		INIT_LIST_HEAD(&spz->node);
-		INIT_LIST_HEAD(&pr->registered_zones[i]);
 
 		list_add_tail(&spz->node, &pr->scmi_zones);
 		/*
@@ -677,6 +733,32 @@ static int scmi_powercap_probe(struct scmi_device *sdev)
 		}
 	}
 
+	ir = &pr->instance_root;
+	ir->dev = dev;
+	ir->root = pr;
+	ir->spzones = pr->spzones;
+	INIT_LIST_HEAD(&ir->node);
+	instance_name = devm_kasprintf(dev, GFP_KERNEL, "instance_%s", dev_name(dev));
+	if (!instance_name) {
+		ret = -ENOMEM;
+		goto err_put_root;
+	}
+
+	z = powercap_register_zone(&ir->zone, scmi_top_pcntrl,
+				   instance_name, NULL, &instance_root_ops, 0,
+				   &instance_root_const_ops);
+
+	if (IS_ERR(z)) {
+		ret = PTR_ERR(z);
+		dev_err(dev, "Failed to register synthetic instance root: %d\n", ret);
+		goto err_put_root;
+	}
+
+	kref_get(&pr->kref);
+	ir->registered = true;
+	ir->height = 0;
+	list_add_tail(&ir->node, &pr->registered_zones[0]);
+
 	/*
 	 * Scan array of retrieved SCMI powercap domains and register them
 	 * recursively starting from the root domains.
-- 
2.34.1


