Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC5E1606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 07:44:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NW7yUlDM;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=eEKksI2/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:CC:To:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=pg3UKKb6Nazv0Z+PyhNbzvWwqCeoKaorVfDiR6Ozi3c=; b=NW7yUlDMM05/FOZ3v4md/ldVQA
	yWoO7Taqhhajidjm/+E9Q8UOIBAos6BgHGdA1gOyvRqA/TpcBUtJE3E7K1XR2Yq96Xwa5eC0Q13r4
	nT2TRKLz0x4Uwq1GM0m4YcGe0CObBR/HZ2GEnwnwDkzGtQqezzEi3mtxhE3Cr71XavBtvnvZWsmYK
	cE7dXPnHwoSQR/AmJvB2IbIo9W1HHfUjgQy4bsa3YVBC2uRPQlaahEBsM4a1ZfDFcd7U+JrSjsjcm
	qxU3ex+8fC6V0cjOkcbCpXeN/hachsqF0ysKA1aOHUyoQc3c3aKopUV7zBtm4QahO8DqKcNr6Vw7G
	S/v/hV7Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbCLF-0000000B8D9-3ik0;
	Wed, 09 Dec 2026 07:43:58 +0000
Received: from canpmsgout02.his.huawei.com ([113.46.200.217])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbCK0-0000000B83N-1Q6T
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 07:42:52 +0000
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=pg3UKKb6Nazv0Z+PyhNbzvWwqCeoKaorVfDiR6Ozi3c=;
	b=eEKksI2/NvzYaPel+05K5Jw4fRs7oHqUpkuyxHL+hAGPHmh5ODeLWTDp7+6L5bVl+6G/naCZG
	B1TpiHo9PZdw5veM+YnCNWLbQBpf49biOF5+9z7EpSizsuKVi1phvhZ1x9na7uN/t6Z2XA1YDyO
	ce/hmBFzgmx2IWGWi6Lysx8=
Received: from mail.maildlp.com (unknown [172.19.162.140])
	by canpmsgout02.his.huawei.com (SkyGuard) with ESMTPS id 4jknnr4CK4zcb2j;
	Wed,  9 Dec 2026 15:41:04 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
	by mail.maildlp.com (Postfix) with ESMTPS id BC3942017D;
	Wed,  9 Dec 2026 15:42:35 +0800 (CST)
Received: from huawei.com (10.90.53.73) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Wed, 9 Dec
 2026 15:42:35 +0800
From: Jinjie Ruan <ruanjinjie@huawei.com>
To: <james.morse@arm.com>, <ben.horgan@arm.com>, <reinette.chatre@intel.com>,
	<fenghuay@nvidia.com>, <zengheng4@huawei.com>, <tan.shaopeng@jp.fujitsu.com>,
	<gshan@redhat.com>, <linux-arm-kernel@lists.infradead.org>
CC: <ruanjinjie@huawei.com>
Subject: [PATCH] arm_mpam: resctrl: Don't free a linked domain when CDP hides the MBA controls
Date: Wed, 9 Dec 2026 15:42:42 +0800
Message-ID: <20261209074242.4097495-1-ruanjinjie@huawei.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: kwepems200002.china.huawei.com (7.221.188.68) To
 kwepemk200008.china.huawei.com (7.202.194.74)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_234241_781231_DD889CA5 
X-CRM114-Status: GOOD (  16.33  )
X-Spam-Score: -2.8 (--)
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

resctrl_arch_set_cdp_enabled() clears the MBA alloc_capable while CDP is
enabled, because the bandwidth controls cannot be split between code and
data. The domain lifetime uses alloc_capable to decide whether a domain
has a control part, so while the controls are hidden:

- Offlining any CPU frees the MBA domain without unlinking its control
  header, leaving a freed entry in r->ctrl_domains. The next CPU hotplug
  operation walks that entry and dereferences a reused ctrl_comp:

  Unable to handle kernel NULL pointer dereference at 0x18
  pc : mpam_resctrl_get_domain_from_cpu+0x60
  Call trace:
   mpam_resctrl_get_domain_from_cpu
   mpam_resctrl_offline_cpu

- A CPU that comes online does not join the control domain, and a CPU
  whose domain is gone gets a new one without a control part, so the
  domain is missing from r->ctrl_domains once the controls reappear.

The controls are hidden from resctrl, but the domains are not. Use the
class that backs the resource, and whether the domain was created with a
control part, instead of the toggled alloc_capable.

Fixes: 6789fb99282c ("arm_mpam: resctrl: Add CDP emulation")
Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
---
 drivers/resctrl/mpam_resctrl.c | 19 +++++++++++++++----
 1 file changed, 15 insertions(+), 4 deletions(-)

diff --git a/drivers/resctrl/mpam_resctrl.c b/drivers/resctrl/mpam_resctrl.c
index a81adb1b1bfc..50a66acf1691 100644
--- a/drivers/resctrl/mpam_resctrl.c
+++ b/drivers/resctrl/mpam_resctrl.c
@@ -1685,7 +1685,12 @@ mpam_resctrl_alloc_domain(unsigned int cpu, struct mpam_resctrl_res *res)
 	if (!dom)
 		return ERR_PTR(-ENOMEM);
 
-	if (r->alloc_capable) {
+	/*
+	 * r->alloc_capable is cleared while CDP hides the MBA controls. The
+	 * domain still exists and must follow CPU hotplug, so use the class,
+	 * which is set for every resource that has controls.
+	 */
+	if (res->class) {
 		dom->ctrl_comp = ctrl_comp;
 
 		ctrl_d = &dom->resctrl_ctrl_dom;
@@ -1745,7 +1750,7 @@ mpam_resctrl_alloc_domain(unsigned int cpu, struct mpam_resctrl_res *res)
 	return dom;
 
 offline_ctrl_domain:
-	if (r->alloc_capable) {
+	if (res->class) {
 		mpam_resctrl_offline_domain_hdr(cpu, &ctrl_d->hdr);
 		resctrl_offline_ctrl_domain(r, ctrl_d);
 	}
@@ -1824,7 +1829,8 @@ int mpam_resctrl_online_cpu(unsigned int cpu)
 			if (IS_ERR(dom))
 				return PTR_ERR(dom);
 		} else {
-			if (r->alloc_capable) {
+			/* The domain keeps its control part while CDP hides it. */
+			if (dom->ctrl_comp) {
 				struct rdt_ctrl_domain *ctrl_d = &dom->resctrl_ctrl_dom;
 
 				mpam_resctrl_online_domain_hdr(cpu, &ctrl_d->hdr);
@@ -1864,7 +1870,12 @@ void mpam_resctrl_offline_cpu(unsigned int cpu)
 		if (WARN_ON_ONCE(!dom))
 			continue;
 
-		if (r->alloc_capable) {
+		/*
+		 * The control part exists if the domain was created with one,
+		 * even while CDP hides the controls. It has to be unlinked
+		 * before the domain is freed.
+		 */
+		if (dom->ctrl_comp) {
 			ctrl_d = &dom->resctrl_ctrl_dom;
 			ctrl_dom_empty = mpam_resctrl_offline_domain_hdr(cpu, &ctrl_d->hdr);
 			if (ctrl_dom_empty)
-- 
2.34.1


