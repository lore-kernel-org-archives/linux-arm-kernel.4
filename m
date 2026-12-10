Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AADC606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 08:04:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=M68M6wK7;
	dkim=pass (1024-bit key, unprotected) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=TN9IJA/1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=pmew6i7j66Weutq0IOmctJlWFA1zZpFYt6gKhOz1lKs=; b=M68M6wK7WeyTKobT1FD4cbz5sh
	jvnJl2dstpYqB0vRg3JlMf60d4Agbj4PHwgFZlslMcI4xjqaM8nTbVOd+gYs0OqXpGXG2DUwjsqAv
	69ptt0o0PjqKl7fSlgwMdWdveomz2+SKPaBTyACeiqPvL8Gi3Cw1AxqnwhCBIcK/UEf0IYK7vOPfy
	6wusQNDPFITozb7QFJlXyRKon8CYwRwG2lFtzJN1el31XBYGzJQs84WUCW8h/4Y2PjDo/dmjcT/w8
	SMWPcwSLJ3X5oc/6oBhJxDYI1JMr0m2aloYvj0HT/X5MdmtqTJ+rCatFYwdvU7pS0Tp4IXNrj6fLk
	Y+lC+3QQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbZ8x-0000000E5ws-1lLt;
	Thu, 10 Dec 2026 08:04:47 +0000
Received: from [113.46.200.225] (helo=canpmsgout10.his.huawei.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbZ8t-0000000E5w2-3YZz
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 08:04:46 +0000
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=pmew6i7j66Weutq0IOmctJlWFA1zZpFYt6gKhOz1lKs=;
	b=TN9IJA/1hJjxiodad4c16t3uQaVKidSKhZhtBsDeZZwBn28xbfkM98ndVd+K5IDuuWn5ksC/s
	CqmsGqtMoh7kwTnETtTLLK7mit/nLOpogYaIg/OmeZUQQCGaQjXGUQRuM8/VNNb9UOvzc5V52/p
	42G05o50QyfBJgb/qSmSdz8=
Received: from mail.maildlp.com (unknown [172.19.163.200])
	by canpmsgout10.his.huawei.com (SkyGuard) with ESMTPS id 4jlQDZ5qYqz1K9Cg;
	Thu, 10 Dec 2026 16:02:54 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
	by mail.maildlp.com (Postfix) with ESMTPS id 605C64056A;
	Thu, 10 Dec 2026 16:04:23 +0800 (CST)
Received: from huawei.com (10.90.53.73) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Thu, 10 Dec
 2026 16:04:22 +0800
From: Jinjie Ruan <ruanjinjie@huawei.com>
To: <ruanjinjie@huawei.com>
CC: <ben.horgan@arm.com>, <fenghuay@nvidia.com>, <gshan@redhat.com>,
	<james.morse@arm.com>, <linux-arm-kernel@lists.infradead.org>,
	<reinette.chatre@intel.com>, <tan.shaopeng@jp.fujitsu.com>,
	<zengheng4@huawei.com>
Subject: [PATCH v2] arm_mpam: resctrl: Don't free a linked domain when CDP hides the MBA controls
Date: Thu, 10 Dec 2026 16:04:32 +0800
Message-ID: <20261210080432.92096-1-ruanjinjie@huawei.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261209074242.4097495-1-ruanjinjie@huawei.com>
References: <20261209074242.4097495-1-ruanjinjie@huawei.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: kwepems100001.china.huawei.com (7.221.188.238) To
 kwepemk200008.china.huawei.com (7.202.194.74)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_000444_496230_5FD747D3 
X-CRM114-Status: GOOD (  17.52  )
X-Spam-Score: -2.0 (--)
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

The controls are hidden from resctrl, but the domains are not. Record
whether a resource was set up with controls, and use whether the domain
was created with a control part, instead of the toggled alloc_capable.
The class cannot be used for this, as monitor_init() fakes one for a
monitor-only L3.

Fixes: 6789fb99282c ("arm_mpam: resctrl: Add CDP emulation")
Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
---
v2:
- Check whether the resource was set up with controls instead of whether
  res->class is set: monitor_init() fakes the class for a monitor-only L3,
  so the previous check created a control domain there (sashiko).
---
 drivers/resctrl/mpam_internal.h |  2 ++
 drivers/resctrl/mpam_resctrl.c  | 11 +++++++----
 2 files changed, 9 insertions(+), 4 deletions(-)

diff --git a/drivers/resctrl/mpam_internal.h b/drivers/resctrl/mpam_internal.h
index 0a2f2d35871d..f3f9c63afce6 100644
--- a/drivers/resctrl/mpam_internal.h
+++ b/drivers/resctrl/mpam_internal.h
@@ -457,6 +457,8 @@ struct mpam_resctrl_res {
 	struct mpam_class	*class;
 	struct rdt_resource	resctrl_res;
 	bool			cdp_enabled;
+	/* The resource was set up with controls; CDP does not clear it. */
+	bool			ctrl_capable;
 };
 
 struct mpam_resctrl_mon {
diff --git a/drivers/resctrl/mpam_resctrl.c b/drivers/resctrl/mpam_resctrl.c
index a81adb1b1bfc..72ea84e9f600 100644
--- a/drivers/resctrl/mpam_resctrl.c
+++ b/drivers/resctrl/mpam_resctrl.c
@@ -1290,6 +1290,8 @@ static int mpam_resctrl_control_init(struct mpam_resctrl_res *res)
 		return -EINVAL;
 	}
 
+	res->ctrl_capable = true;
+
 	return 0;
 }
 
@@ -1685,7 +1687,8 @@ mpam_resctrl_alloc_domain(unsigned int cpu, struct mpam_resctrl_res *res)
 	if (!dom)
 		return ERR_PTR(-ENOMEM);
 
-	if (r->alloc_capable) {
+	/* The domain keeps its controls while CDP hides them from resctrl. */
+	if (res->ctrl_capable) {
 		dom->ctrl_comp = ctrl_comp;
 
 		ctrl_d = &dom->resctrl_ctrl_dom;
@@ -1745,7 +1748,7 @@ mpam_resctrl_alloc_domain(unsigned int cpu, struct mpam_resctrl_res *res)
 	return dom;
 
 offline_ctrl_domain:
-	if (r->alloc_capable) {
+	if (res->ctrl_capable) {
 		mpam_resctrl_offline_domain_hdr(cpu, &ctrl_d->hdr);
 		resctrl_offline_ctrl_domain(r, ctrl_d);
 	}
@@ -1824,7 +1827,7 @@ int mpam_resctrl_online_cpu(unsigned int cpu)
 			if (IS_ERR(dom))
 				return PTR_ERR(dom);
 		} else {
-			if (r->alloc_capable) {
+			if (dom->ctrl_comp) {
 				struct rdt_ctrl_domain *ctrl_d = &dom->resctrl_ctrl_dom;
 
 				mpam_resctrl_online_domain_hdr(cpu, &ctrl_d->hdr);
@@ -1864,7 +1867,7 @@ void mpam_resctrl_offline_cpu(unsigned int cpu)
 		if (WARN_ON_ONCE(!dom))
 			continue;
 
-		if (r->alloc_capable) {
+		if (dom->ctrl_comp) {
 			ctrl_d = &dom->resctrl_ctrl_dom;
 			ctrl_dom_empty = mpam_resctrl_offline_domain_hdr(cpu, &ctrl_d->hdr);
 			if (ctrl_dom_empty)
-- 
2.34.1


