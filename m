Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37048606A336
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 03:48:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dzmwQdfy;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=buCJMUFf;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=JnVRpm+n
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=WnmuoJdTMkm425IvhaB45hcVdAj96rHe+aTn92t10Rc=; b=dzmwQdfyZKy1Mb
	0+exMhtXLwD8A0V2Yc1fjoxcnHkBq4kwewEZwFs7IMFWMVSfVVbnQzNNWCJ5xDIWW/lrnA01tJwf4
	NEkBq5rP51C8BFpTSGlxOAykf4K/+29gNJzyGcH10eu2Wa655dWf9B29NokXv/v5hsYdX8hv6aTN/
	5ceuJndgvEI2U7lTJoKnRXn/m1qvhhaGjqEtlonhrCJCJJzUUO9PgJ6WZjv7mFv1rmnDGkM8OyIuB
	bOrxKx30M/JOxhv1MRhXxf40u1SPKynGz54cSM0YjYaGTWSU7J4obpBzDYRzijBnH8OsDD4CagHS3
	f4QoVnxmy6pmZJyqDGHw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgDKY-0000000CGQ8-43UN;
	Wed, 23 Dec 2026 03:47:58 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgDCu-0000000CAn3-3R0b
	for linux-arm-kernel@bombadil.infradead.org;
	Wed, 23 Dec 2026 03:40:05 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=WnmuoJdTMkm425IvhaB45hcVdAj96rHe+aTn92t10Rc=; b=buCJMUFfVRcF6zcP1PU2uDHjt6
	CuK/HckBw8diZTLl+8pDGXoKEt5r4cwyiO1lk4XknSpjcd69XLlS/nflpN2fgpdKzEKe7qSdojPBJ
	+qYa2SBmUPnc3ceEtZYxkvyD60IKi8Oewlv4zL6O/XFF19NEeOImyZ64a93LYpgcQTMuCJ/a/HPZe
	xvdeRGrUNLzAAj3eSlzcAT26EBV/xd0rfCsJTegusPjz3kbXWaMgsLiadWVxmg9kmbodLg9FkSsDE
	EjrC+mifJZ6TTgaq8sh5TGrNVtYfwQgPQyrbLT3E3gRGioWKEO0PB3t2uIuMtzCiuD8A12j1TYHdu
	+vAwT29Q==;
Received: from mail-pj1-x102a.google.com ([2607:f8b0:4864:20::102a])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgDCn-0000000BsLI-3ntH
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 03:40:01 +0000
Received: by mail-pj1-x102a.google.com with SMTP id 98e67ed59e1d1-3b9619b0d0bso765478a91.2
        for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 19:39:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1797997196; x=1798601996; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WnmuoJdTMkm425IvhaB45hcVdAj96rHe+aTn92t10Rc=;
        b=JnVRpm+nDXuVkwJpNVrk3aVGOPYRS49qi2oicq35+fytini5NRa/tOw9CxqtdMK1tL
         faVl2mwFHmwgkGtL6G0FltmIxh2KfaRV4FYSVbLJeNBmOwMDSMHj53pNuc5JbP7nJ6IU
         rdGHl1mOmAwErWWUA8xDdyiGjspUYZldncZPqYQydwoc6dBHAFekVtk/kFMRoold25us
         pwrm9Tp2tD7afVPGp2ThkM9lXfgJx8xN2/ScrQyRZppSpHERHyKNTviZu5qjt0CFRYOz
         9aDQwr7dGKiU14uUD971slezIYDDZ96cZZaTqtmqkbF9GK7gL6IYqzC7RrvSziBUuDuw
         2dug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797997196; x=1798601996;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WnmuoJdTMkm425IvhaB45hcVdAj96rHe+aTn92t10Rc=;
        b=Rxsvf2bLL6a+TEmq5U3kMhiBmVWSfLj4CIDflMd7itlgo7PHZ9ShekbPPPK28vxxdz
         0sl3CThTiTuVHBqW1OXS5FBTO1j6jAkKwnKZNeOzHjCjTw+r5PTGDuKx6FFdJSk3ECVw
         WvTQL/aLyMwbp5qN5dV7ehasV3tbNCT9y3v8Eoy6pmInQxqIDAZ0PylpkOdNKKLZkvDQ
         Gaes/MZXIoJPUHYtA4HGiaYKS9uCa7Oq3n00w1qnSfIhJGNM9Ga3RfjLntodTbqenrUL
         v4UhGpuNAW1tSe239dgcEBP6wL6VBW5mt4q4sMVI4wlrT2g/ZUhI4MsD0Bk5pMoH6fRl
         Fl4g==
X-Forwarded-Encrypted: i=1; AL+hErFux0PiIC8SVmTEK52DN/m2udVMqIP/wPA5MG/0PQe6CWq7LH0/hqUaFQAFLYqtDmzzouhJgEQH9Yn2HlO5jVyX@lists.infradead.org
X-Gm-Message-State: AB4q+uGCp5MDHPa3cPImqzRxlbxPFENPxwGnm5W3N186cBF2/J0AVojt
	4TE97h6YqJ192aufOJYYDNfx/tccsIcto+Tpxql9snoW19Q8+imHHOTWpiz9bu/plx4=
X-Gm-Gg: AZFdTZfkVc6D78knrAqjtGrMl6EfIV05/8qmE6vBf9E+w12g0mGaGvabI5qedXtWvm4
	83sbKcEuHau/VTZK2tDXV5KzRf9MI9olxJFKphfjGhbwzvKRwkr6lPm4uvj606mN3Drh5U24+xV
	MrUW3jOu4oSyNM54AwAC1+Y+//zfKFRXX0hNzeqK06RcCnIrIQjRnOd+rkTs2eVI5JPwQ/OJNiS
	+UZdDX4WW3VBSv3XvIkjN/3ul0ByGx7sIpW38B1vmpW+Sbviv5vSvNKOK0odPpUouTrfpS1acS4
	U+KaLNrRlk26lNkxX0PefhpJlUtuj2tBL+GhlDW5MU772FQL9yWplRdd/rt55A1/dVARgxzqszL
	+d5yE0wMaiIMJxtW+RPwpQFhaXIug3L9YB3Gik4fzywXux33MeeiRVuegtTbG92P69/lpM4P8L2
	pnS40CGGFTJsAaUDCdCWUgdGksQuWM+S3ydHWn5dB0cXnRnEG9TBFgphdXIdTGDGmADwkLQRGu2
	4+rdQLuVb9l1azP5OO65jI8ZR05CxGITocDC4WJ8nmvo4DCFAjbVctdyFGlJ6ZHSgq/0qhoC6g5
	4iED16Y5DUcFhROR7gHTvngAP0a4Y3oKAkHgMnDPmq8HJufmmyh5Obud5nsJw3yzIbsn2CqW6+3
	p8Ai0XLw5Al7w
X-Received: by 2002:a17:90a:d60c:b0:3bb:a34c:ee8c with SMTP id 98e67ed59e1d1-3bbbb4a15b7mr3864830a91.12.1797997195386;
        Tue, 22 Dec 2026 19:39:55 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.241])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246097e7bsm9603991b3a.4.2026.12.22.19.39.46
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 22 Dec 2026 19:39:54 -0800 (PST)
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
Subject: [RFC PATCH v2 02/25] resctrl: Introduce named allocation policies
Date: Wed, 23 Dec 2026 11:38:57 +0800
Message-Id: <20261223033920.69380-3-cuiyunhui@bytedance.com>
X-Mailer: git-send-email 2.39.2 (Apple Git-143)
In-Reply-To: <20261223033920.69380-1-cuiyunhui@bytedance.com>
References: <20261223033920.69380-1-cuiyunhui@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_033958_497835_C3423CA4 
X-CRM114-Status: GOOD (  24.92  )
X-Spam-Score: -0.2 (/)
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

Several groups can use the same allocation settings. Give settings their
own names and lifetime so users can manage them independently of group
membership.

Suggested-by: Ben Horgan <ben.horgan@arm.com>
Link: https://lore.kernel.org/all/e07e9a89-318a-4d16-9d73-6f2e29c37e54@arm.com/
Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 fs/resctrl/Makefile      |   2 +-
 fs/resctrl/ctrlmondata.c |  12 ++
 fs/resctrl/internal.h    |  10 +
 fs/resctrl/policy.c      | 386 +++++++++++++++++++++++++++++++++++++++
 fs/resctrl/rdtgroup.c    |   2 +-
 include/linux/resctrl.h  |  14 ++
 6 files changed, 424 insertions(+), 2 deletions(-)
 create mode 100644 fs/resctrl/policy.c

diff --git a/fs/resctrl/Makefile b/fs/resctrl/Makefile
index e67f34d22..d5f36038b 100644
--- a/fs/resctrl/Makefile
+++ b/fs/resctrl/Makefile
@@ -1,5 +1,5 @@
 # SPDX-License-Identifier: GPL-2.0
-obj-$(CONFIG_RESCTRL_FS)		+= rdtgroup.o ctrlmondata.o monitor.o
+obj-$(CONFIG_RESCTRL_FS)		+= rdtgroup.o ctrlmondata.o monitor.o policy.o
 obj-$(CONFIG_RESCTRL_FS_PSEUDO_LOCK)	+= pseudo_lock.o
 
 # To allow define_trace.h's recursive include:
diff --git a/fs/resctrl/ctrlmondata.c b/fs/resctrl/ctrlmondata.c
index a37b245fd..22b438181 100644
--- a/fs/resctrl/ctrlmondata.c
+++ b/fs/resctrl/ctrlmondata.c
@@ -143,6 +143,18 @@ static bool cbm_validate(char *buf, u32 *data, struct rdt_resource *r)
 	return true;
 }
 
+int resctrl_policy_parse_value(struct rdt_resource *r, char *input, u32 *value)
+{
+	switch (r->schema_fmt) {
+	case RESCTRL_SCHEMA_BITMAP:
+		return cbm_validate(input, value, r) ? 0 : -EINVAL;
+	case RESCTRL_SCHEMA_RANGE:
+		return bw_validate(input, value, r) ? 0 : -EINVAL;
+	default:
+		return -EINVAL;
+	}
+}
+
 /*
  * Read one cache bit mask (hex). Check that it is valid for the current
  * resource type.
diff --git a/fs/resctrl/internal.h b/fs/resctrl/internal.h
index 3228fabd9..a0954429e 100644
--- a/fs/resctrl/internal.h
+++ b/fs/resctrl/internal.h
@@ -316,6 +316,16 @@ struct mbm_state {
 
 extern struct mutex rdtgroup_mutex;
 
+int resctrl_policy_setup(struct kernfs_node *root);
+void resctrl_policy_teardown(void);
+bool resctrl_policy_active(void);
+bool resctrl_policy_is_parent(struct kernfs_node *kn);
+int resctrl_policy_mkdir(struct kernfs_node *parent, const char *name, umode_t mode);
+int resctrl_policy_rmdir(struct kernfs_node *kn);
+int resctrl_policy_parse_value(struct rdt_resource *r, char *input, u32 *value);
+bool resctrl_policy_supports_domain(struct rdt_resource *r, struct rdt_ctrl_domain *d);
+int rdtgroup_kn_set_ugid(struct kernfs_node *kn);
+
 static inline const char *rdt_kn_name(const struct kernfs_node *kn)
 {
 	return rcu_dereference_check(kn->name, lockdep_is_held(&rdtgroup_mutex));
diff --git a/fs/resctrl/policy.c b/fs/resctrl/policy.c
new file mode 100644
index 000000000..b0434098d
--- /dev/null
+++ b/fs/resctrl/policy.c
@@ -0,0 +1,386 @@
+// SPDX-License-Identifier: GPL-2.0-only
+
+#include <linux/cred.h>
+#include <linux/err.h>
+#include <linux/seq_file.h>
+#include <linux/slab.h>
+#include <linux/string.h>
+
+#include "internal.h"
+
+struct resctrl_policy {
+	struct list_head		list;
+	struct kernfs_node		*kn;
+	struct kernfs_node		*schemata;
+	struct resctrl_policy_control	*controls;
+	unsigned int			num_controls;
+};
+
+/* Protected by rdtgroup_mutex, with CPU hotplug excluded. */
+static LIST_HEAD(resctrl_policies);
+static const struct resctrl_policy_ops *policy_ops;
+static struct kernfs_node *policies_dir;
+
+bool resctrl_policy_active(void)
+{
+	return !!READ_ONCE(policy_ops);
+}
+
+bool resctrl_policy_supports_domain(struct rdt_resource *r, struct rdt_ctrl_domain *d)
+{
+	return policy_ops && r->policy_ops == policy_ops && policy_ops->supports_domain(r, d);
+}
+
+bool resctrl_policy_is_parent(struct kernfs_node *kn)
+{
+	return kn && kn == READ_ONCE(policies_dir);
+}
+
+static const struct resctrl_policy_ops *resctrl_find_policy_ops(void)
+{
+	struct resctrl_schema *s;
+	struct rdt_ctrl_domain *d;
+
+	list_for_each_entry(s, &resctrl_schema_all, list) {
+		const struct resctrl_policy_ops *ops = s->res->policy_ops;
+
+		if (!ops)
+			continue;
+		list_for_each_entry_rcu(d, &s->res->ctrl_domains, hdr.list,
+					lockdep_is_cpus_held())
+			if (ops->supports_domain(s->res, d))
+				return ops;
+	}
+
+	return NULL;
+}
+
+int resctrl_policy_setup(struct kernfs_node *root)
+{
+	const struct resctrl_policy_ops *ops = resctrl_find_policy_ops();
+	struct kernfs_node *policies;
+
+	lockdep_assert_held(&rdtgroup_mutex);
+	if (!ops)
+		return -EOPNOTSUPP;
+
+	policies = kernfs_create_dir(root, "policies", 0755, NULL);
+	if (IS_ERR(policies))
+		return PTR_ERR(policies);
+	WRITE_ONCE(policy_ops, ops);
+	WRITE_ONCE(policies_dir, policies);
+	kernfs_activate(policies);
+	return 0;
+}
+
+static int resctrl_policy_control_cmp(const void *a, const void *b)
+{
+	const struct resctrl_policy_control *x = a;
+	const struct resctrl_policy_control *y = b;
+
+	if (x->res->rid != y->res->rid)
+		return x->res->rid < y->res->rid ? -1 : 1;
+	if (x->domain_id != y->domain_id)
+		return x->domain_id < y->domain_id ? -1 : 1;
+	return 0;
+}
+
+static int resctrl_policy_add_control(struct resctrl_schema *schema, char *entry,
+				      struct resctrl_policy_control **controls,
+				      unsigned int *count)
+{
+	struct resctrl_policy_control *next;
+	struct resctrl_policy_control control = { .res = schema->res };
+	struct rdt_domain_hdr *hdr;
+	struct rdt_ctrl_domain *d;
+	char *domain = strsep(&entry, "=");
+	unsigned int i;
+	int ret;
+
+	if (!entry || kstrtou32(domain, 10, &control.domain_id)) {
+		rdt_last_cmd_puts("Invalid domain entry\n");
+		return -EINVAL;
+	}
+
+	hdr = resctrl_find_domain(&schema->res->ctrl_domains, control.domain_id, NULL);
+	if (!hdr) {
+		rdt_last_cmd_printf("Unknown domain %u\n", control.domain_id);
+		return -ENOENT;
+	}
+	d = container_of(hdr, struct rdt_ctrl_domain, hdr);
+	if (!resctrl_policy_supports_domain(schema->res, d)) {
+		rdt_last_cmd_printf("Domain %u is not supported by policies\n",
+				    control.domain_id);
+		return -EOPNOTSUPP;
+	}
+
+	ret = resctrl_policy_parse_value(schema->res, strim(entry), &control.value);
+	if (ret)
+		return ret;
+
+	for (i = 0; i < *count; i++) {
+		if (resctrl_policy_control_cmp(&(*controls)[i], &control))
+			continue;
+		rdt_last_cmd_printf("Duplicate domain %u\n", control.domain_id);
+		return -EINVAL;
+	}
+
+	next = krealloc_array(*controls, *count + 1, sizeof(*next), GFP_KERNEL);
+	if (!next)
+		return -ENOMEM;
+	next[(*count)++] = control;
+	*controls = next;
+	return 0;
+}
+
+static int resctrl_policy_parse_line(char *line, struct resctrl_policy_control **controls,
+				     unsigned int *count)
+{
+	char *name = strim(strsep(&line, ":"));
+	struct resctrl_schema *s;
+	char *entry;
+	int ret;
+
+	if (!line || !*line) {
+		rdt_last_cmd_puts("Missing ':'\n");
+		return -EINVAL;
+	}
+
+	list_for_each_entry(s, &resctrl_schema_all, list) {
+		if (strcmp(s->name, name))
+			continue;
+		while (line && *line) {
+			entry = strsep(&line, ";");
+			ret = resctrl_policy_add_control(s, entry, controls, count);
+			if (ret)
+				return ret;
+		}
+		return 0;
+	}
+
+	rdt_last_cmd_printf("Unknown or unsupported resource name '%s'\n", name);
+	return -EINVAL;
+}
+
+static struct resctrl_policy *resctrl_policy_find_node(struct kernfs_node *kn)
+{
+	struct resctrl_policy *policy;
+
+	list_for_each_entry(policy, &resctrl_policies, list)
+		if (policy->kn == kn || policy->schemata == kn)
+			return policy;
+	return NULL;
+}
+
+static int resctrl_policy_merge_controls(const struct resctrl_policy *policy,
+					 struct resctrl_policy_control **controls,
+					 unsigned int *count)
+{
+	struct resctrl_policy_control *next;
+	unsigned int i, j, size;
+	unsigned int written = *count;
+
+	if (check_add_overflow(written, policy->num_controls, &size))
+		return -EOVERFLOW;
+	if (!policy->num_controls)
+		return 0;
+
+	next = krealloc_array(*controls, size, sizeof(*next), GFP_KERNEL);
+	if (!next)
+		return -ENOMEM;
+
+	for (i = 0; i < policy->num_controls; i++) {
+		const struct resctrl_policy_control *control = &policy->controls[i];
+
+		for (j = 0; j < written; j++)
+			if (!resctrl_policy_control_cmp(&next[j], control))
+				break;
+		if (j == written)
+			next[(*count)++] = *control;
+	}
+	*controls = next;
+	return 0;
+}
+
+static ssize_t resctrl_policy_schemata_write(struct kernfs_open_file *of,
+					     char *buf, size_t nbytes, loff_t off)
+{
+	struct resctrl_policy_control *controls = NULL;
+	struct resctrl_policy *policy;
+	unsigned int count = 0;
+	char *line;
+	int ret = -EINVAL;
+
+	if (!info_kn_lock(of->kn))
+		return -ENOENT;
+
+	policy = resctrl_policy_find_node(of->kn);
+	if (!policy) {
+		ret = -ENOENT;
+		goto out;
+	}
+	rdt_last_cmd_clear();
+	if (!nbytes || buf[nbytes - 1] != '\n' || memchr(buf, '\0', nbytes - 1)) {
+		rdt_last_cmd_puts("schemata: Invalid input\n");
+		goto out;
+	}
+	buf[nbytes - 1] = '\0';
+
+	while ((line = strsep(&buf, "\n"))) {
+		ret = resctrl_policy_parse_line(line, &controls, &count);
+		if (ret)
+			goto out;
+	}
+
+	ret = resctrl_policy_merge_controls(policy, &controls, &count);
+	if (ret)
+		goto out;
+
+	kfree(policy->controls);
+	policy->controls = controls;
+	policy->num_controls = count;
+	controls = NULL;
+
+out:
+	kfree(controls);
+	info_kn_unlock(of->kn);
+	return ret ?: nbytes;
+}
+
+static int resctrl_policy_schemata_show(struct seq_file *seq, void *v)
+{
+	struct kernfs_open_file *of = seq->private;
+	struct resctrl_policy *policy;
+	struct resctrl_schema *s;
+	unsigned int i;
+	int ret = 0;
+
+	if (!info_kn_lock(of->kn))
+		return -ENOENT;
+	policy = resctrl_policy_find_node(of->kn);
+	if (!policy) {
+		ret = -ENOENT;
+		goto out;
+	}
+
+	list_for_each_entry(s, &resctrl_schema_all, list) {
+		bool first = true;
+
+		for (i = 0; i < policy->num_controls; i++) {
+			const struct resctrl_policy_control *control = &policy->controls[i];
+
+			if (control->res != s->res)
+				continue;
+			if (first)
+				seq_printf(seq, "%s:", s->name);
+			else
+				seq_putc(seq, ';');
+			seq_printf(seq, s->fmt_str, control->domain_id, control->value);
+			first = false;
+		}
+		if (!first)
+			seq_putc(seq, '\n');
+	}
+out:
+	info_kn_unlock(of->kn);
+	return ret;
+}
+
+static const struct kernfs_ops policy_schemata_ops = {
+	.atomic_write_len	= PAGE_SIZE,
+	.seq_show		= resctrl_policy_schemata_show,
+	.write			= resctrl_policy_schemata_write,
+};
+
+int resctrl_policy_mkdir(struct kernfs_node *parent, const char *name, umode_t mode)
+{
+	struct resctrl_policy *policy = NULL;
+	int ret = -EINVAL;
+
+	if (!info_kn_lock(parent))
+		return -ENOENT;
+	rdt_last_cmd_clear();
+	if (parent != policies_dir || !strcmp(name, "default") ||
+	    strpbrk(name, " \t\r\n"))
+		goto out;
+
+	policy = kzalloc_obj(*policy);
+	if (!policy) {
+		ret = -ENOMEM;
+		goto out;
+	}
+
+	policy->kn = kernfs_create_dir(parent, name, mode, NULL);
+	if (IS_ERR(policy->kn)) {
+		ret = PTR_ERR(policy->kn);
+		goto out;
+	}
+
+	policy->schemata = __kernfs_create_file(policy->kn, "schemata", 0644,
+						current_fsuid(), current_fsgid(), 0,
+						&policy_schemata_ops, NULL, NULL, NULL);
+	if (IS_ERR(policy->schemata)) {
+		ret = PTR_ERR(policy->schemata);
+		goto remove;
+	}
+	ret = rdtgroup_kn_set_ugid(policy->kn);
+	if (ret)
+		goto remove;
+
+	list_add_tail(&policy->list, &resctrl_policies);
+	kernfs_activate(policy->kn);
+	policy = NULL;
+	goto out;
+
+remove:
+	kernfs_remove(policy->kn);
+out:
+	kfree(policy);
+	info_kn_unlock(parent);
+	return ret;
+}
+
+static void resctrl_policy_remove(struct resctrl_policy *policy)
+{
+	list_del(&policy->list);
+	kernfs_remove(policy->kn);
+	kfree(policy->controls);
+	kfree(policy);
+}
+
+int resctrl_policy_rmdir(struct kernfs_node *kn)
+{
+	struct resctrl_policy *policy;
+	int ret = -ENOENT;
+
+	kernfs_get(kn);
+	if (!info_kn_lock(kn))
+		goto put;
+	rdt_last_cmd_clear();
+	policy = resctrl_policy_find_node(kn);
+	if (!policy)
+		goto out;
+
+	resctrl_policy_remove(policy);
+	ret = 0;
+out:
+	info_kn_unlock(kn);
+put:
+	kernfs_put(kn);
+	return ret;
+}
+
+void resctrl_policy_teardown(void)
+{
+	struct resctrl_policy *policy, *tmp;
+
+	lockdep_assert_held(&rdtgroup_mutex);
+	if (!policy_ops)
+		return;
+
+	list_for_each_entry_safe(policy, tmp, &resctrl_policies, list)
+		resctrl_policy_remove(policy);
+	kernfs_remove(policies_dir);
+	WRITE_ONCE(policies_dir, NULL);
+	WRITE_ONCE(policy_ops, NULL);
+}
diff --git a/fs/resctrl/rdtgroup.c b/fs/resctrl/rdtgroup.c
index ca8828fe5..d7653e70e 100644
--- a/fs/resctrl/rdtgroup.c
+++ b/fs/resctrl/rdtgroup.c
@@ -275,7 +275,7 @@ static const char *rdtgroup_mode_str(enum rdtgrp_mode mode)
 }
 
 /* set uid and gid of rdtgroup dirs and files to that of the creator */
-static int rdtgroup_kn_set_ugid(struct kernfs_node *kn)
+int rdtgroup_kn_set_ugid(struct kernfs_node *kn)
 {
 	struct iattr iattr = { .ia_valid = ATTR_UID | ATTR_GID,
 				.ia_uid = current_fsuid(),
diff --git a/include/linux/resctrl.h b/include/linux/resctrl.h
index b6b4519a5..838b5f3eb 100644
--- a/include/linux/resctrl.h
+++ b/include/linux/resctrl.h
@@ -315,6 +315,7 @@ struct resctrl_mon {
  * @name:		Name to use in "schemata" file.
  * @schema_fmt:		Which format string and parser is used for this schema.
  * @cdp_capable:	Is the CDP feature available on this resource
+ * @policy_ops:	Optional architecture operations for mapped controls
  */
 struct rdt_resource {
 	enum resctrl_res_level	rid;
@@ -330,6 +331,19 @@ struct rdt_resource {
 	char			*name;
 	enum resctrl_schema_fmt	schema_fmt;
 	bool			cdp_capable;
+	const struct resctrl_policy_ops *policy_ops;
+};
+
+/* A configured value in a resctrl resource's control domain. */
+struct resctrl_policy_control {
+	struct rdt_resource	*res;
+	u32			domain_id;
+	u32			value;
+};
+
+/* Control-domain capabilities are evaluated with CPU hotplug excluded. */
+struct resctrl_policy_ops {
+	bool (*supports_domain)(struct rdt_resource *r, struct rdt_ctrl_domain *d);
 };
 
 /*
-- 
2.39.2 (Apple Git-143)


