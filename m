Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3662D606A334
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 03:48:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cQZi4Esr;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=Mu2RyJET
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=PBn6EXJrgwolUYxQwzTJIZoR6sacDreesbW7m5Mz4Po=; b=cQZi4EsrkS9xKt
	0c0OJshZyx5kFogwhLLtfuINr/U5tOvxsRHpnkIkYn7GFpPTl6D9w+DI8YOWrgDDHlIVMN1gVd3o/
	Hgws0q259XkOMTtC6oyG9+s9tkxffC9/V9dZLuV7kgHLEtP0ykvdFMbAZ0yCqvLHGlE+bqVmIDiCW
	QOCrlImt5hSF2g+tuTyDMxRogaOujTqF2rgtUciDYN5o3RcGzao+CoKzSm3FClGPYrknmvL1qB3F7
	JXWobOv48uGaYb+5g7LWwUKX+F1PPieEpP7GRlXuED1aeXMOcEZiaIS/onizGDBVFTR9fFWH4c7T8
	DNG/uGxQ4kJsyNGNuCAQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgDKY-0000000CGPv-3WpW;
	Wed, 23 Dec 2026 03:47:58 +0000
Received: from mail-pf1-x42e.google.com ([2607:f8b0:4864:20::42e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgDCd-0000000CALU-2V3M
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 03:39:50 +0000
Received: by mail-pf1-x42e.google.com with SMTP id d2e1a72fcca58-8e9cec84da4so996146b3a.3
        for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 19:39:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1797997187; x=1798601987; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PBn6EXJrgwolUYxQwzTJIZoR6sacDreesbW7m5Mz4Po=;
        b=Mu2RyJETeczETEda0slib1zMMp/Yg86JFY78L6GRXWyBTBwfg6xnjb4j1e+fWzEnWA
         Kjr30R92RuzNGriE4pqpquOFPj98hLEZmDXCA2mRscNWF0+EVkGQ/jiOFUpR63ukbD0I
         5YD/Fzlnreivrd8ZV7mANG+k3KN2BpbJgU27GZBm7VEzVdfDIAPeVZyJN+u0xDdZmdMc
         NpyRcS7RgcCS20BlaihhOwrlwiSzPCjVLzAUoIxxXvGTeE5lWobCuY7pUWRyB0frxcZj
         Bn74/cE43+nAqUeM0m5sN6WiBB9hU8CzQV/Vejwcy3ZtnIW5kOMhoGBbFHv9Gmh7BPX1
         ME8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797997187; x=1798601987;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PBn6EXJrgwolUYxQwzTJIZoR6sacDreesbW7m5Mz4Po=;
        b=SUi77qz7hSJsCpwshyMO7ybhV9Gfna84YsGbAiNigu//YrU8B+8YWpvOSgWdSpjuly
         kbcct7B8IhhM9G7DcAxgLQ4j22/3q3t3UqcjBV07YJqNx1nVuwA0q1tQIgVXovvt7+o0
         u1HAQxvekd2zYfykvq5gUrc+6ko5ixASLJO7KpzVFhlcxPl7rizst+2W+H/8bWPI/g4J
         9Fnb4DwEYk//LBn7v/M/B7nGU4Z8jcgGxzFngnoW2RDlA4WG7Yih8Fe4YfAWSa8UjYsF
         sXtyP53qQDdP8bDsQiu7rvR7cRG0f1BZE431avuH5lxWbIWdZ8lQjhibvTQd4+wYQgiV
         cPXA==
X-Forwarded-Encrypted: i=1; AL+hErGkcJFijU5/uzIhTO3AGQZoDJdNmvevOSN3BD2U6IHn+e6kEZ1oXUUXJz8QTxMSG0YyZt7VJak2aKJsaHnIZW0C@lists.infradead.org
X-Gm-Message-State: AB4q+uHWNKV33IfHUzZ1lfjaqaIvA7CvcPu861S3sLLFIj0Uz6VeN7u2
	4v6xoVsphf/XfeDp41K4wEjS5NF45kKzpBKfup9ioexT7uoA9acFqjwnCRqorO7BO7w=
X-Gm-Gg: AZFdTZem/qMhKyCjQXmtx7/IQB1/wNkiwL1e0454sFSvAyOoGPy5JGnr6Kwr821EKIu
	PORColf0g+efZjLi383MIv08rGfXv8tiBQm2la62nSE7eOJJziT6v8D2w0PMr2/prpDtZu4csPy
	1F8a6f70L+np2JDQu8bEbclSwXza6MLfJdVKa+baN2BEHBR52sX94l7yfcj+HpLsxsEztftXDXJ
	6khYtsxVnnU3eWPwZe/k4DEgd2RteiZssCPyQCBCgbOIiZsYFsWoF9jxbZMWPjJnw/Ay4rEtHun
	o9oLU8BkfCBIIaiHBsdbC8qqZoROVxa7m0LUuDGeuybMz7+A/44CLsQOGM5dS7nFd6AKJGajP1e
	91iLwxNfHxwYBpmnNZTq75LhTvTs5SJGcVmdkwNc3h7JTsbLYa70rv034SlPdHSWFaP/E4J3Z18
	X031YwiEmQcbHXNx2i2Isf2bYuMWOzJVzFGKblm50wZIty5CGFHl2y5w225JbxGzs1jO3eyMppx
	Z+mwCkUGsfWAHkX0BcO0rIpG83mBctvTzJg5xp7uytXvIsu+MWpHz31uWW7k02qyVwIgaQp/5me
	/5OA+VlD7oYgaKd8PR29xqoLVLrwHMBB6IgzAEBQj7Y+woraiXOVd4PoIQLy21zOqz7UVZMG5kR
	SedijSgxONULa
X-Received: by 2002:a05:6a00:178b:b0:8e1:af82:d3b3 with SMTP id d2e1a72fcca58-8f274dca1b5mr3987804b3a.23.1797997186545;
        Tue, 22 Dec 2026 19:39:46 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.241])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246097e7bsm9603991b3a.4.2026.12.22.19.39.38
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 22 Dec 2026 19:39:46 -0800 (PST)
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
Subject: [RFC PATCH v2 01/25] resctrl: Prepare CLOSID selection for policy groups
Date: Wed, 23 Dec 2026 11:38:56 +0800
Message-Id: <20261223033920.69380-2-cuiyunhui@bytedance.com>
X-Mailer: git-send-email 2.39.2 (Apple Git-143)
In-Reply-To: <20261223033920.69380-1-cuiyunhui@bytedance.com>
References: <20261223033920.69380-1-cuiyunhui@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_193948_074457_C3FAB2DB 
X-CRM114-Status: GOOD (  16.95  )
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

Policy groups can use request IDs beyond the ordinary CLOSID range. On
systems where RMIDs depend on CLOSID, selection must account for dirty
RMIDs across the wider range before those IDs can be used.

Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 fs/resctrl/internal.h |  2 +-
 fs/resctrl/monitor.c  | 28 ++++++++++++++++++++--------
 fs/resctrl/rdtgroup.c |  2 +-
 3 files changed, 22 insertions(+), 10 deletions(-)

diff --git a/fs/resctrl/internal.h b/fs/resctrl/internal.h
index e62a277de..3228fabd9 100644
--- a/fs/resctrl/internal.h
+++ b/fs/resctrl/internal.h
@@ -417,7 +417,7 @@ bool closid_allocated(unsigned int closid);
 
 bool closid_alloc_fixed(u32 closid);
 
-int resctrl_find_cleanest_closid(void);
+int resctrl_find_cleanest_closid(u32 first, u32 limit);
 
 void *rdt_kn_parent_priv(struct kernfs_node *kn);
 
diff --git a/fs/resctrl/monitor.c b/fs/resctrl/monitor.c
index b9336464c..6cd5303ac 100644
--- a/fs/resctrl/monitor.c
+++ b/fs/resctrl/monitor.c
@@ -232,6 +232,8 @@ static struct rmid_entry *resctrl_find_free_rmid(u32 closid)
  * resctrl_find_cleanest_closid() - Find a CLOSID where all the associated
  *                                  RMID are clean, or the CLOSID that has
  *                                  the most clean RMID.
+ * @first: First CLOSID to consider, wrapping around to zero.
+ * @limit: Exclusive CLOSID limit for this allocation.
  *
  * MPAM's equivalent of RMID are per-CLOSID, meaning a freshly allocated CLOSID
  * may not be able to allocate clean RMID. To avoid this the allocator will
@@ -242,31 +244,32 @@ static struct rmid_entry *resctrl_find_free_rmid(u32 closid)
  *
  * Return: Free CLOSID on success, < 0 on failure.
  */
-int resctrl_find_cleanest_closid(void)
+int resctrl_find_cleanest_closid(u32 first, u32 limit)
 {
 	u32 cleanest_closid = ~0;
-	int i = 0;
+	u32 i;
 
 	lockdep_assert_held(&rdtgroup_mutex);
 
 	if (!IS_ENABLED(CONFIG_RESCTRL_RMID_DEPENDS_ON_CLOSID))
 		return -EIO;
 
-	for (i = 0; i < closids_supported(); i++) {
+	for (i = 0; i < limit; i++) {
+		u32 closid = (first + i) % limit;
 		int num_dirty;
 
-		if (closid_allocated(i))
+		if (closid_allocated(closid))
 			continue;
 
-		num_dirty = closid_num_dirty_rmid[i];
+		num_dirty = closid_num_dirty_rmid[closid];
 		if (num_dirty == 0)
-			return i;
+			return closid;
 
 		if (cleanest_closid == ~0)
-			cleanest_closid = i;
+			cleanest_closid = closid;
 
 		if (num_dirty < closid_num_dirty_rmid[cleanest_closid])
-			cleanest_closid = i;
+			cleanest_closid = closid;
 	}
 
 	if (cleanest_closid == ~0)
@@ -1876,8 +1879,17 @@ static int closid_num_dirty_rmid_alloc(struct rdt_resource *r)
 {
 	if (IS_ENABLED(CONFIG_RESCTRL_RMID_DEPENDS_ON_CLOSID)) {
 		u32 num_closid = resctrl_arch_get_num_closid(r);
+		u32 idx_limit, last_closid, last_rmid;
 		u32 *tmp;
 
+		/* Include request IDs that can have RMIDs in a policy mount. */
+		idx_limit = resctrl_arch_system_num_rmid_idx();
+		if (idx_limit) {
+			resctrl_arch_rmid_idx_decode(idx_limit - 1, &last_closid,
+						     &last_rmid);
+			num_closid = max(num_closid, last_closid + 1);
+		}
+
 		/* For ARM memory ordering access to closid_num_dirty_rmid */
 		mutex_lock(&rdtgroup_mutex);
 
diff --git a/fs/resctrl/rdtgroup.c b/fs/resctrl/rdtgroup.c
index c56cc1507..ca8828fe5 100644
--- a/fs/resctrl/rdtgroup.c
+++ b/fs/resctrl/rdtgroup.c
@@ -192,7 +192,7 @@ static int closid_alloc(void)
 
 	if (IS_ENABLED(CONFIG_RESCTRL_RMID_DEPENDS_ON_CLOSID) &&
 	    resctrl_is_mon_event_enabled(QOS_L3_OCCUP_EVENT_ID)) {
-		cleanest_closid = resctrl_find_cleanest_closid();
+		cleanest_closid = resctrl_find_cleanest_closid(0, closid_free_map_len);
 		if (cleanest_closid < 0)
 			return cleanest_closid;
 		closid = cleanest_closid;
-- 
2.39.2 (Apple Git-143)


