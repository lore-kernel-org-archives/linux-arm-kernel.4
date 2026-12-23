Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56B16606A337
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 03:48:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=I6qGYV8O;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=RHnr5Dde;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=dxjJWDxB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=9rI/wdEimpTgmd7Hy7GVZjjoIc3ThDTgrrWWadIyaC4=; b=I6qGYV8OqDBujZ
	MriL+BywKOmH26wOv/gnai5+iGHA/YIYU/8AzyZXcQiiYBNdmgbcg7W7Icw9jo1ZDDFV8lNiM67MF
	nG3TYAVSITvMLFmE2C08q1KqWIO/jjffNbZ2N7VjZCrLfhMD37nmfAZCl6zliVkTqnpQXQ1TbV9Un
	Jcc8fJiEIPvqJ0audFQpnIAe3Acvfjm6Nn6jNqJmy9CqIhf18VfVylqbVGxymS0mmYj4CmclOGo/m
	TX0nJL7HhE2JNYaaP63xDnJDfNj9c8q5Uzsu3/ZC6832rBIIvTvEmWfcoWh3M6JSPJolB9L05PDkT
	qko2fK/Rr3xtDcmQ7nbg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgDKZ-0000000CGQL-0Hp8;
	Wed, 23 Dec 2026 03:47:59 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgDD5-0000000CB82-2RC4
	for linux-arm-kernel@bombadil.infradead.org;
	Wed, 23 Dec 2026 03:40:15 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=9rI/wdEimpTgmd7Hy7GVZjjoIc3ThDTgrrWWadIyaC4=; b=RHnr5DdebAC2C4ratpHAJB+sD4
	lSOTZaRnL23bYaLDVf5rvnkAQoYWkdIGAtKxpThPe1JGSTcy33nJ4eX+kyJEhY8UkUhJQFjQls6VH
	BvoUsSOQWpZD1vl4infnvHKoz7EOSFqyu1YxGnhE1GUQHO8vYnxXtip4Qdjfti7w1IAqdVQL7d5Zm
	HXYe2yyG7dmFuPl3ystY0TecVqjhofyFsuIo0bwFBM9LxUIRRbL3YFSTJ1hI3oFYk/Q/mAbT8xgAl
	sQQnYfFVCoLCz6rJAyob3Q2QvofPr2PJQmTe8d1qbGeJbED/VcQxefugQLm7wofTijVhLwDNfU0o+
	L9b+Zk1g==;
Received: from mail-pf1-x429.google.com ([2607:f8b0:4864:20::429])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgDCw-0000000BsO9-1eAu
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 03:40:09 +0000
Received: by mail-pf1-x429.google.com with SMTP id d2e1a72fcca58-8f242854902so1006941b3a.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 19:40:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1797997204; x=1798602004; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9rI/wdEimpTgmd7Hy7GVZjjoIc3ThDTgrrWWadIyaC4=;
        b=dxjJWDxBewALefYcDVMYwlOoOYNreDZ1PPqEUbHnm08OihbQaU6NDkVeMBPwE5cUlk
         h/zIcHdo+bA9p7/uu2d+RIcJ0YbDuazptNn7LuWB6U+KvEToxoS0qS9aM+OURJzmQzCz
         In1q8RQvEPjOWGoHza7PyyeLGwvk0H3GfMhp28G6ladXSgwe2N67yjYWdNoQr8XIErMi
         YGP7cBdeFfim32kxIVcLW64t2tjeHuGT4YJhOAmLT/ssdAhk4wkyPlMqHwIUYRAm42JS
         qbtDX4ADuX2MtXtJx7n+KpVrFKM39iqWFCrPR++zPuWIDVb/6pwOysjuXb51GIMlOPEj
         oq7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797997204; x=1798602004;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9rI/wdEimpTgmd7Hy7GVZjjoIc3ThDTgrrWWadIyaC4=;
        b=qBQVkt9Y4hkj3+4IqAo3lgZlhLIEXC/m8RxiksJ/+IAozmGGhGANJQZxLWJhCImRUc
         KxW4DMt/p7pWZEX83yKSjGPcGN1kxvOzKMp2bCPZHF0vki7JCKt9H5P/liFAIYQSTGBV
         WVwzviGrexJGgJwswdZGkrmNUgTUdYIef41HFs0M9Rvdrk/YBiMbFQztn440BGg2QwjA
         hZh5OaD3o5rOnyBaPdwbB5a20GtIMh9OBTGVUFzKiEFdZ+8LiXAautYIB59sVP/kOx2c
         u3GnsPdBHPY0PBvhX7VfTUEASMzkX0+H+fMBm1bE0yNOaFID5FNYTNCaqOJ7o0JVkS/k
         tTNA==
X-Forwarded-Encrypted: i=1; AL+hErFYRjQ6xq+jgKx44g7d/lllI5MyVMxIY8nQ4XsM0aHqfFvfr1VzT4+sjewImKRGSAm6/iqaTXf8F5zm2abPhFfI@lists.infradead.org
X-Gm-Message-State: AB4q+uGsXDj6KD5PtcEEz62wUamLoMKnBdBkb1itkqzQDUWkbc/QNnNC
	vIjLXbrTXYugEW7aEfezRKmpewFN7vVyEHViGJ4HrDeIJrc5Dzz0Q5QqqHPry6O39BE=
X-Gm-Gg: AZFdTZd+T59+Gls+Lfwe+s0i8+D0iyG85wewSBodMXEuh0/AobbN/JPaR0qkNQbo+Wb
	MPzvh32cWUXOKVHtDqac4umFrtw5aF4G/NR7w8kEG9JGN7KMonSFdvY3svmfqrLRY/xGc6wMN65
	K9dRiwGoVsofpo7Y+WRSa1CBNjYXl7a8o1rURckpe/kQx4dSFdux8lfvICpd+KVvwoMgDPKeuBu
	lC3I3BcaxnWjEcmk2OloAKBe0U9DpypQcXC64zJY1yqnlrN79ts76EeUoKoVGfIZ2vuF+2jPEHh
	jFyZS2ksYs81aU2G+iIa+sFrnhgKWDUJHRNyYcNBWFALPvObvpju7FJiZCH+qDfwQFpTR0mtpvg
	aXU57xGbSnDn5ML7chiiSnwOxgDEbYT2BPUUhLA245rJ2Ih09HMkNmune5dRj+vgJRKsZnAYQBx
	ix9nHlQNdpoP2Fp+6OA0lGXY+TOYIfTRG9bPbBfvCWBEAxUfTx/5m1NU5Y/BWUVs6d0nSkxtwFa
	RTFuPBGMuFZZN1bH8XW0p9KOM0DwhPSkSTxOFwpyHdC0e0r0RmcH1c4aSNmijC3V10rguJueUkE
	bOAj3wPQ6pvjWqmX6W3P+pwA9nbawxMFu+cWHxLjuMKoTaeA3zPGmG4PbmAe/O2aMVWdt4LxKyT
	zYVoMYUA+rrG+anXptesGWEBWNzN5tWAOxKU=
X-Received: by 2002:a05:6a00:844:b0:8f2:3d03:83e5 with SMTP id d2e1a72fcca58-8f274df6e7dmr3790759b3a.58.1797997204072;
        Tue, 22 Dec 2026 19:40:04 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.241])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246097e7bsm9603991b3a.4.2026.12.22.19.39.55
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 22 Dec 2026 19:40:03 -0800 (PST)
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
Subject: [RFC PATCH v2 03/25] resctrl: Extend the CLOSID range for policy groups
Date: Wed, 23 Dec 2026 11:38:58 +0800
Message-Id: <20261223033920.69380-4-cuiyunhui@bytedance.com>
X-Mailer: git-send-email 2.39.2 (Apple Git-143)
In-Reply-To: <20261223033920.69380-1-cuiyunhui@bytedance.com>
References: <20261223033920.69380-1-cuiyunhui@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_034006_951612_200D4076 
X-CRM114-Status: GOOD (  15.59  )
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

Hardware with ID mapping can distinguish more requests than it has
allocation entries. Let policy groups prefer those extra IDs so ordinary
groups have more room in the range they can use.

Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 fs/resctrl/rdtgroup.c | 31 ++++++++++++++++++++-----------
 1 file changed, 20 insertions(+), 11 deletions(-)

diff --git a/fs/resctrl/rdtgroup.c b/fs/resctrl/rdtgroup.c
index d7653e70e..7d515443e 100644
--- a/fs/resctrl/rdtgroup.c
+++ b/fs/resctrl/rdtgroup.c
@@ -146,16 +146,18 @@ static bool resctrl_is_mbm_enabled(void)
 static unsigned long *closid_free_map;
 
 static int closid_free_map_len;
+static u32 closid_legacy_limit;
 
 int closids_supported(void)
 {
 	return closid_free_map_len;
 }
 
-static int closid_init(void)
+static int closid_init(u32 policy_count)
 {
 	struct resctrl_schema *s;
 	u32 rdt_min_closid = ~0;
+	u32 request_count;
 
 	/* Monitor only platforms still call closid_init() */
 	if (list_empty(&resctrl_schema_all))
@@ -165,14 +167,16 @@ static int closid_init(void)
 	list_for_each_entry(s, &resctrl_schema_all, list)
 		rdt_min_closid = min(rdt_min_closid, s->num_closid);
 
-	closid_free_map = bitmap_alloc(rdt_min_closid, GFP_KERNEL);
+	request_count = max(rdt_min_closid, policy_count);
+	closid_free_map = bitmap_alloc(request_count, GFP_KERNEL);
 	if (!closid_free_map)
 		return -ENOMEM;
-	bitmap_fill(closid_free_map, rdt_min_closid);
+	bitmap_fill(closid_free_map, request_count);
 
 	/* RESCTRL_RESERVED_CLOSID is always reserved for the default group */
 	__clear_bit(RESCTRL_RESERVED_CLOSID, closid_free_map);
-	closid_free_map_len = rdt_min_closid;
+	closid_legacy_limit = rdt_min_closid;
+	closid_free_map_len = request_count;
 
 	return 0;
 }
@@ -183,8 +187,10 @@ static void closid_exit(void)
 	closid_free_map = NULL;
 }
 
-static int closid_alloc(void)
+static int closid_alloc(bool managed)
 {
+	u32 first = managed ? closid_legacy_limit : 0;
+	u32 limit = managed ? closid_free_map_len : closid_legacy_limit;
 	int cleanest_closid;
 	u32 closid;
 
@@ -192,14 +198,17 @@ static int closid_alloc(void)
 
 	if (IS_ENABLED(CONFIG_RESCTRL_RMID_DEPENDS_ON_CLOSID) &&
 	    resctrl_is_mon_event_enabled(QOS_L3_OCCUP_EVENT_ID)) {
-		cleanest_closid = resctrl_find_cleanest_closid(0, closid_free_map_len);
+		cleanest_closid = resctrl_find_cleanest_closid(first, limit);
 		if (cleanest_closid < 0)
 			return cleanest_closid;
 		closid = cleanest_closid;
 	} else {
-		closid = find_first_bit(closid_free_map, closid_free_map_len);
-		if (closid == closid_free_map_len)
-			return -ENOSPC;
+		closid = find_next_bit(closid_free_map, limit, first);
+		if (closid == limit) {
+			closid = find_first_bit(closid_free_map, first);
+			if (closid == first)
+				return -ENOSPC;
+		}
 	}
 	__clear_bit(closid, closid_free_map);
 
@@ -3202,7 +3211,7 @@ static int rdt_get_tree(struct fs_context *fc)
 	if (ret)
 		goto out_schemata_free;
 
-	ret = closid_init();
+	ret = closid_init(0);
 	if (ret)
 		goto out_schemata_free;
 
@@ -4082,7 +4091,7 @@ static int rdtgroup_mkdir_ctrl_mon(struct kernfs_node *parent_kn,
 		return ret;
 
 	kn = rdtgrp->kn;
-	ret = closid_alloc();
+	ret = closid_alloc(false);
 	if (ret < 0) {
 		rdt_last_cmd_puts("Out of CLOSIDs\n");
 		goto out_common_fail;
-- 
2.39.2 (Apple Git-143)


