Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B00BC606A334
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 03:48:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=c5+/xJVv;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=ahZLppPF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=mIRcGIYRvodLMaQIC/y2dYcKBPh8TspH3L/gVo0rGTA=; b=c5+/xJVvduT5Ut
	kcMhRXA5oQJjdD5PODo4jZNFDk6IGjcFqYYo6YYKuzrZDaoDVlAI7bOswo/0jha7NIdZR8JLNL47X
	eQ/e5r+wA+Z8kSmEoR8vp83yTKDWVPL0lHiQucyHfEcmpTao2xW1DMlrNusHWbxYxpJHOLXYzmnYm
	z3kUE2OIna+TgWJ1k99epVtOSsGAHM37Bhlay26lBU8v8+6n8BXO7dTkxGXuepZdrto4tDlwlPT3J
	dv/aU41f6edKzhmBck2/nep8GxVsu9a2AzC8t7/fnVPA5PkupfB/QKU3nYET5h6OUrvKQse2dXwrT
	m4Pw55m87klJp3oW5//w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgDKr-0000000CGpZ-2NAd;
	Wed, 23 Dec 2026 03:48:17 +0000
Received: from mail-vs1-xe2d.google.com ([2607:f8b0:4864:20::e2d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgDKW-0000000CGPH-2Dnp
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 03:47:57 +0000
Received: by mail-vs1-xe2d.google.com with SMTP id ada2fe7eead31-7db1ef651e3so729892137.2
        for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 19:47:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1797997675; x=1798602475; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mIRcGIYRvodLMaQIC/y2dYcKBPh8TspH3L/gVo0rGTA=;
        b=ahZLppPFRgV85Ad+zjd2cjSYytyU+VUmZZxxg0kwWUVg9CG7l9cHkt2CbS3qCfwr82
         ETp1JADmzfm6SQPUgiOXnqUbWkAsy8sEpdikseXCSluThE/Znji2ZilUrzTa0Z1iphHd
         BwuuUJe/Yqh0G3Y4GPiS7O5VAdKV9cfgZtqOXn6e0HDapv/+FvKPx9xF3p83emwbnB7v
         ne/Je6f4K/Nh+wHSBoRKnASqauWpIuWDoksRJMUydxFjUacvQzq7Bj7YBJBLPSnp4JVD
         Vi1rCVDCotdAN3WP0XU7ut5npckriZfq3yzfLlUCIfDxRdKkM2WA1Hqghauw7l9/3i3k
         PfGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797997675; x=1798602475;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mIRcGIYRvodLMaQIC/y2dYcKBPh8TspH3L/gVo0rGTA=;
        b=VrnIbbZakX3x5ohHzjNI1QZUgzx0JN06nSDceL6TcPtBVIfPtsCz77nbig0e3YAhv5
         GArYYcaf+Vk0S9N3KXBGXrRLO9D21UWy88SJsLrCMPVdgxwj9UvPltS0e4QqHsACY+qh
         YkVyKSNur78Pf2smo400/HL9vcqD6NBNV1EPPgodBTqK2bdeOxQy2m09xV1lubibc6T4
         lRMGt3yzkVQLexOLBs8rNvdm2fzKfKNTVVS2GtLO5dVVDOBjxj7v5sVJ2DC1Dtv9jW5G
         6YPG19b1gvbJTWOPw2EjQ1kk7pjdQ7SHK2xKafehhX9rlFnNLCv2mu07nNd6y+ncQI71
         pLWA==
X-Forwarded-Encrypted: i=1; AL+hErFp8vidYTuRmQwQ/KqYoWeD/NHQg19ZJJ+KT3lSvC5KDh2pZ4F3utUjjpyJ6AbgKPfK3ThQn4Va7SFpKXUIYDKW@lists.infradead.org
X-Gm-Message-State: AB4q+uEbUNWL2zUOOYwv68cUOQhzvZLCzAs3ZpMOiwslYvJ6JkbaQ/R3
	tIMPmzmFmHyyeeHhOsVYYnNQa/GOsQSc9q478VuUS13mJ4l4s97isYtgyng83x16jxi+XXQofvA
	dBudx1mA=
X-Gm-Gg: AZFdTZe2HfNwLCOOi06ihIs/XM6e9nBOHrWm5313VtN88AcwU88Ttr7MOqtZsehP3dX
	H5AtF0NrF+Tc+K37pvPF9N+4laYs5/M6Hp/auoc/c5mNEBAb7++IAl6lO3mUFxXtCeB3w9Oby2w
	Zxxhq8wnMIQIQj/huuVV/ch2VqY27fRBxqWJLmo4TGHEZvPLIsSD3HgOLzihImPPe/KnJo7+aIq
	A2tPqtMS/co1b5glJhkGGS7om5O1AB5FS9+gJOrM3ZN2nLXinE8YWtd4f5hyrvRH59vBmWQ0yqX
	AyOhU6heZoAu0M5+5QEjWuaLBiIKGBmEgy+1WE5c4loGo+wjVSEog43F73SEbHRjlP/TGZCz37b
	xhZJv98V4RhjUz8fjCECejSwLWZWyoVTeI3FFAZi98N/25d1vgK3F5qhwPIDtbfacCbQb7uIspf
	UXuklWhfjfuiP08H8Ao+NeUF1QqHkbEv4NbewwqE6CVN9X1C2TvPh6doYjZ4ao0jHuDHAwM6Mp1
	AbXAiTl+Omh/b3WzbI1nmmb5TsCHRQSr4tV6jUFFJBlE1FnnJ+X03Av8X3OeH2CVPY3Hv//Rm05
	JmQTnMT2DUAMCBOsEhFQfsqb+vq2OzxYF8NeI0g/Dky5sWGO7/2arlF0AHSMAmz/y4I5CmaOdkm
	zrUfHv3pqMytxg0bjvLa4yRGG4uoVWyedkA==
X-Received: by 2002:a05:6a00:4aca:b0:8e1:8f12:3129 with SMTP id d2e1a72fcca58-8f274da6862mr3595913b3a.10.1797997309410;
        Tue, 22 Dec 2026 19:41:49 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.241])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246097e7bsm9603991b3a.4.2026.12.22.19.41.40
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 22 Dec 2026 19:41:49 -0800 (PST)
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
Subject: [RFC PATCH v2 14/25] arm_mpam: Write policy settings to internal PARTID entries
Date: Wed, 23 Dec 2026 11:39:09 +0800
Message-Id: <20261223033920.69380-15-cuiyunhui@bytedance.com>
X-Mailer: git-send-email 2.39.2 (Apple Git-143)
In-Reply-To: <20261223033920.69380-1-cuiyunhui@bytedance.com>
References: <20261223033920.69380-1-cuiyunhui@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_194756_601604_3A2CE30D 
X-CRM114-Status: GOOD (  19.92  )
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

A policy can configure only some of the components sharing a mapping
table. Initialize the internal entry with valid settings for every
component before binding requests to it. Updating the entry directly
lets those requests keep their bindings.

Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 drivers/resctrl/mpam_devices.c  | 248 ++++++++++++++++++++++++++++----
 drivers/resctrl/mpam_internal.h |   3 +
 2 files changed, 225 insertions(+), 26 deletions(-)

diff --git a/drivers/resctrl/mpam_devices.c b/drivers/resctrl/mpam_devices.c
index 7222d1138..bce7a91b0 100644
--- a/drivers/resctrl/mpam_devices.c
+++ b/drivers/resctrl/mpam_devices.c
@@ -576,13 +576,35 @@ mpam_component_alloc(struct mpam_class *class, int id)
 
 static void __destroy_component_cfg(struct mpam_component *comp);
 
+struct mpam_policy_config {
+	struct list_head	list;
+	struct mpam_component	*comp;
+	struct mpam_config	cfg;
+};
+
+static void mpam_free_policy_configs(struct list_head *configs)
+{
+	struct mpam_policy_config *config, *tmp;
+
+	list_for_each_entry_safe(config, tmp, configs, list) {
+		list_del(&config->list);
+		kfree(config);
+	}
+}
+
+static void mpam_destroy_policy(struct mpam_policy *policy)
+{
+	mpam_free_policy_configs(&policy->configs);
+	kfree(policy);
+}
+
 static void mpam_destroy_policies(struct mpam_component *comp)
 {
 	struct mpam_policy *policy;
 	unsigned long index;
 
 	xa_for_each(&comp->policies, index, policy)
-		kfree(policy);
+		mpam_destroy_policy(policy);
 	xa_destroy(&comp->policy_bindings);
 	xa_destroy(&comp->policies);
 	mutex_destroy(&comp->policy_lock);
@@ -1884,35 +1906,15 @@ static u16 mpam_wa_t241_calc_min_from_max(struct mpam_props *props,
 	return val;
 }
 
-/* Called via IPI. Call while holding an SRCU reference */
-static int mpam_reprogram_ris_partid(struct mpam_msc_ris *ris, u16 partid,
-				     struct mpam_config *cfg)
+static int mpam_write_ris_config(struct mpam_msc_ris *ris, u16 partid,
+				 struct mpam_config *cfg)
 {
 	u16 cmax = MPAMCFG_CMAX_CMAX;
 	struct mpam_msc *msc = ris->vmsc->msc;
 	struct mpam_props *rprops = &ris->props;
 	int ret;
 
-	guard(mutex)(&msc->part_sel_lock);
-	ret = __mpam_part_sel(ris->ris_idx, partid, msc);
-	if (ret)
-		return ret;
-
-	if (mpam_has_feature(mpam_feat_partid_nrw, rprops)) {
-		/* Update the intpartid mapping */
-		ret = mpam_write_partsel_reg(msc, INTPARTID,
-					     MPAMCFG_INTPARTID_INTERNAL | partid);
-		if (ret)
-			return ret;
-
-		/*
-		 * Then switch to the 'internal' partid to update the
-		 * configuration.
-		 */
-		ret = __mpam_intpart_sel(ris->ris_idx, partid, msc);
-		if (ret)
-			return ret;
-	}
+	lockdep_assert_held(&msc->part_sel_lock);
 
 	if (mpam_has_feature(mpam_feat_cpor_part, rprops)) {
 		if (mpam_has_feature(mpam_feat_cpor_part, cfg)) {
@@ -2024,6 +2026,32 @@ static int mpam_reprogram_ris_partid(struct mpam_msc_ris *ris, u16 partid,
 	return 0;
 }
 
+/* Called via IPI. Call while holding an SRCU reference. */
+static int mpam_reprogram_ris_partid(struct mpam_msc_ris *ris, u16 partid,
+				     struct mpam_config *cfg)
+{
+	struct mpam_msc *msc = ris->vmsc->msc;
+	int ret;
+
+	guard(mutex)(&msc->part_sel_lock);
+	ret = __mpam_part_sel(ris->ris_idx, partid, msc);
+	if (ret)
+		return ret;
+
+	if (mpam_has_feature(mpam_feat_partid_nrw, &ris->props)) {
+		ret = mpam_write_partsel_reg(msc, INTPARTID,
+					     MPAMCFG_INTPARTID_INTERNAL | partid);
+		if (ret)
+			return ret;
+
+		ret = __mpam_intpart_sel(ris->ris_idx, partid, msc);
+		if (ret)
+			return ret;
+	}
+
+	return mpam_write_ris_config(ris, partid, cfg);
+}
+
 /* Call with msc cfg_lock held */
 static int mpam_restore_mbwu_state(void *_ris)
 {
@@ -2191,6 +2219,11 @@ static int mpam_touch_msc(struct mpam_msc *msc, int (*fn)(void *a), void *arg)
 	return smp_call_on_cpu(mpam_get_msc_preferred_cpu(msc), fn, arg, true);
 }
 
+static bool mpam_msc_is_online(struct mpam_msc *msc)
+{
+	return !msc->probed || atomic_read(&msc->online_refs) != 0;
+}
+
 struct mpam_write_config_arg {
 	struct mpam_msc_ris *ris;
 	struct mpam_component *comp;
@@ -3049,6 +3082,7 @@ struct mpam_policy *mpam_alloc_policy(struct mpam_component *comp)
 
 	policy->scope = scope;
 	policy->intpartid = intpartid;
+	INIT_LIST_HEAD(&policy->configs);
 
 	return policy;
 }
@@ -3064,7 +3098,7 @@ int mpam_free_policy(struct mpam_policy *policy)
 		return -EBUSY;
 
 	xa_erase(&scope->policies, policy->intpartid);
-	kfree(policy);
+	mpam_destroy_policy(policy);
 
 	return 0;
 }
@@ -3215,6 +3249,8 @@ static int mpam_bind_policy_scope(struct mpam_component *comp, u16 reqpartid,
 	guard(mutex)(&scope->policy_lock);
 	if (scope->policy_mapping_failed)
 		return -EIO;
+	if (policy && list_empty(&policy->configs))
+		return -EINVAL;
 
 	old = xa_load(&scope->policy_bindings, reqpartid);
 	if (old == target)
@@ -3759,7 +3795,8 @@ void mpam_disable(struct work_struct *ignored)
 
 #define maybe_update_config(cfg, feature, newcfg, member, changes) do { \
 	if (mpam_has_feature(feature, newcfg) &&			\
-	    (newcfg)->member != (cfg)->member) {			\
+	    (!mpam_has_feature(feature, cfg) ||				\
+	     (newcfg)->member != (cfg)->member)) {			\
 		(cfg)->member = (newcfg)->member;			\
 		mpam_set_feature(feature, cfg);				\
 									\
@@ -3779,6 +3816,165 @@ static bool mpam_update_config(struct mpam_config *cfg,
 	return has_changes;
 }
 
+struct mpam_write_policy_config {
+	struct mpam_msc_ris	*ris;
+	struct mpam_config	*cfg;
+	u16			intpartid;
+};
+
+static int __mpam_write_policy_config(void *data)
+{
+	struct mpam_write_policy_config *write = data;
+	struct mpam_msc_ris *ris = write->ris;
+	struct mpam_msc *msc = ris->vmsc->msc;
+	int ret;
+
+	guard(mutex)(&msc->part_sel_lock);
+	ret = __mpam_intpart_sel(ris->ris_idx, write->intpartid, msc);
+	if (ret)
+		return ret;
+
+	return mpam_write_ris_config(ris, write->intpartid, write->cfg);
+}
+
+static int mpam_write_policy_config(struct mpam_component *comp, u16 intpartid,
+				    struct mpam_config *cfg)
+{
+	struct mpam_write_policy_config write = {
+		.cfg = cfg,
+		.intpartid = intpartid,
+	};
+	struct mpam_msc_ris *ris;
+	struct mpam_vmsc *vmsc;
+	int ret;
+
+	list_for_each_entry_srcu(vmsc, &comp->vmsc, comp_list,
+				 srcu_read_lock_held(&mpam_srcu)) {
+		struct mpam_msc *msc = vmsc->msc;
+
+		if (!mpam_msc_is_online(msc))
+			continue;
+
+		guard(mutex)(&msc->cfg_lock);
+		list_for_each_entry_srcu(ris, &vmsc->ris, vmsc_list,
+					 srcu_read_lock_held(&mpam_srcu)) {
+			write.ris = ris;
+			ret = mpam_touch_msc(msc, __mpam_write_policy_config,
+					     &write);
+			if (ret)
+				return ret;
+			ris->in_reset_state = false;
+		}
+	}
+
+	return 0;
+}
+
+static int mpam_init_policy_configs(struct mpam_policy *policy,
+				    struct mpam_component *target,
+				    const struct mpam_config *cfg,
+				    struct list_head *classes)
+{
+	struct mpam_policy_config *config;
+	struct mpam_component *comp;
+	struct mpam_class *class;
+	LIST_HEAD(configs);
+	int ret = -ENOMEM;
+
+	list_for_each_entry_srcu(class, classes, classes_list,
+				 classes != &mpam_classes || srcu_read_lock_held(&mpam_srcu)) {
+		list_for_each_entry_srcu(comp, &class->components, class_list,
+					 classes != &mpam_classes ||
+					 srcu_read_lock_held(&mpam_srcu)) {
+			if (comp->partid_scope != policy->scope)
+				continue;
+
+			config = kzalloc_obj(*config);
+			if (!config)
+				goto out;
+			config->comp = comp;
+			config->cfg = comp->cfg[0];
+			if (comp == target)
+				mpam_update_config(&config->cfg, cfg);
+			list_add_tail(&config->list, &configs);
+		}
+	}
+
+	/*
+	 * The entry cannot be bound yet. Initialize all its controls before
+	 * publishing the configuration, including controls sharing the same
+	 * mapping but omitted from this write.
+	 */
+	list_for_each_entry(config, &configs, list) {
+		ret = mpam_write_policy_config(config->comp, policy->intpartid,
+					       &config->cfg);
+		if (ret)
+			goto out;
+	}
+
+	list_splice_init(&configs, &policy->configs);
+	return 0;
+
+out:
+	mpam_free_policy_configs(&configs);
+	return ret;
+}
+
+static int mpam_configure_policy_scope(struct mpam_policy *policy,
+				       struct mpam_component *comp,
+				       const struct mpam_config *cfg,
+				       struct list_head *classes)
+{
+	struct mpam_component *scope = policy->scope;
+	struct mpam_policy_config *config;
+	struct mpam_config next;
+	int ret;
+
+	if (comp->partid_scope != scope)
+		return -EINVAL;
+
+	guard(mutex)(&scope->policy_lock);
+	if (scope->policy_mapping_failed)
+		return -EIO;
+	if (list_empty(&policy->configs))
+		return mpam_init_policy_configs(policy, comp, cfg, classes);
+
+	list_for_each_entry(config, &policy->configs, list) {
+		if (config->comp != comp)
+			continue;
+
+		next = config->cfg;
+		if (!mpam_update_config(&next, cfg))
+			return 0;
+
+		ret = mpam_write_policy_config(comp, policy->intpartid, &next);
+		if (ret) {
+			if (mpam_write_policy_config(comp, policy->intpartid,
+						     &config->cfg)) {
+				scope->policy_mapping_failed = true;
+				return -EIO;
+			}
+			return ret;
+		}
+
+		config->cfg = next;
+		return 0;
+	}
+
+	return -EINVAL;
+}
+
+int mpam_configure_policy(struct mpam_policy *policy, struct mpam_component *comp,
+			  const struct mpam_config *cfg)
+{
+	lockdep_assert_cpus_held();
+	if (!mpam_is_enabled())
+		return -EIO;
+
+	guard(srcu)(&mpam_srcu);
+	return mpam_configure_policy_scope(policy, comp, cfg, &mpam_classes);
+}
+
 int mpam_apply_config(struct mpam_component *comp, u16 partid,
 		      struct mpam_config *cfg)
 {
diff --git a/drivers/resctrl/mpam_internal.h b/drivers/resctrl/mpam_internal.h
index 523ed5a20..f25c5ec5d 100644
--- a/drivers/resctrl/mpam_internal.h
+++ b/drivers/resctrl/mpam_internal.h
@@ -376,6 +376,7 @@ struct mpam_config {
 
 struct mpam_policy {
 	struct mpam_component	*scope;
+	struct list_head	configs;
 	u16			intpartid;
 	unsigned int		nr_bindings;
 };
@@ -541,6 +542,8 @@ struct mpam_policy *mpam_alloc_policy(struct mpam_component *comp);
 int mpam_free_policy(struct mpam_policy *policy);
 int mpam_bind_policy(struct mpam_component *comp, u16 reqpartid,
 		     struct mpam_policy *policy);
+int mpam_configure_policy(struct mpam_policy *policy, struct mpam_component *comp,
+			  const struct mpam_config *cfg);
 
 int mpam_msmon_read(struct mpam_component *comp, struct mon_cfg *ctx,
 		    enum mpam_device_features, u64 *val);
-- 
2.39.2 (Apple Git-143)


