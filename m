Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B9EE606A334
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 03:48:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Uz9MpwxY;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=RMJipo7F;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=Tepbj6cq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=XTgVQCOxEedQAoLEN6OMjnKYoxMae5EuOTNkn+82Fzs=; b=Uz9MpwxYarmuGp
	DSObiVyCAM3NulLpMZZcpgut0PDXtRk/pEDR6XBfSjPlSkdthHo6yqCoEHCgkKn1qIyQxwV8L/lXs
	inWiMfmAtrnHZdGHgnloxXTiqoaVBoD0FWFneeGqCx7XpMNCfBzOPxOYxdqsPB3LY3LuWzlZy03b/
	u2BspBzBkkRd40bYW3G64R08DqVKg6YDByyaO6stCOSZPrFf2LwMgpok08i3jeKrrwwFsBdyZo2Ox
	LgSlp0b5/27v/kp1KNwZGGC7sJxl9iAaw4B3fhtdlrJyxS/y3+DW8sDd9Kh9zX03QZ2lDbo/O9c3k
	8KiEDd268Z9wYQcn9S1w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgDKZ-0000000CGQs-1brH;
	Wed, 23 Dec 2026 03:47:59 +0000
Received: from casper.infradead.org ([2001:8b0:10b:1236::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgDDa-0000000CBnL-0Mkl
	for linux-arm-kernel@bombadil.infradead.org;
	Wed, 23 Dec 2026 03:40:52 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=XTgVQCOxEedQAoLEN6OMjnKYoxMae5EuOTNkn+82Fzs=; b=RMJipo7FJYDr7Y6MEwweJHkK3H
	NU8z4R8FvonP/BC/tr3yEZAOpQfS4Ev7kqe6R5kr688rWTWDFTaipsEo2I+uYFyTkjT7H90zpU7NJ
	sAO3Z4Bsqtd1a5f9Gx8EQH5skcy/iy423E6FFuw8+rBVgqsLSvhOM+k4mp3SkNmQ5kLRkG5jUHDfu
	5ZDwUfmEbsjF4+ZvAUmeqLtTx0bADcaaJqhofzu6i078oHFWNg6ptqGcgK2aYJpMVfkGX9lADmYgM
	YD3fYA4f7qIk/yJvNtDbnvckuDqqk+uOiW0/wxzPPYqyNE2d3QeMKmIl0/03PUt/tqrn2SFiyDOsy
	sTwTziIg==;
Received: from mail-pf1-x42d.google.com ([2607:f8b0:4864:20::42d])
	by casper.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgDDO-000000074rU-25Pe
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 03:40:41 +0000
Received: by mail-pf1-x42d.google.com with SMTP id d2e1a72fcca58-8b271e573adso690168b3a.2
        for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 19:40:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1797997232; x=1798602032; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XTgVQCOxEedQAoLEN6OMjnKYoxMae5EuOTNkn+82Fzs=;
        b=Tepbj6cq+OthMMC0b2X2fv3SB/SkdkMsQcCtgkr6Oe+wbPfZGHaJie01LdeCkc0oPV
         r52fmW/JwngenKwB+5L0JqpKdw8l4gQDFg4T6MP++Du1YngKjEj5GJeJ/VepYsrPEhrm
         Ui9RWcGdAWs08f8cN+jYm19OBXg1NybgrUWFBoiZgmANciPVBnKyJog3gKCFu/XGAI+b
         6RRbRDERYcUbr1NHNeFraJlko/3MQ48OLn4MahFy6gsAyxX2GpKzngCe64YTsxP/Wsyc
         NGYfNCWOJ/+3F3FIrciK2Pte1yP6N8FPvYo11oo+jzeMYVqY5a8jHzja1GhKz+SEIjYs
         dFIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797997232; x=1798602032;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XTgVQCOxEedQAoLEN6OMjnKYoxMae5EuOTNkn+82Fzs=;
        b=fPu8j8ygnn1wESJSye2kcV2OwMMMe7FoogIluCTl6f4pESKFQ7lAtj21J5IFJUBvCD
         6Mf9auZWn/lw9o41SWVvR011ZpGRUIs2oanBlETitfQm/391fQnV0je2YKKAkZmOHe5s
         VMR2aCIH/eqexOAi0y+NKN9vo0j5h4b+Er4lhqPP8yHqxd9K4SwnFdlzPy9txPlIzHbw
         2SSTkfZCacyWrrkoLKde6Fp+9V413mLwRiN/GheJzYoXgo6gqR8DmsWhea05bDhESl3y
         /vRgACVK0dfJ9CVxaRTyyU11hTenRXx11F1xflJaaG7TygeTadsC0VhPLtVFgPrnnTcU
         luKA==
X-Forwarded-Encrypted: i=1; AL+hErEybv9Am9LdDbQedrIkiVnvF9sxoH4mFj6KqIlA1vrA9hAIv/3Beyt7BT/0y/MYqujQeUphZgmKuNOUoYiu/JDe@lists.infradead.org
X-Gm-Message-State: AB4q+uEQi0ovrqBXVjiILkCst0YRGwHkg6p9Yg8X7kL4b43QWnyc2MRm
	Jz8m1XuO7PkoWM0LLUEzr2A/Vx3UkDFZGC61BoVkMRWmbGBcjHSC8BOFU4MVCk/YfHfXSxoXsQW
	yAbLx
X-Gm-Gg: AZFdTZckiOzrae3dFMUWZQnaPlDu9lLrOal9wlJiV1KsCzFvJDjOdrKh3UgNab9oWV2
	L5fkEna9AxeP0eDaxFatVGzGgj7frHsa6+0muNI0yuYurNx7EoxZMQ5/PddmkhAun6r3xl6jPc7
	X+T13MFlPwdUVsWMiAZKZLCPWolC7w2cnHwACWqmsm3suGbts2Hq7Pa7HuFYIddhZsWEm8swDgr
	9p3JqQg4+LudLhrGSg+Jx5fPXztkRTMoK2RywakRS92iwsBqIGxx64b3NogVZXjmM50NooDgOse
	dIapCf5A3SrTmzpCrQtpcQmsGIGKpAgxpnlY4UfiqHt7rUR0pkmie7dzxatWkoiLlgkb+3Tr8OC
	l56W0DVT/pqMTT9yg/PnGhWWLyYk4BpNhP4lVzjKtmZpg5H7O3sdI8groqb4NINGn1B0F7nt2i+
	SeY7u2vZtL3L9zPP04Nsfp4C7ABUIjEcGbb34pjI9Cc5+hortJdfmHpzUHs1BuHC6VeGVe130ct
	tHI+tzmfbI7HzGrWv0xzGdFw1cimWvrZx8Br6vAbrkxZDiRD7TJiLimtDiRTAMSjTvw68QDQBMj
	14DzHjnvnn8yhhs329ZSjNFnKKnbestBRIUdKzti/s8zZg1rd59VLhHIIh0MwgCksYJ9GhaFwuY
	s2Xxxs/AfvsaLOO07F3OKpUyuTbY+v/Ey1A==
X-Received: by 2002:a17:90b:3d92:b0:3b9:58d1:660 with SMTP id 98e67ed59e1d1-3bbbb7c3b3dmr3160833a91.37.1797997232195;
        Tue, 22 Dec 2026 19:40:32 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.241])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246097e7bsm9603991b3a.4.2026.12.22.19.40.23
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 22 Dec 2026 19:40:31 -0800 (PST)
From: Yunhui Cui <cuiyunhui@bytedance.com>
To: tony.luck@intel.com,
	reinette.chatre@intel.com,
	ben.horgan@arm.com,
	james.morse@arm.com
Cc: Dave.Martin@arm.com,
	babu.moger@amd.com,
	fustini@kernel.org,
	tglx@kernel.org,
	mingo@redhat.com,
	bp@alien8.de,
	dave.hansen@linux.intel.com,
	hpa@zytor.com,
	fenghuay@nvidia.com,
	shuah@kernel.org,
	skhan@linuxfoundation.org,
	corbet@lwn.net,
	rdunlap@infradead.org,
	brendan.higgins@linux.dev,
	david@davidgow.net,
	raemoar63@gmail.com,
	x86@kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-riscv@lists.infradead.org,
	linux-kselftest@vger.kernel.org,
	kunit-dev@googlegroups.com,
	linux-doc@vger.kernel.org
Subject: [RFC PATCH v2 06/25] resctrl: Enable named policies with -o policy
Date: Wed, 23 Dec 2026 11:39:01 +0800
Message-Id: <20261223033920.69380-7-cuiyunhui@bytedance.com>
X-Mailer: git-send-email 2.39.2 (Apple Git-143)
In-Reply-To: <20261223033920.69380-1-cuiyunhui@bytedance.com>
References: <20261223033920.69380-1-cuiyunhui@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_034035_364651_5059E88E 
X-CRM114-Status: GOOD (  17.90  )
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
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Make named policies opt-in so existing resctrl mounts retain their
allocation behavior. Policy mounts show the effective settings in
managed groups' schemata and support only shareable mode. Reject CDP and
mba_MBps until named policies can honor their allocation rules.

Pair architecture setup and cleanup with the mount lifetime, and record
cleanup failures so later mounts cannot reuse stale allocations.

Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 fs/resctrl/ctrlmondata.c |  9 ++++++++-
 fs/resctrl/internal.h    |  1 +
 fs/resctrl/policy.c      | 12 ++++++++++++
 fs/resctrl/rdtgroup.c    | 28 +++++++++++++++++++++++++++-
 include/linux/resctrl.h  |  3 +++
 5 files changed, 51 insertions(+), 2 deletions(-)

diff --git a/fs/resctrl/ctrlmondata.c b/fs/resctrl/ctrlmondata.c
index 5ca67ef8b..718cda02a 100644
--- a/fs/resctrl/ctrlmondata.c
+++ b/fs/resctrl/ctrlmondata.c
@@ -323,6 +323,12 @@ ssize_t rdtgroup_schemata_write(struct kernfs_open_file *of,
 		return -ENOENT;
 	}
 
+	if (resctrl_policy_managed(rdtgrp)) {
+		rdt_last_cmd_puts("Change the selected policies through policy\n");
+		ret = -EOPNOTSUPP;
+		goto out_unlock;
+	}
+
 	/* Valid input requires a trailing newline */
 	if (nbytes == 0 || buf[nbytes - 1] != '\n') {
 		rdt_last_cmd_puts("schemata: Invalid input\n");
@@ -449,7 +455,8 @@ int rdtgroup_schemata_show(struct kernfs_open_file *of,
 		} else {
 			closid = rdtgrp->closid;
 			list_for_each_entry(schema, &resctrl_schema_all, list) {
-				if (closid < schema->num_closid)
+				if (closid < schema->num_closid ||
+				    resctrl_policy_managed(rdtgrp))
 					show_doms(s, schema, schema->name, closid);
 			}
 		}
diff --git a/fs/resctrl/internal.h b/fs/resctrl/internal.h
index 69963fee4..cf5f5594f 100644
--- a/fs/resctrl/internal.h
+++ b/fs/resctrl/internal.h
@@ -42,6 +42,7 @@ struct rdt_fs_context {
 	bool				enable_cdpl3;
 	bool				enable_mba_mbps;
 	bool				enable_debug;
+	bool				enable_policy;
 };
 
 static inline struct rdt_fs_context *rdt_fc2context(struct fs_context *fc)
diff --git a/fs/resctrl/policy.c b/fs/resctrl/policy.c
index 42240bf80..073444dfe 100644
--- a/fs/resctrl/policy.c
+++ b/fs/resctrl/policy.c
@@ -242,6 +242,7 @@ int resctrl_policy_setup(struct kernfs_node *root)
 {
 	const struct resctrl_policy_ops *ops = resctrl_find_policy_ops();
 	struct kernfs_node *groups, *policies;
+	int ret;
 
 	lockdep_assert_held(&rdtgroup_mutex);
 	if (!ops)
@@ -256,6 +257,15 @@ int resctrl_policy_setup(struct kernfs_node *root)
 		return PTR_ERR(groups);
 	}
 
+	if (ops->enter) {
+		ret = ops->enter();
+		if (ret) {
+			kernfs_remove(groups);
+			kernfs_remove(policies);
+			return ret;
+		}
+	}
+
 	WRITE_ONCE(policy_ops, ops);
 	WRITE_ONCE(policies_dir, policies);
 	WRITE_ONCE(policy_groups_dir, groups);
@@ -938,6 +948,8 @@ void resctrl_policy_teardown(void)
 
 	list_for_each_entry_safe(policy, tmp, &resctrl_policies, list)
 		resctrl_policy_remove(policy);
+	if (policy_ops->leave && policy_ops->leave())
+		policy_cleanup_failed = true;
 	if (policy_cleanup_failed && policy_ops->disable)
 		policy_ops->disable();
 	kernfs_remove(policy_groups_dir);
diff --git a/fs/resctrl/rdtgroup.c b/fs/resctrl/rdtgroup.c
index ef61c7e8e..915785186 100644
--- a/fs/resctrl/rdtgroup.c
+++ b/fs/resctrl/rdtgroup.c
@@ -1553,6 +1553,12 @@ static ssize_t rdtgroup_mode_write(struct kernfs_open_file *of,
 
 	buf[nbytes - 1] = '\0';
 
+	if (resctrl_policy_active() && strcmp(buf, "shareable")) {
+		rdt_last_cmd_puts("Policy mounts support only shareable mode\n");
+		ret = -EOPNOTSUPP;
+		goto out;
+	}
+
 	mode = rdtgrp->mode;
 
 	if ((!strcmp(buf, "shareable") && mode == RDT_MODE_SHAREABLE) ||
@@ -3218,6 +3224,11 @@ static int rdt_get_tree(struct fs_context *fc)
 		ret = -EIO;
 		goto out;
 	}
+	if (ctx->enable_policy &&
+	    (ctx->enable_cdpl2 || ctx->enable_cdpl3 || ctx->enable_mba_mbps)) {
+		ret = invalfc(fc, "policy cannot be combined with CDP or mba_MBps");
+		goto out;
+	}
 
 	/* Avoid races from pending operations from a previous mount */
 	if (atomic_read(&rdtgroup_default.waitcount) != 0) {
@@ -3241,7 +3252,13 @@ static int rdt_get_tree(struct fs_context *fc)
 	if (ret)
 		goto out_schemata_free;
 
-	ret = closid_init(0);
+	if (ctx->enable_policy) {
+		ret = resctrl_policy_setup(rdtgroup_default.kn);
+		if (ret)
+			goto out_schemata_free;
+	}
+
+	ret = closid_init(resctrl_policy_request_count());
 	if (ret)
 		goto out_schemata_free;
 
@@ -3258,6 +3275,10 @@ static int rdt_get_tree(struct fs_context *fc)
 	if (ret < 0)
 		goto out_closid_exit;
 
+	ret = resctrl_policy_add_info(kn_info);
+	if (ret)
+		goto out_info;
+
 	if (resctrl_arch_mon_capable()) {
 		ret = mongroup_create_dir(rdtgroup_default.kn,
 					  &rdtgroup_default, "mon_groups",
@@ -3355,6 +3376,7 @@ enum rdt_param {
 	Opt_cdpl2,
 	Opt_mba_mbps,
 	Opt_debug,
+	Opt_policy,
 	nr__rdt_params
 };
 
@@ -3363,6 +3385,7 @@ static const struct fs_parameter_spec rdt_fs_parameters[] = {
 	fsparam_flag("cdpl2",		Opt_cdpl2),
 	fsparam_flag("mba_MBps",	Opt_mba_mbps),
 	fsparam_flag("debug",		Opt_debug),
+	fsparam_flag("policy",		Opt_policy),
 	{}
 };
 
@@ -3393,6 +3416,9 @@ static int rdt_parse_param(struct fs_context *fc, struct fs_parameter *param)
 	case Opt_debug:
 		ctx->enable_debug = true;
 		return 0;
+	case Opt_policy:
+		ctx->enable_policy = true;
+		return 0;
 	}
 
 	return -EINVAL;
diff --git a/include/linux/resctrl.h b/include/linux/resctrl.h
index 084d45f80..6b2a69a08 100644
--- a/include/linux/resctrl.h
+++ b/include/linux/resctrl.h
@@ -356,6 +356,9 @@ struct resctrl_policy_update {
  * retire() runs once the group has no assigned tasks or CPUs. An optional
  * retire() releases backend-only state. An optional disable() handles
  * an unrecoverable retirement failure at teardown.
+ * Optional enter() and leave() are called when the policy interface is
+ * activated and torn down. A failed enter() must undo any state it
+ * installed.
  */
 struct resctrl_policy_ops {
 	bool (*supports_domain)(struct rdt_resource *r, struct rdt_ctrl_domain *d);
-- 
2.39.2 (Apple Git-143)


