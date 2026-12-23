Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7D20606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 03:48:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lhNWJF/a;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=EgXC1+c1;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=baQi6FlQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Mc/CCFGotUgXo8U5bEP4SSoOmAfGsQDyT+9cw7tJBL0=; b=lhNWJF/aORvHrk
	ELeHbvhfI8I3jzm/4uYx+uF0uq0ONRKVsDh8JWVWcblHWBbenARvxpDx7jKhJ41Icc/FQr5ztbJKO
	/GPIrY10Xno5z90FEFpTPCOHlHEQgQDKJNFajWubThNiVsPjwpMXcNXsrk8GR8tvLh+r59tT8QxfK
	Gb+9t4p9ENh5dp6AYj86DdVa64rQ5CnPrIAoTsLgKkpEUEhIE4+jm1RDnn9auTTPxd+/blHeDjkjU
	mSi++G1mflL0VFFQF1DV8bBZAtGLjUDeWBb20BzxA51W41plYXJvbUiNsfd40aKDzzoB2kszZ+YPk
	DjTpsq3XUWJVQnZ2Hgng==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgDKZ-0000000CGRX-2tX9;
	Wed, 23 Dec 2026 03:47:59 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgDEM-0000000CD23-3T5L
	for linux-arm-kernel@bombadil.infradead.org;
	Wed, 23 Dec 2026 03:41:37 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=Mc/CCFGotUgXo8U5bEP4SSoOmAfGsQDyT+9cw7tJBL0=; b=EgXC1+c1xOcWZ497b/NiTpZ01+
	FKszCWARZ8TYgnlK7IjPkwdJpy0uuCSlx20nFC5M1Ncd5PR5shu8zajK6OpKkXYEC+sPQB2xgEG+s
	gRidvsNQD/n6OF9r2dE0Ko0vw4Npes9Sk+Y8g2oj6Qkkeb5pSUz4NyCWlwnu23VQvUT9ewNxUPge1
	dzEMvtoSXJlbl6DcyWc9kdIVyZCBDmDg7d7up8lO27XAkEYShgtnlI3Ao2jQi5H+gCaSPY6WHa1F/
	zuomJ93YnSqyIB9k1+r/UsPWL5COR1FMj3zNcCM9TqkW7NyfieW8ZIfObf8Y9HJ9pCOHYdrivPV97
	4bBgypcw==;
Received: from mail-pf1-x42e.google.com ([2607:f8b0:4864:20::42e])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgDE2-0000000BsZE-0poj
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 03:41:19 +0000
Received: by mail-pf1-x42e.google.com with SMTP id d2e1a72fcca58-8e9fb9ca464so683556b3a.3
        for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 19:41:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1797997271; x=1798602071; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Mc/CCFGotUgXo8U5bEP4SSoOmAfGsQDyT+9cw7tJBL0=;
        b=baQi6FlQqDNi1R3TQ2JFSszx3nyoD3DHMl5JPwvRo3uY+jOPSMFVsCEAHJ6xLEBYqX
         KA0np12M92Z7qeZolFX2ZvpvDmJMuCNadRQ+WukuOwG1fpzgqPvW1CDN7rwhG77hzBZE
         0+tzL4j/4ZpAwyeA9XpqQ7aKM91L8/mvLyyUG4AOmMSXu3axvt+37U18d3N9+QSwdTHp
         3u1LJogsaGYYuaF7yCHCc4kMEGh5JAXYvBsUgToZvfTrxnm3nkhISuGdHcXoyLIV+Nnw
         NZ9yQhfgAuPQxwpA5Fa+/8vT70D/e0cGrybV94ZCyS5ZWxWgwb2ERnwbT3AkVcs5Jiho
         ItbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797997271; x=1798602071;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Mc/CCFGotUgXo8U5bEP4SSoOmAfGsQDyT+9cw7tJBL0=;
        b=xPq9k3mo2n4ViOtkEexI5SG6p7Qa1YkdzzgJhEOHhqk4B3lcXZPUdPsa0xXv/5fRjg
         aDGHVFdH/ER/2vbSEPdwGeOgG3/3eeWw28Ih1OW6y3T3I2HXZejYAvCYrFUG4Xi7r0Wj
         kp6RKXKAa41lKR00ONYMc5M6iV7DsVotLJrgrSWI66CEZpQTW4cAocvjWPObnyjLogw3
         0wNkjNXo8/KfrFuUPGyHtsTD2ldaHDYoKTfXT1lBpaKcn2zhcYk7a1sQSvAjdVXxcy6j
         JL4VehyNkSZcMx3ZWDis3a26CDuXni9pbHafoHPCgstjWZgqF8bQkHmj/rLIsi7XUGjE
         NEGg==
X-Forwarded-Encrypted: i=1; AL+hErHzYVhta3EoCSUZue3X6BRZ6NQfwgVv52pTskPAAmVQMv+xV077T5hoZhWdfYkYrnCJ5B0kRqKKDEvTcJzaO90k@lists.infradead.org
X-Gm-Message-State: AB4q+uFGW0fgfrMxjpSTNalY1s6IXL4qVkAy/C/3Hix7ThBk97v3Cumr
	dNwjAYcdZgZoOP6luzZoWlMQmIHE6NngEe/+F0N99z8JQ8Y0kv/VqS8uzTH5LjZLxY8=
X-Gm-Gg: AZFdTZfxTLh0Vec81jAbSAvW21UvszmJoJwra0dpKuWL8INtqcB2tBrwtDl8HBjTUyG
	mXhaF+Uflmb//+pgyR/aye4CIPQEIpvUyqErw0mBUJLolOjmOisyd7++X4TefCSU6ewjW/o5RAs
	pwdhLZfe5N6nqqh0LK2a9TqhLTEX75IghwDN4r2iyEAYN07f1osKQrQkfoYb9VUJQNArFsKxbbu
	M2tIMzi3vkk4xWxcCCHti+6NQC8IO82luCJnIA/1fJ6dBSwPTLxSGAXSiR7QObXXFRarUGJprSm
	V/bshB8wYNjBt00qaacuFL8rYmIztXb6mWiUQdkoX4AvqbgqafZiC14+gjg490XMcR8O1KLkQDb
	AJUb/mFIjWNk3LsvPYgP8VLtvIsMM4G8BkNi/xG5Z4WQQ8/OZ6ypJ/MjSQyAKLwNKMEWzzfbSZi
	8/O+gQPukIcDGUWBvRBBDAPCgXeffFwx1wZd1HYh92uc5KvkO4s+iP9TXc09zhkN2Vfkr4BtTg8
	TiQ2xKCfCmK15M0sepiCyBM9pzBjp5PHehb4jqktTbLbgk9gH9mb+2d95FhXHrnr7VHfYeQmw07
	xXe0fq/34DaS4btHUSwgnzYPALANsdxp6CTCwPSkmJrtgC7PWpj6by5EHV5fT43GXrKys4lo+ky
	ZOvftIq5fio++
X-Received: by 2002:a05:6a00:22c5:b0:8f2:3b60:ff71 with SMTP id d2e1a72fcca58-8f274d80b04mr3933177b3a.19.1797997270976;
        Tue, 22 Dec 2026 19:41:10 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.241])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246097e7bsm9603991b3a.4.2026.12.22.19.41.01
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 22 Dec 2026 19:41:10 -0800 (PST)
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
Subject: [RFC PATCH v2 10/25] arm_mpam: Use the smallest internal PARTID count in each scope
Date: Wed, 23 Dec 2026 11:39:05 +0800
Message-Id: <20261223033920.69380-11-cuiyunhui@bytedance.com>
X-Mailer: git-send-email 2.39.2 (Apple Git-143)
In-Reply-To: <20261223033920.69380-1-cuiyunhui@bytedance.com>
References: <20261223033920.69380-1-cuiyunhui@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_034117_842936_2DFD3F9E 
X-CRM114-Status: GOOD (  15.65  )
X-Spam-Score: -0.2 (/)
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

MSCs in a scope can have different internal PARTID capacities. An entry
must exist on every member that uses it, so the smallest table sets the
usable range.

Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 drivers/resctrl/mpam_devices.c  | 35 ++++++++++++++++++++++++++++++---
 drivers/resctrl/mpam_internal.h |  2 ++
 2 files changed, 34 insertions(+), 3 deletions(-)

diff --git a/drivers/resctrl/mpam_devices.c b/drivers/resctrl/mpam_devices.c
index c94dfcc98..bf62b5cb2 100644
--- a/drivers/resctrl/mpam_devices.c
+++ b/drivers/resctrl/mpam_devices.c
@@ -2881,6 +2881,24 @@ static struct mpam_component *mpam_partid_scope_root(struct mpam_component *comp
 	return comp;
 }
 
+static void mpam_limit_partid_scope(struct mpam_component *comp)
+{
+	struct mpam_component *scope = comp->partid_scope;
+	struct mpam_msc_ris *ris;
+	struct mpam_vmsc *vmsc;
+
+	/*
+	 * The driver assigns one internal PARTID (physical) index across
+	 * all MSCs in the scope. Each member needs to support that index.
+	 * A direct-index or unprobed RIS in any member rules out policies
+	 * on this scope.
+	 */
+	list_for_each_entry(vmsc, &comp->vmsc, comp_list)
+		list_for_each_entry(ris, &vmsc->ris, vmsc_list)
+			scope->scope_nr_intpartids =
+				min(scope->scope_nr_intpartids, ris->nr_intpartids);
+}
+
 /*
  * MPAMCFG_INTPARTID is shared by the narrowing RIS in an MSC. If a
  * component uses more than one MSC, its mapping must agree in all of them.
@@ -2895,9 +2913,12 @@ static void mpam_build_partid_scopes(struct list_head *classes,
 
 	lockdep_assert_held(&mpam_list_lock);
 
-	list_for_each_entry(class, classes, classes_list)
-		list_for_each_entry(comp, &class->components, class_list)
+	list_for_each_entry(class, classes, classes_list) {
+		list_for_each_entry(comp, &class->components, class_list) {
 			comp->partid_scope = comp;
+			comp->scope_nr_intpartids = U32_MAX;
+		}
+	}
 
 	list_for_each_entry(msc, mscs, all_msc_list) {
 		struct mpam_component *scope = NULL;
@@ -2915,9 +2936,17 @@ static void mpam_build_partid_scopes(struct list_head *classes,
 		}
 	}
 
+	list_for_each_entry(class, classes, classes_list) {
+		list_for_each_entry(comp, &class->components, class_list) {
+			comp->partid_scope = mpam_partid_scope_root(comp);
+			mpam_limit_partid_scope(comp);
+		}
+	}
+
 	list_for_each_entry(class, classes, classes_list)
 		list_for_each_entry(comp, &class->components, class_list)
-			comp->partid_scope = mpam_partid_scope_root(comp);
+			if (comp->scope_nr_intpartids == U32_MAX)
+				comp->scope_nr_intpartids = 0;
 }
 
 static char *mpam_errcode_names[16] = {
diff --git a/drivers/resctrl/mpam_internal.h b/drivers/resctrl/mpam_internal.h
index 53de5d3ba..8bfc67997 100644
--- a/drivers/resctrl/mpam_internal.h
+++ b/drivers/resctrl/mpam_internal.h
@@ -379,6 +379,8 @@ struct mpam_component {
 
 	/* Representative of components coupled by PARTID narrowing. */
 	struct mpam_component	*partid_scope;
+	/* Valid on the scope representative. Zero if narrowing is unusable. */
+	u32			scope_nr_intpartids;
 
 	cpumask_t		affinity;
 
-- 
2.39.2 (Apple Git-143)


