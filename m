Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62AC4606A329
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 15:08:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PpJZWwJ7;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=dFaqFvZl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Cc:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:To:From:Reply-To:Content-Type:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=19xlacg+zMzs/edEP/gCuejgLNbDvlP9RtsYd5wLvsE=; b=PpJZWwJ7RTFvoAds/vW+3OPsaf
	/hxsGPhPfe/+QT/fi6Ako5IX77X9XzfB0b/ZX8k9OFnaEWjaWTh8vOB++9IWCW87zJKJOmIQeBQSx
	XygHvD3FVF6WWbjGRAu8fUPQOKrJ5JVCDJrL0hntqpC5j277ngiOvdd1Ilm/NDSsASX4WVzcvIVQH
	vpivWeBBkOHXK2A1CygyXUHGCRVUvz8H/XvKkfBACtd8rxeNRkN5v6CFFIuA2SidUX+J2jP+8LEvl
	6LPDae8cOX0c5GTm/2h+Jyay0cKpaR1dY/b6JMMNictdW+vYxOkAg8M4/KHgh9xv+fEFsclLOe39d
	6c08ryzg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd7ex-00000007yjb-1FAt;
	Mon, 14 Dec 2026 15:08:15 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd7em-00000007ycL-1H7P
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 15:08:05 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id E07F6143D;
	Mon, 14 Dec 2026 07:08:00 -0800 (PST)
Received: from e142021.fritz.box (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 0B57D3F632;
	Mon, 14 Dec 2026 07:07:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797260883; bh=pgSSbr538H8Lr6bqsDvWMkbmvWxyI69aGRaVioSEvO4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=dFaqFvZlJZM4hjw70EeEOTVFalk//5kMuEu+cStH6CDUliIj9pURcSGzzVzd3m0SM
	 C7wzZYhSCqFCxDto+cWfeZR7PhL57rTVWh9T575wSqYpGrJzAQQ6M2N+MPPmBhF+fk
	 +E7HND0EkgDJxay81hh4W77Ybw/VPT3ltzw05J5w=
From: Andre Przywara <andre.przywara@arm.com>
To: Mark Rutland <mark.rutland@arm.com>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	Sudeep Holla <sudeep.holla@kernel.org>
Subject: [PATCH v6 4/6] firmware: smccc: lfa: Add auto_activate sysfs file
Date: Mon, 14 Dec 2026 16:07:31 +0100
Message-ID: <20261214150734.984329-5-andre.przywara@arm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261214150734.984329-1-andre.przywara@arm.com>
References: <20261214150734.984329-1-andre.przywara@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_070804_419399_BA9CFD95 
X-CRM114-Status: GOOD (  16.67  )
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
Cc: Conor Dooley <conor+dt@kernel.org>, vsethi@nvidia.com, Salman Nabi <salman.nabi@arm.com>, Rob Herring <robh@kernel.org>, Jiangtian Feng <jiangtianfeng@linux.alibaba.com>, Varun Wadekar <vwadekar@nvidia.com>, linux-kernel@vger.kernel.org, Trilok Soni <trilokkumar.soni@oss.qualcomm.com>, devicetree@vger.kernel.org, Nirmoy Das <nirmoyd@nvidia.com>, Krzysztof Kozlowski <krzk+dt@kernel.org>, linux-arm-kernel@lists.infradead.org
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The Arm LFA spec places control over the actual activation process in
the hands of the non-secure host OS. An platform initiated interrupt or
notification signals the availability of an updateable firmware image,
but does not necessarily need to trigger it automatically.

Add a sysfs control file that guards such automatic activation. If an
administrator wants to allow automatic platform initiated updates, they
can activate that by echoing a "1" into the auto_activate file in the
respective sysfs directory. Any incoming notification would then result
in the activation triggered.

Signed-off-by: Andre Przywara <andre.przywara@arm.com>
---
 drivers/firmware/smccc/lfa_fw.c | 53 ++++++++++++++++++++++++++-------
 1 file changed, 43 insertions(+), 10 deletions(-)

diff --git a/drivers/firmware/smccc/lfa_fw.c b/drivers/firmware/smccc/lfa_fw.c
index 49a380fdf7111..067747c3a320c 100644
--- a/drivers/firmware/smccc/lfa_fw.c
+++ b/drivers/firmware/smccc/lfa_fw.c
@@ -150,6 +150,7 @@ enum component_attr_names {
 	LFA_ATTR_FORCE_CPU_RENDEZVOUS,
 	LFA_ATTR_ACTIVATE,
 	LFA_ATTR_CANCEL,
+	LFA_ATTR_AUTO_ACTIVATE,
 	LFA_ATTR_NR_ATTRS
 };
 
@@ -164,6 +165,7 @@ struct fw_component {
 	bool cpu_rendezvous;
 	bool cpu_rendezvous_forced;
 	bool use_cpu_rendezvous;
+	bool auto_activate;
 };
 
 static struct fw_component *kobj_to_fw_component(struct kobject *kobj)
@@ -313,6 +315,7 @@ static int enum_fw_components(int num_of_components, struct list_head *new_list,
 				break;
 
 			comp->cpu_rendezvous_forced = true;
+			comp->auto_activate = false;
 			set_component_flags(comp, i, res.a3, res.a4, res.a5);
 			list_add_tail(&comp->kobj.entry, new_list);
 
@@ -858,6 +861,28 @@ static ssize_t cancel_store(struct kobject *kobj, struct kobj_attribute *attr,
 	return count;
 }
 
+static ssize_t auto_activate_store(struct kobject *kobj,
+				   struct kobj_attribute *attr,
+				   const char *buf, size_t count)
+{
+	struct fw_component *comp = kobj_to_fw_component(kobj);
+	int ret;
+
+	ret = kstrtobool(buf, &comp->auto_activate);
+	if (ret)
+		return ret;
+
+	return count;
+}
+
+static ssize_t auto_activate_show(struct kobject *kobj,
+				  struct kobj_attribute *attr, char *buf)
+{
+	struct fw_component *comp = kobj_to_fw_component(kobj);
+
+	return sysfs_emit(buf, "%d\n", comp->auto_activate);
+}
+
 static struct kobj_attribute comp_attrs_group[LFA_ATTR_NR_ATTRS] = {
 	[LFA_ATTR_CURRENT_VERSION]	= __ATTR_RO(current_version),
 	[LFA_ATTR_PENDING_VERSION]	= __ATTR_RO(pending_version),
@@ -867,7 +892,8 @@ static struct kobj_attribute comp_attrs_group[LFA_ATTR_NR_ATTRS] = {
 	[LFA_ATTR_CPU_RENDEZVOUS]	= __ATTR_RO(cpu_rendezvous),
 	[LFA_ATTR_FORCE_CPU_RENDEZVOUS]	= __ATTR_RW(force_cpu_rendezvous),
 	[LFA_ATTR_ACTIVATE]		= __ATTR_WO(activate),
-	[LFA_ATTR_CANCEL]		= __ATTR_WO(cancel)
+	[LFA_ATTR_CANCEL]		= __ATTR_WO(cancel),
+	[LFA_ATTR_AUTO_ACTIVATE]	= __ATTR_RW(auto_activate),
 };
 
 static void init_component_default_attrs(void)
@@ -901,11 +927,11 @@ static void clean_fw_components_tree(void)
 
 /*
  * Iterate over all FW components and trigger activation of all activatible and
- * pending components.
- * Since we would need to re-enumerate the list of all components after a
- * successful activation, and this could trigger infinite loops if a firmware
- * component still appears as pending, we create an array of update candidates
- * first, then activate each one of them.
+ * pending components, but only if automatic activation for that component is
+ * allowed. Since we would need to re-enumerate the list of all components
+ * after a successful activation, and this could trigger infinite loops if a
+ * firmware component still appears as pending, we create an array of update
+ * candidates first, then activate each one of them.
  */
 static void activate_pending_components(void)
 {
@@ -941,10 +967,12 @@ static void activate_pending_components(void)
 		ret = _update_fw_component_pending(comp);
 		if (!ret && comp->activation_capable &&
 		    comp->activation_pending) {
-			kobject_get(&comp->kobj);
-			all_comps[nr_comps] = comp;
-			need_uevent[nr_comps] = !before;
-			nr_comps++;
+			if (!before || comp->auto_activate) {
+				kobject_get(&comp->kobj);
+				all_comps[nr_comps] = comp;
+				need_uevent[nr_comps] = !before;
+				nr_comps++;
+			}
 		}
 	}
 	spin_unlock(&lfa_kset->list_lock);
@@ -956,6 +984,11 @@ static void activate_pending_components(void)
 		if (need_uevent[i])
 			kobject_uevent(&comp->kobj, KOBJ_CHANGE);
 
+		if (!comp->auto_activate) {
+			kobject_put(&comp->kobj);
+			continue;
+		}
+
 		ret = prime_fw_component(comp);
 		if (ret) {
 			pr_warn("LFA: LFA_PRIME failed for component %s\n",
-- 
2.43.0


