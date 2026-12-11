Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48F6C606A33B
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 18:23:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0qzOjJsy;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=i9r2tWFQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:References:Mime-Version:In-Reply-To:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=5NAe/hip9GiOWENbpVDSr1MwEbjF2UH5CAJPs4fOZpI=; b=0qzOjJsy0qdfR4jmNjLxeRjW3f
	j7bsjE1fbDyhOPLmy26Ufdfj3fIdRyugdCcRVM+Ht6oXRNf5jyBOUEFWngpoXHsYC0zGCHDg0iBoq
	7tVj8hSrgVcoA0/bu29zsXuO6lgSRaiDjOCy1sd11zr2SHKWc6PBdwiiEjcJZqb2htWJIO/H1p9hc
	Z47PXFrslmmd/B8SHqDFD55YFidIqP2zuNdo1ZHiMD1+XCA/DsQWzNdVe5ImCh+Sr6EaqTj9hBlDK
	90JLIU15Qvl0jegjcJQMyr269PPgZBKavOMOWpqsNyAPn8wFlZQRIS/mzTkAIM1k9fQFbP0XMmzAh
	hzBxHC1g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc5HE-00000001dtS-20b0;
	Fri, 11 Dec 2026 18:23:28 +0000
Received: from mail-oi1-x248.google.com ([2607:f8b0:4864:20::248])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc5Go-00000001dMN-0g97
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 18:23:03 +0000
Received: by mail-oi1-x248.google.com with SMTP id 5614622812f47-4f8281066c4so1977340b6e.2
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 10:23:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797013380; x=1797618180; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5NAe/hip9GiOWENbpVDSr1MwEbjF2UH5CAJPs4fOZpI=;
        b=i9r2tWFQMflMexx6mKcTdfLQWny0EAO7JwoNuT9IZjCzS57JSlMtpPVWmpyK2F5zDf
         8yHfNwP+gEgQq4D8fqFZncoIPbVm1lK3ZrbDn6uz6lksjIGhyOGJ/dYEH1VhSP7z4FOe
         KXXF/d14O+LcvkewA51Mrd/gxIa8ttQY9nz8KmYsvv/zs6bSFtJ8gzvbZjvPmubZjEYm
         gCxIYChYBlZkuR1hyyElJggpUW8Ibmk2LrR6HWMzNW9AUeOyCgVPXOOvjKIzyUL9fT7T
         4cZSAct+s4NAr/Iu5X/m1JdKAAnaQ8TBmBkw/9RdiAYbxXqUlGvZwV7MDeRr7r28dZp3
         rKXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797013380; x=1797618180;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5NAe/hip9GiOWENbpVDSr1MwEbjF2UH5CAJPs4fOZpI=;
        b=jSnoOoHAbfeqFb+U4oAgvIitt8N0UxiT2YBJ/CZbi26Kex4UeBAP1UFViT9Aoz2sBT
         wufZthp/uY3nrHxQEdSfpf9D+l2RlLhIhsIy5CZTkt9LulWBUJXY1sv0f5mkcGpgvCeT
         wuatuKgte16qBCLPH2EHnECLi1FwCCC/xo8rKJ1Ux3Gh3/oW276jiH14rm+o0r2Nalqp
         Uvu6kGAfKV7DnGhQhWfL35KYtOsVqHCNXRzwYeR80DXHeyM5NV3XH5/euZPk5zxxg06i
         /ANNloQ9nT4/GNXiI5hRjk3RP/EzzhWmi4l4Zwgg1PJcrJ9LOmKVwBwfmeuUwxbVUAKR
         Tzbw==
X-Forwarded-Encrypted: i=1; AL+hErHRnTS5t9uglXN5U+zGcPoZPS7umD2cIca9sbutOTm93HF9hXyXUc5iy0r+YxkOZsBvCe0gxRzu0X+PJQgAUhBX@lists.infradead.org
X-Gm-Message-State: APuU4Z8yJCCeceF17Uvamq6xnkcZ2XgS1zO8V2eUADuI4nc1p/m7vHxH
	+GGOrK6JvRB9DSqN3kv+yQykroNobSAhqNd0z5+YfVmYWE4L2YOmdCK0Wk4PVfBKuZqVeI36fYC
	2E2oOq97Q5N9QGOfTpWWbpI8ZPg==
X-Received: from iobhl14.prod.google.com ([2002:a05:6602:f0e:b0:9d3:b408:7991])
 (user=coltonlewis job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:2381:b0:4d6:90f3:74a2 with SMTP id 5614622812f47-57fc62fedcamr4154549b6e.45.1797013380309;
 Fri, 11 Dec 2026 10:23:00 -0800 (PST)
Date: Fri, 11 Dec 2026 18:22:25 +0000
In-Reply-To: <20261211182238.2460233-1-coltonlewis@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261211182238.2460233-1-coltonlewis@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261211182238.2460233-19-coltonlewis@google.com>
Subject: [PATCH v11 18/31] perf/core: Prioritize kernel-owned pinned events
 when scheduling groups
From: Colton Lewis <coltonlewis@google.com>
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>
Cc: Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, Peter Zijlstra <peterz@infradead.org>, 
	Ingo Molnar <mingo@redhat.com>, Paolo Bonzini <pbonzini@redhat.com>, 
	Russell King <linux@armlinux.org.uk>, Jonathan Corbet <corbet@lwn.net>, 
	Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
	Suzuki K Poulose <suzuki.poulose@arm.com>, Zenghui Yu <yuzenghui@huawei.com>, 
	Shuah Khan <skhan@linuxfoundation.org>, James Clark <james.clark@linaro.org>, 
	Alexandru Elisei <alexandru.elisei@arm.com>, Mingwei Zhang <mizhang@google.com>, 
	Ganapatrao Kulkarni <gankulkarni@os.amperecomputing.com>, kvmarm@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, kvm@vger.kernel.org, 
	linux-perf-users@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Colton Lewis <coltonlewis@google.com>
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_102302_286251_C2462823 
X-CRM114-Status: GOOD (  18.83  )
X-Spam-Score: -9.5 (---------)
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
X-Spam-Status: No, score=-27.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When scheduling event groups in visit_groups_merge(), pinned and
flexible groups are ordered by group_index (creation order). Normally,
kernel-owned pinned events such as the hardlockup NMI watchdog are
created at boot with group_index 0 and are scheduled ahead of userspace
events.

However, if the NMI watchdog is disabled and re-enabled at runtime
after a userspace pinned per-CPU event is already active, the
watchdog's group_index is larger than the userspace event's
group_index. When hardware counters are constrained (for example, when
PMU partitioning reserves counters for a guest and leaves only one
general-purpose counter for the host), the userspace pinned event
claims the remaining counter first and merge_sched_in() transitions the
kernel watchdog event into PERF_EVENT_STATE_ERROR.

Order per-CPU pinned kernel-owned events (is_pinned_kernel_event())
ahead of userspace pinned events in perf_event_groups_cmp() and
perf_less_group_idx() while leaving per-task kernel events (such as KVM
vPMU counters) and flexible groups ordered by group_index for normal
round-robin rotation.

Suggested-by: James Clark <james.clark@linaro.org>
Tested-by: James Clark <james.clark@linaro.org>
Signed-off-by: Colton Lewis <coltonlewis@google.com>
---
 kernel/events/core.c | 34 +++++++++++++++++++++++++++-------
 1 file changed, 27 insertions(+), 7 deletions(-)

diff --git a/kernel/events/core.c b/kernel/events/core.c
index c8d78cc64e697..ea4a8878221b0 100644
--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -237,11 +237,18 @@ class_perf_ctx_lock_constructor(struct perf_cpu_context *cpuctx,
 
 #define TASK_TOMBSTONE ((void *)-1L)
 
-static bool is_kernel_event(struct perf_event *event)
+static bool is_kernel_event(const struct perf_event *event)
 {
 	return READ_ONCE(event->owner) == TASK_TOMBSTONE;
 }
 
+static bool is_pinned_kernel_event(const struct perf_event *event)
+{
+	return event->attr.pinned &&
+	       !(event->attach_state & PERF_ATTACH_TASK) &&
+	       is_kernel_event(event);
+}
+
 static DEFINE_PER_CPU(struct perf_cpu_context, perf_cpu_context);
 
 struct perf_event_context *perf_cpu_task_ctx(void)
@@ -1787,7 +1794,8 @@ static inline struct cgroup *event_cgroup(const struct perf_event *event)
  */
 static __always_inline int
 perf_event_groups_cmp(const int left_cpu, const struct pmu *left_pmu,
-		      const struct cgroup *left_cgroup, const u64 left_group_index,
+		      const struct cgroup *left_cgroup, const int left_kernel,
+		      const u64 left_group_index,
 		      const struct perf_event *right)
 {
 	if (left_cpu < right->cpu)
@@ -1830,6 +1838,13 @@ perf_event_groups_cmp(const int left_cpu, const struct pmu *left_pmu,
 	}
 #endif
 
+	if (left_kernel >= 0) {
+		bool right_kernel = is_pinned_kernel_event(right);
+
+		if ((bool)left_kernel != right_kernel)
+			return left_kernel ? -1 : 1;
+	}
+
 	if (left_group_index < right->group_index)
 		return -1;
 	if (left_group_index > right->group_index)
@@ -1845,7 +1860,8 @@ static inline bool __group_less(struct rb_node *a, const struct rb_node *b)
 {
 	struct perf_event *e = __node_2_pe(a);
 	return perf_event_groups_cmp(e->cpu, e->pmu_ctx->pmu, event_cgroup(e),
-				     e->group_index, __node_2_pe(b)) < 0;
+				     is_pinned_kernel_event(e), e->group_index,
+				     __node_2_pe(b)) < 0;
 }
 
 struct __group_key {
@@ -1859,8 +1875,9 @@ static inline int __group_cmp(const void *key, const struct rb_node *node)
 	const struct __group_key *a = key;
 	const struct perf_event *b = __node_2_pe(node);
 
-	/* partial/subtree match: @cpu, @pmu, @cgroup; ignore: @group_index */
-	return perf_event_groups_cmp(a->cpu, a->pmu, a->cgroup, b->group_index, b);
+	/* partial/subtree match: @cpu, @pmu, @cgroup; ignore: @kernel, @group_index */
+	return perf_event_groups_cmp(a->cpu, a->pmu, a->cgroup,
+				     -1, b->group_index, b);
 }
 
 static inline int
@@ -1869,9 +1886,9 @@ __group_cmp_ignore_cgroup(const void *key, const struct rb_node *node)
 	const struct __group_key *a = key;
 	const struct perf_event *b = __node_2_pe(node);
 
-	/* partial/subtree match: @cpu, @pmu, ignore: @cgroup, @group_index */
+	/* partial/subtree match: @cpu, @pmu, ignore: @cgroup, @kernel, @group_index */
 	return perf_event_groups_cmp(a->cpu, a->pmu, event_cgroup(b),
-				     b->group_index, b);
+				     -1, b->group_index, b);
 }
 
 /*
@@ -4042,6 +4059,9 @@ static bool perf_less_group_idx(const void *l, const void *r, void __always_unus
 	const struct perf_event *le = *(const struct perf_event **)l;
 	const struct perf_event *re = *(const struct perf_event **)r;
 
+	if (is_pinned_kernel_event(le) != is_pinned_kernel_event(re))
+		return is_pinned_kernel_event(le);
+
 	return le->group_index < re->group_index;
 }
 
-- 
2.56.1.987.g2ec0ab4260-goog


