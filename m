Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0E9E606A333
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 03:48:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3vcznAay;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=Z8DDgI0h
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=04/u92SuqkE5N3RQPS60tH/8YlXd+s+lU0ueAMIoC44=; b=3vcznAayCu35+b
	/RAGy3s7Vcom0uWm8CFLtoNwB6Cm3X8Ppio00HsjUv6v2myCPqJjMTWZyk8C/4S4WQUmUMP2O1WOY
	fKK54pZME2C2fXodETOIn6zKsyLLCDtH8Y/RNRjJO4Y+xDLMBnLj76UeIUgOTveZLNVPu3hbITVOI
	ja51R4d3+M7g6c+k1YE/fk3L8BCLeVWoTwkQjdAh1ZrJz16BOzOzyLuTsSWjDE/2YpkAzmkqarKAL
	keRXYEtqkDF6i8GnMAh7VyLsx7WfaBrOzNQCgLE25SbefF7/83AwZWJZLFKnPt2agsAcIc13hpcxz
	Xd4/NuedsDaADVLAIT9A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgDKZ-0000000CGRr-3Vc5;
	Wed, 23 Dec 2026 03:47:59 +0000
Received: from mail-pf1-f170.google.com ([209.85.210.170])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgDEm-0000000CDcD-0DcC
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 03:42:01 +0000
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8f23e273f34so687546b3a.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 19:41:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1797997319; x=1798602119; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=04/u92SuqkE5N3RQPS60tH/8YlXd+s+lU0ueAMIoC44=;
        b=Z8DDgI0hwPeHO6bzm3tUEYpzjvd35L5zNFtwEicKoVW8mfmD1WPeKjeUKxffR5Ts9d
         bSayNL6xqgJYppe4ajAz6WkQmkEYTALkwI2xrc23Uq4HdJPkurWfWpDueHAOLo2qlM5A
         B84jUA8tjAoSSZzvmTUJoK3K7gAzzv17VqfvJJsSOCyRHrtCfQKKRAnPts6BxMgMPpdr
         H1/o+IFEMCA74SPspRwF82PNV24oavfpZj0Y+EzL3gsxno9PugO8CPH7KnBaEbUOcUNR
         pB5FQAlJfbJiR59uEcJjm3TPC7mcSgtRTpdtVYEMJCQU7qbqryVrsKRHu63ogwLX+88R
         vkwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797997319; x=1798602119;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=04/u92SuqkE5N3RQPS60tH/8YlXd+s+lU0ueAMIoC44=;
        b=THtBB+PqyMtvm+NZN2Y+CxK6KiLeGi+sCiXjw4yrLJ1Jfm/XmHTKzu5hWIB9rL1Tvn
         qUlt/OK+PLqhARYE72nqYDdRoP4BnR8RZ9ZfJ5fCZ8hwqI0t0ZXKQGrMVBFgGfdOlO9L
         1CQ+dmD+pyERU7QY+ZwBBdLQpyHaHXgVuvLr/FQ/fTwJFp+WTo9dk/HrG9IxQp0RoIQf
         JhvX4BjNxlOIhRF+ozNSqs5RSgk3TSY3A4KFKRDC8wNtqOcG3mH7z83Ndj91CTFGy62P
         7tGXWUIx+RZTdzDVg1CkUN8nRHVr+NtRNFTSOYCruPp6jHh/VPk+JgRFiolN2JKxGxwV
         ZH6g==
X-Forwarded-Encrypted: i=1; AL+hErHSXkmd+NAaFxO9ODSWHTk3tw9LD1HRHOe+nYgU7XYpUWxFQh8WHDRvae/kVXaZuIt4IA2xiJVNz5zV21wIcf0S@lists.infradead.org
X-Gm-Message-State: AB4q+uHMhtyhiKvHqgkwkJJKFexigZkoJ0Z3sSZntff8Xx0ViOlowcTX
	r4hDBHJlWysfed9i9IzLTAuMhgmsJwPT2k+OM06m+pRP1WUqPkmS6wVCe+ZJZKyLg3I=
X-Gm-Gg: AZFdTZea20JDP5fRgaP6abrm3oB+VndpBGbY3O2LDwe2P0PBXTcHN5E7BB18ON7+Ja8
	vhw8xD+yl2ivAz4i+GQj8tpFFKQ6hwo2QzRn+VyPIz8/tmlnCPQb7WhgszfitcV5r8tnRvVNDWN
	7x4TjyeBDJT4xPQTL/BU/Q5U8nyYUZvX3j8H1RCJaEvrfnjxF2HHal3nFARz7BZLbO+w9+FUo2h
	juoVFlrDsA9uno+MYFYJQqp9hV+Xb7rs5c0oq322xqVRbD6IKH0a74hoZGVCl8zy/wV/GbOqOKW
	RPR+XPG9fHyb0LUJ69/Un5q4wPu2M5q8XDwutr6iscRwrj7DsB6d1j2CUfTDGZwJTHiUHQ7sY8m
	PY6lmWpPrSsLoOEN7TLiEnhBBhyxxBE9SZdDf1XsNpJOoqKbpuO8oYvCJT9gC8IUPGW7LrgoFzl
	E19kZmRb/s00OjV9xKiPWk2/hExy0RKbQUb9jKq0ysfQHOETvEo7oBnabhBM2vyTyea9ACJvPdC
	MynKsMW7H3RpWTFiofbI0c9SoVSOLTfnvZoVAGkDn/mO0Xfa/fVkbyv3G1fqXwyULJDJn+1kShP
	6p5NOaIEBnCdrZ41f+Z0rZhA4dfYUUI9L65rxVJTyoAgjlmbthuFucaDF4gVlyT6SCXAMRiU2xU
	bHNpUSUs98gJNZ+sPtX0kCClZH9AbOyBkrt0=
X-Received: by 2002:a05:6a00:f87:b0:8f2:3cdd:b8a9 with SMTP id d2e1a72fcca58-8f274b9f4afmr3403327b3a.6.1797997318834;
        Tue, 22 Dec 2026 19:41:58 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.241])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246097e7bsm9603991b3a.4.2026.12.22.19.41.49
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 22 Dec 2026 19:41:58 -0800 (PST)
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
Subject: [RFC PATCH v2 15/25] arm_mpam: Unbind a request PARTID from a policy entry
Date: Wed, 23 Dec 2026 11:39:10 +0800
Message-Id: <20261223033920.69380-16-cuiyunhui@bytedance.com>
X-Mailer: git-send-email 2.39.2 (Apple Git-143)
In-Reply-To: <20261223033920.69380-1-cuiyunhui@bytedance.com>
References: <20261223033920.69380-1-cuiyunhui@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_194200_117709_B6A7AF6E 
X-CRM114-Status: GOOD (  17.47  )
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

A policy entry can be reused once its requests have been redirected.
Restore identity mappings for retired legacy PARTIDs and the default
mapping for retired extended PARTIDs before releasing the old binding.

Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 drivers/resctrl/mpam_devices.c  | 83 +++++++++++++++++++++++++++------
 drivers/resctrl/mpam_internal.h |  1 +
 2 files changed, 69 insertions(+), 15 deletions(-)

diff --git a/drivers/resctrl/mpam_devices.c b/drivers/resctrl/mpam_devices.c
index bce7a91b0..e2d57a5c5 100644
--- a/drivers/resctrl/mpam_devices.c
+++ b/drivers/resctrl/mpam_devices.c
@@ -3160,6 +3160,17 @@ static int mpam_access_policy_map(struct mpam_msc *msc, u16 reqpartid,
 	return ret;
 }
 
+static u16 mpam_legacy_partid_max(void)
+{
+	return READ_ONCE(mpam_partid_max);
+}
+
+static u16 mpam_retired_intpartid(u16 reqpartid)
+{
+	/* Only the legacy range is safe for an identity mapping on every MSC. */
+	return reqpartid <= mpam_legacy_partid_max() ? reqpartid : 0;
+}
+
 struct mpam_map_change {
 	struct list_head	list;
 	struct mpam_msc		*msc;
@@ -3230,14 +3241,15 @@ static int mpam_commit_policy_maps(struct mpam_component *scope, u16 reqpartid,
 	return scope->policy_mapping_failed ? -EIO : ret;
 }
 
-static int mpam_bind_policy_scope(struct mpam_component *comp, u16 reqpartid,
-				  struct mpam_policy *policy,
-				  struct list_head *mscs)
+static int mpam_change_policy_scope(struct mpam_component *comp, u16 reqpartid,
+				    struct mpam_policy *policy, bool unbind,
+				    struct list_head *mscs)
 {
 	struct mpam_component *scope = comp->partid_scope;
-	void *target = policy ? (void *)policy : xa_mk_value(0);
 	struct mpam_map_change *change, *tmp;
-	void *old;
+	struct mpam_policy *previous;
+	void *old, *target;
+	u16 intpartid;
 	int ret;
 	LIST_HEAD(changes);
 
@@ -3252,27 +3264,54 @@ static int mpam_bind_policy_scope(struct mpam_component *comp, u16 reqpartid,
 	if (policy && list_empty(&policy->configs))
 		return -EINVAL;
 
+	/*
+	 * A live group selecting the default is tracked for replay. A
+	 * retired group restores its unused mapping without a replay record.
+	 */
+	target = policy;
+	if (!policy && !unbind)
+		target = xa_mk_value(0);
+
 	old = xa_load(&scope->policy_bindings, reqpartid);
 	if (old == target)
 		return 0;
+	previous = xa_is_value(old) ? NULL : old;
 
 	/* Reserve metadata before touching registers. */
-	ret = xa_reserve(&scope->policy_bindings, reqpartid, GFP_KERNEL);
-	if (ret)
-		return ret;
+	if (target) {
+		ret = xa_reserve(&scope->policy_bindings, reqpartid, GFP_KERNEL);
+		if (ret)
+			return ret;
+	}
 
 	ret = mpam_snapshot_policy_maps(scope, mscs, reqpartid, &changes);
 	if (ret)
 		goto release;
 
-	ret = mpam_commit_policy_maps(scope, reqpartid,
-				      policy ? policy->intpartid : 0, &changes);
+	if (old) {
+		u16 expected = previous ? previous->intpartid : 0;
+
+		list_for_each_entry(change, &changes, list) {
+			if (change->old_intpartid != expected) {
+				scope->policy_mapping_failed = true;
+				ret = -EIO;
+				goto release;
+			}
+		}
+	}
+
+	if (unbind)
+		intpartid = mpam_retired_intpartid(reqpartid);
+	else
+		intpartid = policy ? policy->intpartid : 0;
+
+	ret = mpam_commit_policy_maps(scope, reqpartid, intpartid, &changes);
 	if (ret)
 		goto release;
 
 	xa_store(&scope->policy_bindings, reqpartid, target, GFP_NOWAIT);
-	if (old && !xa_is_value(old))
-		((struct mpam_policy *)old)->nr_bindings--;
+	if (previous)
+		previous->nr_bindings--;
 	if (policy)
 		policy->nr_bindings++;
 	goto free;
@@ -3287,15 +3326,29 @@ static int mpam_bind_policy_scope(struct mpam_component *comp, u16 reqpartid,
 	return ret;
 }
 
-int mpam_bind_policy(struct mpam_component *comp, u16 reqpartid,
-		     struct mpam_policy *policy)
+static int mpam_change_policy_binding(struct mpam_component *comp,
+				      u16 reqpartid, struct mpam_policy *policy,
+				      bool unbind)
 {
 	lockdep_assert_cpus_held();
 	if (!mpam_is_enabled())
 		return -EIO;
 
 	guard(srcu)(&mpam_srcu);
-	return mpam_bind_policy_scope(comp, reqpartid, policy, &mpam_all_msc);
+	return mpam_change_policy_scope(comp, reqpartid, policy, unbind,
+					&mpam_all_msc);
+}
+
+int mpam_bind_policy(struct mpam_component *comp, u16 reqpartid,
+		     struct mpam_policy *policy)
+{
+	return mpam_change_policy_binding(comp, reqpartid, policy, false);
+}
+
+/* The caller has moved the CPUs and tasks off this request PARTID. */
+int mpam_unbind_policy(struct mpam_component *comp, u16 reqpartid)
+{
+	return mpam_change_policy_binding(comp, reqpartid, NULL, true);
 }
 
 static char *mpam_errcode_names[16] = {
diff --git a/drivers/resctrl/mpam_internal.h b/drivers/resctrl/mpam_internal.h
index f25c5ec5d..3c87051c5 100644
--- a/drivers/resctrl/mpam_internal.h
+++ b/drivers/resctrl/mpam_internal.h
@@ -542,6 +542,7 @@ struct mpam_policy *mpam_alloc_policy(struct mpam_component *comp);
 int mpam_free_policy(struct mpam_policy *policy);
 int mpam_bind_policy(struct mpam_component *comp, u16 reqpartid,
 		     struct mpam_policy *policy);
+int mpam_unbind_policy(struct mpam_component *comp, u16 reqpartid);
 int mpam_configure_policy(struct mpam_policy *policy, struct mpam_component *comp,
 			  const struct mpam_config *cfg);
 
-- 
2.39.2 (Apple Git-143)


