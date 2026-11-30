Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF54B606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 02:30:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=B1Cc/1WV;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=bAOeRQ31
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=1yM3ISVL9GDMgvESF1qUH71o7KabbkmOfn3qrqKYrQk=; b=B1Cc/1WVRsF7dO
	aVwc+k3QKX+ecJuKAntXVcWa92jt1pgbubH9EAV+ADmGO23P4nf+HUYyNP8GmQw8GVhepgC3njH54
	+0OgPwT2xrJ/ZMTuZcUYKuS2dRcEaOCD54bfP/eah4GlloAyqnkvvix42q1+8lk41fPdMFoAHo8CV
	Fn1jgPWZF/QvXQGcH5QprDB3/4n/C+KxdxyQsy+dHFoKy6RTPISZd57vRxqG/jhFTyE9IEvYZjJgn
	99mEU12YuaYSAgx0A/IrB3+FYHwGC8jj//nL7m7zxuMiopKQPhfpfNvrt+MkJI805HL/q9lkk2/gr
	1tvGMGLGNesmqnv7DrLQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXr9w-00000002xNt-3POw;
	Mon, 30 Nov 2026 02:30:28 +0000
Received: from mail-pj1-x1033.google.com ([2607:f8b0:4864:20::1033])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXr9r-00000002xKI-3OtI
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 02:30:26 +0000
Received: by mail-pj1-x1033.google.com with SMTP id 98e67ed59e1d1-3b532f8a51eso1084402a91.1
        for <linux-arm-kernel@lists.infradead.org>; Sun, 29 Nov 2026 18:30:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796005823; x=1796610623; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1yM3ISVL9GDMgvESF1qUH71o7KabbkmOfn3qrqKYrQk=;
        b=bAOeRQ31BZWuvawClEpIRWFK5IsqgTQT4MUA7oKrhX9lKa/fC8MRPIvUpQKPaN9b7q
         jEo7khh2G0dbNGMfYAYEkZmpangbx2JCwUNd372N1ado0YL3lN2EMsq4xl1+HiHQeWpZ
         3KhCdRxtFI/EED2by7nwHdIzIHtzepwQprWIzI0l1ohRpoisJHv/IV/bamOiUklNi194
         ij6fyX0oLwbYvl69ealRyaJ6Akaoof5hzvusoKK30tpJTCPn+XoP43pLBzP8hRyUtNif
         9DnJe8MrSrLGo2iYSlw+8MLPWnDbip6FU9E+GQIEcsbj01PTeGIRGavzHSTz1hbhZSZ5
         PH6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796005823; x=1796610623;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1yM3ISVL9GDMgvESF1qUH71o7KabbkmOfn3qrqKYrQk=;
        b=uXN+gBTFo3Pbg/lv3hQZ4mHFoT2xVN67nHqLZMDxscB4XLwVzsqZZXgyj1Lh/DmbUc
         qq3S1uTsDlh1h+tZRj8XkHCgJOC8PMM2JcBJtXMtQVk61Gk7/rAYhLJLmZama+M4hU5R
         yOA97FuyOSa2my76lQ2qATy+ennsTRnB5znJa4I6wj1vB3h/DfcXQSxTqShf9ssy8syd
         Jh4Qtq1rrs6K0Mjcsvu+c1w1m9LQSAstYhNttOPpHstSBaiCNyVM7kZzjYhGN8UCcKve
         8sPPQqS/RFqhNAHs/ksOPQi2GCsrc9Fn6rGjdgOhFxU6G4n7dKO3BjH+f5SxmLnYQt4k
         R51w==
X-Forwarded-Encrypted: i=1; AL+hErF6OVIGs6OoNBZ757k34eM1E+6AQqHhnfqM6PMlUtnKw23XPVs3+htLF63Dbnzv+xUTsolYTGJhRTeayonjJuFK@lists.infradead.org
X-Gm-Message-State: APuU4Z8hRMDxoteHdnbYfZUd/a/Go7t79oMDBzYc7857y8OfN07zdMtj
	t5P6vdZB7EooERem6zGACyzP9U+zxRMQxa/08uOkznlVNj6tYPbkgDV2GBbjxZPgcwQ=
X-Gm-Gg: AZFdTZfptil1k50O2gCBrQKbDhVvX6md/FQZufau1y2DwL3nP2oxW1mNcvGegyCGmO0
	yqxUnFvedME2BRTiQDF4bbcmd2VVst5MX+XdycY4bJ1mzcHGgKqyLfmHRwZq5hB46pMFaSb3lYu
	EgFNlraeK/54j4/qk76R5koMTDj4pryFNUBbw6+cEp9MV4DsQXIsye1qcCvgQ3fhlSb0/capqit
	sOLcAFRnY82JqSg9qn6/l2oW+T+M9/lgjUoBChL5L4FxZxR6BXU0jeAmf0bVblmfGAw2yBRhyvE
	HrjWR8u9rF0Wgs9bz0IGTTpWOLIor58akUvDHZO9A3XiE20OdgGg+RkjYf9h8qtZLBOfaj6XDFp
	m9CQlZ9g1MgH+LwKWudcNaRUTuPKAjIATxSn1Et9/pZpS9OOhBeoTXj6RCmsnybPYg2YHk31hh+
	FKibBe0L07d5PuhH1Qyho+Ti6f7x6pj2qzzfI/RMvtet3LDK2sJ5DzwfhjEYUzSeQRkYFq+qbJW
	F8gkZ5ZWRv8pivESnJnjOUDlP62ocbxc8LWkT+8iMjToQn0RGEn/WHrtelz8tybVeBVXc0j4nUo
	zVFXWCQ4u3HxK+pKBSYCZ8Yylbw+DPpGg7syJiBUtBfBm5yOirx+tPM46Knc4jK6y02J
X-Received: by 2002:a17:90b:4ad0:b0:3b3:cae0:2b68 with SMTP id 98e67ed59e1d1-3b41c95e7cbmr33004433a91.48.1796005822396;
        Sun, 29 Nov 2026 18:30:22 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.228])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b495035339sm37055744a91.0.2026.11.29.18.30.14
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 29 Nov 2026 18:30:22 -0800 (PST)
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
Subject: [RFC PATCH 02/13] resctrl: Add prepare, commit and abort hooks for control updates
Date: Mon, 30 Nov 2026 10:29:18 +0800
Message-Id: <20261130022929.71748-3-cuiyunhui@bytedance.com>
X-Mailer: git-send-email 2.39.2 (Apple Git-143)
In-Reply-To: <20261130022929.71748-1-cuiyunhui@bytedance.com>
References: <20261130022929.71748-1-cuiyunhui@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_183023_868923_5ABF9D16 
X-CRM114-Status: GOOD (  12.82  )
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

A schemata write may update several controllers, and allocating entries
while each controller is programmed can leave a partial update if a
later allocation fails. Add prepare, commit and abort hooks so mapping
backends can reserve all required entries before programming policies,
publish mappings after the updates succeed, and discard reservations on
failure. Identity backends use no-op hooks.

Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 arch/x86/kernel/cpu/resctrl/ctrlmondata.c | 14 +++++++++++++
 drivers/resctrl/mpam_resctrl.c            | 14 +++++++++++++
 fs/resctrl/ctrlmondata.c                  | 24 +++++++++++++++++++++--
 include/linux/resctrl.h                   |  7 +++++++
 4 files changed, 57 insertions(+), 2 deletions(-)

diff --git a/arch/x86/kernel/cpu/resctrl/ctrlmondata.c b/arch/x86/kernel/cpu/resctrl/ctrlmondata.c
index 1c2b20f623a37..f6ecbf10ca700 100644
--- a/arch/x86/kernel/cpu/resctrl/ctrlmondata.c
+++ b/arch/x86/kernel/cpu/resctrl/ctrlmondata.c
@@ -104,6 +104,20 @@ int resctrl_arch_update_io_alloc(struct rdt_resource *r, u32 physical_ctrl_id)
 	return resctrl_arch_update_domains_id(r, physical_ctrl_id);
 }
 
+int resctrl_arch_prepare_ctrl_update(u32 logical_ctrl_id)
+{
+	return 0;
+}
+
+int resctrl_arch_commit_ctrl_update(u32 logical_ctrl_id)
+{
+	return 0;
+}
+
+void resctrl_arch_abort_ctrl_update(u32 logical_ctrl_id)
+{
+}
+
 u32 resctrl_arch_get_config(struct rdt_resource *r, struct rdt_ctrl_domain *d,
 			    u32 closid, enum resctrl_conf_type type)
 {
diff --git a/drivers/resctrl/mpam_resctrl.c b/drivers/resctrl/mpam_resctrl.c
index 2cb098eaf22a1..9d34b1c214d32 100644
--- a/drivers/resctrl/mpam_resctrl.c
+++ b/drivers/resctrl/mpam_resctrl.c
@@ -1548,6 +1548,20 @@ int resctrl_arch_update_io_alloc(struct rdt_resource *r, u32 physical_ctrl_id)
 	return resctrl_arch_update_domains_id(r, physical_ctrl_id);
 }
 
+int resctrl_arch_prepare_ctrl_update(u32 logical_ctrl_id)
+{
+	return 0;
+}
+
+int resctrl_arch_commit_ctrl_update(u32 logical_ctrl_id)
+{
+	return 0;
+}
+
+void resctrl_arch_abort_ctrl_update(u32 logical_ctrl_id)
+{
+}
+
 void resctrl_arch_reset_all_ctrls(struct rdt_resource *r)
 {
 	struct mpam_resctrl_res *res;
diff --git a/fs/resctrl/ctrlmondata.c b/fs/resctrl/ctrlmondata.c
index eb3248350254b..4e95f5ded87cb 100644
--- a/fs/resctrl/ctrlmondata.c
+++ b/fs/resctrl/ctrlmondata.c
@@ -349,6 +349,12 @@ ssize_t rdtgroup_schemata_write(struct kernfs_open_file *of,
 			goto out_clear_staged;
 	}
 
+	ret = resctrl_arch_prepare_ctrl_update(rdtgrp->closid);
+	if (ret) {
+		rdt_last_cmd_printf("Failed to prepare control update: %d\n", ret);
+		goto out_clear_staged;
+	}
+
 	list_for_each_entry(s, &resctrl_schema_all, list) {
 		r = s->res;
 
@@ -360,8 +366,17 @@ ssize_t rdtgroup_schemata_write(struct kernfs_open_file *of,
 			continue;
 
 		ret = resctrl_arch_update_domains(r, rdtgrp->closid);
-		if (ret)
-			goto out_clear_staged;
+		if (ret) {
+			rdt_last_cmd_printf("Failed to update resource %s: %d\n",
+					    r->name, ret);
+			goto out_abort_update;
+		}
+	}
+
+	ret = resctrl_arch_commit_ctrl_update(rdtgrp->closid);
+	if (ret) {
+		rdt_last_cmd_printf("Failed to commit control update: %d\n", ret);
+		goto out_abort_update;
 	}
 
 	if (rdtgrp->mode == RDT_MODE_PSEUDO_LOCKSETUP) {
@@ -374,6 +389,11 @@ ssize_t rdtgroup_schemata_write(struct kernfs_open_file *of,
 		ret = rdtgroup_pseudo_lock_create(rdtgrp);
 	}
 
+	goto out_clear_staged;
+
+out_abort_update:
+	resctrl_arch_abort_ctrl_update(rdtgrp->closid);
+
 out_clear_staged:
 	rdt_staged_configs_clear();
 out_unlock:
diff --git a/include/linux/resctrl.h b/include/linux/resctrl.h
index a5e3e4b3fd836..db6558a8f47eb 100644
--- a/include/linux/resctrl.h
+++ b/include/linux/resctrl.h
@@ -417,6 +417,13 @@ int resctrl_arch_update_domains(struct rdt_resource *r, u32 logical_ctrl_id);
 
 int resctrl_arch_update_io_alloc(struct rdt_resource *r, u32 physical_ctrl_id);
 
+/* Failed prepare unwinds its reservations; later failures call abort. */
+int resctrl_arch_prepare_ctrl_update(u32 logical_ctrl_id);
+
+int resctrl_arch_commit_ctrl_update(u32 logical_ctrl_id);
+
+void resctrl_arch_abort_ctrl_update(u32 logical_ctrl_id);
+
 bool resctrl_enable_mon_event(enum resctrl_event_id eventid, bool any_cpu,
 			      unsigned int binary_bits, void *arch_priv);
 
-- 
2.39.2 (Apple Git-143)


