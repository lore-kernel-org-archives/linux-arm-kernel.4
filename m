Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 816EA606A329
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 13:12:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NQ9LNwjf;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=P1Ralurf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=7iVIIB3NKANeKx49SkW1Yyf7EYMUvpqpWfun2oc+XPE=; b=NQ9LNwjfs7tQWF
	5c1MPEJ+twwl1hh8l4zxzX/opWcRvLCef+gIEq8fsfb8+gBvCxzW3ITLj4kOuxIrjuep2VYNLu7ax
	eIIFnvJzFVvY4dlY8pcoWylNY/Vf9W424IwaLL/9irpYQbFj4eAvcjv2uWIAfhqOAWSOlDHSdjrRh
	r2xeUI1rTLxeEV0gNqROThISNNuPuCIfgLxUkZwj3mYjA0g6BAWgw4qy8HeThGxiIbZFmEmsoWmXF
	EOx75RJiaR2+wljo7L6J1JTWJRhKI1SYwpuIRXoquCjmLf/eN94BrfukGSJx9IPeO4YhWseXwmeLk
	5p6bqSfyXAtqD2U1/r1A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd5qX-00000007cBg-0wZA;
	Mon, 14 Dec 2026 13:12:05 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd5qO-00000007c0W-0qfp
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 13:11:57 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id A2B591476;
	Mon, 14 Dec 2026 05:11:52 -0800 (PST)
Received: from e121740.manchester.arm.com (e121740.arm.com [10.33.8.69])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id AB30F3F632;
	Mon, 14 Dec 2026 05:11:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797253915; bh=/9qUpuVnzjWJoWejrSHv4/ckHRHmISBh2Mw008NLn7Y=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=P1RalurfbgX0lJSqEBKZQ6M88E6WOAfz3f+eLc/HHE3t8BHJ62+wFyIxL+z7o8ng+
	 D7J86+9FAOMBkhOT6kAggwDy9U0Fl/s3nY9S0Wq/OlziBstir46X/zzFfccBEyRscc
	 zfefCCqDCgu7BsyoEIIeDQ/aU52eBFfoS74/MFBs=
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
Subject: [PATCH v11 14/14] powercap: arm_scmi: Synthetic zone enable/disable
Date: Mon, 14 Dec 2026 13:10:52 +0000
Message-Id: <20261214131052.272954-15-philip.radford@arm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261214131052.272954-1-philip.radford@arm.com>
References: <20261214131052.272954-1-philip.radford@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_051156_322396_69C6A50B 
X-CRM114-Status: GOOD (  14.93  )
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

The synthetic instance root controls the same set of top-level SCMI domains
handled by the control-type enable/disable callbacks.

Add synthetic zone enabled callbacks that apply the requested state to the
instance's top-level SCMI domains using per-zone state snapshots and rollback
on failure.

Signed-off-by: Philip Radford <philip.radford@arm.com>
---
V10->V11
- added ready/remove state to reject sythetic-root enable operations during
  probe and remove
- allocate synthetic-root enable state array by pr->num_zones
V9->V10
- add synthetic-root enable helper with per-zone state snapshot and roolback
- abort synthetic-root enables writes if any root child zone is not configurable
- restore each changed child zone to its previous state on failure
---
 drivers/powercap/arm_scmi_powercap.c | 115 +++++++++++++++++++++++++++
 1 file changed, 115 insertions(+)

diff --git a/drivers/powercap/arm_scmi_powercap.c b/drivers/powercap/arm_scmi_powercap.c
index 5a2f8c3b9f17..0b1fba70f826 100644
--- a/drivers/powercap/arm_scmi_powercap.c
+++ b/drivers/powercap/arm_scmi_powercap.c
@@ -38,6 +38,8 @@ struct scmi_powercap_zone {
 };
 
 struct scmi_powercap_root {
+	bool ready;
+	bool removing;
 	struct kref kref;
 	unsigned int num_zones;
 	bool enabled;
@@ -501,10 +503,119 @@ static int instance_root_get_constraint(struct powercap_zone *pz, int cid, u64 *
 	return -EOPNOTSUPP;
 }
 
+static int scmi_powercap_set_root_children_enable_state(struct scmi_powercap_root *pr,
+							bool mode)
+{
+	struct scmi_powercap_zone_state *states;
+	struct scmi_powercap_zone *spz;
+	int nr_states = 0;
+	int i, ret = 0;
+
+	states = kcalloc(pr->num_zones, sizeof(*states), GFP_KERNEL);
+	if (!states)
+		return -ENOMEM;
+
+	for (i = 0; i < pr->num_zones; i++) {
+		spz = &pr->spzones[i];
+
+		if (!scmi_powercap_is_control_type_child(spz))
+			continue;
+
+		if (!spz->info->cpli[0].cap_config) {
+			ret = -EOPNOTSUPP;
+			goto out_free;
+		}
+
+		states[nr_states].spz = spz;
+
+		ret = powercap_ops->cap_enable_get(spz->ph, spz->info->id,
+						   &states[nr_states].prev_enabled);
+
+		if (ret)
+			goto out_free;
+
+		nr_states++;
+	}
+
+	for (i = 0; i < nr_states; i++) {
+		spz = states[i].spz;
+
+		if (states[i].prev_enabled == mode)
+			continue;
+
+		ret = powercap_ops->cap_enable_set(spz->ph, spz->info->id, mode);
+		if (ret)
+			goto revert;
+
+		states[i].changed = true;
+	}
+
+	pr->enabled = mode;
+	goto out_free;
+
+revert:
+	while (i--) {
+		spz = states[i].spz;
+
+		if (!states[i].changed)
+			continue;
+
+		powercap_ops->cap_enable_set(spz->ph, spz->info->id,
+					     states[i].prev_enabled);
+	}
+
+out_free:
+	kfree(states);
+	return ret;
+}
+
+static int instance_root_set_enable(struct powercap_zone *pz, bool mode)
+{
+	struct scmi_powercap_root *pr = to_scmi_powercap_root(pz);
+	int ret;
+
+	mutex_lock(&scmi_powercap_roots_lock);
+	if (!pr->ready || pr->removing) {
+		ret = -EBUSY;
+		goto out_unlock;
+	}
+
+	ret = scmi_powercap_set_root_children_enable_state(pr, mode);
+
+out_unlock:
+	mutex_unlock(&scmi_powercap_roots_lock);
+	return ret;
+}
+
+static int instance_root_get_enable(struct powercap_zone *pz, bool *mode)
+{
+	struct scmi_powercap_root *pr = to_scmi_powercap_root(pz);
+	int ret;
+
+	if (!mode)
+		return -EINVAL;
+
+	mutex_lock(&scmi_powercap_roots_lock);
+
+	if (!pr->ready || pr->removing) {
+		ret = -EBUSY;
+		goto out_unlock;
+	}
+	ret = scmi_powercap_read_root_children_enable_state(pr, mode);
+	if (!ret)
+		pr->enabled = *mode;
+
+out_unlock:
+	mutex_unlock(&scmi_powercap_roots_lock);
+	return ret;
+}
+
 static const struct powercap_zone_ops instance_root_ops = {
 	.get_max_power_range_uw = scmi_powercap_get_max_power_range_uw,
 	.get_power_uw = instance_root_get_power_uw,
 	.release = instance_root_release,
+	.set_enable = instance_root_set_enable,
+	.get_enable = instance_root_get_enable,
 };
 
 static const struct powercap_zone_constraint_ops instance_root_const_ops = {
@@ -814,6 +925,8 @@ static int scmi_powercap_probe(struct scmi_device *sdev)
 	if (ret)
 		goto err_unlock_unregister;
 
+	pr->ready = true;
+
 	list_add_tail(&pr->node, &scmi_powercap_roots);
 	mutex_unlock(&scmi_powercap_roots_lock);
 
@@ -835,6 +948,8 @@ static void scmi_powercap_remove(struct scmi_device *sdev)
 	struct scmi_powercap_root *pr = dev_get_drvdata(dev);
 
 	mutex_lock(&scmi_powercap_roots_lock);
+	pr->removing = true;
+	pr->ready = false;
 	list_del(&pr->node);
 	scmi_powercap_unregister_all_zones(pr);
 	mutex_unlock(&scmi_powercap_roots_lock);
-- 
2.34.1


