Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04F7F606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 02:33:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YmbLMTzF;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=M3m8zo7o
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=dQAlFM3lxUIhGhp2fWYLmP7HN7Xc2F3DC33/eAcdLnE=; b=YmbLMTzF6CLa6b
	6/8QS+ESM4f63qUZbA1LEC0boiA6i3Nc768KyV63duv+n4nh+YLZZHk3rBCzKA8utu9oidQcKA5LR
	4ZiwGzCZ6gjrJX6yQWB4PlRo3afjD/wVtNXMn1RWwXzIfJsROGv+0cXjBJmsIfueYmOkhIEngTxNN
	1S1JTRQt2UxJsj8fbFLxQM1xTAqxa1XrZDUzMbvq8crjWkNtTloBzjkvg+Uc18XfwhQTCSdE2XlaU
	K+9yEqcJiKH6tUZFHWmM49w8hXphVGgKud1SjRVc07jjqnYVir56+hAfMxUyrBtK5a9pM6aezty1t
	R5YX6cWdPj9qXSvZDcig==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXrCN-00000002zq1-1TEr;
	Mon, 30 Nov 2026 02:32:59 +0000
Received: from mail-pj1-x102f.google.com ([2607:f8b0:4864:20::102f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXrBR-00000002ytQ-1cAK
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 02:32:03 +0000
Received: by mail-pj1-x102f.google.com with SMTP id 98e67ed59e1d1-3b405d8f1cfso4753341a91.3
        for <linux-arm-kernel@lists.infradead.org>; Sun, 29 Nov 2026 18:32:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796005920; x=1796610720; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dQAlFM3lxUIhGhp2fWYLmP7HN7Xc2F3DC33/eAcdLnE=;
        b=M3m8zo7oUmE19UMhjKRRKb5BEGW0EdJKDxTiSntnpWHRKsANAYnkvc5mULEFFyQLMX
         RK0PLSarseXCNBFNmmyrttNm52ernNOB4d+th1VJuKg64TH/krCX/ejcjwbHCgi6wLgs
         qx5TTXNQLzoBfu07o3MfCEh7KfuZNxVmv7MASg75eSZxgKfuAahD5ljQHBNH3YcC3Uls
         dLZhbjifnOoV/iZBf+9eBTLE1ka1VGgVRlWbw2eBpZe+CUL9nEVosEzTtGf8Qb7eH4Y2
         GW/7KbKk8ZBVxiB7PNQ0n4yZ17yzDXQVJbd6XAGRAIg7PBqS/HGBYENFXTUxan3XGYxx
         F5Zg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796005920; x=1796610720;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dQAlFM3lxUIhGhp2fWYLmP7HN7Xc2F3DC33/eAcdLnE=;
        b=RnMep5qdgxZDGRhG+fVEvTLmweoSlXO8FfgdBCs/UIaWqSfz3+sv3uP/Fu6hAEwy6s
         /cbmQVKCadXCOvOF6cGB/q2zzz4Rea8RLeGDxiRd2NV2ZDoY1SyxSjXZbW5KNqD/qmxG
         F+z9PJN/dz69i3IGZUjep1ajiiQDRjN5BS0AuzqnuP/KTrQRUJKhEiK8Sf+7vMULqYl6
         H7SU/2HduY19Hb4zm/tqlfnyvglP3mBKhY/8EsaVdOIq69wTI9p4uflKFXOVkt3nwvjR
         qsMrAwbZSt9ajh0DtsExwB7deg7961ii950jAI9aU6hfmbmHNGL3mOyUOaTAQyr2yEQM
         L3Pg==
X-Forwarded-Encrypted: i=1; AL+hErHyvuvwoMk+Z+MF/PBP3DEWsYs0fjh9O5xWM63nXpqyLVn80czSeFtTNpqsy97DJmxwf5/ebl7T6eRkAOZgPmwA@lists.infradead.org
X-Gm-Message-State: APuU4Z+17WK82cmDBDK2knokKc5GA4N645G3sDFPTg9rXBTTfZhCCOaP
	S5alQagy2tQnpt1z6hnDakwl+CAMUG0qabdnVX78Bq9J2/jSC2MY8h390RR2J0yb4Eg=
X-Gm-Gg: AZFdTZco9xhsbqIj1M1JBKcO+4c7vdDTOHekh5QGJ3No5I9tRM1H1xf3u8iUs0EG9vI
	0u+m703T/ulODBU06v/qeH9FRMYSPqFCHXwVkfQY1JFGV3vXNCr3IS7zrJJoZr7jvKgvGprQFvL
	PXXq1BBD9T0TunWXvYNebEeH8+w7+dOIFgOyI74srilSDw03+sHRmQ60USHDKhRs/Q/Y61BbipO
	cT8PNkkEFWye0ji4pp5xQpFAt9eCzAYr4Jc5CHCnGqesRW3B6DICMifBgAvG8hBJaGjWmm5HR8d
	NdPMjF0ubl7i4opkfhCk9qg3uK3oIJ+Nc0sR91Jnep7g/OhfhyTimclBW5JvBPctT0p+8fFvVTD
	zOaqalrdSmmj0rxXDoWhQYXY36RqlpaYZTGKpo7L2HluIW3FG5T/gl9Ib6MTfqg+mW74mNTzYNP
	SQ+PByi6PhqNx6+hGh9gtYW/bcxpYqyCsXQYuivwcgxIl6nrhciJ5uh3IMopYw5Wrq0t5c9Grsz
	84CDjUiFtmBF4spvUyRHdApHUD/LpCK2Ec+1NLwGJIW/by1B9wdbiBDzmuK71jM3hWdnPHipvNo
	gkgppCwWttxTJEmdz7rzAImmqbSykFtOAKMRlhWA+cbQvf1QH75LZvHY1MetoighrCrLeQ==
X-Received: by 2002:a17:90b:5289:b0:3b3:8094:321d with SMTP id 98e67ed59e1d1-3b41c9080bamr31687756a91.32.1796005920236;
        Sun, 29 Nov 2026 18:32:00 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.228])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b495035339sm37055744a91.0.2026.11.29.18.31.52
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 29 Nov 2026 18:31:59 -0800 (PST)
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
Subject: [RFC PATCH 13/13] docs/resctrl: Document logical control IDs and hardware entries
Date: Mon, 30 Nov 2026 10:29:29 +0800
Message-Id: <20261130022929.71748-14-cuiyunhui@bytedance.com>
X-Mailer: git-send-email 2.39.2 (Apple Git-143)
In-Reply-To: <20261130022929.71748-1-cuiyunhui@bytedance.com>
References: <20261130022929.71748-1-cuiyunhui@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_183201_482337_8CDF77EA 
X-CRM114-Status: GOOD (  13.77  )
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

Document how logical control IDs map to controller-local hardware entries.

Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 Documentation/filesystems/resctrl.rst | 88 +++++++++++++++++++++++++++
 1 file changed, 88 insertions(+)

diff --git a/Documentation/filesystems/resctrl.rst b/Documentation/filesystems/resctrl.rst
index 2750f2eabf70e..64c207d17e214 100644
--- a/Documentation/filesystems/resctrl.rst
+++ b/Documentation/filesystems/resctrl.rst
@@ -541,6 +541,94 @@ conveyed in the error returns from file operations. E.g.
 	# cat info/last_cmd_status
 	mask f7 has non-consecutive 1-bits
 
+Logical control IDs and hardware entries
+========================================
+
+With direct indexing, a control group's CLOSID also selects its hardware
+allocation entry. The smallest controller table therefore limits the number
+of groups, even when most groups only need a private policy on another
+resource.
+
+Controllers with request-ID mapping can accept more identifiers than they
+have hardware entries. Separating the logical control ID from these entries
+allows one group to have a private policy in one mapping table while sharing
+the root policy in another. Each independent mapping table allocates its
+entries separately::
+
+                         generic resctrl
+                        logical control ID
+                                |
+             +------------------+------------------+
+             |                  |                  |
+            x86             arm64 MPAM       RISC-V CBQRI
+        direct index        MSC mapping     mapping (proposed)
+             |                  |                  |
+       hardware entry     internal PARTID    controller entry
+
+Direct-index controllers retain their existing behavior. For MPAM, all RIS
+in an MSC share one PARTID mapping table. A component uses narrowing only if
+every MSC serving it supports PARTID narrowing. Components that
+share an MSC cannot mix narrowing and direct indexing; if one requires direct
+indexing, all components connected to that MSC retain direct indexing and its
+safe limits. The proposed CBQRI mapping extension can use the same model, but
+its RISC-V backend is outside this patchset.
+
+The logical ID range remains bounded by the identifiers that all requesters
+and controllers can accept. ``num_closids`` does not guarantee enough
+hardware entries for every group to have a private policy in every mapping
+table.
+
+Group policy lifetime
+---------------------
+
+Creating a group assigns a logical control ID but does not allocate private
+entries in mapped controllers. Until a policy using a mapping table is
+written, the group's requests use that table's root entry and follow the root
+policy.
+
+The first policy written for a mapped controller allocates a private entry in
+its mapping table, even if the policy equals the root policy. resctrl
+initializes the entry for every controller sharing that table, then maps the
+logical control ID to it. The configured controller receives the group's
+policy; the others are initialized from their corresponding root policies.
+Controllers backed by other mapping tables continue using their root entries.
+
+For example, if controllers A and B use independent mapping tables, ``g1`` may
+configure only A while ``g2`` configures only B. A maps ``g1`` to a private
+entry and ``g2`` to its root entry; B maps ``g2`` to a private entry and
+``g1`` to its root entry. A therefore needs entries only for the root group
+and ``g1``, while B needs entries only for the root group and ``g2``.
+
+This arrangement requires hardware support for controller-local request-ID
+mapping. Without it, a request ID directly selects the same-numbered entry in
+A and B, so ``g1`` cannot select its private entry in A and B's root entry,
+nor can ``g2`` make the opposite selection. Both groups then require private
+entries in both controllers.
+
+Direct-index controllers retain their existing group initialization; later
+root updates do not change those groups' policies. A mapped controller that
+shares a newly allocated entry with a configured controller also stops
+following later root updates because both use the same mapping table.
+
+If an entry is unavailable, the write returns ``ENOSPC``. The group keeps its
+logical ID, and the write can be retried after another group releases an
+entry. Exhausting logical IDs instead causes group creation to fail.
+
+Mappings are published only after their entries have been configured. Tasks
+and CPUs return to the default group before entries are retired and logical
+IDs become reusable. A failed removal retains the group and ID for retry;
+entries whose state cannot be recovered must remain unavailable.
+
+CDP uses separate request PARTIDs and default entries for data and code. An
+explicitly configured data or code policy consumes its own entry on a mapped
+controller. Monitoring ID limits are unchanged; RMID exhaustion can also
+prevent group creation.
+
+Updates across controllers are not globally atomic. In-place updates to
+existing entries do not guarantee rollback of all controls on a hardware
+failure.
+
+
 Resource alloc and monitor groups
 =================================
 
-- 
2.39.2 (Apple Git-143)


