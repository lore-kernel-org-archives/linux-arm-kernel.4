Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9857A606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 03:55:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xqn5HxND;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=i0Rm5O5r;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=i0Rm5O5r
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=AbF0+cXbS0Zr3awHxq8qWvaSGjCvStEmaF5C7LEAhLQ=; b=xqn5HxNDHPz278zDMWxqtgQnEe
	18wy53JzDttE6+pOczhgmgE8A6IxzoAJruqUqo8f5Fdyxg7o9HCQ6iFDx0kfbDSSgcRvM9Di+5qQU
	Df+6V3SNsKGf22feyNPib6T514GQ6z/AV6QG1VHvq/1bcKZuAlm/KU59kSLjfZbLcqt0DywciUyjj
	9i3usP1WtUz1o9FUMVi653C6cXg7zNn2WUbBkKa3Tjy74/UFaL+l8lN6ZHb3AL6GszbVA/F7cHGQ+
	32Jrn8dqNXM8xteK9Xf6Wc1UxmHtcc6NwFf9k4OVvJW0NyKZ6oqJcMMpaH2hQE6bSx1SbHIyRfHUw
	HwS5sRgg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXs1V-000000036JW-04zp;
	Mon, 30 Nov 2026 03:25:49 +0000
Received: from szxga01-in.huawei.com ([45.249.212.187])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXs13-0000000362Q-3kYZ
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 03:25:26 +0000
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=AbF0+cXbS0Zr3awHxq8qWvaSGjCvStEmaF5C7LEAhLQ=;
	b=i0Rm5O5rGmHg3BWlGgCy/crbeqP0lFjXBpQwjv0H3FXPakVTwEpFpPU+uaRl8F0OquhJV9pfI
	1OmfCXPkzKd6GkT0aoUX0XeD6Bol15ZdGRb2DDU/DuuQXWXYsiDrgV8wO49IL4zaPKgIj8bcK78
	U7JPGX3iolUAv030FrBUc+o=
Received: from canpmsgout07.his.huawei.com (unknown [172.19.92.160])
	by szxga01-in.huawei.com (SkyGuard) with ESMTPS id 4jd8YB4gBWz1BGF4
	for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 11:25:34 +0800 (CST)
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=AbF0+cXbS0Zr3awHxq8qWvaSGjCvStEmaF5C7LEAhLQ=;
	b=i0Rm5O5rGmHg3BWlGgCy/crbeqP0lFjXBpQwjv0H3FXPakVTwEpFpPU+uaRl8F0OquhJV9pfI
	1OmfCXPkzKd6GkT0aoUX0XeD6Bol15ZdGRb2DDU/DuuQXWXYsiDrgV8wO49IL4zaPKgIj8bcK78
	U7JPGX3iolUAv030FrBUc+o=
Received: from mail.maildlp.com (unknown [172.19.163.15])
	by canpmsgout07.his.huawei.com (SkyGuard) with ESMTPS id 4jd8XD4RWFzLlVj;
	Mon, 30 Nov 2026 11:24:44 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
	by mail.maildlp.com (Postfix) with ESMTPS id 72FFE40586;
	Mon, 30 Nov 2026 11:25:11 +0800 (CST)
Received: from huawei.com (10.90.53.73) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Mon, 30 Nov
 2026 11:25:10 +0800
From: Jinjie Ruan <ruanjinjie@huawei.com>
To: <tony.luck@intel.com>, <reinette.chatre@intel.com>, <ben.horgan@arm.com>,
	<Dave.Martin@arm.com>, <james.morse@arm.com>, <babu.moger@amd.com>,
	<fustini@kernel.org>, <corbet@lwn.net>, <skhan@linuxfoundation.org>,
	<rdunlap@infradead.org>, <tglx@kernel.org>, <mingo@redhat.com>,
	<bp@alien8.de>, <dave.hansen@linux.intel.com>, <hpa@zytor.com>,
	<fenghuay@nvidia.com>, <tan.shaopeng@fujitsu.com>, <quic_jiles@quicinc.com>,
	<x86@kernel.org>, <linux-kernel@vger.kernel.org>,
	<linux-doc@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>
CC: <ruanjinjie@huawei.com>
Subject: [PATCH 12/12] arm_mpam: kunit: Test the capped groups and the hard limit
Date: Mon, 30 Nov 2026 11:24:47 +0800
Message-ID: <20261130032447.3400694-13-ruanjinjie@huawei.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261130032447.3400694-1-ruanjinjie@huawei.com>
References: <20261130032447.3400694-1-ruanjinjie@huawei.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: kwepems500001.china.huawei.com (7.221.188.70) To
 kwepemk200008.china.huawei.com (7.202.194.74)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_192524_189990_3B8BCAA5 
X-CRM114-Status: GOOD (  18.44  )
X-Spam-Score: -4.4 (----)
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

The default counter assignment mode caps the CLOSIDs and RMIDs to the
number of bandwidth counters, and only keeps the hard limit if every
resource in the class implements it. Neither behaviour is tested.

Add a table-driven test for mpam_resctrl_cap_closid_rmid(), and walk
every combination of the mbw_max feature and the hard limit flag, for
aliasing and non-aliasing resources, to check what the merge keeps.

Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
---
 drivers/resctrl/test_mpam_devices.c | 45 ++++++++++++++++++++++++
 drivers/resctrl/test_mpam_resctrl.c | 54 +++++++++++++++++++++++++++++
 2 files changed, 99 insertions(+)

diff --git a/drivers/resctrl/test_mpam_devices.c b/drivers/resctrl/test_mpam_devices.c
index 31871f519729..fc197372ed53 100644
--- a/drivers/resctrl/test_mpam_devices.c
+++ b/drivers/resctrl/test_mpam_devices.c
@@ -25,6 +25,50 @@ static void test__props_mismatch(struct kunit *test)
 	KUNIT_EXPECT_EQ(test, memcmp(&parent, &child, sizeof(child)), 0);
 }
 
+/*
+ * __props_mismatch() keeps has_hardlim only where every resource implements
+ * the hard limit. Walk every combination of the feature and the flag on the
+ * two sides, for aliasing and non-aliasing resources.
+ */
+static void test__props_mismatch_hardlim(struct kunit *test)
+{
+	int i;
+
+	for (i = 0; i < 32; i++) {
+		bool alias = i & BIT(0);
+		bool has_p = i & BIT(1);
+		bool has_c = i & BIT(2);
+		bool hard_p = i & BIT(3);
+		bool hard_c = i & BIT(4);
+		struct mpam_props parent = { 0 };
+		struct mpam_props child = { 0 };
+		bool expect_feat, expect_hard;
+
+		if (has_p)
+			mpam_set_feature(mpam_feat_mbw_max, &parent);
+		if (has_c)
+			mpam_set_feature(mpam_feat_mbw_max, &child);
+		parent.has_hardlim = hard_p;
+		child.has_hardlim = hard_c;
+
+		__props_mismatch(&parent, &child, alias);
+
+		/* Aliasing resources take either, the others need both. */
+		expect_feat = alias ? (has_p || has_c) : (has_p && has_c);
+		if (has_p && has_c)
+			expect_hard = hard_p && hard_c;
+		else
+			expect_hard = has_c ? hard_c : hard_p;
+
+		KUNIT_EXPECT_EQ_MSG(test, mpam_has_feature(mpam_feat_mbw_max, &parent),
+				    expect_feat, "case %d", i);
+		/* The flag only has a meaning together with the feature. */
+		if (expect_feat)
+			KUNIT_EXPECT_EQ_MSG(test, parent.has_hardlim, expect_hard,
+					    "case %d", i);
+	}
+}
+
 static struct list_head fake_classes_list;
 static struct mpam_class fake_class = { 0 };
 static struct mpam_component fake_comp1 = { 0 };
@@ -386,6 +430,7 @@ static struct kunit_case mpam_devices_test_cases[] = {
 	KUNIT_CASE(test_mpam_reset_msc_bitmap),
 	KUNIT_CASE(test_mpam_enable_merge_features),
 	KUNIT_CASE(test__props_mismatch),
+	KUNIT_CASE(test__props_mismatch_hardlim),
 	{}
 };
 
diff --git a/drivers/resctrl/test_mpam_resctrl.c b/drivers/resctrl/test_mpam_resctrl.c
index b93d6ad87e43..c39316f67c47 100644
--- a/drivers/resctrl/test_mpam_resctrl.c
+++ b/drivers/resctrl/test_mpam_resctrl.c
@@ -296,7 +296,61 @@ static void test_percent_to_max_rounding(struct kunit *test)
 	KUNIT_EXPECT_LE(test, 4 * num_rounded_up, 3 * total);
 }
 
+struct cap_case {
+	u32	num_closid;	/* hardware limits that come in */
+	u32	num_rmid;
+	u32	num_mon;	/* monitors to measure with */
+	u32	exp_closid;
+	u32	exp_rmid;
+};
+
+/*
+ * The groups of the capped space must each have a monitor, so
+ * exp_closid * exp_rmid <= num_mon, and no CLOSID is left without an RMID.
+ */
+static const struct cap_case cap_cases[] = {
+	/* One monitor: only the default group of the default CLOSID. */
+	{ 32, 2, 1, 1, 1 },
+	/* Fewer monitors than CLOSIDs: each CLOSID keeps its default group. */
+	{ 32, 2, 2, 2, 1 },
+	{ 32, 2, 3, 3, 1 },
+	{ 32, 1, 7, 7, 1 },
+	{ 32, 1, 8, 8, 1 },
+	/* RMIDs shrink first: all CLOSIDs, then as many RMIDs as fit. */
+	{ 32, 4, 64, 32, 2 },
+	{ 32, 4, 96, 32, 3 },
+	{ 32, 4, 128, 32, 4 },
+	/* The monitors cover everything, so nothing is capped. */
+	{ 32, 4, 1000, 32, 4 },
+	{ 4, 2, 8, 4, 2 },
+	/* A single CLOSID and PMG. */
+	{ 1, 1, 8, 1, 1 },
+};
+
+static void test_cap_closid_rmid(struct kunit *test)
+{
+	int i;
+
+	for (i = 0; i < ARRAY_SIZE(cap_cases); i++) {
+		const struct cap_case *c = &cap_cases[i];
+		u32 num_closid = c->num_closid;
+		u32 num_rmid = c->num_rmid;
+
+		mpam_resctrl_cap_closid_rmid(c->num_mon, &num_closid, &num_rmid);
+
+		KUNIT_EXPECT_EQ_MSG(test, num_closid, c->exp_closid,
+				    "case %d: %u closids, %u rmids, %u monitors",
+				    i, c->num_closid, c->num_rmid, c->num_mon);
+		KUNIT_EXPECT_EQ_MSG(test, num_rmid, c->exp_rmid,
+				    "case %d: %u closids, %u rmids, %u monitors",
+				    i, c->num_closid, c->num_rmid, c->num_mon);
+		KUNIT_EXPECT_LE_MSG(test, num_closid * num_rmid, c->num_mon,
+				    "case %d: more groups than monitors", i);
+	}
+}
+
 static struct kunit_case mpam_resctrl_test_cases[] = {
+	KUNIT_CASE(test_cap_closid_rmid),
 	KUNIT_CASE(test_get_mba_granularity),
 	KUNIT_CASE_PARAM(test_mbw_max_to_percent, test_percent_value_gen_params),
 	KUNIT_CASE_PARAM(test_percent_to_mbw_max, test_percent_value_gen_params),
-- 
2.34.1


