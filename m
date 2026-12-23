Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 167C2606A333
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 03:50:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=X8adm4TM;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=Vxt/tq/7;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=MRv0katY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=hf+62QAXBCtc+nyPPy8Rz3jORrjqNQX7sDjjGBiXzdQ=; b=X8adm4TMXo7u2M
	M+W85VVioC1dTjLMRwqxbrlY6/Z6h6t0YnasATamZH0HZ09M03ZgEZCPUbTsVBtLG8dLrAImTqyc0
	lBMGHaAwCgVQQsGzHdIJhgKfT5pxTvk6pg6QTnxm64uHCbz4bEmJbP2VHQf7Ekk3vDyX3/V6Y7Kao
	zPpX20ylRCHPt23b/PnZNvKutsI/h8GUS3sXFeuLVDCL+JrQFFLIL4XcCntbeA6eQ5IXHCJN2mq+b
	WTvdScpt/9DZ4gj8VsUfCmcoNoqcahaWWjTJGi2LmRiz70LSmwTEd9DWSmnJde/IzxHZN4yMGIaz6
	AD2j+47QSKDhga2UUrEQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgDN5-0000000CIfC-37Ze;
	Wed, 23 Dec 2026 03:50:35 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgDLi-0000000CHr4-1OHy
	for linux-arm-kernel@bombadil.infradead.org;
	Wed, 23 Dec 2026 03:49:26 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=hf+62QAXBCtc+nyPPy8Rz3jORrjqNQX7sDjjGBiXzdQ=; b=Vxt/tq/78mWZLiyKGxTjpi9s0c
	pADwg3qnc4xs7hIDj4YR6MMoB57UOLGF8/TyGO8yr8BeTiwN6uR94PZjPQSKYmRnz7CgaKsOv5SgE
	mnblyX89MiiTQrXk33mcXRtvKkOs47ajkCHa0NMjwR4vmD0XNrnWyseI2u/mA0fNwtu9D17NmAFUa
	MeN6kD3NWPF7OXMUdTU3vUFx3cDB49Pk6EXCEDNsuHSU2ofIbJNmcgJXQALQYMkrEhc0HAGl96I6U
	hz0owNwWM7SBIf5pQ+RwYfcz5iA4O9OydrprHtDzUY3J1uDzMei31F/0QxeKun5zdZySyxIAcPAY/
	x5c+2jlg==;
Received: from mail-pl1-f173.google.com ([209.85.214.173])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgDLR-0000000BtH3-3TGt
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 03:49:04 +0000
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f776e574d7so8656045ad.2
        for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 19:48:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1797997731; x=1798602531; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hf+62QAXBCtc+nyPPy8Rz3jORrjqNQX7sDjjGBiXzdQ=;
        b=MRv0katY2AaETW9015Vpe++1MUIVEwN3wSkWPMoCXTsnqHW8sSFGEszGCOZtNsx8yF
         jCAIU9QuX0/H1cvas2r8TkbqL8WPLhs0ZaeO+rMeGTGFNhlJpg/1/9gCTmzhgLbUf5Yj
         Pp1xWKWtU+lImPHT7BawcGj1ffYecAs8Jb7Ezvk7S+JgdwxJVI73aOkZgm8HbQ3GzYLI
         GXv+rl6I7cXYZ+E2lazpwahVaYvb1OlJdqDsdF9VdbP8tgF7F8HrjbLAobLog5WwSqWZ
         sesHbSiQWt9f+aTtvQfa/akIAhu6gRojBxgIOaEmabrWghGr9g7A9+MEN1M7fXSRcbRP
         9UKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797997731; x=1798602531;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hf+62QAXBCtc+nyPPy8Rz3jORrjqNQX7sDjjGBiXzdQ=;
        b=TKzECOhXHYoyXEKrI79oH56TW7ijAYY9ygDAVhKKAElkiwOznGCi1k29ns9zNjes01
         l3Vw/jq4Z1xrm9CJAW7i0Nl7VbaXRmjKIHe+TrKo1O6Arj7xoTrFnkcV6LXxrmiHHtOe
         GLxgH2R7JC+khNEDKCsifC3gpLgOGYyGj1f/i0ewiii6+nnnuX0/p3zP9e0VsVIoKoj6
         YeuymKYbF7n9GCUmwCWI2O40HnlfyKFhUVECmdnMRb5WCal+u/tRRVENrTU4YdKxm+c3
         3tgvO/DYTM9xCzmXK5FnTS8uekbUpJNzUV0PaQihfL+1jINR4vxU4dwRbkKqWHtLBMQo
         CuaA==
X-Forwarded-Encrypted: i=1; AL+hErFrUGyQunicR7z/o5b6X8HJaBe6IVOX039WmOogwYDSdrViuE8qtFcvnsjhDxbh+TgbXu+FqdAERYvq6vS4LDqN@lists.infradead.org
X-Gm-Message-State: AB4q+uFlJYnP66Bwqg4aHl7KJWlLT17nV6Q8JkJG1sx8DfzjL8UXsp0e
	nC8ysfKaNYXDXV4JJ764+n5mA7k+Xs6PnaCLCCu+0TUNjkGMqmaO7yC4PrNs9tXFLcB8W0JhXMA
	RjmL7+LM=
X-Gm-Gg: AZFdTZccL0Hd/Rpw7/KYPLUW2I/9964yQlne3MG2dPsWd86buboXcX/caL4fQggOyGy
	HwHYel6qlIV7SNxWszrGvuHQLpIZeOStAG/+wExqirDNFnHOp1+l9zGit79B3D+ZbkyFvLNx5cn
	3fWtNrl7WHZOjtmRDNVKLR2kLnV5b1+Td+dis7DtXTOw38UJjBGuq2mzS3VwfzMbqjr4ezfxnIM
	SS541p/e4SJSKY+lzMVz+YAWpAOq6mIc708e3nDuL1123UU2iLk7EFJyVq7TF439mbgLnEtJ92A
	IhNARSX/MzI4MutyT8+rFamjqfzmh2kc1VcKZBAkaHecPkKuSfd3ljbThuSWmJKi2YfxWyxvTnx
	4FyWcU6tKsUrjCpHg1Yw2PVlgYAOwCRcUcoJzh1jHptlVb49T8t5Og2LVwidFG5g84DWgHzSsls
	tF4kO8h+Na0fioY2xi+p60+/DC8ZoMbLua4T+f3qVjbYeKX8qW5BjrzvfMoZLJUJFLVO1wQtOQN
	t8Ap1LSUCpw/iw9Szfal99uRoH0mAuQbeL0SSpC35bl0xySCe403Bvq8gdGSvv9nCQs8FDxt7rZ
	GWTX9v1UowD71TEhMjgYGk17K6FNZlmJS3Uyru45JNbimdbVKIU/Mr9GFC6DWyaZi+MgihGVwfV
	Cp+W5GbdB1wuc
X-Received: by 2002:a17:90b:1c09:b0:3b9:bda1:a6bb with SMTP id 98e67ed59e1d1-3bbbb7df0a3mr3983631a91.58.1797997242400;
        Tue, 22 Dec 2026 19:40:42 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.241])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246097e7bsm9603991b3a.4.2026.12.22.19.40.32
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 22 Dec 2026 19:40:41 -0800 (PST)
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
Subject: [RFC PATCH v2 07/25] resctrl: Report errors when group allocation reads fail
Date: Wed, 23 Dec 2026 11:39:02 +0800
Message-Id: <20261223033920.69380-8-cuiyunhui@bytedance.com>
X-Mailer: git-send-email 2.39.2 (Apple Git-143)
In-Reply-To: <20261223033920.69380-1-cuiyunhui@bytedance.com>
References: <20261223033920.69380-1-cuiyunhui@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_034854_826481_C588483B 
X-CRM114-Status: GOOD (  19.10  )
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

A failed allocation lookup can otherwise appear as a valid default in
schemata. Return the error so users can distinguish the failure from a
group using its default settings.

Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 fs/resctrl/ctrlmondata.c | 26 ++++++++++++++++++--------
 fs/resctrl/internal.h    |  2 ++
 fs/resctrl/policy.c      | 12 ++++++++++++
 include/linux/resctrl.h  |  3 +++
 4 files changed, 35 insertions(+), 8 deletions(-)

diff --git a/fs/resctrl/ctrlmondata.c b/fs/resctrl/ctrlmondata.c
index 718cda02a..3d39139c1 100644
--- a/fs/resctrl/ctrlmondata.c
+++ b/fs/resctrl/ctrlmondata.c
@@ -399,13 +399,14 @@ ssize_t rdtgroup_schemata_write(struct kernfs_open_file *of,
 	return ret ?: nbytes;
 }
 
-static void show_doms(struct seq_file *s, struct resctrl_schema *schema,
-		      char *resource_name, int closid)
+static int show_doms(struct seq_file *s, struct resctrl_schema *schema,
+		     char *resource_name, u32 closid, bool group)
 {
 	struct rdt_resource *r = schema->res;
 	struct rdt_ctrl_domain *dom;
 	bool sep = false;
 	u32 ctrl_val;
+	int ret;
 
 	/* Walking r->domains, ensure it can't race with cpuhp */
 	lockdep_assert_cpus_held();
@@ -416,16 +417,22 @@ static void show_doms(struct seq_file *s, struct resctrl_schema *schema,
 		if (sep)
 			seq_puts(s, ";");
 
-		if (is_mba_sc(r))
+		if (is_mba_sc(r)) {
 			ctrl_val = dom->mbps_val[closid];
-		else
+		} else if (group) {
+			ret = resctrl_policy_get_config(schema, dom, closid, &ctrl_val);
+			if (ret)
+				return ret;
+		} else {
 			ctrl_val = resctrl_arch_get_config(r, dom, closid,
 							   schema->conf_type);
+		}
 
 		seq_printf(s, schema->fmt_str, dom->hdr.id, ctrl_val);
 		sep = true;
 	}
 	seq_puts(s, "\n");
+	return 0;
 }
 
 int rdtgroup_schemata_show(struct kernfs_open_file *of,
@@ -455,9 +462,12 @@ int rdtgroup_schemata_show(struct kernfs_open_file *of,
 		} else {
 			closid = rdtgrp->closid;
 			list_for_each_entry(schema, &resctrl_schema_all, list) {
-				if (closid < schema->num_closid ||
-				    resctrl_policy_managed(rdtgrp))
-					show_doms(s, schema, schema->name, closid);
+				if (closid >= schema->num_closid &&
+				    !resctrl_policy_managed(rdtgrp))
+					continue;
+				ret = show_doms(s, schema, schema->name, closid, true);
+				if (ret)
+					break;
 			}
 		}
 	} else {
@@ -968,7 +978,7 @@ int resctrl_io_alloc_cbm_show(struct kernfs_open_file *of, struct seq_file *seq,
 	 * either CDP resource are identical and accurately represent the CBMs
 	 * used for I/O.
 	 */
-	show_doms(seq, s, NULL, resctrl_io_alloc_closid(r));
+	ret = show_doms(seq, s, NULL, resctrl_io_alloc_closid(r), false);
 
 out_unlock:
 	info_kn_unlock(of->kn);
diff --git a/fs/resctrl/internal.h b/fs/resctrl/internal.h
index cf5f5594f..b04b84e9d 100644
--- a/fs/resctrl/internal.h
+++ b/fs/resctrl/internal.h
@@ -336,6 +336,8 @@ int resctrl_policy_add_info(struct kernfs_node *info);
 int resctrl_policy_online_domain(struct rdt_resource *r, struct rdt_ctrl_domain *d);
 bool resctrl_policy_managed(struct rdtgroup *group);
 bool resctrl_policy_supports_domain(struct rdt_resource *r, struct rdt_ctrl_domain *d);
+int resctrl_policy_get_config(struct resctrl_schema *s, struct rdt_ctrl_domain *d,
+			      u32 closid, u32 *value);
 int rdtgroup_kn_set_ugid(struct kernfs_node *kn);
 
 static inline const char *rdt_kn_name(const struct kernfs_node *kn)
diff --git a/fs/resctrl/policy.c b/fs/resctrl/policy.c
index 073444dfe..735da62f8 100644
--- a/fs/resctrl/policy.c
+++ b/fs/resctrl/policy.c
@@ -202,6 +202,18 @@ bool resctrl_policy_supports_domain(struct rdt_resource *r, struct rdt_ctrl_doma
 	       policy_ops->supports_domain(r, d);
 }
 
+int resctrl_policy_get_config(struct resctrl_schema *s, struct rdt_ctrl_domain *d,
+			      u32 closid, u32 *value)
+{
+	lockdep_assert_held(&rdtgroup_mutex);
+
+	if (policy_ops && policy_ops == s->res->policy_ops && policy_ops->get_config)
+		return policy_ops->get_config(s->res, d, closid, s->conf_type, value);
+
+	*value = resctrl_arch_get_config(s->res, d, closid, s->conf_type);
+	return 0;
+}
+
 u32 resctrl_policy_request_count(void)
 {
 	lockdep_assert_held(&rdtgroup_mutex);
diff --git a/include/linux/resctrl.h b/include/linux/resctrl.h
index 6b2a69a08..7bbdb9a0f 100644
--- a/include/linux/resctrl.h
+++ b/include/linux/resctrl.h
@@ -353,6 +353,7 @@ struct resctrl_policy_update {
  * omitted controls using the default. It must retain the previous bindings
  * if preparation or programming fails. A backend unable to restore a
  * binding must prevent reuse of the affected hardware state.
+ * An optional get_config() can return errors for effective allocations.
  * retire() runs once the group has no assigned tasks or CPUs. An optional
  * retire() releases backend-only state. An optional disable() handles
  * an unrecoverable retirement failure at teardown.
@@ -369,6 +370,8 @@ struct resctrl_policy_ops {
 	int (*apply)(const struct resctrl_policy_update *updates, unsigned int count);
 	int (*retire)(u32 closid, bool private);
 	void (*disable)(void);
+	int (*get_config)(struct rdt_resource *r, struct rdt_ctrl_domain *d,
+			  u32 closid, enum resctrl_conf_type type, u32 *value);
 };
 
 /*
-- 
2.39.2 (Apple Git-143)


