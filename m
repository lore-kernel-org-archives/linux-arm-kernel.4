Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86438606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 03:38:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Qe7gZQSO;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=Csq82v2E
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=G4UXG0VMAMxfKCSEZOPnu6np5FADZFqaO1RD+JYLONw=; b=Qe7gZQSO/C0jOq
	/AigyB67Eo01jA3cQ7TKhi5n0NRiiaNOeYLNdnxtSRTMLZKo3P/VFc3OBOywTAd27YW39MjShwZMO
	8tlJh+zLuLzE3160RrxPrwPaYdNtpjmuh8XI1r2AcOVyFkI0ZHOA8slbEK0ROP350LgAgQJra8cAa
	FYiFJ36R7d9Yzs4QQXncjWavZ7BIzpPt51HIdwch9Q3eUA9X480yFR8e9ji0CnbVLXT92REyZ+Ezf
	oxD01KREmh29As1eJ4UmZhXx1MOvsVZGK4/LEV3csNEqPMfU9uaLpj+fjlNe/1TXLtEiIAA8/UR/l
	2a+tSXjJZ5hXv08VEc0w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXrBH-00000002yj5-2QYU;
	Mon, 30 Nov 2026 02:31:51 +0000
Received: from mail-pj1-x1029.google.com ([2607:f8b0:4864:20::1029])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXrAt-00000002yHn-06bx
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 02:31:30 +0000
Received: by mail-pj1-x1029.google.com with SMTP id 98e67ed59e1d1-3b567ae3d54so402168a91.0
        for <linux-arm-kernel@lists.infradead.org>; Sun, 29 Nov 2026 18:31:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796005886; x=1796610686; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=G4UXG0VMAMxfKCSEZOPnu6np5FADZFqaO1RD+JYLONw=;
        b=Csq82v2E25Wy/lwE/IjpmFyV+NhPIUWxqsOUGi7Uau5ifUWvrLcnyRbUMSvrCr+W31
         LxzY4wq6ucf3OFgF/ajlstGEzrEZxeyNrsgcaXOoITD3w2Y/sps4c27/588zlvPWWRe1
         6jwzdSVxA+eSWPUgPA4vHCo61H9yZwT4ZPbubblUNflL7prIli2xbr5h79i970wDSEC6
         RzZFtiEtNo+gzeMJEuqOpqcntgF7xUr3GNCXu4WxzXvKk2vbUo5Eb3Jrj1EnvXbPUy/L
         YUTCOXYMXaLwaxt9csY3BbNcQQQUNhtz/yow2w0mfEl+az7YGEg46A7ac/vXHrl0BxQO
         KlNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796005886; x=1796610686;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=G4UXG0VMAMxfKCSEZOPnu6np5FADZFqaO1RD+JYLONw=;
        b=RjKMk5vOXoV7VjMudSzNtXS1CD+e2lobtTRRPqzcQuUus6Rk2QDKzLVe+a3TdbsIXx
         vtesL6qennQ4DYX2dQQIFuMFjncnLrDJmExniCSQjEQG0+zJo32mVhIjctfzpB+vbUly
         dY0qA5vGN0Y9VbCgQtnKw6dkYGmViYrYzQImYHW+287FNcMkMj+PaGVBlRR2x5Wa9Nym
         ZfjQWBiq1LQxKY9/UnazzPrJbt7/FD9c+NolcKDo5HlbkdlQee1J77+LhFIclDB7YP/O
         iwGiA2MiCBuLyVckNNZ8f/soCDLxjrjlXkbSauKOAZ4gqm8dXHZEM7NExKUIs2b1KYyE
         p2tg==
X-Forwarded-Encrypted: i=1; AL+hErEUPP4LtNXrhXbQX9L26IDLXBbCdGtKu4fv6AgwuIvSdHyiB44bDDwr92c0uaUFElLLE5j6IYBh3E9HkOLTwPIf@lists.infradead.org
X-Gm-Message-State: APuU4Z/vWQLhY0eCAeJDpqOnA6EUmCQ8e57Ef8Klkc205CekcdAJKNjm
	I23LN7nVMnWoKExZ+2GwCZa6Eaoy6E0yzQMcezI1J2cTBQQWmnXV4nDef22XZkaaAjY=
X-Gm-Gg: AZFdTZewG4nE9YS58hGpweqkzwGxcPLISdR+Rkr2Ys2aiH8OpYOycpIgYPij8fwleiC
	6tUqKlwTxP/G2J6AKZ2K9MUuyzpvsK65BkKxK57Fb4YiUExT6pUGpcu9uhhjytQpqJNebbQemMh
	r6P4WibBab+H3viPwSD4V5gmueKmzP6uYyVL3KcRrir1/znCin8Ck53Yi42k0h4BLKBIcplNTm1
	es8bVf4bVdTqKPSUXmJypmZAEEVfpYjFxekrDyTzDBDcBoy9Xcdr2AzcKjDksPJG0PxPjRyLhx2
	GAjhCLE7SEZEnUMACymuQldy3nr+VOuy3l8qbh7N+YtDfyBRFnBoZF7uM0xk9oGIS+7x9t+XmzT
	QiuNLgNrQbNrcujKuKLG4vv9Uq9m4dQ0B17ALTzbUyoaz/LMPVOYaCNcH1iOVckqtb/EdsIh37e
	RWG5nrfYlTCWnGLUDJ7m6wjvV1FwDfTIxgmJ1y1Mm8lRNaArxAZDHgerReahZJtDxQWzfmnb4tt
	PwTpqrIeogK9W1UKYMdUHhG4AVQAMr3o7WE0l9CUq5vn+MUZUZrDAfU6SkLtASpJaMTD2xDG2py
	SP4/hORjlhoGR2uc7aP7IWYmxSze/VzR5TDHJm+F8ReOPhooXUyizD24k6gHfT0EyqaIWAT4MiW
	azJetPKvgPGxYiQ==
X-Received: by 2002:a17:90b:5289:b0:3b3:8094:321d with SMTP id 98e67ed59e1d1-3b41c9080bamr31686562a91.32.1796005885831;
        Sun, 29 Nov 2026 18:31:25 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.228])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b495035339sm37055744a91.0.2026.11.29.18.31.17
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 29 Nov 2026 18:31:25 -0800 (PST)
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
Subject: [RFC PATCH 09/13] arm_mpam: Separate request and internal PARTID limits
Date: Mon, 30 Nov 2026 10:29:25 +0800
Message-Id: <20261130022929.71748-10-cuiyunhui@bytedance.com>
X-Mailer: git-send-email 2.39.2 (Apple Git-143)
In-Reply-To: <20261130022929.71748-1-cuiyunhui@bytedance.com>
References: <20261130022929.71748-1-cuiyunhui@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_183127_985755_09288C48 
X-CRM114-Status: GOOD (  16.00  )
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
has internal configuration entries. Treat the request and internal
PARTID limits separately: use the full request PARTID range for
components using narrowing, while direct-index components remain limited
by their internal entry count because the request PARTID directly
selects the configuration entry.

Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 drivers/resctrl/mpam_devices.c | 46 ++++++++++++++++++++++++++--------
 1 file changed, 36 insertions(+), 10 deletions(-)

diff --git a/drivers/resctrl/mpam_devices.c b/drivers/resctrl/mpam_devices.c
index d0b8f4c3f0c2c..4925b61be162c 100644
--- a/drivers/resctrl/mpam_devices.c
+++ b/drivers/resctrl/mpam_devices.c
@@ -1149,8 +1149,6 @@ static int mpam_ris_hw_probe(struct mpam_msc_ris *ris)
 					  nrwidr) + 1;
 		}
 		mpam_set_feature(mpam_feat_partid_nrw, props);
-		msc->partid_max = min_t(u32, msc->partid_max,
-					msc->nr_intpartids - 1);
 	}
 
 	return 0;
@@ -2952,6 +2950,24 @@ static bool mpam_component_all_mscs_narrow(struct mpam_component *comp)
 	return found;
 }
 
+static u16 mpam_component_safe_partid_max(struct mpam_component *comp,
+					  u16 partid_max)
+{
+	struct mpam_vmsc *vmsc;
+
+	if (comp->uses_partid_narrowing)
+		return partid_max;
+
+	list_for_each_entry(vmsc, &comp->vmsc, comp_list) {
+		struct mpam_msc *msc = vmsc->msc;
+
+		if (msc->nr_intpartids)
+			partid_max = min_t(u32, partid_max, msc->nr_intpartids - 1);
+	}
+
+	return partid_max;
+}
+
 bool mpam_component_uses_partid_narrowing(struct mpam_component *comp)
 {
 	return comp->uses_partid_narrowing;
@@ -3300,9 +3316,12 @@ static void mpam_enable_set_partid_narrowing(struct list_head *classes)
 {
 	struct mpam_component *comp;
 	struct mpam_class *class;
+	u16 partid_max;
 	bool changed;
 
 	lockdep_assert_held(&mpam_list_lock);
+	guard(spinlock)(&partid_max_lock);
+	partid_max = mpam_partid_max;
 	partid_narrowing_enabled = false;
 
 	list_for_each_entry(class, classes, classes_list) {
@@ -3334,6 +3353,16 @@ static void mpam_enable_set_partid_narrowing(struct list_head *classes)
 		list_for_each_entry(comp, &class->components, class_list)
 			partid_narrowing_enabled |= comp->uses_partid_narrowing;
 	}
+
+	list_for_each_entry(class, classes, classes_list) {
+		if (class->type == MPAM_CLASS_UNKNOWN)
+			continue;
+		list_for_each_entry(comp, &class->components, class_list)
+			partid_max = mpam_component_safe_partid_max(comp,
+								    partid_max);
+	}
+
+	mpam_partid_max = partid_max;
 }
 
 static int mpam_init_msc_partid_mappings(struct mpam_msc *msc)
@@ -3783,14 +3812,6 @@ static void mpam_enable_once(void)
 {
 	int err;
 
-	/*
-	 * Once the cpuhp callbacks have been changed, mpam_partid_max can no
-	 * longer change.
-	 */
-	spin_lock(&partid_max_lock);
-	partid_max_published = true;
-	spin_unlock(&partid_max_lock);
-
 	/*
 	 * If all the MSC have been probed, enabling the IRQs happens next.
 	 * That involves cross-calling to a CPU that can reach the MSC, and
@@ -3802,6 +3823,11 @@ static void mpam_enable_once(void)
 		mpam_enable_merge_features(&mpam_classes);
 		mpam_enable_set_partid_narrowing(&mpam_classes);
 
+		/* All request and internal PARTID limits are now known. */
+		spin_lock(&partid_max_lock);
+		partid_max_published = true;
+		spin_unlock(&partid_max_lock);
+
 		err = mpam_register_irqs();
 		if (err) {
 			pr_warn("Failed to register irqs: %d\n", err);
-- 
2.39.2 (Apple Git-143)


