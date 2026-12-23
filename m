Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D5EC606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 03:48:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tuVAmOuY;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=GiLnk88n
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=BVpvCbsUbTW9Hqi09bg5adSHvXdFrQoaQ5uObu6sKF8=; b=tuVAmOuYj1X4rt
	WiGKVUemUvvcRF5NMLt8xXgI6HTPL+mLDnB1bGi5mVD31VcyIzNA+oBirztl5JfDPkshKERIyt3sV
	FM4g43zGtmKAT/zT4N+6NDQ+eRZng9Q6b0JVzjUM/fJt2bROiZ++co9N+b8zYRGY4WkPWwSMSK0Q3
	MBN1rqmnk6RjU9MWlzls1mMczVWmdORhXqwFXgX+ebGHOOhill9f333kT+9pxAp0VJSIjGQ85dc40
	SIouzNDBrxc0HGtPzslD4qHbHE6cdIJxSlZWyWzPt8KvaJbUGS64WHmiXMoR95pxo6xi6mf6+NL8a
	wkni8sdmB1nYN1HXAJ5Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgDKa-0000000CGSw-2dI6;
	Wed, 23 Dec 2026 03:48:00 +0000
Received: from mail-pf1-x432.google.com ([2607:f8b0:4864:20::432])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgDFY-0000000CERE-0B4o
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 03:42:49 +0000
Received: by mail-pf1-x432.google.com with SMTP id d2e1a72fcca58-8f262056765so751397b3a.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 19:42:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1797997367; x=1798602167; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BVpvCbsUbTW9Hqi09bg5adSHvXdFrQoaQ5uObu6sKF8=;
        b=GiLnk88nFzSn/NvBDZJUWYUGJwV1b0z7EYKeQS6zSIrknBnGbVYmsNBLjsRYGRnXdz
         e1zAt94FiZQzn5r2B6HOFiWkEd2sDNDw/jvnrLAXjCxxGXGNM+l+tYd3fjbGYFr58jTf
         DCq5hQf3FTktPHV4CFBlwcAN00tGkLTFYkFMrYEvH7h3YKsM5swx5ZnLrZHRx0kBpDd2
         FHIB7hZ9kgZSKh36LwioBWSJqJw9q2+BKEKl5TpVbPlzDaKQskFCfrQ3RjSwYv9sE0+R
         5t4/KUzF5x50tmomRlAL5PXHqtQnwR/td7z2hNpppFQm5R6AZO9zQhLLGvyJJOStBpXv
         UvnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797997367; x=1798602167;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BVpvCbsUbTW9Hqi09bg5adSHvXdFrQoaQ5uObu6sKF8=;
        b=zFdXK73vr3B34VvLVYk0KGVbcGcnxkTUmUx+PDaWK8jNNISn9fTh4JYah8JjS3HWIV
         +B0bV56dEVwMpCtuGOAGXVVS49sZ1ns4WjTvNYDSdRixodidYJHrTCV9C77ktojmhTiI
         /+okuWeEAK3L/mKai9V3lXvoI3+vjN4Y9fCrYgKqxqQv42uWiFhFkOio8MOr2yd1iFGu
         42aXcTSLoD5rTY2Ky2Y1ZPXlFi1weKWoNg7RBMxXqmfZzy+9teJGubuO15iGjGI1MzDU
         vz4rkWJJdIwUh8hjljyamh4YaaBOS7DIlz3hDC6y5+rSSfGfDH/Bpm8neQnOtGzZs3XA
         FVtA==
X-Forwarded-Encrypted: i=1; AL+hErHZUMJqlNagUJGefcscg4txcMqbcqIIesDbBBy3EAN2iTL4aOo6lm6i0qVf35/Ro8dHIhDgC7T4WMFt0GwIvhhz@lists.infradead.org
X-Gm-Message-State: AB4q+uFV7Rdi4OwNRo57cjn5yMqzlRXT4dVvS/i70IF4HRdToqMJ+a+M
	FIe6zKS8gk60OE1P4Xz5zNpxl11KVIPlgd/SDgtaGYuJgcmB7ItJlrF9Xcg7wU921is=
X-Gm-Gg: AZFdTZd+y+yUdovGlLhSgyK9guD61pBdXcXeor6faN0imdWrz5YV73yfXFe5iPevit5
	0LV+AedPDIKJLc/mr3hvx6GoEYbQ7JnTWlVxsW6aLjEUh4wO6DSoM5bJqYdh8OTn3UzStr35y7X
	DpVvDdioNV8uMBuo2LaBXBDOE/+YHfgmA9745TUYgrT0jxnU20Yd63X9GGgKDTCLcWxQOTrxQ23
	h/K8UFu7rDq9kra4g405gsrqvttDXkDB6Q5/HYsmyW6K6/nSdbyvt6ORS07G0tEFQ0rUJf0ND38
	HlwVTxqh0k8U2RW+ArJqiLIenc0CBytXVJci4anIMqT1Mdm+EiNSLNFd84CKb/UJQltVeUCU/fl
	1fSlvpkYjSS6wj/tph3ZWtRknp7krXyQq7MkMUhTFEK6snhNbIqSk4Esv/mWXbxbapjMrT9BTf/
	m7jBCOZR8z4wjNEWMKu69xXNMPF3cuGTVdEFd/pXWcAr8RBJZ8nRYDUtlpsUS39UvuVLPBIiY5C
	6TgcFJ8tv9zU8REz7iGFOc2uW3VZjwtjeMaz99u7r7Y/rjfvwcLs3NxsEtm0n6hvfG14QSLzLD9
	kWQUuAhISGewX8BF4qHXbIVQ0H/+93cmhhegaZs3GPwt7qeJANkkCcAcqGYitTcJpvTqFPiJcrd
	OjHkodHWVu/Zq
X-Received: by 2002:a05:6a00:181c:b0:8f2:3809:5782 with SMTP id d2e1a72fcca58-8f274e34a36mr3061416b3a.58.1797997366960;
        Tue, 22 Dec 2026 19:42:46 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.241])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246097e7bsm9603991b3a.4.2026.12.22.19.42.37
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 22 Dec 2026 19:42:46 -0800 (PST)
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
Subject: [RFC PATCH v2 20/25] arm_mpam: Map multiple request PARTIDs in one update
Date: Wed, 23 Dec 2026 11:39:15 +0800
Message-Id: <20261223033920.69380-21-cuiyunhui@bytedance.com>
X-Mailer: git-send-email 2.39.2 (Apple Git-143)
In-Reply-To: <20261223033920.69380-1-cuiyunhui@bytedance.com>
References: <20261223033920.69380-1-cuiyunhui@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_194248_090783_B774418A 
X-CRM114-Status: GOOD (  18.95  )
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

An edit to a shared policy can change the allocations of several groups.
Apply their request mappings as one batch so a failed write can be
rolled back for all affected groups.

Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 drivers/resctrl/mpam_devices.c  | 78 +++++++++++++++++++++++++--------
 drivers/resctrl/mpam_internal.h |  9 ++++
 2 files changed, 68 insertions(+), 19 deletions(-)

diff --git a/drivers/resctrl/mpam_devices.c b/drivers/resctrl/mpam_devices.c
index bf209ddff..b703b81d5 100644
--- a/drivers/resctrl/mpam_devices.c
+++ b/drivers/resctrl/mpam_devices.c
@@ -4,6 +4,7 @@
 #define pr_fmt(fmt) "%s:%s: " fmt, KBUILD_MODNAME, __func__
 
 #include <linux/acpi.h>
+#include <linux/overflow.h>
 #include <linux/atomic.h>
 #include <linux/arm_mpam.h>
 #include <linux/bitfield.h>
@@ -3251,6 +3252,7 @@ struct mpam_map_update {
 	struct mpam_component	*scope;
 	void			*old;
 	void			*target;
+	u16			reqpartid;
 	bool			prepared;
 };
 
@@ -3269,6 +3271,7 @@ struct mpam_map_change {
 	struct list_head	list;
 	struct mpam_msc		*msc;
 	struct mpam_component	*scope;
+	u16			reqpartid;
 	u16			old_intpartid;
 	u16			target_intpartid;
 	bool			attempted;
@@ -3365,6 +3368,7 @@ static int mpam_snapshot_policy_maps(struct mpam_map_update *update,
 
 		change->msc = msc;
 		change->scope = scope;
+		change->reqpartid = reqpartid;
 		change->target_intpartid = target;
 		list_add_tail(&change->list, changes);
 		ret = mpam_access_policy_map(msc, reqpartid, &change->old_intpartid,
@@ -3380,7 +3384,7 @@ static int mpam_snapshot_policy_maps(struct mpam_map_update *update,
 	return 0;
 }
 
-static int mpam_commit_policy_maps(u16 reqpartid, struct list_head *changes)
+static int mpam_commit_policy_maps(struct list_head *changes)
 {
 	struct mpam_map_change *change;
 	int ret;
@@ -3390,7 +3394,7 @@ static int mpam_commit_policy_maps(u16 reqpartid, struct list_head *changes)
 			continue;
 
 		change->attempted = true;
-		ret = mpam_access_policy_map(change->msc, reqpartid,
+		ret = mpam_access_policy_map(change->msc, change->reqpartid,
 					     &change->target_intpartid, true);
 		if (ret)
 			goto restore;
@@ -3403,7 +3407,7 @@ static int mpam_commit_policy_maps(u16 reqpartid, struct list_head *changes)
 	list_for_each_entry_reverse(change, changes, list) {
 		if (!change->attempted)
 			continue;
-		if (mpam_access_policy_map(change->msc, reqpartid,
+		if (mpam_access_policy_map(change->msc, change->reqpartid,
 					   &change->old_intpartid, true)) {
 			change->scope->policy_mapping_failed = true;
 			ret = -EIO;
@@ -3437,6 +3441,7 @@ static int mpam_prepare_policy_maps(u16 reqpartid,
 			return -EINVAL;
 
 		update->scope = scope;
+		update->reqpartid = reqpartid;
 		update->target = policy;
 		if (!policy && !unbind)
 			update->target = xa_mk_value(0);
@@ -3485,42 +3490,53 @@ static void mpam_publish_policy_binding(struct mpam_map_update *update,
 		new->nr_bindings++;
 }
 
-static int mpam_change_policy_scopes(u16 reqpartid,
-				     const struct mpam_policy_selection *selection,
-				     unsigned int count, bool unbind,
-				     struct list_head *mscs)
+/* Each binding set owns a distinct request PARTID. */
+static int mpam_change_policy_sets(const struct mpam_policy_binding *bindings,
+				   unsigned int count, struct list_head *mscs)
 {
 	struct mpam_map_change *change, *tmp;
 	struct mpam_map_update *updates;
+	unsigned int total = 0, prepared = 0, i;
 	LIST_HEAD(changes);
-	unsigned int i;
 	int ret;
 
-	if (!reqpartid)
-		return -EINVAL;
-	if (!count)
+	for (i = 0; i < count; i++) {
+		if (!bindings[i].reqpartid)
+			return -EINVAL;
+		if (check_add_overflow(total, bindings[i].count, &total))
+			return -EOVERFLOW;
+	}
+	if (!total)
 		return 0;
 
-	updates = kcalloc(count, sizeof(*updates), GFP_KERNEL);
+	updates = kcalloc(total, sizeof(*updates), GFP_KERNEL);
 	if (!updates)
 		return -ENOMEM;
 
 	guard(mutex)(&mpam_policy_lock);
-	ret = mpam_prepare_policy_maps(reqpartid, selection, count, unbind, mscs,
-				       updates, &changes);
+	ret = 0;
+	for (i = 0; i < count; i++) {
+		const struct mpam_policy_binding *binding = &bindings[i];
+
+		ret = mpam_prepare_policy_maps(binding->reqpartid, binding->selection,
+					       binding->count, binding->retire, mscs,
+					       &updates[prepared], &changes);
+		prepared += binding->count;
+		if (ret)
+			break;
+	}
 	if (!ret)
-		ret = mpam_commit_policy_maps(reqpartid, &changes);
+		ret = mpam_commit_policy_maps(&changes);
 
-	for (i = 0; i < count; i++) {
+	for (i = 0; i < prepared; i++) {
 		struct mpam_map_update *update = &updates[i];
 
 		if (!update->prepared)
 			continue;
-
 		if (ret)
-			xa_release(&update->scope->policy_bindings, reqpartid);
+			xa_release(&update->scope->policy_bindings, update->reqpartid);
 		else
-			mpam_publish_policy_binding(update, reqpartid);
+			mpam_publish_policy_binding(update, update->reqpartid);
 	}
 	list_for_each_entry_safe(change, tmp, &changes, list) {
 		list_del(&change->list);
@@ -3530,6 +3546,30 @@ static int mpam_change_policy_scopes(u16 reqpartid,
 	return ret;
 }
 
+static int mpam_change_policy_scopes(u16 reqpartid,
+				     const struct mpam_policy_selection *selection,
+				     unsigned int count, bool retire,
+				     struct list_head *mscs)
+{
+	const struct mpam_policy_binding binding = {
+		.selection = selection, .count = count,
+		.reqpartid = reqpartid, .retire = retire,
+	};
+
+	return mpam_change_policy_sets(&binding, 1, mscs);
+}
+
+int mpam_change_policy_batch(const struct mpam_policy_binding *bindings,
+			     unsigned int count)
+{
+	lockdep_assert_cpus_held();
+	if (!mpam_is_enabled())
+		return -EIO;
+
+	guard(srcu)(&mpam_srcu);
+	return mpam_change_policy_sets(bindings, count, &mpam_all_msc);
+}
+
 int mpam_change_policy_bindings(u16 reqpartid,
 				const struct mpam_policy_selection *selection,
 				unsigned int nr_selections, bool unbind)
diff --git a/drivers/resctrl/mpam_internal.h b/drivers/resctrl/mpam_internal.h
index 60bd83393..cbf8af481 100644
--- a/drivers/resctrl/mpam_internal.h
+++ b/drivers/resctrl/mpam_internal.h
@@ -392,6 +392,13 @@ struct mpam_policy_control {
 	struct mpam_config	cfg;
 };
 
+struct mpam_policy_binding {
+	const struct mpam_policy_selection	*selection;
+	unsigned int				count;
+	u16					reqpartid;
+	bool					retire;
+};
+
 struct mpam_component {
 	u32			comp_id;
 
@@ -559,6 +566,8 @@ int mpam_bind_policy(struct mpam_component *comp, u16 reqpartid,
 		     struct mpam_policy *policy);
 int mpam_unbind_policy(struct mpam_component *comp, u16 reqpartid);
 void mpam_policy_disable(void);
+int mpam_change_policy_batch(const struct mpam_policy_binding *bindings,
+			     unsigned int count);
 struct mpam_policy *mpam_get_shared_policy(struct mpam_component *scope,
 					   const struct mpam_policy_control *controls,
 					   unsigned int count);
-- 
2.39.2 (Apple Git-143)


