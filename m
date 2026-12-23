Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10D52606A333
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 03:48:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jBBlU6/U;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=azOCXkGt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=yb2NB76yrG5wAIv0e5I1skpcf/cU7A0+IysRHySUcoU=; b=jBBlU6/UCgkrEt
	hoX6fTNWplpwq53CM/61ogfvS1GBmBocf7YMhQuvZO6YzL3tmBCtGMDSC282PcJ63TeqazVPo0Vk2
	Alw47Q5GlE2j8tXGIQlEDjIyUor+KkYF5GPk6vy7GKjOkGN8loWb6DDsy3T9y/2JbFVlNHpbj1CcG
	vPnwrrBGP+T5cqnkiimU6RfnyIM8OnLTTMhXDvyfkFCSJt97P4hkaxdOfmpS9EP1R6d6QLbLAQ5hQ
	3HukluVQ4M2wbVoYg5QPzoFJxb41ZmTj/XM30fVzXLu4Ksp8dmKJ4UQQDu3VzLgF8Y05Vox3VTHGg
	1wXCunTU+1IaAWLYrDlw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgDKp-0000000CGkA-0jzQ;
	Wed, 23 Dec 2026 03:48:15 +0000
Received: from mail-pj1-x1034.google.com ([2607:f8b0:4864:20::1034])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgDJS-0000000CGA7-1KxC
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 03:46:51 +0000
Received: by mail-pj1-x1034.google.com with SMTP id 98e67ed59e1d1-3b931543721so855150a91.3
        for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 19:46:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1797997609; x=1798602409; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yb2NB76yrG5wAIv0e5I1skpcf/cU7A0+IysRHySUcoU=;
        b=azOCXkGtVFCiGTuPYQyUSdWKt956ksCxITHkieRvHRgrVfA1znlNzgisGo+I1kkfrR
         JGncVZlTJ8qTeAw3lfeHeQwZTnQgqD98cLYjnYDwV5lnmpOWCSoD49GoNq02eKlApRha
         UZ8JC3WLVOH/FlFTT5gIxYcGuqRK/IuajX/bz6uDNxow1sYTMEbirTZ0ObRFWNeNBwot
         +wQveLwULbVQc43vNMN0+SqapqmHaVf99nOlf/l4Dx0RiBAn/UcCqGb2P0Nejxp4UM+W
         Z/uQzKSJb2/MWbmDf/dgKpE4VPGtU0LbAyCEayJVxZ1AUcwHSqwsNALfA4BzGIo86GVz
         vKag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797997609; x=1798602409;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yb2NB76yrG5wAIv0e5I1skpcf/cU7A0+IysRHySUcoU=;
        b=aB25Ng9a+VGvLwkMvjMc84VCCiFkxNcyjz501WLB9wjMlL12DrFUAuqasf7JQK/1eQ
         Yu7bh3FuVqIddS4tmsJWaQYcbcdwQstxejOZWdXeBkvOc1ivWbZqhXZDzq1aEkkVQDiL
         WbadJe4Hm2cbyF62Bz7E2RGyzsl76VmFHo0ElZ5duP8dt6pu+WiJgsmmJOYRnkhWCu3J
         rGRXF47qQR24sun1ExYYAHWzK9cOduxg5Z+p8jQW1PW8etRgOnZzwQK0wEoM1NtNbiIz
         X5H5QjCUC5uFbG6y7g4cWqiXWii/JJmMw5DQlNnsQrf/SRQ8HWl7YgSOMzP97juNGIp+
         AG/A==
X-Forwarded-Encrypted: i=1; AL+hErFmPQDMrKgLLFc4ysNOvU9lpDVGvFCpHE3+U8YFKe4il7qvaL9WCPtvGvjCMURJJVIsr0HKRsDQek4rVKzJa6RT@lists.infradead.org
X-Gm-Message-State: AB4q+uEQd66mmMIxvDFxfRpZQSgq2IbU/anDW4VjXfWruYfLBIAIRk1J
	+UMrv/Mkg+uEP2IcKuOn50dL5FBCs33ilBoz2R0wVEadiEYQBcr47u8Q0Sfs8ZduoDvUFgqX0DM
	eFDOsH40=
X-Gm-Gg: AZFdTZdgjX3ImKs6Lytc4wxw9voWTE3uQMj6L6YaJj/ulzaH6e4cZvZEJrl7LvM0FDG
	4Zi5DxLO/dBy7TlKSjEKl4R+JwBK7sheXG6szNuMthN/aYEhsng13JnzomMmBklmZpoIL7Z+DQA
	OLcye3C1t3Xd//htJZwvh+K+WBPcQPKvWc3+HKZVWUs+nPQTSZfcEUtFcusH47Fx8kI3uggDhHO
	VNts6GVAWgcKYkVTPcsRNIWTkwGTo1qVvSFpk5LvcM1yQF51w7H/Ptp2K5YaMc/P6NHca62xBFP
	xwnUmg53h2sbu6wdw3+fBd9XuLa1rEl9kzQH3Dl+B/feA9PrVYY0f2924ZfbkjzGvMJrBtX7DaS
	5CH7PXZs4hFKq4+pNGyxV7HuUBRkPIXXZODAftOH4WM4T2kbtIxk4bnSuf44DzdRvtkWHC7Uq0r
	YnPqquAxI18AFEStgzhJUilfOSYWEXCbWV2wNTixl4SLuvD8Nzw/RxSv3EIcU1qDZIXAEBllFBj
	SyknXdPQAXslHk82InlOkdk3/EH5mITwAYfAwS9NHPQlbHfObNcvvdRB9c91XJLYVnw8SpnWr6b
	idAWhI/jt5oO2kh51mlqdFAH+WWQSISh2YU0z67gw/Zbw7VE9241tNyy0bZBlk/BJSFe9gnQdu3
	9rwHosOoePA8G
X-Received: by 2002:a17:90a:d884:b0:3b9:4bd7:fde8 with SMTP id 98e67ed59e1d1-3bbbaeb7ab8mr3752540a91.8.1797997300055;
        Tue, 22 Dec 2026 19:41:40 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.241])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246097e7bsm9603991b3a.4.2026.12.22.19.41.30
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 22 Dec 2026 19:41:39 -0800 (PST)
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
Subject: [RFC PATCH v2 13/25] arm_mpam: Bind a request PARTID to a policy entry
Date: Wed, 23 Dec 2026 11:39:08 +0800
Message-Id: <20261223033920.69380-14-cuiyunhui@bytedance.com>
X-Mailer: git-send-email 2.39.2 (Apple Git-143)
In-Reply-To: <20261223033920.69380-1-cuiyunhui@bytedance.com>
References: <20261223033920.69380-1-cuiyunhui@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_194650_367615_27B6571E 
X-CRM114-Status: GOOD (  18.10  )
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

A request must select the same policy entry on all MSCs in its scope.
Verify the mappings before publishing a binding and restore the previous
mappings if a write fails.

Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 drivers/resctrl/mpam_devices.c  | 199 ++++++++++++++++++++++++++++++++
 drivers/resctrl/mpam_internal.h |   5 +
 2 files changed, 204 insertions(+)

diff --git a/drivers/resctrl/mpam_devices.c b/drivers/resctrl/mpam_devices.c
index 651a65c34..7222d1138 100644
--- a/drivers/resctrl/mpam_devices.c
+++ b/drivers/resctrl/mpam_devices.c
@@ -547,6 +547,7 @@ static void mpam_init_policies(struct mpam_component *comp)
 {
 	mutex_init(&comp->policy_lock);
 	xa_init_flags(&comp->policies, XA_FLAGS_ALLOC);
+	xa_init(&comp->policy_bindings);
 }
 
 static struct mpam_component *
@@ -582,6 +583,7 @@ static void mpam_destroy_policies(struct mpam_component *comp)
 
 	xa_for_each(&comp->policies, index, policy)
 		kfree(policy);
+	xa_destroy(&comp->policy_bindings);
 	xa_destroy(&comp->policies);
 	mutex_destroy(&comp->policy_lock);
 }
@@ -2956,10 +2958,14 @@ static void mpam_build_partid_scopes(struct list_head *classes,
 		struct mpam_component *scope = NULL;
 		struct mpam_msc_ris *ris;
 
+		msc->partid_ris = NULL;
 		list_for_each_entry(ris, &msc->ris, msc_list) {
 			if (!FIELD_GET(MPAMF_IDR_HAS_PARTID_NRW, ris->idr))
 				continue;
 
+			if (!msc->partid_ris && ris->nr_intpartids)
+				msc->partid_ris = ris;
+
 			comp = mpam_partid_scope_root(ris->vmsc->comp);
 			if (scope)
 				comp->partid_scope = scope;
@@ -3063,6 +3069,199 @@ int mpam_free_policy(struct mpam_policy *policy)
 	return 0;
 }
 
+struct mpam_map_access {
+	struct mpam_msc	*msc;
+	u16		reqpartid;
+	u16		intpartid;
+	bool		write;
+};
+
+static int __mpam_access_policy_map(void *data)
+{
+	struct mpam_map_access *access = data;
+	struct mpam_msc *msc = access->msc;
+	u32 reg;
+	int ret;
+
+	guard(mutex)(&msc->part_sel_lock);
+	ret = __mpam_part_sel(msc->partid_ris->ris_idx, access->reqpartid, msc);
+	if (ret)
+		return ret;
+
+	if (access->write) {
+		reg = MPAMCFG_INTPARTID_INTERNAL | access->intpartid;
+		ret = mpam_write_partsel_reg(msc, INTPARTID, reg);
+		if (ret)
+			return ret;
+	}
+
+	ret = _mpam_read_partsel_reg(msc, MPAMCFG_INTPARTID, &reg);
+	if (ret)
+		return ret;
+
+	reg = FIELD_GET(MPAMCFG_INTPARTID_INTPARTID, reg);
+	if (access->write)
+		return reg == access->intpartid ? 0 : -EIO;
+
+	access->intpartid = reg;
+	return 0;
+}
+
+static int mpam_access_policy_map(struct mpam_msc *msc, u16 reqpartid,
+				  u16 *intpartid, bool write)
+{
+	struct mpam_map_access access = {
+		.msc = msc,
+		.reqpartid = reqpartid,
+		.intpartid = write ? *intpartid : 0,
+		.write = write,
+	};
+	int ret;
+
+	guard(mutex)(&msc->cfg_lock);
+	ret = mpam_touch_msc(msc, __mpam_access_policy_map, &access);
+	if (!ret && !write)
+		*intpartid = access.intpartid;
+
+	return ret;
+}
+
+struct mpam_map_change {
+	struct list_head	list;
+	struct mpam_msc		*msc;
+	u16			old_intpartid;
+	bool			attempted;
+};
+
+static int mpam_snapshot_policy_maps(struct mpam_component *scope,
+				     struct list_head *mscs, u16 reqpartid,
+				     struct list_head *changes)
+{
+	struct mpam_msc *msc;
+
+	list_for_each_entry_srcu(msc, mscs, all_msc_list,
+				 mscs != &mpam_all_msc || srcu_read_lock_held(&mpam_srcu)) {
+		struct mpam_map_change *change;
+		int ret;
+
+		if (!msc->partid_ris || msc->partid_ris->vmsc->comp->partid_scope != scope)
+			continue;
+		if (reqpartid > msc->partid_max)
+			return -EINVAL;
+
+		change = kzalloc_obj(*change);
+		if (!change)
+			return -ENOMEM;
+
+		change->msc = msc;
+		list_add_tail(&change->list, changes);
+		ret = mpam_access_policy_map(msc, reqpartid, &change->old_intpartid,
+					     false);
+		if (ret)
+			return ret;
+	}
+
+	return list_empty(changes) ? -ENODEV : 0;
+}
+
+static int mpam_commit_policy_maps(struct mpam_component *scope, u16 reqpartid,
+				   u16 intpartid, struct list_head *changes)
+{
+	struct mpam_map_change *change;
+	int ret;
+
+	list_for_each_entry(change, changes, list) {
+		if (change->old_intpartid == intpartid)
+			continue;
+
+		change->attempted = true;
+		ret = mpam_access_policy_map(change->msc, reqpartid, &intpartid,
+					     true);
+		if (ret)
+			goto restore;
+	}
+
+	return 0;
+
+restore:
+	/* A failed write may have reached the controller before it failed. */
+	list_for_each_entry_reverse(change, changes, list) {
+		if (!change->attempted)
+			continue;
+		if (mpam_access_policy_map(change->msc, reqpartid,
+					   &change->old_intpartid, true))
+			scope->policy_mapping_failed = true;
+	}
+
+	return scope->policy_mapping_failed ? -EIO : ret;
+}
+
+static int mpam_bind_policy_scope(struct mpam_component *comp, u16 reqpartid,
+				  struct mpam_policy *policy,
+				  struct list_head *mscs)
+{
+	struct mpam_component *scope = comp->partid_scope;
+	void *target = policy ? (void *)policy : xa_mk_value(0);
+	struct mpam_map_change *change, *tmp;
+	void *old;
+	int ret;
+	LIST_HEAD(changes);
+
+	if (!scope || !scope->scope_nr_intpartids)
+		return -EOPNOTSUPP;
+	if (!reqpartid || (policy && policy->scope != scope))
+		return -EINVAL;
+
+	guard(mutex)(&scope->policy_lock);
+	if (scope->policy_mapping_failed)
+		return -EIO;
+
+	old = xa_load(&scope->policy_bindings, reqpartid);
+	if (old == target)
+		return 0;
+
+	/* Reserve metadata before touching registers. */
+	ret = xa_reserve(&scope->policy_bindings, reqpartid, GFP_KERNEL);
+	if (ret)
+		return ret;
+
+	ret = mpam_snapshot_policy_maps(scope, mscs, reqpartid, &changes);
+	if (ret)
+		goto release;
+
+	ret = mpam_commit_policy_maps(scope, reqpartid,
+				      policy ? policy->intpartid : 0, &changes);
+	if (ret)
+		goto release;
+
+	xa_store(&scope->policy_bindings, reqpartid, target, GFP_NOWAIT);
+	if (old && !xa_is_value(old))
+		((struct mpam_policy *)old)->nr_bindings--;
+	if (policy)
+		policy->nr_bindings++;
+	goto free;
+
+release:
+	xa_release(&scope->policy_bindings, reqpartid);
+free:
+	list_for_each_entry_safe(change, tmp, &changes, list) {
+		list_del(&change->list);
+		kfree(change);
+	}
+	return ret;
+}
+
+int mpam_bind_policy(struct mpam_component *comp, u16 reqpartid,
+		     struct mpam_policy *policy)
+{
+	lockdep_assert_cpus_held();
+	if (!mpam_is_enabled())
+		return -EIO;
+
+	guard(srcu)(&mpam_srcu);
+	return mpam_bind_policy_scope(comp, reqpartid, policy, &mpam_all_msc);
+}
+
 static char *mpam_errcode_names[16] = {
 	[MPAM_ERRCODE_NONE]			= "No error",
 	[MPAM_ERRCODE_PARTID_SEL_RANGE]		= "PARTID_SEL_Range",
diff --git a/drivers/resctrl/mpam_internal.h b/drivers/resctrl/mpam_internal.h
index f09431cf8..523ed5a20 100644
--- a/drivers/resctrl/mpam_internal.h
+++ b/drivers/resctrl/mpam_internal.h
@@ -114,6 +114,8 @@ struct mpam_msc {
 
 	/* mpam_msc_ris of this component */
 	struct list_head	ris;
+	/* A narrowing RIS used to select the shared request mapping table. */
+	struct mpam_msc_ris	*partid_ris;
 
 	/*
 	 * part_sel_lock protects access to the MSC hardware registers that are
@@ -391,6 +393,7 @@ struct mpam_component {
 	/* Serializes entry ownership and binding changes in this scope. */
 	struct mutex		policy_lock;
 	struct xarray		policies;
+	struct xarray		policy_bindings;
 	bool			policy_mapping_failed;
 
 	cpumask_t		affinity;
@@ -536,6 +539,8 @@ int mpam_apply_config(struct mpam_component *comp, u16 partid,
 		      struct mpam_config *cfg);
 struct mpam_policy *mpam_alloc_policy(struct mpam_component *comp);
 int mpam_free_policy(struct mpam_policy *policy);
+int mpam_bind_policy(struct mpam_component *comp, u16 reqpartid,
+		     struct mpam_policy *policy);
 
 int mpam_msmon_read(struct mpam_component *comp, struct mon_cfg *ctx,
 		    enum mpam_device_features, u64 *val);
-- 
2.39.2 (Apple Git-143)


