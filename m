Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06EA0606A333
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 03:48:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=V7Nj73Mk;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=PDZFhXvk;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=c8hzdfMq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=JntzRdcEdDEkZ0cF1n3xOsU54tUsfvm7qRlUmRJ5iPg=; b=V7Nj73MkNpT5IP
	Ei4YqVlymk73oeeJPmKawkAkFIssHeTz5hGq2DJSYc31oBxQhbe72Qb6wZVaizAX34R/f+6eWavE9
	2BUeNm9HbY0Ecs26XJE+O7j9HfgAXpkD/AzrCsuHJZFpNSimT5z1+jJ5Dj42eF177m5fGSY1NWDOl
	qGoPZl/tUIbmJABEBJDZ4peUl2FbizOdHQISs6cJHh5SvpddizV6C2MDbUv2VYfIOU9gKOw2plQ2q
	cmVhpvB9HB956Rgo7o7Wt/n8A6Qqti0teuqFiBuW9qeCviYCDYpqsdppSHhPpLJztbiAdib50qYq9
	jxtur/Akt74gCK4S4Vzw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgDKa-0000000CGTC-3gy1;
	Wed, 23 Dec 2026 03:48:00 +0000
Received: from casper.infradead.org ([2001:8b0:10b:1236::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgDFo-0000000CEd0-3zAD
	for linux-arm-kernel@bombadil.infradead.org;
	Wed, 23 Dec 2026 03:43:05 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=JntzRdcEdDEkZ0cF1n3xOsU54tUsfvm7qRlUmRJ5iPg=; b=PDZFhXvk24cjZzEXdcMWfAj7IB
	sNPtXVnIBgiSWnrqEhmiTj5UuoJhAA+eO7YQR2VjUBXas6xTtnGztnDxUw1Y2Bf4+Ji4KBlLHAxf/
	TdxTAoKecvDQ4fIcNzI7l9ZlfPNRv4Bx26DDs5R5bKMiuTfpUpA/WywQemtnYxxL/vx7k3U3QHsNK
	DmUR1g7xEooEnIl+iI0W+p5dIR8UVpcWKIabUHzfFdrdGXMMWY3AErzcri+Q30YE1tpAJH/xWIBHP
	9Pv9RlhDv8yOxAiYuJ2+3xpZjrHNDjRZrxec59lbmLgKTJcxS3T4ri/p8RUt2rgl8YY27sHk5od0h
	fakgjngg==;
Received: from mail-pl1-x635.google.com ([2607:f8b0:4864:20::635])
	by casper.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgDFj-000000075cv-2rkI
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 03:43:01 +0000
Received: by mail-pl1-x635.google.com with SMTP id d9443c01a7336-2f738ca2b60so7843185ad.2
        for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 19:42:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1797997377; x=1798602177; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JntzRdcEdDEkZ0cF1n3xOsU54tUsfvm7qRlUmRJ5iPg=;
        b=c8hzdfMqTo/L7ZQKMuIvF6Gb7InZ+m1bN+WWAuyHAf7J4Ed0AMd4LOKyhil762eC2N
         3nfaZudTgXS74e68U16V81kaZ/jDUSGYIGrafDWuob4dtvepDc4vrsq9TCABgKdrebzk
         bU7LMww++tP7hOPx7cnOB4HOD1CmwH+UuEWiMHTsNBdQ8ZoUT5Dze4LZCl/fRc0NdfLs
         SCk15NyoJegZ+7TbPY7DkGrvej0lerJLTwaFryUqrJdf8HNvyivYQ3s3JqBaox3FSy+Q
         7b8/F4PTelfMnfCENsBJ/PlIgvt/HWeAUAFVcBgKlvuke8ymguRtM5uFxovP11WtQ2SY
         xbgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797997377; x=1798602177;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JntzRdcEdDEkZ0cF1n3xOsU54tUsfvm7qRlUmRJ5iPg=;
        b=hESvVfYkB//BjIwX6NzFKv+l9jboKU5XajN/4gmEFP9rFjpAOK66/q+AKdRMBiVN0h
         UrSD5wHvnY8LzWJJPGXGUEgFElSh7bK/gfJspQCMwMkQ0pSW8PH3C/TupbMbnl/2Aoey
         y0Wi6uVhpxvtkut4w24v+LTsrRI1BatZxHhvpCV9yudfgqfXsIzM6nz50Z/WQR5nyBCK
         ChA7aVLJwP4IJr5c/pRmDAVJD//01/dR7C9GzuIuAILaQzoj/QUBJQjjvXV51ok3/7Vn
         0YKVnck1abdznIvlp4ianHmAuYDPGseCqO6VA5jwE+gFwRKVRlvmALzR+UDAMlbwPjyF
         Eaug==
X-Forwarded-Encrypted: i=1; AL+hErHHkXdMfxP6uW5XU9cviD24SRXOAm5Peo42bqDLD0HmxxkyNnaas8G2FWUmkthZRNBqKzzKwvk0/BCdqXTCF/eB@lists.infradead.org
X-Gm-Message-State: AB4q+uFeUA3YvQxoHEorGSC1GNE7gw4pfzgyZE6j/o8T6I7+5LKBAaN8
	qnArbLz228bdNvYFg+qHnBdxWDcRHQ/LrJZXiVSoyfl0Ymh8eEYZMe4U/y+Ur0mNnVE=
X-Gm-Gg: AZFdTZeMyHulGsEmaESngAP31flRXEx4zUH0ltv66T4zyh465X3Dl47Kf85PhYfv3Li
	U2kEbX9LMg8h/l3+uYPvxedIRtQHECuyFF0yykl8kCd61CfLvxrbySoRytlnL1UIe0oI86bZjKI
	0eB8Eb7tRzdmeAWHs2asI/wYtijrawF4+u2a5SAWrACvtU7tfAjyQ3Da1upWAUsVDYfy/a6DUy7
	kMWFZZFojZn9UH2imNhCiL7Fgw4ygvKtuDB2W2pS78vKoG4E5hUUwHzS2bSwUJjpzLiHkY9nBBq
	WrsH4ZP63ZbadQoeXc9IJjQJwaox99hiPvu3ddEEYDAj6ZuUNa/IsdM1nmEJYdNT9et2A2IyHgs
	5S20VjaeBn4cd0xgikY1EZ280EW+h/raqhCgQELJhRNrrdnieP7edR6RYrYDDn4BfcH0N0F9PTT
	RpvIszmH8tP8fzt9o+qLyPCRtgFzYoZ6huXxhyeoHdMDMOCNaLyhUClZgLc8gJbZyQwlTDrQneu
	FN9CQsD1ygGQnvIbhJQe/57glV7RJW8por6z29jHtEi6RuLvcTqtUkHzWFgi61K61yZfLn+WG5h
	PoOinOwIq2ceH6xMlPT78qbE1BJKn02D2cRkPRBAkN0srCtJ1cQtyUzUnt75mQMtNImCY67d27d
	s2Wu+TTfeAmL3dw==
X-Received: by 2002:a17:902:fc85:b0:2df:90d4:7758 with SMTP id d9443c01a7336-2f77237b279mr30474765ad.23.1797997376987;
        Tue, 22 Dec 2026 19:42:56 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.241])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246097e7bsm9603991b3a.4.2026.12.22.19.42.47
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 22 Dec 2026 19:42:56 -0800 (PST)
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
Subject: [RFC PATCH v2 21/25] arm_mpam: Wire up named resctrl allocation policies
Date: Wed, 23 Dec 2026 11:39:16 +0800
Message-Id: <20261223033920.69380-22-cuiyunhui@bytedance.com>
X-Mailer: git-send-email 2.39.2 (Apple Git-143)
In-Reply-To: <20261223033920.69380-1-cuiyunhui@bytedance.com>
References: <20261223033920.69380-1-cuiyunhui@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_034259_736728_F92ADB08 
X-CRM114-Status: GOOD (  19.98  )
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

Policy groups can share an internal entry while monitoring still uses
request PARTIDs. Connect named resctrl policies to MPAM and make the
full request range on a policy mount available for monitoring.

Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 drivers/resctrl/mpam_resctrl.c | 274 ++++++++++++++++++++++++++++++++-
 1 file changed, 273 insertions(+), 1 deletion(-)

diff --git a/drivers/resctrl/mpam_resctrl.c b/drivers/resctrl/mpam_resctrl.c
index 1e79b03e3..998120940 100644
--- a/drivers/resctrl/mpam_resctrl.c
+++ b/drivers/resctrl/mpam_resctrl.c
@@ -291,7 +291,7 @@ u32 resctrl_arch_get_num_closid(struct rdt_resource *ignored)
 
 u32 resctrl_arch_system_num_rmid_idx(void)
 {
-	return (mpam_pmg_max + 1) * (mpam_partid_max + 1);
+	return (mpam_pmg_max + 1) * (mpam_policy_partid_max + 1);
 }
 
 u32 resctrl_arch_rmid_idx_encode(u32 closid, u32 rmid)
@@ -1919,6 +1919,276 @@ void mpam_resctrl_offline_cpu(unsigned int cpu)
 	}
 }
 
+static bool mpam_policy_scope_usable(struct mpam_component *comp)
+{
+	return comp->partid_scope && comp->partid_scope->scope_nr_intpartids > 1;
+}
+
+static bool mpam_resctrl_policy_supports_domain(struct rdt_resource *r,
+						struct rdt_ctrl_domain *d)
+{
+	struct mpam_resctrl_dom *dom = container_of(d, struct mpam_resctrl_dom,
+						    resctrl_ctrl_dom);
+
+	return mpam_policy_scope_usable(dom->ctrl_comp);
+}
+
+static int mpam_resctrl_policy_scopes(struct mpam_policy_selection **scopes)
+{
+	struct mpam_policy_selection *list;
+	struct mpam_component *comp;
+	struct mpam_class *class;
+	unsigned int count = 0, i = 0;
+
+	list_for_each_entry_srcu(class, &mpam_classes, classes_list,
+				 srcu_read_lock_held(&mpam_srcu))
+		list_for_each_entry_srcu(comp, &class->components, class_list,
+					 srcu_read_lock_held(&mpam_srcu))
+			if (comp == comp->partid_scope && mpam_policy_scope_usable(comp))
+				count++;
+
+	if (!count)
+		return -EOPNOTSUPP;
+	list = kcalloc(count, sizeof(*list), GFP_KERNEL);
+	if (!list)
+		return -ENOMEM;
+
+	list_for_each_entry_srcu(class, &mpam_classes, classes_list,
+				 srcu_read_lock_held(&mpam_srcu))
+		list_for_each_entry_srcu(comp, &class->components, class_list,
+					 srcu_read_lock_held(&mpam_srcu))
+			if (comp == comp->partid_scope && mpam_policy_scope_usable(comp))
+				list[i++].comp = comp;
+	*scopes = list;
+	return count;
+}
+
+static struct mpam_component *mpam_resctrl_policy_component(struct rdt_resource *r,
+							    u32 domain_id)
+{
+	struct mpam_resctrl_res *res = container_of(r, struct mpam_resctrl_res,
+						    resctrl_res);
+	struct mpam_component *comp;
+	struct rdt_domain_hdr *hdr;
+
+	hdr = resctrl_find_domain(&r->ctrl_domains, domain_id, NULL);
+	if (hdr)
+		return container_of(hdr, struct mpam_resctrl_dom,
+				    resctrl_ctrl_dom.hdr)->ctrl_comp;
+
+	/*
+	 * Memory-controller MBA is exposed only when its domain spans all
+	 * CPUs, so it stays in ctrl_domains during CPU hotplug. Cache
+	 * domains use the component ID and can be resolved after removal
+	 * from ctrl_domains.
+	 */
+	if (res->class->type != MPAM_CLASS_CACHE)
+		return NULL;
+
+	list_for_each_entry_srcu(comp, &res->class->components, class_list,
+				 srcu_read_lock_held(&mpam_srcu))
+		if (comp->comp_id == domain_id)
+			return comp;
+	return NULL;
+}
+
+static int mpam_resctrl_policy_prepare(const struct resctrl_policy_update *update,
+				       const struct mpam_policy_selection *scopes,
+				       unsigned int count,
+				       struct mpam_policy_selection *selection)
+{
+	struct mpam_policy_control *controls __free(kfree) = NULL;
+	unsigned int i;
+	int ret;
+
+	if (!update->closid || update->closid > mpam_policy_partid_max)
+		return -EINVAL;
+
+	if (update->num_controls) {
+		controls = kcalloc(update->num_controls, sizeof(*controls), GFP_KERNEL);
+		if (!controls)
+			return -ENOMEM;
+	}
+
+	for (i = 0; i < update->num_controls; i++) {
+		const struct resctrl_policy_control *control = &update->controls[i];
+		struct mpam_component *comp;
+
+		comp = mpam_resctrl_policy_component(control->res, control->domain_id);
+		if (!comp || !mpam_policy_scope_usable(comp))
+			return -EOPNOTSUPP;
+		controls[i].comp = comp;
+		ret = mpam_control_config(control->res, control->value, &controls[i].cfg);
+		if (ret)
+			return ret;
+	}
+
+	for (i = 0; i < count; i++) {
+		struct mpam_policy *entry;
+
+		entry = mpam_get_shared_policy(scopes[i].comp, controls,
+					       update->num_controls);
+		if (IS_ERR(entry))
+			return PTR_ERR(entry);
+		selection[i].comp = scopes[i].comp;
+		selection[i].policy = entry;
+	}
+
+	return 0;
+}
+
+static int mpam_resctrl_policy_apply(const struct resctrl_policy_update *updates,
+				     unsigned int groups)
+{
+	struct mpam_policy_selection *scopes __free(kfree) = NULL;
+	struct mpam_policy_selection *selection __free(kfree) = NULL;
+	struct mpam_policy_binding *bindings __free(kfree) = NULL;
+	unsigned int i;
+	int count, ret;
+
+	guard(srcu)(&mpam_srcu);
+	count = mpam_resctrl_policy_scopes(&scopes);
+	if (count < 0)
+		return count;
+
+	bindings = kcalloc(groups, sizeof(*bindings), GFP_KERNEL);
+	selection = kcalloc(array_size(groups, count), sizeof(*selection), GFP_KERNEL);
+	if (!bindings || !selection)
+		return -ENOMEM;
+
+	ret = 0;
+	for (i = 0; i < groups; i++) {
+		struct mpam_policy_selection *group = &selection[(size_t)i * count];
+
+		ret = mpam_resctrl_policy_prepare(&updates[i], scopes, count, group);
+		if (ret)
+			break;
+
+		bindings[i].reqpartid = updates[i].closid;
+		bindings[i].selection = group;
+		bindings[i].count = count;
+	}
+	if (!ret)
+		ret = mpam_change_policy_batch(bindings, groups);
+	for (i = 0; i < count; i++)
+		mpam_free_unused_policies(scopes[i].comp);
+	return ret;
+}
+
+static int mpam_resctrl_policy_init(u32 closid, bool private)
+{
+	struct mpam_policy_selection *scopes __free(kfree) = NULL;
+	struct mpam_config cfg = {};
+	int i, count, ret;
+
+	if (!closid || closid > mpam_policy_partid_max)
+		return -EINVAL;
+
+	guard(srcu)(&mpam_srcu);
+	count = mpam_resctrl_policy_scopes(&scopes);
+	if (count < 0)
+		return count;
+
+	if (private) {
+		for (i = 0; i < count; i++) {
+			struct mpam_policy *policy = mpam_alloc_policy(scopes[i].comp);
+
+			if (IS_ERR(policy)) {
+				ret = PTR_ERR(policy);
+				goto free_private;
+			}
+			scopes[i].policy = policy;
+			ret = mpam_configure_policy(policy, scopes[i].comp, &cfg);
+			if (ret)
+				goto free_private;
+		}
+	}
+
+	ret = mpam_change_policy_bindings(closid, scopes, count, false);
+	if (!ret)
+		return 0;
+free_private:
+	for (i = 0; i < count; i++)
+		if (scopes[i].policy)
+			mpam_free_policy(scopes[i].policy);
+	return ret;
+}
+
+static int mpam_resctrl_policy_retire(u32 closid, bool private)
+{
+	struct mpam_policy_selection *scopes __free(kfree) = NULL;
+	struct mpam_policy **entries __free(kfree) = NULL;
+	int count, i, ret, err = 0;
+
+	if (!closid || closid > mpam_policy_partid_max)
+		return -EINVAL;
+
+	guard(srcu)(&mpam_srcu);
+	count = mpam_resctrl_policy_scopes(&scopes);
+	if (count < 0)
+		return count;
+	if (private) {
+		entries = kcalloc(count, sizeof(*entries), GFP_KERNEL);
+		if (!entries)
+			return -ENOMEM;
+		for (i = 0; i < count; i++) {
+			ret = mpam_lookup_policy(scopes[i].comp, closid, &entries[i]);
+			if (ret < 0)
+				return ret;
+		}
+	}
+
+	ret = mpam_change_policy_bindings(closid, scopes, count, true);
+	if (ret)
+		return ret;
+
+	for (i = 0; i < count; i++) {
+		if (!private) {
+			mpam_free_unused_policies(scopes[i].comp);
+		} else if (entries[i]) {
+			ret = mpam_free_policy(entries[i]);
+			if (ret && !err)
+				err = ret;
+		}
+	}
+	return err;
+}
+
+static u32 mpam_resctrl_policy_num_closid(void)
+{
+	return mpam_policy_partid_max + 1;
+}
+
+static int mpam_policy_enter(void)
+{
+	struct rdt_resource *l3 = &mpam_resctrl_controls[RDT_RESOURCE_L3].resctrl_res;
+	u32 num_closid = 1;
+
+	if (resctrl_arch_alloc_capable())
+		num_closid = mpam_policy_partid_max + 1;
+
+	l3->mon.num_rmid = (mpam_pmg_max + 1) * num_closid;
+	return 0;
+}
+
+static int mpam_policy_leave(void)
+{
+	mpam_resctrl_set_num_rmid();
+	return 0;
+}
+
+static const struct resctrl_policy_ops mpam_policy_ops = {
+	.supports_domain	= mpam_resctrl_policy_supports_domain,
+	.enter			= mpam_policy_enter,
+	.leave			= mpam_policy_leave,
+	.num_closid		= mpam_resctrl_policy_num_closid,
+	.init			= mpam_resctrl_policy_init,
+	.apply			= mpam_resctrl_policy_apply,
+	.retire			= mpam_resctrl_policy_retire,
+	.disable		= mpam_policy_disable,
+	.get_config		= mpam_get_config,
+};
+
 int mpam_resctrl_setup(void)
 {
 	int err = 0;
@@ -1950,6 +2220,8 @@ int mpam_resctrl_setup(void)
 			pr_debug("Failed to initialise rid %u\n", rid);
 			goto internal_error;
 		}
+		if (res->resctrl_res.alloc_capable)
+			res->resctrl_res.policy_ops = &mpam_policy_ops;
 	}
 
 	/* Find some classes to use for monitors */
-- 
2.39.2 (Apple Git-143)


