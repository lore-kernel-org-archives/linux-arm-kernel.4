Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46D6A606A685
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 03:40:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nH07ZP8d;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=VLMWbcW8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=u2/qTk97+5LNIPUKP694nuQ3ASYxn5LSeEV6HtFTi7g=; b=nH07ZP8dV2rU60LgFcKZTUvfSB
	SaMOKitJqwpglIVA66Tzwn7sVc5g6L6gOlpAWzccRc4wxVBj+CLO2CpsRUur2sW6MAQ9DhkBPTn9g
	MDuhP/QFF0JJA5Ii0cMmUTVpvA8mPAKvnl6Rwtz/+FtUN1GrQP17LxQ0METJTz1j5dOOJ8UaEJ61E
	sG2iWL4xKLdjIorCuNMxXW+WnHKXLAw8ytpsHlAzxFet5Zn+gmP6aaYhaoNY2xetJ03PJqwKS6BzN
	wYvczbyvy2EUAkOTHXHpklZMIsU2A5is0K92aH/+tRWqK1f9MMWo0Q1S9J8xOS4hMGXB1MPIUIR4i
	s/ht7q+g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgDDF-0000000CBN4-2beN;
	Wed, 23 Dec 2026 03:40:25 +0000
Received: from mail-pf1-x42f.google.com ([2607:f8b0:4864:20::42f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgDCU-0000000CAGY-2ys8
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 03:39:41 +0000
Received: by mail-pf1-x42f.google.com with SMTP id d2e1a72fcca58-8c4cc85a315so885784b3a.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 19:39:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1797997178; x=1798601978; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=u2/qTk97+5LNIPUKP694nuQ3ASYxn5LSeEV6HtFTi7g=;
        b=VLMWbcW82KY7WDhNkPsqif/2y8A8/ED8IFtLqPeQ9ndsqRdNU/JUTYpeHXGas4vG9u
         Zy6ZP0tUE8If9VJ5Fzl5wMBCOa5r1hW6BWPQwT88t6Qb2xic4elv1xBfyB4NHSwWWP0q
         W3cnSOyxxvrlRIe6inRHshZbbjAS46xR9Znuq7LsAr+szu12+btM66sXxJ1Jl7sI9W17
         ww7kHBHG7cg6zn3hK7BhK/DyesnUgpLUWaSOKZiL6RKE5oCsdY8L6M4rBww8cDVPT0UZ
         xDLuxA/AKdEpIY8llO5dPzzCWpiE94cd5d3pTzqeX9XSvb3OSP53jmpqT7cFDkwyHLfc
         tU5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797997178; x=1798601978;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=u2/qTk97+5LNIPUKP694nuQ3ASYxn5LSeEV6HtFTi7g=;
        b=qnsPaU1Xvu0B4ktSrR09/NuKcCt5TXRFRIZ59LjmVNdmudMdip4gj8ajmhMjxB+BXT
         1VDy05DJa/5SoCGUKDCNzhmSrJOSfAy08tyawOVH2dre3SC419WEAnRmcdu7ib2U8cf0
         yEimgJYP+cfFDZdzf6SmiWask7QLUxoY2B6nyCFsp/IxL+WhzLdR0kDUQKTbsK+UIgT9
         cusLxycd49+BFZBGmFoeM5hK87+UBsjKNCZx844iLgBiPrqSsMgZ+cgvnmAP16yNvRMZ
         vFRNtryjPEUIqIjMF94F5Zsi8im5smeFr5WvFCZNzHEHbStMp4Yc6PL1/HKcJXypsmq0
         X5Kw==
X-Forwarded-Encrypted: i=1; AL+hErHHuYEsgFsij9tmjT2T7oqUJ0FtwdWf+vMFB96bXnKI6xW+JKoiaudmAg7Da+PcZXm7Pjrpjk6ovhFTtaPU2UMH@lists.infradead.org
X-Gm-Message-State: AB4q+uE42/dX8h504wFSmGJ+eSzb8HMV6HVj6wdLxH6nn+mg3HUq+7lk
	l/E+73VXFUzD8qsw87ySNZS0r7qpY1DCGA5Rp1kvejC9KN1akKqZ/GfX3VtjjGFdo8c=
X-Gm-Gg: AZFdTZdmMrr7x6gtMnCMmI+RRLTfyyRnQILo8mu9W/WmWjG/a7eARUotC60ECBzaBok
	jT1ZChNB6DP1gM2V8pNJPZpHONpgoy1sYcgKV1S2iLDCd0M+W97n4yaPjqleOh49BjqRjE6PD+L
	Mn1egeUZ1oy8e+xVGMIgEBVxnKncqIjV2vuQCtrc1CC5NWSGT0URvVmjc1/+YE4inEfoi1/6kuQ
	cesAfmWllTdKif4Zq4neFLwfYnMaq05Li04dqojf34u9wOuUR9mvO/mtASPRVZrWXFvoM6TV5bv
	KJkTZJgr61dmfcet5xEoB6TrYrLPm+6lkVjXoKr6mYBIUCZ6QExMkuydpXziP8tOLjtU5xRGsYU
	EBoD37ljfYepK07Qa3JbtKIdCULds7+RYlleVerGbSJpFeRKVBploABEpGlCtAk4CF/e6g+yq7t
	VBhbGUKJVTQKjxC/ZaBY72bdHoZlysIL/DekdWgvUYx54hwHUX/35WKEGxYblsQXlk45yl36Tzj
	H48YINJToJsTzRjaBa6wlDdCQ2JQSE5EVkaPPsRiH+3s+nCE1zB9Yi5fKJ8ey1cYV2OiZ8BFgmh
	o2WtzDTiQ4uFmiI7L2P11HvRjGbSKNUZupwWdH0ZblaxCDE+fmByDZwjNCIRff/WRciRWqoQoP+
	37E1QHcdb0rLczyQxxJQLNzjgxSRQ7VB/LQ==
X-Received: by 2002:a05:6a00:2190:b0:89e:37b0:d1bc with SMTP id d2e1a72fcca58-8f274e02541mr3651300b3a.28.1797997177668;
        Tue, 22 Dec 2026 19:39:37 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.241])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246097e7bsm9603991b3a.4.2026.12.22.19.39.29
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 22 Dec 2026 19:39:37 -0800 (PST)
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
Subject: [RFC PATCH v2 00/25] resctrl: Introduce named allocation policies
Date: Wed, 23 Dec 2026 11:38:55 +0800
Message-Id: <20261223033920.69380-1-cuiyunhui@bytedance.com>
X-Mailer: git-send-email 2.39.2 (Apple Git-143)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_193939_582780_80B087FA 
X-CRM114-Status: GOOD (  17.01  )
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
X-Spam-Status: No, score=-15.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series lets resctrl control groups select named allocation policies.
Multiple groups can use the same resource settings while retaining
independent task and CPU assignments and monitoring.

Motivation
----------

Resctrl normally uses the same ID to identify a control group and index
its hardware allocation settings. Consider an MPAM controller that
accepts 256 request PARTIDs and has 32 internal entries. Giving each
group its own entry limits the number of groups to 32, even when several
groups need identical settings. PARTID narrowing lets those groups
retain distinct request IDs and share an internal entry.

From RFC v1 to v2
-----------------

RFC v1 separated group IDs from hardware entries. A group could use a
private entry on a controller it configured and the default entry on
another controller. Each explicit allocation still used a private
entry on the affected controller. [1]

Ben Horgan pointed out that allocating an entry on a write to the
existing schemata file could make that write fail when entries ran out.
He proposed exposing the settings separately and letting users choose
which groups share them. V2 introduces an opt-in interface for that
choice. [2]

[1] https://lore.kernel.org/all/20261130022929.71748-1-cuiyunhui@bytedance.com/
[2] https://lore.kernel.org/all/e07e9a89-318a-4d16-9d73-6f2e29c37e54@arm.com/

Named allocation policies
-------------------------

The -o policy mount option exposes named policies under policies/ and
groups that select them under policy_groups/. A policy uses the
existing schemata format. A group can select several policies, with each
resource and domain pair specified by at most one selected policy.

    /sys/fs/resctrl (-o policy)
    |
    +-- policies/
    |   +-- cache/schemata           L3:1=f;2=f
    |   `-- bandwidth/schemata       MB:0=60
    |
    +-- policy_groups/
    |   +-- g1/policy                cache bandwidth
    |   `-- g2/policy                cache
    |
    `-- ordinary/schemata            per-group settings

Editing cache updates both groups. Editing bandwidth updates only g1.
Omitted settings use the defaults. A group can clear its selection by
writing "default" to its policy file.

Ordinary groups continue to configure their own allocations through
schemata. Selecting policies or editing a policy in use can return
ENOSPC if the operation requires a free hardware entry.

Architecture support
--------------------

On hardware with direct indexing, each group gets its effective
settings at its own CLOSID.

On Arm MPAM, an MSC shares its request-to-internal PARTID mapping table
across its narrowing RISs. A resource component can span multiple
MSCs, which must use the same internal index for that component. The
driver groups the linked components and MSCs into a policy scope.
Each scope selects its internal index independently.

The diagram follows g1's request PARTID across the two L3 domains in
the example. MSC A and MSC B use entry 7 in scope A. MSC C uses entry 5
in scope B.

                       g1 (request PARTID 32)
                                    |
                   +----------------+----------------+
                   v                                 v
    + - - - - - - - - - - - - - - +   + - - - - - - - - - - - - - - +
    : Scope A (L3 domain 1)       :   : Scope B (L3 domain 2)       :
    : MSC A   32 -> 7             :   : MSC C   32 -> 5             :
    :   +-- RIS 0                 :   :   `-- RIS 0                 :
    :   `-- RIS 1                 :   :                             :
    : MSC B   32 -> 7             :   :                             :
    :   `-- RIS 0                 :   :                             :
    + - - - - - - - - - - - - - - +   + - - - - - - - - - - - - - - +

Where g1 and g2 have identical effective settings within a scope,
their request PARTIDs can select the same entry. Editing their shared
cache policy can update both groups' mappings. The driver prepares
the entries and saves the affected mappings before changing them.
It verifies the writes before publishing the new bindings and attempts
to restore the previous mappings if a write fails.

RISC-V CBQRI controllers with RCID mapping could use the same resctrl
interface in a follow-up.

Reviews and feedback are welcome.

Yunhui Cui (25):
  resctrl: Prepare CLOSID selection for policy groups
  resctrl: Introduce named allocation policies
  resctrl: Extend the CLOSID range for policy groups
  resctrl: Allow groups to select multiple named policies
  resctrl: Support named policies on direct-indexed hardware
  resctrl: Enable named policies with -o policy
  resctrl: Report errors when group allocation reads fail
  arm_mpam: Record MSC request PARTID limits and RIS entry counts
  arm_mpam: Build policy scopes for shared PARTID mapping tables
  arm_mpam: Use the smallest internal PARTID count in each scope
  arm_mpam: Set the request PARTID limit for policy groups
  arm_mpam: Add a per-scope allocator for policy entries
  arm_mpam: Bind a request PARTID to a policy entry
  arm_mpam: Write policy settings to internal PARTID entries
  arm_mpam: Unbind a request PARTID from a policy entry
  arm_mpam: Reset and restore policy state on MSC hotplug
  arm_mpam: Map one request PARTID across multiple policy scopes
  arm_mpam: Read and write allocation settings using the mapped PARTID
  arm_mpam: Reuse entries with matching policy settings
  arm_mpam: Map multiple request PARTIDs in one update
  arm_mpam: Wire up named resctrl allocation policies
  Documentation: resctrl: Document named allocation policies
  selftests: resctrl: Add a test for combining named policies
  resctrl: Add KUnit tests for named policies
  arm_mpam: Add KUnit tests for policy entries and PARTID mappings

 Documentation/filesystems/resctrl.rst         |   58 +
 drivers/resctrl/mpam_devices.c                | 1422 +++++++++++++++--
 drivers/resctrl/mpam_internal.h               |   65 +
 drivers/resctrl/mpam_resctrl.c                |  478 +++++-
 drivers/resctrl/test_mpam_devices.c           |  898 +++++++++++
 fs/resctrl/.kunitconfig                       |    7 +
 fs/resctrl/Kconfig                            |   12 +
 fs/resctrl/Makefile                           |    2 +-
 fs/resctrl/ctrlmondata.c                      |   45 +-
 fs/resctrl/internal.h                         |   32 +-
 fs/resctrl/monitor.c                          |   28 +-
 fs/resctrl/policy.c                           |  976 +++++++++++
 fs/resctrl/policy_test.c                      |  865 ++++++++++
 fs/resctrl/rdtgroup.c                         |  172 +-
 include/linux/resctrl.h                       |   42 +
 tools/testing/selftests/resctrl/policy_test.c |  301 ++++
 tools/testing/selftests/resctrl/resctrl.h     |    6 +-
 .../testing/selftests/resctrl/resctrl_tests.c |   16 +-
 tools/testing/selftests/resctrl/resctrlfs.c   |   49 +-
 19 files changed, 5171 insertions(+), 303 deletions(-)
 create mode 100644 fs/resctrl/.kunitconfig
 create mode 100644 fs/resctrl/policy.c
 create mode 100644 fs/resctrl/policy_test.c
 create mode 100644 tools/testing/selftests/resctrl/policy_test.c

base-commit: 1c7085b7b1c1af7a491a7c8275f02acb853e4045
-- 
2.39.2 (Apple Git-143)


