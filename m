Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B6D4606A333
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 03:48:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Ar3OBU3Z;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=iXHpCWJL;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=gGt3V6Ft
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Rd7ey+PC78Zx97Kg3aRHaOp6fFP7B3cAW9OOOQeBugI=; b=Ar3OBU3Zty6zKn
	YVzQTkPLkP2fjPcamUy9KjFNepYexQ849YNcqfrPjTcIIev70ltkMIf/IKoGLYNMyJ6r9mmGxHMDk
	smmJmIbi6J2bMHoFgJs6XEZm9Lt0wDcHmDuij+TD/9XTtpRvDg8jSzAPV2b9RqkQV+lu6Iv8Xu3D2
	hmNvQ3zpseh8QTtnA+voc0hMZxPWBF1ulBLJJDfqiZAbYkvspYGVv9uTEruTWW90z/7XgVckest4k
	8hSur8Up6RhEeKMV6e5z5iUsLROlqOK3uqI97NkdqwWsIu78zRFF05DpqNMgJdWW1aIhRlfX4TwOI
	1AexSLAxTg0E7OMnouYw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgDKZ-0000000CGRB-28bt;
	Wed, 23 Dec 2026 03:47:59 +0000
Received: from casper.infradead.org ([2001:8b0:10b:1236::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgDE2-0000000CCTP-2Ofa
	for linux-arm-kernel@bombadil.infradead.org;
	Wed, 23 Dec 2026 03:41:16 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=Rd7ey+PC78Zx97Kg3aRHaOp6fFP7B3cAW9OOOQeBugI=; b=iXHpCWJLHWqfRTfld+gHXm48Qj
	W/Xxt95XiLiiTj55zMnwsjchOZ2POiytbnMbAQ4Uf5+7MmwZmSekxd0cq2DN3h2qiPkWkX1Dj765e
	vbcraQDwgS7EKTQvQtIZQ9EQdWQ4DB3F+delMt03z8lVcSy72VrOoX5QEsFoz9NpFsJf0QCMeAkmv
	2OY1V6v8AmMCYPSucxayCHMk5Z11yk3Wxu2s5idQRencY9S33jPV6CQm1sQOazM6lhLP7PFGUpsU3
	czPQXW1BXI1gi/NYrTVWGHOQ5cs9HH/YladQzBferd5VXaGyF4xhTm85B4krUIQhQjgFrB8hWDVuL
	wVzt7Xsg==;
Received: from mail-pf1-f180.google.com ([209.85.210.180])
	by casper.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgDDs-0000000755K-1EjX
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 03:41:12 +0000
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8e18ee32ab6so700691b3a.2
        for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 19:41:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1797997261; x=1798602061; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Rd7ey+PC78Zx97Kg3aRHaOp6fFP7B3cAW9OOOQeBugI=;
        b=gGt3V6FtnguWHC+iZ+MIdQLv82X3yOUfh45jUf3wAZjlBV02lLPJ0ndMFl5rNDpMJJ
         R56uZLb6UIUFtW+ZOFnuLA+O/VGQpgF1vUPRivGSc9pO8zaywV/3+/CO23LKxQ++lAmj
         fzC43MIn3re/jqqy+6aX2q6zQCm+nyvt2nUJIQKyml+KcZlG1Dvh0BvJsX6RDPIGpon1
         NrXMmnvw3+aV4o85EM3o9RnmHuIuIVjFiAscb9ZSUU5FFUO7Er3PipVcyi/4doq9d/Ee
         9ZyekFP/u3G6Zf/fuJRXqoI2xeDtyoXdSfvLnzGBoeGjGfPf0Sl016K4FJLUXijjK/Jb
         VIvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797997261; x=1798602061;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Rd7ey+PC78Zx97Kg3aRHaOp6fFP7B3cAW9OOOQeBugI=;
        b=XyeZijMLEAecxANG8uhODHgi5xbeA0nR29X2y5BvI+yZlgQeyCxza4MnYANnTUagpJ
         5TgbdwYQW6GtyhV6pTFg/mf+MtiLCs6/HrPH8d3UQ7WQsf+DmKIoaBj8oz6Qf23BusPE
         WD6jfXcz4S/MPJFs377rGMTvnpicKlKlHa2LJE/OjDnKXs9S9rWDdKx8DDmOkhetSO3M
         qNa79MviVpdWLDmPecBFia67f86/mlbqR/qt5KCZdSLGGnJ+wY9NLD7RMLEdjfKbjhu7
         +iF3Ub55nI2Qbf5r1fOarhhZFaX9gbQ4dSN913nm92AW6asSE9bv+1x/85dbPTLyxihc
         +2QQ==
X-Forwarded-Encrypted: i=1; AL+hErFmHcZmSATXpSmNZPKn2Ai+9m21q4CdJUwFXWDUyPEgq+yaf2OQwCEiSy6ZLq+hyxnrXHAWTVPdwDFRqT2qE/PW@lists.infradead.org
X-Gm-Message-State: AB4q+uEUZRFvmHF7g5JkAlAnfU3U8VBXUBonSDbIfsB3wBKrt2bLo/z2
	QE59O1h65eIKVEk1WBt7aoOuF4aVQIIuGVHoyWFlUkdjrrtaedyDcWbeWBtH4fh9JA0=
X-Gm-Gg: AZFdTZctJRqBuxmnTPToGNPn05Yv9JTPffrfiHzB+OQFIiS8Pt0Vqpogb43xFyML0PP
	7WiqU6TaPICID6mMr8xgYFpuxoc8jKL315DpPsVP0XdRK4unrmttF6STOAy/fqHZW6EG1Mb7HcH
	Pg7vzJXaR2ILGK4ml6gWAMLymVP7WbFMtEhPdfaTZiDMUSY27ayQaRVwbxH6tGUCxpuUjcquoZK
	QqCRiqLCN7716+Kmw49eFmL5FlUMuFOwsAzLfAaNi3NzcOhYcAy05lp4GMPmhn5PcqunjDcQzaR
	63lnPpEPpxAyEI3uwGvu1qGiIyIJjWayCEzcGI/x1GhayTbK/l37kG5OfNePpCtU//kSH/CotJY
	jr8I06eIdcuIwdZhSaoxMBX4bLE6byIxFBEMePlKD6S/agsxHoIpYxW0axucIXZVVRq0pn8XQ6U
	HrQwL9+fns0PivMZ0bS2A46wRLOmOwFTu+lY5+r7iEodInT7JDT4OJXT0GI8+foGY5ouAkc6G7N
	DFCiLG5e70p600jQoHuJ3NDw7+Q6NAcqpC7fGWfEX/4qLi4vcMKVnsV2FiikN7oT8Tc63qYsHLR
	06HCE6YbVUB0QXxda4ylBiCtr7VwVYjdwyohpQd3M4TmtPWV/YL9o3WPOL0P31boXXU+/9z8SD7
	iX8r3AtAKKNEC
X-Received: by 2002:a05:6a00:18aa:b0:8f0:77d2:1bca with SMTP id d2e1a72fcca58-8f274dca1e1mr3786573b3a.23.1797997261441;
        Tue, 22 Dec 2026 19:41:01 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.241])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246097e7bsm9603991b3a.4.2026.12.22.19.40.52
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 22 Dec 2026 19:41:01 -0800 (PST)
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
Subject: [RFC PATCH v2 09/25] arm_mpam: Build policy scopes for shared PARTID mapping tables
Date: Wed, 23 Dec 2026 11:39:04 +0800
Message-Id: <20261223033920.69380-10-cuiyunhui@bytedance.com>
X-Mailer: git-send-email 2.39.2 (Apple Git-143)
In-Reply-To: <20261223033920.69380-1-cuiyunhui@bytedance.com>
References: <20261223033920.69380-1-cuiyunhui@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_034104_991317_62667F6E 
X-CRM114-Status: GOOD (  13.22  )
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

A request mapping on an MSC applies to all its narrowing RISs.
Components linked by these mappings need a common internal index across
their MSCs, so manage them as one policy scope.

Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 drivers/resctrl/mpam_devices.c  | 48 +++++++++++++++++++++++++++++++++
 drivers/resctrl/mpam_internal.h |  3 +++
 2 files changed, 51 insertions(+)

diff --git a/drivers/resctrl/mpam_devices.c b/drivers/resctrl/mpam_devices.c
index 6daf19914..c94dfcc98 100644
--- a/drivers/resctrl/mpam_devices.c
+++ b/drivers/resctrl/mpam_devices.c
@@ -2873,6 +2873,53 @@ static void mpam_enable_merge_features(struct list_head *all_classes_list)
 	}
 }
 
+static struct mpam_component *mpam_partid_scope_root(struct mpam_component *comp)
+{
+	while (comp->partid_scope != comp)
+		comp = comp->partid_scope;
+
+	return comp;
+}
+
+/*
+ * MPAMCFG_INTPARTID is shared by the narrowing RIS in an MSC. If a
+ * component uses more than one MSC, its mapping must agree in all of them.
+ * The resulting scope can therefore span more than one component and MSC.
+ */
+static void mpam_build_partid_scopes(struct list_head *classes,
+				     struct list_head *mscs)
+{
+	struct mpam_component *comp;
+	struct mpam_class *class;
+	struct mpam_msc *msc;
+
+	lockdep_assert_held(&mpam_list_lock);
+
+	list_for_each_entry(class, classes, classes_list)
+		list_for_each_entry(comp, &class->components, class_list)
+			comp->partid_scope = comp;
+
+	list_for_each_entry(msc, mscs, all_msc_list) {
+		struct mpam_component *scope = NULL;
+		struct mpam_msc_ris *ris;
+
+		list_for_each_entry(ris, &msc->ris, msc_list) {
+			if (!FIELD_GET(MPAMF_IDR_HAS_PARTID_NRW, ris->idr))
+				continue;
+
+			comp = mpam_partid_scope_root(ris->vmsc->comp);
+			if (scope)
+				comp->partid_scope = scope;
+			else
+				scope = comp;
+		}
+	}
+
+	list_for_each_entry(class, classes, classes_list)
+		list_for_each_entry(comp, &class->components, class_list)
+			comp->partid_scope = mpam_partid_scope_root(comp);
+}
+
 static char *mpam_errcode_names[16] = {
 	[MPAM_ERRCODE_NONE]			= "No error",
 	[MPAM_ERRCODE_PARTID_SEL_RANGE]		= "PARTID_SEL_Range",
@@ -3217,6 +3264,7 @@ static void mpam_enable_once(struct work_struct *work)
 	mutex_lock(&mpam_list_lock);
 	do {
 		mpam_enable_merge_features(&mpam_classes);
+		mpam_build_partid_scopes(&mpam_classes, &mpam_all_msc);
 
 		err = mpam_register_irqs();
 		if (err) {
diff --git a/drivers/resctrl/mpam_internal.h b/drivers/resctrl/mpam_internal.h
index c0f5f849a..53de5d3ba 100644
--- a/drivers/resctrl/mpam_internal.h
+++ b/drivers/resctrl/mpam_internal.h
@@ -377,6 +377,9 @@ struct mpam_component {
 	/* mpam_vmsc in this component */
 	struct list_head	vmsc;
 
+	/* Representative of components coupled by PARTID narrowing. */
+	struct mpam_component	*partid_scope;
+
 	cpumask_t		affinity;
 
 	/*
-- 
2.39.2 (Apple Git-143)


