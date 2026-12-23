Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9CD6606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 03:48:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oPSytos1;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=k/AwpDXf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=EPTjXzZmtBG+MKpsN4DG97F6VLxFEXFcGK1U7lkWwfY=; b=oPSytos1fgf0R3
	bUosseakjR2BUrW93QQMH4faAtz3rso4ezc4Mz67P87ITmk+Le9mNPWs4ZhWKOKi23k1f1m7Jfw6y
	w2F2Te3Pz4q47Zc9GFmQsXoI2z6KT9IuRfkRofrTp3cnMpn1sa+QM0uYCT+XG9K/+qKUet4md6Sws
	V6v1z3UeRstBFpxOlxrgXjqOIqiWzftokJSWjflMnd8t4166Ruvm4lzKroxkzvVMWNPTc0OecOdZY
	iPIfj2zOKtZ+g+o7otiTpu6ejj4KxQp7Hjv+SP9q/prxQXd+Th1szU1LoGfoU+C2AXS9yjICFh/XC
	VP+xQdRqZNRg5dIfmTWw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgDKZ-0000000CGQi-1CHg;
	Wed, 23 Dec 2026 03:47:59 +0000
Received: from mail-pj1-x1036.google.com ([2607:f8b0:4864:20::1036])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgDDD-0000000CBJG-3Q0o
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 03:40:29 +0000
Received: by mail-pj1-x1036.google.com with SMTP id 98e67ed59e1d1-3bbada0ffb8so563035a91.2
        for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 19:40:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1797997223; x=1798602023; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EPTjXzZmtBG+MKpsN4DG97F6VLxFEXFcGK1U7lkWwfY=;
        b=k/AwpDXfVYmhJRCrF5h1VpBa/RLWBTmkXJgLpAi4b1J1U8rarZn3TJVwCkA3lLWkm7
         SoPKWgN9gBdZ6+1j1SzLRd1Sfcewk+w60yqvRUmGBMTRVDG+POB1+o4/lwy2iKOmK2DR
         VJDW0yqq6QujFX/McVwze5/ua48d0sQWUZ6c1moyJw/6BRAgQuvGOTCxpiWRX1JSgKwF
         gVyKC9Wd1FLLYFm8lvenr2GGpr7o/wi5UX6lNHERDDX8ce52HWJkOxo7Xsth+hSMvEVP
         INl39ou1Oh6SvTOHFjyvBt45cfNtMyZhsn+rQXkk0jELPvzSPk35KuPEsGNqRCNsgzaE
         pkmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797997223; x=1798602023;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=EPTjXzZmtBG+MKpsN4DG97F6VLxFEXFcGK1U7lkWwfY=;
        b=yLp0FWZwAXpcwP7nESJOTsgpx4R1A7iGmcjvrKzmnk7BEqhCp/+RcU9NI1w80xOyh+
         XFmRZ6O6WdvAFBjb1yUSbF70Py1E9bzvwk9u2jIfiGz4XPFC+UTCvpxEZ/kX+7ObAcc5
         b81yZcgb+Tq9Xm3zrje6wmZ3SOuVLX1rsdiX9TeILWOwEolY+aiTIhepRyM0F3dC0a35
         kcvNdgYKcinG8JN8sc4/eqlb3qmCu6rXzKsHw0se914gBJNBL8TqN1IchYiZ+Oy6BJIk
         3OMMLZJmhQSK6GbdGfocFa+680Z8ydHnoJ4f7TMMtxeaZR3oOJO0nZqt72YSlBUQtkpa
         uvZg==
X-Forwarded-Encrypted: i=1; AL+hErGGrYpbzbS/nnRmJQsuvVHJElhpAubceV1yTbYmqhqSJEGs4/0HN8JfenxInpyYTEjLaYuAYPd7IgiA8fSVXK1+@lists.infradead.org
X-Gm-Message-State: AB4q+uFKSQu8/lpKi70Hlnw+AMK3KqPd5mH/i7Ytc35M00AxcL3MfvEm
	bZddQT1rD+YkugoiPYqo0TY5AVpoxt8iIH1KIfIyCXOnKWpq6jcF53SjM+AXm1IJfjw=
X-Gm-Gg: AZFdTZeUyF5oAtk85U/owBnDsk0jRenyUBj+VVGf+yrsFMGahP33e+ocbUfuOoo9SB8
	kExN4daOMaBSTPZHCTucyfHUGPPYb+U4nv+v41pEbyd9PL4PYeXf7jPNzJMguVcgKady3rqpPF1
	ZVrBqUkdweb07iafpBJXNoUDkBld4Sa9/gvCT8HFyZZxXCqB4VQue+tnIhQcD3p3ne+8yVVubB4
	b2GouSBCpxoy1vjnThw/ajiD/Ha6DDVTsVnGRIiOy8K02evY2pl1omzk8OzP9qEYNS5aW8DFwST
	CJhJItIKBG5hvVirwch1iSfvlsWE45GlPei1TXM+pYvPlp78u0+wVyUJib2ec2eVlgdzTdkHmee
	78uT538iVvmb9lRHa+a0QHQR9eoL7coWPhVWqlDc73SrZ8CnjBAXaS81qI2Pq2/osz4hCDNLS2m
	nFiWs2aKQ8d7pmT3Uu3RnhACrZ0Ebhi9vGzB2M+Cfn+WWAEzLzqIeLZTzg77O5uLPnTZU9PF4AT
	8t5CdR93LpjE08YAhv3Vb0QuBW16P4eoOp2TnN8Zmah+a2DMsVXp3w3+HvSZtoc85a8VbW1PD3G
	5P3aHHNiSw5UWBbjteUslOciMn9OLkSqYyKzkCkKK5r/cSs1NvNCYXKmTbgIGEkAf3ej+ybjxLp
	NMwFVg2wPUIQZ
X-Received: by 2002:a17:90b:3c41:b0:3b4:1997:3495 with SMTP id 98e67ed59e1d1-3bbbb6bbedamr3362632a91.57.1797997222654;
        Tue, 22 Dec 2026 19:40:22 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.241])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246097e7bsm9603991b3a.4.2026.12.22.19.40.13
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 22 Dec 2026 19:40:22 -0800 (PST)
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
Subject: [RFC PATCH v2 05/25] resctrl: Support named policies on direct-indexed hardware
Date: Wed, 23 Dec 2026 11:39:00 +0800
Message-Id: <20261223033920.69380-6-cuiyunhui@bytedance.com>
X-Mailer: git-send-email 2.39.2 (Apple Git-143)
In-Reply-To: <20261223033920.69380-1-cuiyunhui@bytedance.com>
References: <20261223033920.69380-1-cuiyunhui@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_194025_238062_51E00DE6 
X-CRM114-Status: GOOD (  23.40  )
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

Named policies also let users manage common settings on hardware where a
CLOSID directly selects its allocation. Apply the selected settings at
each group's existing CLOSID.

Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 fs/resctrl/internal.h   |   1 +
 fs/resctrl/policy.c     | 214 ++++++++++++++++++++++++++++++++++++++--
 fs/resctrl/rdtgroup.c   |   5 +-
 include/linux/resctrl.h |   4 +-
 4 files changed, 213 insertions(+), 11 deletions(-)

diff --git a/fs/resctrl/internal.h b/fs/resctrl/internal.h
index f98e88bc5..69963fee4 100644
--- a/fs/resctrl/internal.h
+++ b/fs/resctrl/internal.h
@@ -332,6 +332,7 @@ int resctrl_policy_init_group(struct rdtgroup *group, bool managed);
 int resctrl_policy_retire_group(struct rdtgroup *group);
 int resctrl_policy_add_group_files(struct rdtgroup *group);
 int resctrl_policy_add_info(struct kernfs_node *info);
+int resctrl_policy_online_domain(struct rdt_resource *r, struct rdt_ctrl_domain *d);
 bool resctrl_policy_managed(struct rdtgroup *group);
 bool resctrl_policy_supports_domain(struct rdt_resource *r, struct rdt_ctrl_domain *d);
 int rdtgroup_kn_set_ugid(struct kernfs_node *kn);
diff --git a/fs/resctrl/policy.c b/fs/resctrl/policy.c
index 4ad894e7c..42240bf80 100644
--- a/fs/resctrl/policy.c
+++ b/fs/resctrl/policy.c
@@ -33,6 +33,152 @@ static const struct resctrl_policy_ops *policy_ops;
 static bool policy_cleanup_failed;
 static struct kernfs_node *policies_dir, *policy_groups_dir;
 
+struct resctrl_direct_change {
+	struct list_head	list;
+	struct rdt_resource	*res;
+	struct rdt_ctrl_domain	*domain;
+	u32			closid;
+	u32			old_value;
+	u32			new_value;
+	bool			attempted;
+};
+
+static bool resctrl_direct_policy_supports_domain(struct rdt_resource *r,
+						  struct rdt_ctrl_domain *d)
+{
+	return r->alloc_capable;
+}
+
+static u32 resctrl_direct_policy_num_closid(void)
+{
+	struct resctrl_schema *s;
+	u32 limit = U32_MAX;
+
+	list_for_each_entry(s, &resctrl_schema_all, list)
+		limit = min(limit, s->num_closid);
+	return limit == U32_MAX ? 0 : limit;
+}
+
+static const struct resctrl_policy_control *
+resctrl_direct_find_control(const struct resctrl_policy_control *controls,
+			    unsigned int count, struct rdt_resource *r,
+			    struct rdt_ctrl_domain *d)
+{
+	unsigned int i;
+
+	for (i = 0; i < count; i++)
+		if (controls[i].res == r && controls[i].domain_id == d->hdr.id)
+			return &controls[i];
+	return NULL;
+}
+
+static int resctrl_direct_policy_prepare(const struct resctrl_policy_update *update,
+					 struct list_head *changes)
+{
+	struct resctrl_schema *s;
+
+	list_for_each_entry(s, &resctrl_schema_all, list) {
+		struct rdt_ctrl_domain *d;
+		struct rdt_resource *r = s->res;
+
+		list_for_each_entry_rcu(d, &r->ctrl_domains, hdr.list,
+					lockdep_is_cpus_held()) {
+			const struct resctrl_policy_control *control;
+			struct resctrl_direct_change *change;
+			u32 old, value;
+
+			control = resctrl_direct_find_control(update->controls,
+							      update->num_controls, r, d);
+			value = control ? control->value :
+				resctrl_arch_get_config(r, d, RESCTRL_RESERVED_CLOSID, CDP_NONE);
+			old = resctrl_arch_get_config(r, d, update->closid, CDP_NONE);
+			if (old == value)
+				continue;
+
+			change = kzalloc_obj(*change);
+			if (!change)
+				return -ENOMEM;
+			change->res = r;
+			change->domain = d;
+			change->closid = update->closid;
+			change->old_value = old;
+			change->new_value = value;
+			list_add_tail(&change->list, changes);
+		}
+	}
+	return 0;
+}
+
+static int resctrl_direct_write(struct resctrl_direct_change *change, u32 value)
+{
+	struct resctrl_staged_config *staged = &change->domain->staged_config[CDP_NONE];
+	struct resctrl_staged_config saved = *staged;
+	int ret;
+
+	/* Use the architecture's normal domain programming and CPU selection. */
+	staged->new_ctrl = value;
+	staged->have_new_ctrl = true;
+	ret = resctrl_arch_update_domains(change->res, change->closid);
+	*staged = saved;
+	return ret;
+}
+
+static int resctrl_direct_policy_apply(const struct resctrl_policy_update *updates,
+				       unsigned int count)
+{
+	struct resctrl_direct_change *change, *tmp;
+	LIST_HEAD(changes);
+	unsigned int i;
+	int ret = 0;
+
+	if (policy_cleanup_failed)
+		return -EIO;
+
+	for (i = 0; i < count; i++) {
+		ret = resctrl_direct_policy_prepare(&updates[i], &changes);
+		if (ret)
+			goto free;
+	}
+
+	list_for_each_entry(change, &changes, list) {
+		change->attempted = true;
+		ret = resctrl_direct_write(change, change->new_value);
+		if (ret)
+			break;
+	}
+
+	if (ret) {
+		list_for_each_entry_reverse(change, &changes, list)
+			if (change->attempted &&
+			    resctrl_direct_write(change, change->old_value))
+				policy_cleanup_failed = true;
+		if (policy_cleanup_failed)
+			ret = -EIO;
+	}
+free:
+	list_for_each_entry_safe(change, tmp, &changes, list) {
+		list_del(&change->list);
+		kfree(change);
+	}
+	return ret;
+}
+
+static int resctrl_direct_policy_init(u32 closid, bool private)
+{
+	const struct resctrl_policy_update update = { .closid = closid };
+
+	if (policy_cleanup_failed)
+		return -EIO;
+	return private ? 0 : resctrl_direct_policy_apply(&update, 1);
+}
+
+static const struct resctrl_policy_ops resctrl_direct_policy_ops = {
+	.supports_domain	= resctrl_direct_policy_supports_domain,
+	.num_closid		= resctrl_direct_policy_num_closid,
+	.init			= resctrl_direct_policy_init,
+	.apply			= resctrl_direct_policy_apply,
+};
+
 bool resctrl_policy_active(void)
 {
 	return !!READ_ONCE(policy_ops);
@@ -51,7 +197,9 @@ bool resctrl_policy_managed(struct rdtgroup *group)
 
 bool resctrl_policy_supports_domain(struct rdt_resource *r, struct rdt_ctrl_domain *d)
 {
-	return policy_ops && r->policy_ops == policy_ops && policy_ops->supports_domain(r, d);
+	return policy_ops &&
+	       (policy_ops == &resctrl_direct_policy_ops || r->policy_ops == policy_ops) &&
+	       policy_ops->supports_domain(r, d);
 }
 
 u32 resctrl_policy_request_count(void)
@@ -74,19 +222,20 @@ static const struct resctrl_policy_ops *resctrl_find_policy_ops(void)
 {
 	struct resctrl_schema *s;
 	struct rdt_ctrl_domain *d;
+	bool direct = false;
 
 	list_for_each_entry(s, &resctrl_schema_all, list) {
 		const struct resctrl_policy_ops *ops = s->res->policy_ops;
 
-		if (!ops)
-			continue;
 		list_for_each_entry_rcu(d, &s->res->ctrl_domains, hdr.list,
-					lockdep_is_cpus_held())
-			if (ops->supports_domain(s->res, d))
+					lockdep_is_cpus_held()) {
+			if (ops && ops->supports_domain(s->res, d))
 				return ops;
+			direct |= resctrl_direct_policy_supports_domain(s->res, d);
+		}
 	}
 
-	return NULL;
+	return direct ? &resctrl_direct_policy_ops : NULL;
 }
 
 int resctrl_policy_setup(struct kernfs_node *root)
@@ -145,7 +294,10 @@ int resctrl_policy_retire_group(struct rdtgroup *group)
 	if (!state)
 		return 0;
 
-	ret = policy_ops->retire(group->closid, !state->managed);
+	if (policy_ops->retire)
+		ret = policy_ops->retire(group->closid, !state->managed);
+	else
+		ret = policy_cleanup_failed ? -EIO : 0;
 	if (ret) {
 		policy_cleanup_failed = true;
 		rdt_last_cmd_printf("Request ID %u quarantined: %d\n",
@@ -730,6 +882,52 @@ int resctrl_policy_add_info(struct kernfs_node *info)
 	return 0;
 }
 
+int resctrl_policy_online_domain(struct rdt_resource *r, struct rdt_ctrl_domain *d)
+{
+	struct resctrl_group_policy *state;
+	u32 default_value;
+	int ret = 0;
+
+	lockdep_assert_held(&rdtgroup_mutex);
+	if (policy_ops != &resctrl_direct_policy_ops || !r->alloc_capable)
+		return 0;
+	if (policy_cleanup_failed)
+		return -EIO;
+
+	/* The architecture calls this while bringing up the domain's first CPU. */
+	migrate_disable();
+	if (!cpumask_test_cpu(smp_processor_id(), &d->hdr.cpu_mask)) {
+		ret = -EINVAL;
+		goto out;
+	}
+
+	default_value = resctrl_arch_get_config(r, d, RESCTRL_RESERVED_CLOSID, CDP_NONE);
+	list_for_each_entry(state, &resctrl_policy_groups, list) {
+		u32 value = default_value;
+		unsigned int i;
+
+		if (!state->managed)
+			continue;
+		for (i = 0; i < state->num_selected; i++) {
+			struct resctrl_policy *policy = state->selected[i];
+			const struct resctrl_policy_control *control;
+
+			control = resctrl_direct_find_control(policy->controls,
+							      policy->num_controls, r, d);
+			if (control) {
+				value = control->value;
+				break;
+			}
+		}
+		ret = resctrl_arch_update_one(r, d, state->group->closid, CDP_NONE, value);
+		if (ret)
+			break;
+	}
+out:
+	migrate_enable();
+	return ret;
+}
+
 void resctrl_policy_teardown(void)
 {
 	struct resctrl_policy *policy, *tmp;
@@ -740,7 +938,7 @@ void resctrl_policy_teardown(void)
 
 	list_for_each_entry_safe(policy, tmp, &resctrl_policies, list)
 		resctrl_policy_remove(policy);
-	if (policy_cleanup_failed)
+	if (policy_cleanup_failed && policy_ops->disable)
 		policy_ops->disable();
 	kernfs_remove(policy_groups_dir);
 	kernfs_remove(policies_dir);
diff --git a/fs/resctrl/rdtgroup.c b/fs/resctrl/rdtgroup.c
index 40382051c..ef61c7e8e 100644
--- a/fs/resctrl/rdtgroup.c
+++ b/fs/resctrl/rdtgroup.c
@@ -4730,11 +4730,12 @@ static int domain_setup_l3_mon_state(struct rdt_resource *r, struct rdt_l3_mon_d
 
 int resctrl_online_ctrl_domain(struct rdt_resource *r, struct rdt_ctrl_domain *d)
 {
-	int err = 0;
+	int err;
 
 	mutex_lock(&rdtgroup_mutex);
 
-	if (supports_mba_mbps() && r->rid == RDT_RESOURCE_MBA) {
+	err = resctrl_policy_online_domain(r, d);
+	if (!err && supports_mba_mbps() && r->rid == RDT_RESOURCE_MBA) {
 		/* RDT_RESOURCE_MBA is never mon_capable */
 		err = mba_sc_domain_allocate(r, d);
 	}
diff --git a/include/linux/resctrl.h b/include/linux/resctrl.h
index 438bacc4b..084d45f80 100644
--- a/include/linux/resctrl.h
+++ b/include/linux/resctrl.h
@@ -353,7 +353,9 @@ struct resctrl_policy_update {
  * omitted controls using the default. It must retain the previous bindings
  * if preparation or programming fails. A backend unable to restore a
  * binding must prevent reuse of the affected hardware state.
- * retire() runs once the group has no assigned tasks or CPUs.
+ * retire() runs once the group has no assigned tasks or CPUs. An optional
+ * retire() releases backend-only state. An optional disable() handles
+ * an unrecoverable retirement failure at teardown.
  */
 struct resctrl_policy_ops {
 	bool (*supports_domain)(struct rdt_resource *r, struct rdt_ctrl_domain *d);
-- 
2.39.2 (Apple Git-143)


