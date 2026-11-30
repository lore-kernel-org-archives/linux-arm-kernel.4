Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18195606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 02:30:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=c+OMPp7v;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=euM0tAwN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=V9GrOW7kJV+OAg0VTh2DpPLTpIxB8hzSYc+j+7iTvNM=; b=c+OMPp7veSQO7UZO4TAsCddf2K
	Zwz+148cwusT2U6BsL2/O5hFPLx2TKKc9pLbW0fLNkq15H6SHl0p2Ag+PyWISA/TfUOkYak8tjrh6
	DerykkhjnOgh+g6YKr5TdKT0l7ifaN4r3JhbjkqjsopwBy9M6WdWt4Sro4EaISgN64hAAuFYQBvG7
	+GCbKLFJtgXk2wMAvHEgNiQJx9yXxvu/2v6MktUiyOh6lNrFj0cXS83p2qKXjU+X+OZHnPMrR2yGa
	Bt+wMXhNrVUFOFMF0ofeH3NsEsb/S2CmiEEnVEj8rLzAy48TlhZ0Wr2A0MeJtfLNaa9Pcj0l5GcVg
	PQ4nwPHw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXr9i-00000002xGN-1Qdv;
	Mon, 30 Nov 2026 02:30:14 +0000
Received: from mail-pg1-x535.google.com ([2607:f8b0:4864:20::535])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXr9d-00000002xEv-0rQt
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 02:30:12 +0000
Received: by mail-pg1-x535.google.com with SMTP id 41be03b00d2f7-cde5a7d7849so4249202a12.0
        for <linux-arm-kernel@lists.infradead.org>; Sun, 29 Nov 2026 18:30:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796005804; x=1796610604; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=V9GrOW7kJV+OAg0VTh2DpPLTpIxB8hzSYc+j+7iTvNM=;
        b=euM0tAwNMcJow5hISLUNKjZuQCh9oF0rJC/twJx0tNu6VEKFGn0AXjk14Au89Ds7Gp
         s5Glw5ksllIG6cEvsCh2gIGesBliAt8BLhdFkelHBsNix0akWMa5wpQ9ybiuu0RCjFAZ
         /akY7K54Kb5ZoDl/BqWpbXbDMvQxge8bG6PVbSl+jnfYEan2Oa24SVogR2/+Nk6TqNRC
         TbJJiDCX+2a8lXmhapMxOitA+PD33B1vGi5ianwXpkzRFnxuS6GAO4a0zEWBue7oJD/e
         X1m3sGjApn6qJX3uAoAWu2lQE2FSLuyzBj/6oEQafWKrDBUbkDuWSScJmAjvmyD7NhEt
         GvPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796005804; x=1796610604;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=V9GrOW7kJV+OAg0VTh2DpPLTpIxB8hzSYc+j+7iTvNM=;
        b=UpZWLPllmmucf/YikXfUzil6Vbbz2onvebgWpH+oIqO5fjGgWg9XY1iSmhmDykkf49
         cnH3NoFqthj0uMulGNH1FoZPe7/7Z+5T/psdClA5J5/B7SCc3GPQUcsAa7ZvYZ+mJ6C3
         I/AQcpJJA115rQVH67ILKsZ3nKqPmZYXuKyRaJWXCHq6fHA/NiP+2DmwKtsnPN515klb
         jLRKfnjJgFFE3Nkyfjw1u860ivbb7QDEndvciAvaQ2R/f638War1lbawsG8vMy2rDJ21
         d0eoxr6r+FkkMU7ib1N8+dSSRGtZuDesb1uhEfaJu6p4h4GbxtUIhAeqMj9zzxAAnVEO
         ifCw==
X-Forwarded-Encrypted: i=1; AL+hErHrepzivIiuIGHm7rC5PRddWxZvHKOj4vsd9P+l6dDx9O9kVtWgh0RDrUiiOfMjz1tnHI8rHonML2fO4I22nGn3@lists.infradead.org
X-Gm-Message-State: APuU4Z/HcfDYOLmTn+grHrzbbSU3s99OvPO9BbA6XOLbZ9fO/IJwv3GT
	/y6H00qZ9DGP3n8F9C6dWV0PUn8lkGR7AxBADGnweauUZG0iVUkbxfaY62/2mtfvwJE=
X-Gm-Gg: AZFdTZcTqlJvAWKm/TOXoD8CZW8LCcJJnf7xCFLCCy2e9ZFzZT5JIouStgEJYM5XQFF
	ob0iELD+LpKP9d5FzAx/fCZR3EairYjejmgaZnnEs12hUR4fk4ELLryJ8CsbQzvuind/89V3cNZ
	pKzLBRptqo6BO57iPyJJmc6tQ1Cl/CgsSeWSGeHuXeLagsF78lejoEpCnN8NyEbhh2QgulSpgsc
	q3XFKggsdixMhOkSvVt+NKK+bncMS4ZcOFFfSMC3n6KT5vmMZTOnu2kR34IFr6M7IbHRWyMdUF+
	BXNcRN/4CJJSoqX5NDaWZarDANomGQtGzU2meI72i4PW7iYpE924wRfCgYqDeB6co4h0O87cxNJ
	0CxRQ7O3dwTQyt3DIoa2ZvfO8zBEcAKsT51B/BEaYJfemi6VciwDcyAH8ovsEQNmtyRBDv7K1gx
	714kdGBdzjbwFjEbGkTyEanaOOOkGEze6tD0qBs1f4B3KCMmdU+1oscarPqPy85EDktbb2vvE5r
	OEez/BCjru3b4w/sHJpFPJ2rbHgl9qI+0lh8nzasGXM5uCKBq289lxOTeB3f7pGoSD5bpSTYrXh
	x3ACq8YME7MBCKCbN7m1zF2Yn0LfnpHfZLftrutob8hqmqw+5zGPVVinOBurntuB68GL
X-Received: by 2002:a17:90b:5289:b0:3b3:8094:321d with SMTP id 98e67ed59e1d1-3b41c9080bamr31681804a91.32.1796005804265;
        Sun, 29 Nov 2026 18:30:04 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.228])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b495035339sm37055744a91.0.2026.11.29.18.29.55
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 29 Nov 2026 18:30:03 -0800 (PST)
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
Subject: [RFC PATCH 00/13] resctrl: Introduce a framework for logical control IDs
Date: Mon, 30 Nov 2026 10:29:16 +0800
Message-Id: <20261130022929.71748-1-cuiyunhui@bytedance.com>
X-Mailer: git-send-email 2.39.2 (Apple Git-143)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_183009_466421_DFF7BFF2 
X-CRM114-Status: GOOD (  14.55  )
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Some resource controllers can accept a wider request-ID namespace than
the number of configuration entries they provide. Arm MPAM PARTID
narrowing is one example: requests carry a PARTID, while an MSC maps it
to a smaller internal PARTID table. A future RISC-V CBQRI backend is
expected to need a similar mapping from request RCIDs to controller-local
entries. Resctrl currently uses one ID both to identify a control group
and to select its hardware entry, so the smallest table limits the number
of groups exposed to user space.

The framework uses a logical control ID in generic resctrl while each
architecture selects a hardware entry according to its own model:

                         generic resctrl
                        logical control ID
                                |
             +------------------+------------------+
             |                  |                  |
            x86             arm64 MPAM       RISC-V CBQRI
        direct index        MSC mapping     mapping (proposed)
             |                  |                  |
       hardware entry     internal PARTID    controller entry

Without controller-local request-ID mapping, the same request ID directly
indexes every controller. If g1 configures only A and g2 only B, g1
cannot select its private entry in A and B's root entry while g2 makes
the opposite selection. Each group therefore consumes an entry in both
controllers. Controller-local mapping makes these selections independent,
so A needs entries only for the root group and g1 while B needs only the
root group and g2.

This series gives control groups logical IDs. A new group initially
selects the root policy and consumes no private entry on a narrowing
controller. Its first explicit policy write allocates and programs an
entry only on the affected controllers, then publishes the
request-to-internal ID mapping. Controllers that have not been configured
continue to follow the root policy. A same-value write still creates a
private policy, so a later root update does not change it.

Entry reservation is completed before a multi-controller policy update
and mapping changes are published only after the entries are programmed.
Group removal maps requests back to the root entry before an internal
entry or logical ID can be reused. CDP keeps separate data and code root
entries so the default policies remain distinct.

Identity-mapped architectures retain their current behavior, and I/O
allocation continues to address a hardware entry directly. The generic
framework supports both direct-index and mapped controllers. The RISC-V
backend itself is outside this series.

Base: next-20261127

Yunhui Cui (13):
  resctrl: Introduce interfaces for logical control IDs
  resctrl: Add prepare, commit and abort hooks for control updates
  resctrl: Add a release hook before logical control ID reuse
  arm_mpam: Record PARTID narrowing capacity per MSC
  arm_mpam: Select PARTID narrowing per component
  arm_mpam: Add an internal PARTID allocator
  arm_mpam: Add request-to-internal PARTID mapping
  arm_mpam: Apply PARTID narrowing to resctrl control groups
  arm_mpam: Separate request and internal PARTID limits
  arm_mpam: Map CDP data and code defaults separately
  arm_mpam: Add kunit tests for PARTID narrowing
  selftests/resctrl: Add a test for control ID allocation and reuse
  docs/resctrl: Document logical control IDs and hardware entries

 Documentation/filesystems/resctrl.rst         |  88 ++
 arch/x86/kernel/cpu/resctrl/ctrlmondata.c     |  38 +-
 drivers/resctrl/mpam_devices.c                | 857 +++++++++++++++++-
 drivers/resctrl/mpam_internal.h               |  25 +-
 drivers/resctrl/mpam_resctrl.c                | 288 +++++-
 drivers/resctrl/test_mpam_devices.c           | 619 ++++++++++++-
 drivers/resctrl/test_mpam_resctrl.c           | 172 ++++
 fs/resctrl/ctrlmondata.c                      |  28 +-
 fs/resctrl/rdtgroup.c                         |  18 +-
 include/linux/resctrl.h                       |  17 +-
 .../testing/selftests/resctrl/ctrl_id_test.c  | 380 ++++++++
 tools/testing/selftests/resctrl/resctrl.h     |   1 +
 .../testing/selftests/resctrl/resctrl_tests.c |   1 +
 13 files changed, 2470 insertions(+), 62 deletions(-)
 create mode 100644 tools/testing/selftests/resctrl/ctrl_id_test.c

-- 
2.39.2 (Apple Git-143)


