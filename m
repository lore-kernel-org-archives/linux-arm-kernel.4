Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AD63606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 03:31:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=r76Re5BH;
	dkim=pass (2048-bit key, unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=hW21y+pR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=csoNd3S5tn8gGsHcMOkvk1N3Xrdx6Zc1j9E2v+QAfEs=; b=r76Re5BHNpvW2f
	2/XA/qzS1J9tcgYjo0VN285Nhm4SkpD8SETErNZ97tL/YJpZgEhAvFkjmvazvX4Z0aMoCXgxZnh0r
	e7m9GH6tn2qx3t/Rj2jg3m49tDSMxanCiKkKSt0KzBEquz59COe9rbcZ12Iso/Z6bUi3v/R/xif6C
	Y11WngiDli5PH40U7/vSXOkTSsFsJk8wTOiauB2YKy0NKwUj+qwXK90tNcYSYYHAdGrGyPsb+deRh
	83763UAJsoYEjWvRfPtNvAJweZ0fjAZHssyXTHAx52u67VzheHWO/BuDykp+zvXs+hTtNWvOOhvfB
	Lz7KWQ3dz+2o/foMIV9Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXrAR-00000002xmg-2egg;
	Mon, 30 Nov 2026 02:30:59 +0000
Received: from mail-pf1-x42c.google.com ([2607:f8b0:4864:20::42c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXrA0-00000002xRg-3Etf
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 02:30:35 +0000
Received: by mail-pf1-x42c.google.com with SMTP id d2e1a72fcca58-8a4c72951b8so6329371b3a.3
        for <linux-arm-kernel@lists.infradead.org>; Sun, 29 Nov 2026 18:30:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796005832; x=1796610632; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=csoNd3S5tn8gGsHcMOkvk1N3Xrdx6Zc1j9E2v+QAfEs=;
        b=hW21y+pRsfsDV/6i/V+n3bcVTXoDbj720fB74VXK1Lc2K9PPs8Uh1hmJyHoqyHeiJV
         l7ujQ1+JlxhoX55+FVhrZsHuxiF8TJFLYm1hkfd6y6QzhRk09xPitnrWHQb81SJK+nYl
         c90VjrJJC9F5ek39CO6C4xPqI929K9XSBCNmUnjQQMuNXlHurpFYB3jqqCEuX6DG8bPT
         2QuVaAphjQVTywM43hIyBAkirdAnDsr7FGKLRF/Ff/IoY6zTw3Gy8AE1GKCz5oqKzQBb
         M/vpDaa6tdHoXW0CNkt+XRXkT7PV3WfpU9bbDUNTxcW5DcEPadZ/HYd61sh/fpqja1Q/
         V3VA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796005832; x=1796610632;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=csoNd3S5tn8gGsHcMOkvk1N3Xrdx6Zc1j9E2v+QAfEs=;
        b=f2YquPLwWS5DCiXfFqqxNIer6e+5YESSd5mIYn3aUHWEzYmORTnb7SmBNALBXy1c/l
         /YcK1EmcqhoNgoq6cNakQ/bP4cWE9sDzKmXiTnM3aJ2BcqlrvbRXnafOJMEgHOPpkapR
         q6D6fbLzApajhNX4sJdq07D2kH9WlKIV8K/nuCm0U58eK323mDlW8e2akkUfnRW5L4M5
         WhZkp1wZRnt6TySci1o9OTRG4lKj+YwWcHawPoHEz2IRBhL/a1WQOJSHnPETTW/SapGg
         9WuR9qyaY3FKcBZKzfbBzps/rsn7BprHU6vzeRFhE9NtHfXpJXC99YmBd0/uwlFqabk5
         EjAg==
X-Forwarded-Encrypted: i=1; AL+hErGspyrOLqUCkDXqMOoRWZ/1p51/nq30cg6ZbusDTSqRC5owaUeSXB9bFcdeui8xlhDXXDcBrC9rRWa6/I28e5Qe@lists.infradead.org
X-Gm-Message-State: APuU4Z/CKjd+IMZzxFEKgiSpCIXMWpDjZxxFXZh5X5kbtDboZmdcQAAm
	QnPas/0LgQtHqFUzmqJPNJwSpfO9QcKVdAMmgEBWZmjFT9KuN3oGqt5rkN0U2/5NBZM=
X-Gm-Gg: AZFdTZcNmuNeB9Olt7lkvRn7oLnlkgtmiwnTwevtN9LoqfS7eUbic11QwxYBlPebAnG
	PJM7V1hCuMS7FYdecrWxA3dCJajVIyF5i4uFW/tA+Ipl312iO5rwNy59XieY7AqtYNBNL+Okd/k
	Yd3KSTc4NcN1ALRLCj5G/gqV9tmZWLO1EZdhejUSKYtQhMG7w7LfMDGVoT/PKtL9IjvatOLCQr+
	paqJlEZC5Ev4fWGDHpLgRJ+a/BQH8/QmQ6hnNFrQRevZA6dmOrtXTvw2Tjd6/QE2anyfXIfuttb
	LwePxtQ/H90CBYipOlUNJ06O+0GZkFaUrnR8G306ZzghcaLqNtgdDb3afO0Iy/uBx8ExhLOo8/G
	RPnoQZaTUGqaWedLhQnsTGMByYApU7h9oUkrwSA4aZBAO98aQ1yYYnQeGhUWZCDksceRPzX8RZ8
	JcEBfEbMwHuqSVEn3rZ6X9bEtnRdYzDEVaPS6Eb8tf7bj35Kg0mDtAtamHzl6W3N00ucsqNbTop
	RJbcPK0GH1ocmfEwj6W9bACx7LZUBmgyKS7phZnoAUYP6Rn2bhBqUXTfvPBXZMGeDbGzIyWuHtE
	3pG5C8aaKWs/v7uRzOWEIX3lbjvx4pN3UlzbZcYoF+Hby+DkJLX3Tu3R3KIeU/1Cqxxs
X-Received: by 2002:a17:90b:5109:b0:3b1:82fb:7e03 with SMTP id 98e67ed59e1d1-3b41c9b25a2mr34025499a91.11.1796005831567;
        Sun, 29 Nov 2026 18:30:31 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.228])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b495035339sm37055744a91.0.2026.11.29.18.30.22
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 29 Nov 2026 18:30:31 -0800 (PST)
From: Yunhui Cui <cuiyunhui@bytedance.com>
To: tony.luck@intel.com,
	reinette.chatre@intel.com,
	ben.horgan@arm.com,
	Dave.Martin@arm.com,
	james.morse@arm.com,
	babu.moger@amd.com,
	fustini@kernel.org,
	tglx@kernel.org,
	mingo@redhat.com,
	bp@alien8.de,
	dave.hansen@linux.intel.com,
	hpa@zytor.com,
	fenghuay@nvidia.com,
	shuah@kernel.org,
	corbet@lwn.net,
	skhan@linuxfoundation.org,
	rdunlap@infradead.org,
	x86@kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-riscv@lists.infradead.org,
	linux-kselftest@vger.kernel.org,
	kunit-dev@googlegroups.com,
	linux-doc@vger.kernel.org
Cc: Yunhui Cui <cuiyunhui@bytedance.com>
Subject: [RFC PATCH 03/13] resctrl: Add a release hook before logical control ID reuse
Date: Mon, 30 Nov 2026 10:29:19 +0800
Message-Id: <20261130022929.71748-4-cuiyunhui@bytedance.com>
X-Mailer: git-send-email 2.39.2 (Apple Git-143)
In-Reply-To: <20261130022929.71748-1-cuiyunhui@bytedance.com>
References: <20261130022929.71748-1-cuiyunhui@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_183034_320737_22CBB7F9 
X-CRM114-Status: GOOD (  16.64  )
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A logical control ID may be reused after its group is removed, but any
remaining controller mapping would make the new group select the old
policy. Add a release hook after tasks and CPUs leave the group and
before the logical ID is freed. If release fails, keep the group and ID
for retry; apply the same rule to failed group creation by quarantining
an ID whose entries cannot be released.

Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 arch/x86/kernel/cpu/resctrl/ctrlmondata.c |  5 +++++
 drivers/resctrl/mpam_resctrl.c            |  5 +++++
 fs/resctrl/rdtgroup.c                     | 16 ++++++++++++++--
 include/linux/resctrl.h                   |  3 +++
 4 files changed, 27 insertions(+), 2 deletions(-)

diff --git a/arch/x86/kernel/cpu/resctrl/ctrlmondata.c b/arch/x86/kernel/cpu/resctrl/ctrlmondata.c
index f6ecbf10ca700..4635069df6174 100644
--- a/arch/x86/kernel/cpu/resctrl/ctrlmondata.c
+++ b/arch/x86/kernel/cpu/resctrl/ctrlmondata.c
@@ -118,6 +118,11 @@ void resctrl_arch_abort_ctrl_update(u32 logical_ctrl_id)
 {
 }
 
+int resctrl_arch_release_ctrl_entries(u32 logical_ctrl_id)
+{
+	return 0;
+}
+
 u32 resctrl_arch_get_config(struct rdt_resource *r, struct rdt_ctrl_domain *d,
 			    u32 closid, enum resctrl_conf_type type)
 {
diff --git a/drivers/resctrl/mpam_resctrl.c b/drivers/resctrl/mpam_resctrl.c
index 9d34b1c214d32..72b4f2b2e4b6e 100644
--- a/drivers/resctrl/mpam_resctrl.c
+++ b/drivers/resctrl/mpam_resctrl.c
@@ -1562,6 +1562,11 @@ void resctrl_arch_abort_ctrl_update(u32 logical_ctrl_id)
 {
 }
 
+int resctrl_arch_release_ctrl_entries(u32 logical_ctrl_id)
+{
+	return 0;
+}
+
 void resctrl_arch_reset_all_ctrls(struct rdt_resource *r)
 {
 	struct mpam_resctrl_res *res;
diff --git a/fs/resctrl/rdtgroup.c b/fs/resctrl/rdtgroup.c
index caa9fe68308e5..30dfdc1edbf00 100644
--- a/fs/resctrl/rdtgroup.c
+++ b/fs/resctrl/rdtgroup.c
@@ -4125,7 +4125,11 @@ static int rdtgroup_mkdir_ctrl_mon(struct kernfs_node *parent_kn,
 out_rmid_free:
 	mkdir_rdt_prepare_rmid_free(rdtgrp);
 out_closid_free:
-	closid_free(closid);
+	if (resctrl_arch_release_ctrl_entries(closid))
+		rdt_last_cmd_printf("Control ID %u quarantined after failed creation\n",
+				    closid);
+	else
+		closid_free(closid);
 out_common_fail:
 	mkdir_rdt_prepare_clean(rdtgrp);
 out_unlock:
@@ -4209,7 +4213,7 @@ static int rdtgroup_ctrl_remove(struct rdtgroup *rdtgrp)
 static int rdtgroup_rmdir_ctrl(struct rdtgroup *rdtgrp, cpumask_var_t tmpmask)
 {
 	u32 closid, rmid;
-	int cpu;
+	int cpu, ret;
 
 	/* Give any tasks back to the default group */
 	rdt_move_group_tasks(rdtgrp, &rdtgroup_default, tmpmask);
@@ -4231,6 +4235,14 @@ static int rdtgroup_rmdir_ctrl(struct rdtgroup *rdtgrp, cpumask_var_t tmpmask)
 	cpumask_or(tmpmask, tmpmask, &rdtgrp->cpu_mask);
 	update_closid_rmid(tmpmask, NULL);
 
+	ret = resctrl_arch_release_ctrl_entries(rdtgrp->closid);
+	cpumask_clear(&rdtgrp->cpu_mask);
+	if (ret) {
+		rdt_last_cmd_printf("Failed to release control ID %u: %d\n",
+				    rdtgrp->closid, ret);
+		return ret;
+	}
+
 	rdtgroup_unassign_cntrs(rdtgrp);
 
 	free_rmid(rdtgrp->closid, rdtgrp->mon.rmid);
diff --git a/include/linux/resctrl.h b/include/linux/resctrl.h
index db6558a8f47eb..495acf2f83ce6 100644
--- a/include/linux/resctrl.h
+++ b/include/linux/resctrl.h
@@ -424,6 +424,9 @@ int resctrl_arch_commit_ctrl_update(u32 logical_ctrl_id);
 
 void resctrl_arch_abort_ctrl_update(u32 logical_ctrl_id);
 
+/* Retire entries before ID reuse; partial cleanup must be retryable. */
+int resctrl_arch_release_ctrl_entries(u32 logical_ctrl_id);
+
 bool resctrl_enable_mon_event(enum resctrl_event_id eventid, bool any_cpu,
 			      unsigned int binary_bits, void *arch_priv);
 
-- 
2.39.2 (Apple Git-143)


