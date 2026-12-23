Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C76F606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 03:50:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ojx7GucY;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=CJtyMkW9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=zT1qlorJs4X0thEF19/9ftoqfFyETER3OeA8z+oyD34=; b=ojx7GucYtYcgoH
	ziTUyq7vErp1vn8d69O3/JNLmnIUnvos2rrZmX5g5YTpfPcO3QKYgokJyi+2oyIhKWROLxRa+L/Sl
	Mr/src+wL9CAR3wYewM9VPOn5UWSQF4OVpKBKMGa/CmTEZWcTnwE4FxbXqDBeDnS56q6/26sidWRl
	cwJ5AH+Jw0Q+av6ebDpch/i0D9H34pWiWLmOXkUwpbmnUuWsHSyULR/Tjf+7nxSfNie3/M1a+iFAe
	39SoxbQXv++WeOxcx0/Jw6/JE0i3QYfu4BopbfeFvcunutD5oGdj0Oh+gRg9cK3glu328ECzHQg7u
	KvY86A+OHt/1Elv4vY0A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgDN6-0000000CIhQ-21wg;
	Wed, 23 Dec 2026 03:50:36 +0000
Received: from mail-qt1-x82d.google.com ([2607:f8b0:4864:20::82d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgDML-0000000CIJI-0CRb
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 03:50:01 +0000
Received: by mail-qt1-x82d.google.com with SMTP id d75a77b69052e-55eba406428so15733741cf.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 19:49:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1797997788; x=1798602588; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zT1qlorJs4X0thEF19/9ftoqfFyETER3OeA8z+oyD34=;
        b=CJtyMkW9o7kPXqkc9eWDELkL9B8tx/6y9F8ORMxTLVk+vOHj1xY32NdTogsruOXNAD
         H1lzJa+NLsiUc2BETaAxqNAiPUE33s3aPtdEnKxM0u8EH+NaMtsvHU/aGlh+MTsuTDqb
         E+HjnEkLQFsW1pZsNUjSuQwtYrJb2kCtiIXoycHX/XxN7S7i48Dg75a3Ss9gdPtDFQzB
         NrQ6tHCI48TIppg5YQs8b8tiWvrgNHlndJgnRKQdg4W8t8u7fd05w2x+V+0USjByyreA
         3dMhfiSEnHEpyYBAlKMlGou7I8lRQstbfKUEbxT2dBSl70rycYo/9vEa0t5scXJPfioV
         Ajxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797997788; x=1798602588;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zT1qlorJs4X0thEF19/9ftoqfFyETER3OeA8z+oyD34=;
        b=D4toHJUJwdloC7IvtBag1zI8HM7nRb5BOoWkcukx4AljllHQZD2mT7PGbC/1LMZjly
         c+9XkjpL6q0PM2SR5FKMJoFYzaCpLNhqKgpJHX8K7yzDGW5KyJK2R0cp41dTw5r4kUl/
         02y1iNMLcCXgTLlB+vanBynrmKUuNvMYWV/5Ab6c/jpxg29WOdjpjeWuMrtNy3/vcoZv
         wR9QOjPmcNySg0rj+rZz/fQ//MdyNPLAQ75HBBoxvhv51pay8yzFjDDsDX31VihLTFBV
         nniYiqeUiDwSvq3xyLFPG5nbAsKsEYxsddjoe3NGrLxmRlr8p15rAcfB/i+DbDco7pZf
         XMzA==
X-Forwarded-Encrypted: i=1; AL+hErG8QTWIpcqOdj0wnEFoi8aUAtG9KI0GKjNzU/81xKAACxgB1wwkk71TTTEhVqY4sC93SzVAtPCWpTUdh4j3zIxQ@lists.infradead.org
X-Gm-Message-State: AB4q+uE6SEEjw7T2LpFBCTh1kLHbBCg2rWfg+iiSTZQVeOnjqv3D9r5H
	CzD72J31ZYUtOHzOXFHPoMMe0vEtq9cqYgTmBaJZFkJAlfiLd50POUg7KWNRjOXlFewfx55C77d
	7CixD/e0=
X-Gm-Gg: AZFdTZdRwhOh40LpkQeem64GxPsSCpb0itjrId1tUzdSUQpSa2a+Lsl9bKE8Jb10l6N
	Gsr3C+LBhzuSZGOEWYm+lOAMoEJ+gAlVWY68KMfNanECJ3oVkqPGA+RkxrzXQAYS/jBO9+i4Gjb
	Z9PLCwDWCIroW/NKZHlxYUjpTlZ0YHnH20Mh7mqyTfq+zip7iE0Gf9J9+UhnxPpmiDHYGcXVniC
	XV4/ORiI/4c5twFKAvGiDweg80e7ceYw3l+c1zynNEbdzqZwbOWP2Xu3HLC5sJ6JwW/H7p3z/Pj
	Z6ErEhojbbzQqnX7owNV3QLScf2tgqc4SCoCaFHobV9npIGcIegNqe9TQVaZCd4zC5nwHZyCoO1
	BLRho7+WIEEaw4EAZ3S2R1q9PCqFhpMdOaqvU9+TB78rTMwhoTXNXOyPCiQKD/9H5xhR8H93IQB
	9j78+byEGkvFOrCfmjefSfpNnWo/cCnlZy6eZ6XfcDMC2aqFfmJEe6qDRQS6iTiLJEqZ+4FW72G
	NsewBbEkxGJxem3l16JP9Mwe3YIl5gujbAq1Z1MOP9x/WfWpuE3csmW9AFslvpjJIjHGr9b9CBF
	IirWVmaK3tl+gk94ZOH8YmoD9RLqlcyGeHqazl9EqY7bJzCtufLcX/lfOVdUO0szrW7ESdWrRTG
	Lvtb0Kr04ROYJ
X-Received: by 2002:a05:6a00:1816:b0:8e0:632:bfe with SMTP id d2e1a72fcca58-8f274b9f829mr3706290b3a.8.1797997290075;
        Tue, 22 Dec 2026 19:41:30 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.241])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246097e7bsm9603991b3a.4.2026.12.22.19.41.21
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 22 Dec 2026 19:41:29 -0800 (PST)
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
Subject: [RFC PATCH v2 12/25] arm_mpam: Add a per-scope allocator for policy entries
Date: Wed, 23 Dec 2026 11:39:07 +0800
Message-Id: <20261223033920.69380-13-cuiyunhui@bytedance.com>
X-Mailer: git-send-email 2.39.2 (Apple Git-143)
In-Reply-To: <20261223033920.69380-1-cuiyunhui@bytedance.com>
References: <20261223033920.69380-1-cuiyunhui@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_194950_129300_DE63BEB7 
X-CRM114-Status: GOOD (  16.68  )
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

Several request PARTIDs can share one allocation. Allocate entries
within each policy scope independently of the request IDs so they can be
shared and later reused.

Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 drivers/resctrl/mpam_devices.c  | 72 +++++++++++++++++++++++++++++++++
 drivers/resctrl/mpam_internal.h | 13 ++++++
 2 files changed, 85 insertions(+)

diff --git a/drivers/resctrl/mpam_devices.c b/drivers/resctrl/mpam_devices.c
index ffa4e542f..651a65c34 100644
--- a/drivers/resctrl/mpam_devices.c
+++ b/drivers/resctrl/mpam_devices.c
@@ -543,6 +543,12 @@ mpam_class_find(u8 level_idx, enum mpam_class_types type)
 	return mpam_class_alloc(level_idx, type);
 }
 
+static void mpam_init_policies(struct mpam_component *comp)
+{
+	mutex_init(&comp->policy_lock);
+	xa_init_flags(&comp->policies, XA_FLAGS_ALLOC);
+}
+
 static struct mpam_component *
 mpam_component_alloc(struct mpam_class *class, int id)
 {
@@ -557,6 +563,7 @@ mpam_component_alloc(struct mpam_class *class, int id)
 
 	comp->comp_id = id;
 	INIT_LIST_HEAD_RCU(&comp->vmsc);
+	mpam_init_policies(comp);
 	/* Affinity is updated when RIS are added */
 	INIT_LIST_HEAD_RCU(&comp->class_list);
 	comp->class = class;
@@ -568,6 +575,17 @@ mpam_component_alloc(struct mpam_class *class, int id)
 
 static void __destroy_component_cfg(struct mpam_component *comp);
 
+static void mpam_destroy_policies(struct mpam_component *comp)
+{
+	struct mpam_policy *policy;
+	unsigned long index;
+
+	xa_for_each(&comp->policies, index, policy)
+		kfree(policy);
+	xa_destroy(&comp->policies);
+	mutex_destroy(&comp->policy_lock);
+}
+
 static void mpam_component_destroy(struct mpam_component *comp)
 {
 	struct mpam_class *class = comp->class;
@@ -575,6 +593,7 @@ static void mpam_component_destroy(struct mpam_component *comp)
 	lockdep_assert_held(&mpam_list_lock);
 
 	__destroy_component_cfg(comp);
+	mpam_destroy_policies(comp);
 
 	list_del_rcu(&comp->class_list);
 	add_to_garbage(comp);
@@ -2991,6 +3010,59 @@ static u16 mpam_limit_policy_partids(struct list_head *mscs, u16 legacy_max)
 	return capable ? max : legacy_max;
 }
 
+/*
+ * Allocate at the same internal index on all MSCs in a scope. Index zero
+ * belongs to its default policy. A request PARTID is allocated separately.
+ */
+struct mpam_policy *mpam_alloc_policy(struct mpam_component *comp)
+{
+	struct mpam_component *scope = comp->partid_scope;
+	struct mpam_policy *policy;
+	u32 intpartid;
+	int ret;
+
+	if (!scope || !scope->scope_nr_intpartids)
+		return ERR_PTR(-EOPNOTSUPP);
+	if (scope->scope_nr_intpartids == 1)
+		return ERR_PTR(-ENOSPC);
+
+	guard(mutex)(&scope->policy_lock);
+	if (scope->policy_mapping_failed)
+		return ERR_PTR(-EIO);
+
+	policy = kzalloc_obj(*policy);
+	if (!policy)
+		return ERR_PTR(-ENOMEM);
+
+	ret = xa_alloc(&scope->policies, &intpartid, policy,
+		       XA_LIMIT(1, scope->scope_nr_intpartids - 1), GFP_KERNEL);
+	if (ret) {
+		kfree(policy);
+		return ERR_PTR(ret == -EBUSY ? -ENOSPC : ret);
+	}
+
+	policy->scope = scope;
+	policy->intpartid = intpartid;
+
+	return policy;
+}
+
+int mpam_free_policy(struct mpam_policy *policy)
+{
+	struct mpam_component *scope = policy->scope;
+
+	guard(mutex)(&scope->policy_lock);
+	if (scope->policy_mapping_failed)
+		return -EIO;
+	if (policy->nr_bindings)
+		return -EBUSY;
+
+	xa_erase(&scope->policies, policy->intpartid);
+	kfree(policy);
+
+	return 0;
+}
+
 static char *mpam_errcode_names[16] = {
 	[MPAM_ERRCODE_NONE]			= "No error",
 	[MPAM_ERRCODE_PARTID_SEL_RANGE]		= "PARTID_SEL_Range",
diff --git a/drivers/resctrl/mpam_internal.h b/drivers/resctrl/mpam_internal.h
index e5a06aaeb..f09431cf8 100644
--- a/drivers/resctrl/mpam_internal.h
+++ b/drivers/resctrl/mpam_internal.h
@@ -17,6 +17,7 @@
 #include <linux/spinlock.h>
 #include <linux/srcu.h>
 #include <linux/types.h>
+#include <linux/xarray.h>
 
 #include <asm/mpam.h>
 
@@ -371,6 +372,12 @@ struct mpam_config {
 	struct mpam_garbage	garbage;
 };
 
+struct mpam_policy {
+	struct mpam_component	*scope;
+	u16			intpartid;
+	unsigned int		nr_bindings;
+};
+
 struct mpam_component {
 	u32			comp_id;
 
@@ -381,6 +388,10 @@ struct mpam_component {
 	struct mpam_component	*partid_scope;
 	/* Valid on the scope representative. Zero if narrowing is unusable. */
 	u32			scope_nr_intpartids;
+	/* Serializes entry ownership and binding changes in this scope. */
+	struct mutex		policy_lock;
+	struct xarray		policies;
+	bool			policy_mapping_failed;
 
 	cpumask_t		affinity;
 
@@ -523,6 +534,8 @@ int mpam_reset_class_locked(struct mpam_class *class);
 
 int mpam_apply_config(struct mpam_component *comp, u16 partid,
 		      struct mpam_config *cfg);
+struct mpam_policy *mpam_alloc_policy(struct mpam_component *comp);
+int mpam_free_policy(struct mpam_policy *policy);
 
 int mpam_msmon_read(struct mpam_component *comp, struct mon_cfg *ctx,
 		    enum mpam_device_features, u64 *val);
-- 
2.39.2 (Apple Git-143)


