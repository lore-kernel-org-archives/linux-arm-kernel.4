Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42205606A336
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 03:48:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=u1Fi7eOh;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=OPCUrhVe;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=VQcE2WY0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=irzzhUn3dg+8oqnIbd9ByvN9sF8QHDFN7rkvQ6wFGZI=; b=u1Fi7eOh3+aEdw
	bX8LKA8E9QFReWHpUoxzTMtjHhuFgUT79TMFtkUPuqkZaFA3sccXmB3sYsQqPoTKFH/UnpEhdF7X8
	QK0Gw9or4PzIyRXropsUepBy5024SbpXzTSzmz88vy+gr4f+HrWhyebrwOVPd3/Y+0l090XZRlmCt
	LtfavjJe1/neEcLkCal7i8Lwc5oab1CMf3IESU4eC/gzAZSSrTVbA6AcVi1IBgLumd2w/OVV/uT94
	zEHKBwBKOkOCqCpbGe2ogmoWtDKYnS9woMPGllGinRyCo4TabXUWxl+aP8Q75pExxW31HUv2ayZ+T
	hmAYeqhbc6YVvzLQMI6A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgDKa-0000000CGSg-1erl;
	Wed, 23 Dec 2026 03:48:00 +0000
Received: from casper.infradead.org ([2001:8b0:10b:1236::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgDFV-0000000CEMH-1D0M
	for linux-arm-kernel@bombadil.infradead.org;
	Wed, 23 Dec 2026 03:42:45 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=irzzhUn3dg+8oqnIbd9ByvN9sF8QHDFN7rkvQ6wFGZI=; b=OPCUrhVey1pKGoRe7XBEcaaxdq
	QlJWbz1e1mikMId0E6REh3af2Tm89A20lI3J/oN9GR1Qv0fTVEWEvayFpvBCpDaqxdYrju0PQ0BZ2
	GpMTYIyiviwXalpAwtdNGgxySdHqDyN59xpuyrSC1xN9dA6RKUxPXg+yTWc91iQUJmB3X5DRI2JA9
	Nk3Hy2ALYyoo391apHCJmhMmZZAMliZWKpA2MGvjld4XOMfCPEPggVBosPaBGIycLDhXKfVs35K6y
	9kIpRe5hJumQrgIgwjLK61ZarFaN9HpZnLVx4KthEDkFZR3WTURS7VYiNc+fdiGBNf4VCWDovG4SL
	lirjwKBQ==;
Received: from mail-pf1-x429.google.com ([2607:f8b0:4864:20::429])
	by casper.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgDFP-000000075YO-2YtR
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 03:42:41 +0000
Received: by mail-pf1-x429.google.com with SMTP id d2e1a72fcca58-8dc85e3adb1so685106b3a.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 19:42:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1797997357; x=1798602157; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=irzzhUn3dg+8oqnIbd9ByvN9sF8QHDFN7rkvQ6wFGZI=;
        b=VQcE2WY0kJR9MdsqLLXPb0G632pvA83BuDKQh4+qbG7t3+ThGgCrf6LFUkU5rdzJQV
         xowJZIPG+YIoNpZTkhnSwikVREmdv9pQaB0FOt3aUl8cFQnAeAclj+UJnBzfOh6Imyl3
         hOuB/UojlwOkoi4GwvqDb+b0rESbldYw9NqtPVspUhGbUds5Ej4U++8btodYuu9cWrqH
         UVSJoidWIvJ0a51mJ9CagXPJKcrOrnUQqfN27DbTDyffO5HlWVMn2V6pPhTJd7Wy4QhI
         gxfT7SDKTw47rfkcxjKceMOpgWlPVqVnB6C1I9nwSjiSkPnEKaMqu+7sw23bV8i2wRn0
         q5Yg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797997357; x=1798602157;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=irzzhUn3dg+8oqnIbd9ByvN9sF8QHDFN7rkvQ6wFGZI=;
        b=v7EohKSFZru4vTtNo+syjDcB5Me5rkipZntqMXNBgDJLW2oKOG1kC8bihgq9uL2fli
         zVPkmcjUmooKqrGj/zAkHDMCvKUY6nj1ROTvzePej/vBrKOau2vUTLDbeh/NfdmpZ8VS
         bozd9L5ZpH2TSedd81H6CZ4kT8QzyxBF8IIge52i/QGplRmHMyuDS+CxgDDWgNplraVs
         Lo8pLgEWcwEadPdHSxil3/Idk3LgaQVdAoPOIJSwS/QQhTuzxIfyqIG+ReWPvjXR7XXn
         k/160e/yZjGSWJnQUdELt5mT/Tov6uiL602hiqES6AXfwEA8sN1cu7W4QihR1BHg5cjN
         U5kw==
X-Forwarded-Encrypted: i=1; AL+hErHpwX2nGFH8olBud4vAI+pjYaLuVmD7csMZniIPA9OUi55To6zWpEBTmFVhZYJP1OMGSxPyZTduTybdRGtpM3j2@lists.infradead.org
X-Gm-Message-State: AB4q+uFh6JH9BGIBOATe3Ce54pLLxPoGRBWF8JiVqRPLXApRkUYSxZND
	qdsLkuKqY7Tl9KxDKebIkzKHw+Ye3gxl4fAmRV/qGhwsCbtfw0zhOKYmRuo2Fcpma3I=
X-Gm-Gg: AZFdTZeBTm2r8LWHXt3z7c9fMZF/3JNk95XMuj4mgIab1QPPjze3PUVj1ZjC82zZU2Z
	ZDDRuZqxNxmBcZlgT7uxKDGnvWwe8F2cUIquYpk2Z1zR5TJyXOGf104FlsDEtljFePexhkdVPwr
	A8bf8/k3wSR9YmANsOLwt9sLqpamOEl813MkVJWC9c0ck7aJhgeUPCumNNJczmkn0ljleoG+NUR
	pZi49TXv2jWknMhS0Y5txNM1WynfgOeGa4Xb5DqNx1/8FVSj7RGxZMJp+HvvdiN7CHz6yyvOo+7
	klNeAUSV9L21ZcWr78Lyon/WIOUTZ8pF57tlmYqih5iCKTzkOGj2fzfyAt6Vz0Aj6TQeDYiIyxo
	pSwqHxayrNXaCHfYCRmAfneXWlsgXatfNm78AhOeLD4109ZmQ7CxOjdJAElN3Q9L3avlyvYcM42
	D/UyMnLKtUMxUbEprYMTg07ZSe5uAtSdyVBAOlLS+HKLpLzUAcmou4YQrJCQYFuusF+q6g2lDFx
	wMfWwwGVhfQmmteea60ZispJt7isVO3WEnRKTtPkp2jnUCVUVHxDo29wwEIDvfTsHR0+ucHY3Md
	ih2U/IWA0Qx6+CBnDKDZs7Bq+Mb+Nm8Gd1ZbxkVuhhCD07Semuriw/yiKrwlSj23ijno02Qm0bG
	C23HME+DkCiKL
X-Received: by 2002:a05:6a00:1816:b0:8e0:632:bfe with SMTP id d2e1a72fcca58-8f274b9f829mr3708643b3a.8.1797997357210;
        Tue, 22 Dec 2026 19:42:37 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.241])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246097e7bsm9603991b3a.4.2026.12.22.19.42.28
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 22 Dec 2026 19:42:36 -0800 (PST)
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
Subject: [RFC PATCH v2 19/25] arm_mpam: Reuse entries with matching policy settings
Date: Wed, 23 Dec 2026 11:39:14 +0800
Message-Id: <20261223033920.69380-20-cuiyunhui@bytedance.com>
X-Mailer: git-send-email 2.39.2 (Apple Git-143)
In-Reply-To: <20261223033920.69380-1-cuiyunhui@bytedance.com>
References: <20261223033920.69380-1-cuiyunhui@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_034239_680408_1BB044A4 
X-CRM114-Status: GOOD (  19.54  )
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

Groups can reach identical allocation settings through different policy
selections. Reuse entries with matching effective settings to conserve
the limited internal PARTIDs in each scope.

Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 drivers/resctrl/mpam_devices.c  | 165 +++++++++++++++++++++++++++-----
 drivers/resctrl/mpam_internal.h |  10 ++
 2 files changed, 151 insertions(+), 24 deletions(-)

diff --git a/drivers/resctrl/mpam_devices.c b/drivers/resctrl/mpam_devices.c
index dac19c62c..bf209ddff 100644
--- a/drivers/resctrl/mpam_devices.c
+++ b/drivers/resctrl/mpam_devices.c
@@ -3133,9 +3133,8 @@ static u16 mpam_limit_policy_partids(struct list_head *mscs, u16 legacy_max)
  * Allocate at the same internal index on all MSCs in a scope. Index zero
  * belongs to its default policy. A request PARTID is allocated separately.
  */
-struct mpam_policy *mpam_alloc_policy(struct mpam_component *comp)
+static struct mpam_policy *mpam_alloc_policy_locked(struct mpam_component *scope)
 {
-	struct mpam_component *scope = comp->partid_scope;
 	struct mpam_policy *policy;
 	u32 intpartid;
 	int ret;
@@ -3145,7 +3144,7 @@ struct mpam_policy *mpam_alloc_policy(struct mpam_component *comp)
 	if (scope->scope_nr_intpartids == 1)
 		return ERR_PTR(-ENOSPC);
 
-	guard(mutex)(&mpam_policy_lock);
+	lockdep_assert_held(&mpam_policy_lock);
 	if (scope->policy_mapping_failed)
 		return ERR_PTR(-EIO);
 
@@ -3167,6 +3166,12 @@ struct mpam_policy *mpam_alloc_policy(struct mpam_component *comp)
 	return policy;
 }
 
+struct mpam_policy *mpam_alloc_policy(struct mpam_component *comp)
+{
+	guard(mutex)(&mpam_policy_lock);
+	return mpam_alloc_policy_locked(comp->partid_scope);
+}
+
 int mpam_free_policy(struct mpam_policy *policy)
 {
 	struct mpam_component *scope = policy->scope;
@@ -4255,56 +4260,168 @@ static bool mpam_replay_msc_policies(struct mpam_msc *msc)
 	return true;
 }
 
-static int mpam_init_policy_configs(struct mpam_policy *policy,
-				    struct mpam_component *target,
-				    const struct mpam_config *cfg,
-				    struct list_head *classes)
+static int mpam_build_policy_configs(struct mpam_component *scope,
+				     const struct mpam_policy_control *controls,
+				     unsigned int count, struct list_head *classes,
+				     struct list_head *configs)
 {
 	struct mpam_policy_config *config;
 	struct mpam_component *comp;
 	struct mpam_class *class;
-	LIST_HEAD(configs);
-	int ret = -ENOMEM;
+	unsigned int i;
 
 	list_for_each_entry_srcu(class, classes, classes_list,
 				 classes != &mpam_classes || srcu_read_lock_held(&mpam_srcu)) {
 		list_for_each_entry_srcu(comp, &class->components, class_list,
 					 classes != &mpam_classes ||
 					 srcu_read_lock_held(&mpam_srcu)) {
-			if (comp->partid_scope != policy->scope)
+			if (comp->partid_scope != scope)
 				continue;
 
 			config = kzalloc_obj(*config);
 			if (!config)
-				goto out;
+				return -ENOMEM;
 			config->comp = comp;
 			config->cfg = comp->cfg[0];
-			if (comp == target)
-				mpam_update_config(&config->cfg, cfg);
-			list_add_tail(&config->list, &configs);
+			for (i = 0; i < count; i++)
+				if (controls[i].comp == comp)
+					mpam_update_config(&config->cfg, &controls[i].cfg);
+			list_add_tail(&config->list, configs);
 		}
 	}
 
-	/*
-	 * The entry cannot be bound yet. Initialize all its controls before
-	 * publishing the configuration, including controls sharing the same
-	 * mapping but omitted from this write.
-	 */
-	list_for_each_entry(config, &configs, list) {
+	return list_empty(configs) ? -ENODEV : 0;
+}
+
+static int mpam_program_policy_configs(struct mpam_policy *policy,
+				       struct list_head *configs)
+{
+	struct mpam_policy_config *config;
+	int ret;
+
+	/* Program every shared control before publishing the entry. */
+	list_for_each_entry(config, configs, list) {
 		ret = mpam_write_policy_config(config->comp, policy->intpartid,
 					       &config->cfg);
 		if (ret)
-			goto out;
+			return ret;
 	}
-
-	list_splice_init(&configs, &policy->configs);
+	list_splice_init(configs, &policy->configs);
 	return 0;
+}
 
-out:
+static int mpam_init_policy_configs(struct mpam_policy *policy,
+				    struct mpam_component *target,
+				    const struct mpam_config *cfg,
+				    struct list_head *classes)
+{
+	struct mpam_policy_control control = { .comp = target, .cfg = *cfg };
+	LIST_HEAD(configs);
+	int ret;
+
+	ret = mpam_build_policy_configs(policy->scope, &control, 1, classes, &configs);
+	if (!ret)
+		ret = mpam_program_policy_configs(policy, &configs);
 	mpam_free_policy_configs(&configs);
 	return ret;
 }
 
+static bool mpam_policy_configs_match(struct list_head *left,
+				      struct list_head *right)
+{
+	struct mpam_policy_config *a, *b;
+
+	b = list_first_entry(right, struct mpam_policy_config, list);
+	list_for_each_entry(a, left, list) {
+		struct mpam_config cfg = a->cfg;
+
+		if (list_entry_is_head(b, right, list) || a->comp != b->comp ||
+		    !bitmap_equal(a->cfg.features, b->cfg.features, MPAM_FEATURE_LAST) ||
+		    mpam_update_config(&cfg, &b->cfg))
+			return false;
+		b = list_next_entry(b, list);
+	}
+	return list_entry_is_head(b, right, list);
+}
+
+static struct mpam_policy *
+mpam_get_shared_policy_locked(struct mpam_component *scope,
+			      const struct mpam_policy_control *controls,
+			      unsigned int count, struct list_head *classes)
+{
+	struct mpam_policy *policy;
+	unsigned long index;
+	unsigned int i;
+	LIST_HEAD(configs);
+	int ret;
+
+	lockdep_assert_held(&mpam_policy_lock);
+	if (scope->policy_mapping_failed)
+		return ERR_PTR(-EIO);
+
+	for (i = 0; i < count; i++)
+		if (controls[i].comp->partid_scope == scope)
+			break;
+	if (i == count)
+		return NULL;
+
+	ret = mpam_build_policy_configs(scope, controls, count, classes, &configs);
+	if (ret) {
+		policy = ERR_PTR(ret);
+		goto out;
+	}
+
+	xa_for_each(&scope->policies, index, policy)
+		if (policy->shared && mpam_policy_configs_match(&policy->configs, &configs))
+			goto out;
+
+	policy = mpam_alloc_policy_locked(scope);
+	if (IS_ERR(policy))
+		goto out;
+
+	ret = mpam_program_policy_configs(policy, &configs);
+	if (ret) {
+		xa_erase(&scope->policies, policy->intpartid);
+		mpam_destroy_policy(policy);
+		policy = ERR_PTR(ret);
+	} else {
+		policy->shared = true;
+	}
+
+out:
+	mpam_free_policy_configs(&configs);
+	return policy;
+}
+
+struct mpam_policy *mpam_get_shared_policy(struct mpam_component *scope,
+					   const struct mpam_policy_control *controls,
+					   unsigned int count)
+{
+	lockdep_assert_cpus_held();
+	if (!mpam_is_enabled())
+		return ERR_PTR(-EIO);
+	guard(srcu)(&mpam_srcu);
+	guard(mutex)(&mpam_policy_lock);
+	return mpam_get_shared_policy_locked(scope, controls, count, &mpam_classes);
+}
+
+void mpam_free_unused_policies(struct mpam_component *scope)
+{
+	struct mpam_policy *policy;
+	unsigned long index;
+
+	guard(mutex)(&mpam_policy_lock);
+	if (scope->policy_mapping_failed)
+		return;
+
+	xa_for_each(&scope->policies, index, policy) {
+		if (!policy->shared || policy->nr_bindings)
+			continue;
+		xa_erase(&scope->policies, index);
+		mpam_destroy_policy(policy);
+	}
+}
+
 static int mpam_configure_policy_scope(struct mpam_policy *policy,
 				       struct mpam_component *comp,
 				       const struct mpam_config *cfg,
diff --git a/drivers/resctrl/mpam_internal.h b/drivers/resctrl/mpam_internal.h
index 610a140c1..60bd83393 100644
--- a/drivers/resctrl/mpam_internal.h
+++ b/drivers/resctrl/mpam_internal.h
@@ -379,6 +379,7 @@ struct mpam_policy {
 	struct list_head	configs;
 	u16			intpartid;
 	unsigned int		nr_bindings;
+	bool			shared;
 };
 
 struct mpam_policy_selection {
@@ -386,6 +387,11 @@ struct mpam_policy_selection {
 	struct mpam_policy	*policy;
 };
 
+struct mpam_policy_control {
+	struct mpam_component	*comp;
+	struct mpam_config	cfg;
+};
+
 struct mpam_component {
 	u32			comp_id;
 
@@ -553,6 +559,10 @@ int mpam_bind_policy(struct mpam_component *comp, u16 reqpartid,
 		     struct mpam_policy *policy);
 int mpam_unbind_policy(struct mpam_component *comp, u16 reqpartid);
 void mpam_policy_disable(void);
+struct mpam_policy *mpam_get_shared_policy(struct mpam_component *scope,
+					   const struct mpam_policy_control *controls,
+					   unsigned int count);
+void mpam_free_unused_policies(struct mpam_component *scope);
 int mpam_change_policy_bindings(u16 reqpartid,
 				const struct mpam_policy_selection *selection,
 				unsigned int nr_selections, bool unbind);
-- 
2.39.2 (Apple Git-143)


