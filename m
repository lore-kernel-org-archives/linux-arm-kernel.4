Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DF94606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 02:31:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3tUxLqiQ;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=UVCxXQmI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=K2vHH6pk1MrdUYtD9uKjmuGgnh8jrkYNNzVABva4kiw=; b=3tUxLqiQgxgOf4
	e+5pJkYSlwj34qAfu2lwWeVAH5mpZgsdCXisbBTHoIB7gZzamFMVD817WmVTxpLvwW4sl81P1LVju
	82hpQu4A79n44P4BiLPNokmXt4KZ4EYdrFRHWtzNGzZwcMbrg5vsSotLmRr/wyEj7n9zbU5dJHJ7U
	2d3amevL26oS2lUVvlC9gtBG0taFDjTXtjWtSk19ol69jntO2NuE83ymy54LMcI6j2Wg+LFJKBYNK
	Bs4NoxXxltit9Xzr2WG2VSj9PPvGam26QBR7YLfS5WJS40hcpzSLZP/ituaYIuCc2XbYvCJFygcx9
	guTRiATdYj1NMoqqvKRQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXrAr-00000002yH6-2rNi;
	Mon, 30 Nov 2026 02:31:25 +0000
Received: from mail-pg1-f173.google.com ([209.85.215.173])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXrAR-00000002xlA-1wP5
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 02:31:02 +0000
Received: by mail-pg1-f173.google.com with SMTP id 41be03b00d2f7-cdece95eca4so1008496a12.1
        for <linux-arm-kernel@lists.infradead.org>; Sun, 29 Nov 2026 18:30:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796005858; x=1796610658; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=K2vHH6pk1MrdUYtD9uKjmuGgnh8jrkYNNzVABva4kiw=;
        b=UVCxXQmIkrXrGlhmk9pw3TSYlNSMIxauVGaQvE8WE1Kp6t/v5mYUbPd8US/bbaTmF8
         8isd8rdaNMey6Cf914Oh1rEz6kcRXNktnsh8ElMHib/7NvsezSZu7rZ09kY0mu0yPTxf
         aRX0VEex7xUK+HawCVUjoH6DqJHrZxwjpmq2RVwuRXWKxKZAhW2gFAs4zYd02K8uKWzc
         weLKKVp724BW64uyTWry3fFgI8K4retlCgD4EhZrUu8CdhahI9amMHEEEEYdUveBPZpp
         Tx8hVGzXVA/4Yf90IK5+Pa55R05S9DEEqFL/APNiUdCTkG7vUCVqen7Pca1wJk5r/0se
         AKfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796005858; x=1796610658;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=K2vHH6pk1MrdUYtD9uKjmuGgnh8jrkYNNzVABva4kiw=;
        b=WzBTeh2zDwws/wGsHYcWkpBkEN18fJyqFQGUr7gSrD1xUFBH1SE2sfxX69vPpgq+o6
         TIE9ALTpXcwWJUajlh8gvc9+9avTjs+p+TR7lvJF+Nf0CFWk09/EgXeK/0A7WDr30ctu
         oiUyWf2ATuQxs0UxwgdB3uXmcDQtckZ7LHGFbVSNpba4yTyxla0bHrZDxW+lX2QSP16H
         PokxSCfu1YMVPH5MjoiL65K7o1Z3DI27PQzNzbGPSoTLEbmkEMuBzzDZ57bnkY2wCQ4T
         tAZSn5kf+1q1HVXu11plpPmL6Xzca0jkDWKhyElEypat8HzFjf8pcAjrtMa6yjqpUbYk
         v6wg==
X-Forwarded-Encrypted: i=1; AL+hErHVc7eotpGMasyIvJQE5SBK1hFcJ5wCYC2KGs2DDkoU9KKBjhZ9VPcoyZoGJUSLCgi3fF80t3V+UF30Yvbwiicq@lists.infradead.org
X-Gm-Message-State: APuU4Z9WL45ULOIRbTxKpPnYFRQiFsRLoTlSWV3IniK3WrLUvkGxZBDm
	fPJJS/95Uj1AL0QfN+FdQ18dLNQcMyRwy1hurl2kz3DkxD4d85PgLokqB4ES9qJoNPg=
X-Gm-Gg: AZFdTZc0XcNqWQMR0kCdzMsN2ydV38qJN39mSlmvjkzK3qu63jSEH3XcIOW21kJ5+xU
	bvsMYKP1bLGImdk0lyWU7LIg1B//xEaHwsjaguvxeeuPt9iTkLKCa7VRFUMmwEKaCstoMkCDaFr
	dO9+mqUip59vV+ZrhHuCF4HWclJ6WATX58Pjrxovh6Y+/y9acu6uw78Sm+oqN7YBnkW3wsJl8Uy
	0fOO57GQmuU7JkewzqL2jIVZ2m24a4XlA0hmuJwc6V6dWY5i7Dk3XsObS2ZoeVBI3YeMBVexSMx
	kPNo5sxeyjg4fID4ShzVwOI6FavC4mWrXNP1NJZlTU8EjQRa4jrY+wfpD10F8bg5/h69bzhHoyy
	WFLlNOLHb95nmSoez7x+PAIeg55IA6We9J3Avib9Stg2UYoP/UFAvFIC/11kHhV5JzITL24yY+5
	zHItv1eZJMjMLlnCbKSR3EmEpJexIb6cPD7psoEl53pOaTMSjKe82fuvI2N4sDvqL6FNMZT2pVR
	MJivX+oyGrsCopdPV5M9z1WOEaAmDLrYCPiEgDxMIMSHGpY5LbfSDCz3zmG47PlbuoFVIKABUQU
	iPmbwXKA71u/VVQp7ntWNUdO40dSpoGMmUYkC162PNo70oOQ9v6YDVng5DLLs85zq1eg
X-Received: by 2002:a17:90b:1dcd:b0:3b0:bd53:8e5d with SMTP id 98e67ed59e1d1-3b41cb3e4b9mr25456739a91.58.1796005858157;
        Sun, 29 Nov 2026 18:30:58 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.228])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b495035339sm37055744a91.0.2026.11.29.18.30.49
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 29 Nov 2026 18:30:57 -0800 (PST)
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
Subject: [RFC PATCH 06/13] arm_mpam: Add an internal PARTID allocator
Date: Mon, 30 Nov 2026 10:29:22 +0800
Message-Id: <20261130022929.71748-7-cuiyunhui@bytedance.com>
X-Mailer: git-send-email 2.39.2 (Apple Git-143)
In-Reply-To: <20261130022929.71748-1-cuiyunhui@bytedance.com>
References: <20261130022929.71748-1-cuiyunhui@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_183059_569755_B42006B1 
X-CRM114-Status: GOOD (  18.94  )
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

PARTID narrowing allows an MSC to accept more request PARTIDs than it
has internal configuration entries. A logical PARTID only needs its own
internal PARTID when it requires a private policy, and different MSCs
may choose different internal PARTIDs for the same logical PARTID.

Allocate internal PARTIDs at MSC scope because all RIS in an MSC share
one mapping table. Reserve internal PARTID 0 for the root policy and
check every MSC serving a component before making any reservation, so
running out of entries cannot leave a partial allocation.

Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 drivers/resctrl/mpam_devices.c  | 176 +++++++++++++++++++++++++++++++-
 drivers/resctrl/mpam_internal.h |   9 +-
 2 files changed, 181 insertions(+), 4 deletions(-)

diff --git a/drivers/resctrl/mpam_devices.c b/drivers/resctrl/mpam_devices.c
index 7cf4f4eece192..b4ee5a0354bfa 100644
--- a/drivers/resctrl/mpam_devices.c
+++ b/drivers/resctrl/mpam_devices.c
@@ -153,6 +153,7 @@ u16 mpam_partid_max;
 u8 mpam_pmg_max;
 static bool partid_max_init, partid_max_published;
 static DEFINE_SPINLOCK(partid_max_lock);
+static DEFINE_MUTEX(partid_map_lock);
 
 /*
  * mpam is enabled once all devices have been probed from CPU online callbacks,
@@ -2853,6 +2854,132 @@ bool mpam_component_uses_partid_narrowing(struct mpam_component *comp)
 	return comp->uses_partid_narrowing;
 }
 
+static bool __mpam_component_has_partid_entries(struct mpam_component *comp,
+						u16 logical_partid)
+{
+	struct mpam_vmsc *vmsc;
+
+	if (!comp->uses_partid_narrowing || logical_partid == 0)
+		return true;
+
+	list_for_each_entry(vmsc, &comp->vmsc, comp_list)
+		if (!test_bit(logical_partid, vmsc->msc->partid_has_entry))
+			return false;
+
+	return true;
+}
+
+bool mpam_component_has_partid_entries(struct mpam_component *comp,
+				       u16 logical_partid)
+{
+	guard(mutex)(&partid_map_lock);
+
+	return __mpam_component_has_partid_entries(comp, logical_partid);
+}
+
+static bool mpam_partid_seen(const u16 *logical_partids, size_t nr_partids,
+			     u16 logical_partid)
+{
+	size_t i;
+
+	for (i = 0; i < nr_partids; i++) {
+		if (logical_partids[i] == logical_partid)
+			return true;
+	}
+
+	return false;
+}
+
+static unsigned int mpam_count_new_partid_entries(struct mpam_msc *msc,
+						  const u16 *logical_partids,
+						  size_t nr_partids)
+{
+	unsigned int needed = 0;
+	size_t i;
+
+	for (i = 0; i < nr_partids; i++) {
+		u16 logical_partid = logical_partids[i];
+
+		if (!logical_partid ||
+		    test_bit(logical_partid, msc->partid_has_entry) ||
+		    mpam_partid_seen(logical_partids, i, logical_partid))
+			continue;
+		needed++;
+	}
+
+	return needed;
+}
+
+static int mpam_preflight_partid_entries(struct mpam_component *comp,
+					 const u16 *logical_partids,
+					 size_t nr_partids)
+{
+	struct mpam_vmsc *vmsc;
+
+	lockdep_assert_held(&partid_map_lock);
+
+	list_for_each_entry(vmsc, &comp->vmsc, comp_list) {
+		struct mpam_msc *msc = vmsc->msc;
+		unsigned int free, needed;
+
+		needed = mpam_count_new_partid_entries(msc, logical_partids,
+						       nr_partids);
+		free = msc->nr_intpartids -
+			bitmap_weight(msc->intpartid_allocated,
+				      msc->nr_intpartids);
+		if (free < needed)
+			return -ENOSPC;
+	}
+
+	return 0;
+}
+
+static void mpam_allocate_partid_entries(struct mpam_component *comp,
+					 const u16 *logical_partids,
+					 size_t nr_partids)
+{
+	struct mpam_vmsc *vmsc;
+	size_t i;
+
+	lockdep_assert_held(&partid_map_lock);
+
+	list_for_each_entry(vmsc, &comp->vmsc, comp_list) {
+		struct mpam_msc *msc = vmsc->msc;
+
+		for (i = 0; i < nr_partids; i++) {
+			u16 logical_partid = logical_partids[i];
+			u16 intpartid;
+
+			if (!logical_partid ||
+			    test_bit(logical_partid, msc->partid_has_entry))
+				continue;
+			intpartid = find_next_zero_bit(msc->intpartid_allocated,
+						       msc->nr_intpartids, 1);
+			__set_bit(intpartid, msc->intpartid_allocated);
+			msc->partid_to_intpartid[logical_partid] = intpartid;
+			__set_bit(logical_partid, msc->partid_has_entry);
+		}
+	}
+}
+
+int mpam_prepare_partid_entries(struct mpam_component *comp,
+				const u16 *logical_partids, size_t nr_partids)
+{
+	int ret;
+
+	guard(mutex)(&partid_map_lock);
+
+	if (!comp->uses_partid_narrowing)
+		return 0;
+
+	ret = mpam_preflight_partid_entries(comp, logical_partids, nr_partids);
+	if (ret)
+		return ret;
+	mpam_allocate_partid_entries(comp, logical_partids, nr_partids);
+
+	return 0;
+}
+
 static bool mpam_component_shares_direct_msc(struct mpam_component *comp)
 {
 	struct mpam_vmsc *vmsc;
@@ -3186,6 +3313,42 @@ static void mpam_reset_component_cfg(struct mpam_component *comp)
 	}
 }
 
+static int mpam_alloc_msc_partid_state(struct mpam_msc *msc)
+{
+	struct device *dev = &msc->pdev->dev;
+	size_t nr_partids = mpam_partid_max + 1;
+	unsigned long *intpartids, *entries;
+
+	u16 *map;
+
+	if (msc->partid_to_intpartid)
+		return 0;
+
+	map = devm_kcalloc(dev, nr_partids, sizeof(*map), GFP_KERNEL);
+	if (!map)
+		return -ENOMEM;
+	intpartids = devm_bitmap_zalloc(dev, msc->nr_intpartids, GFP_KERNEL);
+	if (!intpartids)
+		goto out_free_map;
+	entries = devm_bitmap_zalloc(dev, nr_partids, GFP_KERNEL);
+	if (!entries)
+		goto out_free_intpartids;
+
+	__set_bit(0, intpartids);
+	__set_bit(0, entries);
+	msc->partid_to_intpartid = map;
+	msc->intpartid_allocated = intpartids;
+	msc->partid_has_entry = entries;
+
+	return 0;
+
+out_free_intpartids:
+	devm_kfree(dev, intpartids);
+out_free_map:
+	devm_kfree(dev, map);
+	return -ENOMEM;
+}
+
 static int __allocate_component_cfg(struct mpam_component *comp)
 {
 	struct mpam_vmsc *vmsc;
@@ -3212,10 +3375,17 @@ static int __allocate_component_cfg(struct mpam_component *comp)
 		struct mpam_msc_ris *ris;
 		struct msmon_mbwu_state *mbwu_state;
 
-		if (!vmsc->props.num_mbwu_mon)
-			continue;
-
 		msc = vmsc->msc;
+
+		if (comp->uses_partid_narrowing) {
+			int ret = mpam_alloc_msc_partid_state(msc);
+
+			if (ret) {
+				__destroy_component_cfg(comp);
+				return ret;
+			}
+		}
+
 		list_for_each_entry(ris, &vmsc->ris, vmsc_list) {
 			if (!ris->props.num_mbwu_mon)
 				continue;
diff --git a/drivers/resctrl/mpam_internal.h b/drivers/resctrl/mpam_internal.h
index 25744cefe43f3..f45a129689301 100644
--- a/drivers/resctrl/mpam_internal.h
+++ b/drivers/resctrl/mpam_internal.h
@@ -95,6 +95,9 @@ struct mpam_msc {
 	bool			probed;
 	u16			partid_max;
 	u32			nr_intpartids;
+	u16			*partid_to_intpartid;
+	unsigned long		*intpartid_allocated;
+	unsigned long		*partid_has_entry;
 	u8			pmg_max;
 	unsigned long		ris_idxs;
 	u32			ris_max;
@@ -514,9 +517,13 @@ void mpam_fb_disable_mpam(int err, int mpam_fb_err);
 /* Reset all the RIS in a class under cpus_read_lock() */
 int mpam_reset_class_locked(struct mpam_class *class);
 
-int mpam_apply_config(struct mpam_component *comp, u16 partid,
+int mpam_apply_config(struct mpam_component *comp, u16 logical_partid,
 		      struct mpam_config *cfg);
 bool mpam_component_uses_partid_narrowing(struct mpam_component *comp);
+bool mpam_component_has_partid_entries(struct mpam_component *comp,
+				       u16 logical_partid);
+int mpam_prepare_partid_entries(struct mpam_component *comp,
+				const u16 *logical_partids, size_t nr_partids);
 
 int mpam_msmon_read(struct mpam_component *comp, struct mon_cfg *ctx,
 		    enum mpam_device_features, u64 *val);
-- 
2.39.2 (Apple Git-143)


