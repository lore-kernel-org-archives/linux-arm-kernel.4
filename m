Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDE64606A325
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 03:40:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=e9WefeCJ;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=WX2NNStA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=n0vTAbY13GNfvemC9nzQn109YllQkT7d3RuV7g6374U=; b=e9WefeCJSbuzM0
	xk4jKzVWa4hX5XHj8dqOxpox37sdz4ioq1XvlaazppAUPWc5wXc55m0g7f0npwtbIxaTCdNFLPsi5
	w2qw/0gdSxeeoZdmangKpyeRugnQevY5vCElK7J+vIoXUmDzZEJYsFOZewnmtGqFsSxNFeF1xhMDI
	QNg63Sj9TFTE581q3DhETqj0pylNH9l6zEl52drII4TGf0TSJMPl3k+2SWVduaWpZPviDlCECnkPC
	Ge2ghYSh6yKAEOQaNFuOf2AIET4wk0UzmhZmP9iKjnz30+ehKgEug+0I+bOj1yozz5DENNzKtogOP
	+y3ER96A7DZhaf+enSjw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXr9u-00000002xME-2ciu;
	Mon, 30 Nov 2026 02:30:26 +0000
Received: from mail-pl1-x634.google.com ([2607:f8b0:4864:20::634])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXr9i-00000002xGO-3VzN
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 02:30:20 +0000
Received: by mail-pl1-x634.google.com with SMTP id d9443c01a7336-2f07a960666so75733995ad.1
        for <linux-arm-kernel@lists.infradead.org>; Sun, 29 Nov 2026 18:30:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796005814; x=1796610614; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=n0vTAbY13GNfvemC9nzQn109YllQkT7d3RuV7g6374U=;
        b=WX2NNStAjXcv6Kh/Ls9J8rnguAlhiR/NLzKDlvdU6ORJjgM+jP2JpYVj9nNj+tqr3y
         UZdtdWTpitMcj/n4IQssXv0T2j2xs8fPRZJukR2OuSrR66eaYIoQb/uoUwm06S81IwRR
         zTX07AYZvN5lbnYdWi7+kYv6pl8hOdLvZAWOoIc8PoxyQ5gUDksDhHgM1Ze9UMiWhyil
         lZxmG56QViszbfAfywJRo71g0Yo0y17IVswWgev2RqTP9otr6tlBr5/KYcjQOeHo0AjL
         VjsEopk4BMCaUfmVQ0JczSew5+J2P7BE8XjowOBsvGjlN1kB52dQLBMnqIUC7wUsqNKa
         cu/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796005814; x=1796610614;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=n0vTAbY13GNfvemC9nzQn109YllQkT7d3RuV7g6374U=;
        b=cyo/V5eph8arTjiX0nThf6rUCIXAQCCx/9+z5hSgtjPcBP0pZwRqedHnM84PPuPcun
         NIXG2J1Wn/XJM2uoQ0k9OJH8RUFEnDbtFBOxc4QhFyUR7qoG+flKQDoC9vqU/KOuC4dp
         /u6/LOcpjkkCkbvfZSGEqF7aFODfM/nOwH5EG5WaUSkgRRnuQyzo44JQFKT1jGXv+hu4
         /x0Pf9iSI7eXL+6J8n5Jy/pj+xTkHBndSGbHUkdSwyWwIlxrltsbbQwkglUWzD6cnqFB
         NyTihB+w8daIvIljjEDZseBuA0GBFaM7rAZlgzkWVKgi24eySODe0F+qsmVWgaXb9Ia1
         vzOA==
X-Forwarded-Encrypted: i=1; AL+hErGD+XZDan/PSFYtaAOsUXsW2N2N6feLT2g85Hy9MHrnG0bjvT9ToKUJouizBprKdn7CjnXFgJHGCsld3hDdHCDq@lists.infradead.org
X-Gm-Message-State: APuU4Z8QCwPKtvncj2c225elF+f7v/PG7zRQvCbtWRQgPMVAuKWx6JpK
	q0xcJWFMIzjPs7JJDYQm13wgaAAzzlOuiQFLxpAmuOTfzf6ib2SyIS67komIpbxX/KU=
X-Gm-Gg: AZFdTZe/pY8E4InFSbVl2BvMCUKwQHNVD0OtaHAKV0qGaUPcZ5Fk5AKOFY8glAm71Vx
	M+GX1gbISfJvfTSHYoRRU9+dlXoUOkObi0ohWUv0LuWhdYgc9YpIQi6tppceg/B/JAJxCuRQuaI
	vrHYyW7U3wQ5g2jw7q7wTe5m3+SrET1I0nnYiSYVt1+22HuuKr2RSjj8H+fALVpUk7WqoYzjXN1
	BkAL7P8sT+ZTNIDKoB7X8zA2X9zFhnp5HO19pEOFIIBJuyLWCMhFnYynXASJtwMWs6XMbtIDWI6
	4wFcWnNhq89IC76KxXE4Dai2UwU1xbltnV1EeNv9z5XU4WMtALDDp2lN72AUwqeLKTAxz4Pi4eB
	/t64lq2j4NlRsLYR57zahnTOQXYqxD/1rIuCDevY2hvnS7Vk+nVZx+cA3SsVGMVqM9thT+DfDVn
	LoXASuyh4bPb4bZG2hnLx/JZrYznX/xjYDf3E2CKMk3PnC/6TBcq7o8w6mbGbIcqVxMYcDoPv47
	1Hm7HKi+SaHlBhwR1lQIpac9GPkWKhpx1ddE5mcOMQIrzggV3HgtSayFhQHo0kSogVwiC60a+Z+
	FlNT4UT2SHFukk4safMTJgZWmul8vznz4bLUXE9Q+74cbwYU4c2EKPwCQRaX/RhmbHkOkLLuKw/
	P2e2thoCoV2VLuQ==
X-Received: by 2002:a17:90b:5109:b0:3b1:82fb:7e03 with SMTP id 98e67ed59e1d1-3b41c9b25a2mr34024427a91.11.1796005813683;
        Sun, 29 Nov 2026 18:30:13 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.228])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b495035339sm37055744a91.0.2026.11.29.18.30.04
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 29 Nov 2026 18:30:13 -0800 (PST)
From: Yunhui Cui <cuiyunhui@bytedance.com>
To: tony.luck@intel.com,
	reinette.chatre@intel.com,
	ben.horgan@arm.com,
	Dave.Martin@arm.com,
	james.morse@arm.com,
	babu.moger@amd.com,
	fustini@kernel.org,
	tglx@kernel.org,
	mingo@redhat.com,
	bp@alien8.de,
	dave.hansen@linux.intel.com,
	hpa@zytor.com,
	fenghuay@nvidia.com,
	shuah@kernel.org,
	corbet@lwn.net,
	skhan@linuxfoundation.org,
	rdunlap@infradead.org,
	x86@kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-riscv@lists.infradead.org,
	linux-kselftest@vger.kernel.org,
	kunit-dev@googlegroups.com,
	linux-doc@vger.kernel.org
Cc: Yunhui Cui <cuiyunhui@bytedance.com>
Subject: [RFC PATCH 01/13] resctrl: Introduce interfaces for logical control IDs
Date: Mon, 30 Nov 2026 10:29:17 +0800
Message-Id: <20261130022929.71748-2-cuiyunhui@bytedance.com>
X-Mailer: git-send-email 2.39.2 (Apple Git-143)
In-Reply-To: <20261130022929.71748-1-cuiyunhui@bytedance.com>
References: <20261130022929.71748-1-cuiyunhui@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_183014_889007_B1FB2704 
X-CRM114-Status: GOOD (  13.70  )
X-Spam-Score: -2.1 (--)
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

resctrl currently uses a control group ID both to identify the group and
to select a hardware entry. Request-ID mapping allows these IDs to
differ, while I/O allocation continues to identify a physical entry.
Introduce separate architecture interfaces for control-group
initialization, policy updates and I/O allocation. The x86 and MPAM
backends retain their existing identity behavior.

Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 arch/x86/kernel/cpu/resctrl/ctrlmondata.c | 19 +++++++++++++++++--
 drivers/resctrl/mpam_resctrl.c            | 19 +++++++++++++++++--
 fs/resctrl/ctrlmondata.c                  |  4 ++--
 fs/resctrl/rdtgroup.c                     |  2 +-
 include/linux/resctrl.h                   |  7 ++++++-
 5 files changed, 43 insertions(+), 8 deletions(-)

diff --git a/arch/x86/kernel/cpu/resctrl/ctrlmondata.c b/arch/x86/kernel/cpu/resctrl/ctrlmondata.c
index 46ec3fa368ebf..1c2b20f623a37 100644
--- a/arch/x86/kernel/cpu/resctrl/ctrlmondata.c
+++ b/arch/x86/kernel/cpu/resctrl/ctrlmondata.c
@@ -47,7 +47,7 @@ int resctrl_arch_update_one(struct rdt_resource *r, struct rdt_ctrl_domain *d,
 	return 0;
 }
 
-int resctrl_arch_update_domains(struct rdt_resource *r, u32 closid)
+static int resctrl_arch_update_domains_id(struct rdt_resource *r, u32 id)
 {
 	struct resctrl_staged_config *cfg;
 	struct rdt_hw_ctrl_domain *hw_dom;
@@ -67,7 +67,7 @@ int resctrl_arch_update_domains(struct rdt_resource *r, u32 closid)
 			if (!cfg->have_new_ctrl)
 				continue;
 
-			idx = resctrl_get_config_index(closid, t);
+			idx = resctrl_get_config_index(id, t);
 			if (cfg->new_ctrl == hw_dom->ctrl_val[idx])
 				continue;
 			hw_dom->ctrl_val[idx] = cfg->new_ctrl;
@@ -89,6 +89,21 @@ int resctrl_arch_update_domains(struct rdt_resource *r, u32 closid)
 	return 0;
 }
 
+int resctrl_arch_init_ctrl_domains(struct rdt_resource *r, u32 logical_ctrl_id)
+{
+	return resctrl_arch_update_domains_id(r, logical_ctrl_id);
+}
+
+int resctrl_arch_update_domains(struct rdt_resource *r, u32 logical_ctrl_id)
+{
+	return resctrl_arch_update_domains_id(r, logical_ctrl_id);
+}
+
+int resctrl_arch_update_io_alloc(struct rdt_resource *r, u32 physical_ctrl_id)
+{
+	return resctrl_arch_update_domains_id(r, physical_ctrl_id);
+}
+
 u32 resctrl_arch_get_config(struct rdt_resource *r, struct rdt_ctrl_domain *d,
 			    u32 closid, enum resctrl_conf_type type)
 {
diff --git a/drivers/resctrl/mpam_resctrl.c b/drivers/resctrl/mpam_resctrl.c
index 5468367776e26..2cb098eaf22a1 100644
--- a/drivers/resctrl/mpam_resctrl.c
+++ b/drivers/resctrl/mpam_resctrl.c
@@ -1505,7 +1505,7 @@ int resctrl_arch_update_one(struct rdt_resource *r, struct rdt_ctrl_domain *d,
 	return mpam_apply_config(dom->ctrl_comp, partid, &cfg);
 }
 
-int resctrl_arch_update_domains(struct rdt_resource *r, u32 closid)
+static int resctrl_arch_update_domains_id(struct rdt_resource *r, u32 id)
 {
 	int err;
 	struct rdt_ctrl_domain *d;
@@ -1523,7 +1523,7 @@ int resctrl_arch_update_domains(struct rdt_resource *r, u32 closid)
 			if (!cfg->have_new_ctrl)
 				continue;
 
-			err = resctrl_arch_update_one(r, d, closid, t,
+			err = resctrl_arch_update_one(r, d, id, t,
 						      cfg->new_ctrl);
 			if (err)
 				return err;
@@ -1533,6 +1533,21 @@ int resctrl_arch_update_domains(struct rdt_resource *r, u32 closid)
 	return 0;
 }
 
+int resctrl_arch_init_ctrl_domains(struct rdt_resource *r, u32 logical_ctrl_id)
+{
+	return resctrl_arch_update_domains_id(r, logical_ctrl_id);
+}
+
+int resctrl_arch_update_domains(struct rdt_resource *r, u32 logical_ctrl_id)
+{
+	return resctrl_arch_update_domains_id(r, logical_ctrl_id);
+}
+
+int resctrl_arch_update_io_alloc(struct rdt_resource *r, u32 physical_ctrl_id)
+{
+	return resctrl_arch_update_domains_id(r, physical_ctrl_id);
+}
+
 void resctrl_arch_reset_all_ctrls(struct rdt_resource *r)
 {
 	struct mpam_resctrl_res *res;
diff --git a/fs/resctrl/ctrlmondata.c b/fs/resctrl/ctrlmondata.c
index a37b245fd02a0..eb3248350254b 100644
--- a/fs/resctrl/ctrlmondata.c
+++ b/fs/resctrl/ctrlmondata.c
@@ -827,7 +827,7 @@ static int resctrl_io_alloc_init_cbm(struct resctrl_schema *s, u32 closid)
 			       sizeof(d->staged_config[0]));
 	}
 
-	ret = resctrl_arch_update_domains(r, closid);
+	ret = resctrl_arch_update_io_alloc(r, closid);
 out:
 	rdt_staged_configs_clear();
 	return ret;
@@ -1058,7 +1058,7 @@ ssize_t resctrl_io_alloc_cbm_write(struct kernfs_open_file *of, char *buf,
 	if (ret)
 		goto out_clear_configs;
 
-	ret = resctrl_arch_update_domains(r, io_alloc_closid);
+	ret = resctrl_arch_update_io_alloc(r, io_alloc_closid);
 
 out_clear_configs:
 	rdt_staged_configs_clear();
diff --git a/fs/resctrl/rdtgroup.c b/fs/resctrl/rdtgroup.c
index c56cc1507c917..caa9fe68308e5 100644
--- a/fs/resctrl/rdtgroup.c
+++ b/fs/resctrl/rdtgroup.c
@@ -3861,7 +3861,7 @@ static int rdtgroup_init_alloc(struct rdtgroup *rdtgrp)
 				goto out;
 		}
 
-		ret = resctrl_arch_update_domains(r, rdtgrp->closid);
+		ret = resctrl_arch_init_ctrl_domains(r, rdtgrp->closid);
 		if (ret < 0) {
 			rdt_last_cmd_puts("Failed to initialize allocations\n");
 			goto out;
diff --git a/include/linux/resctrl.h b/include/linux/resctrl.h
index b6b4519a51908..a5e3e4b3fd836 100644
--- a/include/linux/resctrl.h
+++ b/include/linux/resctrl.h
@@ -410,7 +410,12 @@ static inline u32 resctrl_get_default_ctrl(struct rdt_resource *r)
 /* The number of closid supported by this resource regardless of CDP */
 u32 resctrl_arch_get_num_closid(struct rdt_resource *r);
 u32 resctrl_arch_system_num_rmid_idx(void);
-int resctrl_arch_update_domains(struct rdt_resource *r, u32 closid);
+
+int resctrl_arch_init_ctrl_domains(struct rdt_resource *r, u32 logical_ctrl_id);
+
+int resctrl_arch_update_domains(struct rdt_resource *r, u32 logical_ctrl_id);
+
+int resctrl_arch_update_io_alloc(struct rdt_resource *r, u32 physical_ctrl_id);
 
 bool resctrl_enable_mon_event(enum resctrl_event_id eventid, bool any_cpu,
 			      unsigned int binary_bits, void *arch_priv);
-- 
2.39.2 (Apple Git-143)


