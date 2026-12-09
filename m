Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 268A4606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 11:32:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DE1URWgc;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k7DISQhx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=vFYOaV17q8wRq9AoP8CbTkOFqnK8TYmoMVZcIBGC1FE=; b=DE1URWgcPIAa4t6UvXjDDndSzq
	/AilAamFWtrk91EK9seDiOI8+chChZMwUd92rUiSzvJqLOXP1mpdzlJz0q4BU9atgYve0TpvSTG4S
	jEC7VGr90o6iWmMgtqWmyKG9ATwohSIiDkaXnK/tTYFyaxEqqK/Xfeeal0ikgk85eGhubSRYUdZ+X
	YfPMyn5vJWS8KMM0ohPPg3yBfuqk1brxfy5vZ4qFThDYmgQXZei8umuZ6P6v485NB+gA8UKykxwv2
	lJIUiultEX0n5ppS3FnQbTqfSX71INXW7SZ+gUoFcddIKv62dADQGuylOli89Z2dXroUYQL0lZxE7
	x77xk37g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbFuF-0000000Br9v-0gjc;
	Wed, 09 Dec 2026 11:32:19 +0000
Received: from mail-pg1-x533.google.com ([2607:f8b0:4864:20::533])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbFuC-0000000Br7q-3M25
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 11:32:18 +0000
Received: by mail-pg1-x533.google.com with SMTP id 41be03b00d2f7-ce14e1622d4so244535a12.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 03:32:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796815934; x=1797420734; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=vFYOaV17q8wRq9AoP8CbTkOFqnK8TYmoMVZcIBGC1FE=;
        b=k7DISQhx9Wu8ybBfpeBhUuWSWLzoS+/HMHvwYITPiwHeJnPEEsq8WnLuu7L9jlV6iM
         oUEd6vSeJmhMXP1sdaJ8vPxrCQd21vAAn6OAF3QcnIDRRDzUp5WyjUrPIg5IP+8RBrpW
         CYmdOmHSoCzQ+oO77RI2/35xxWZEmZBO2QcCQ1pEJUXJxSgZYvUcUR0i93WSNkOZd3fr
         5rxNQk9SUV1OU6ky/FMqFGIFZXQGQ8CgNqVcKAf7ovEv69hMjs4DJUkBdNHum1ke1pdB
         xWMbS1DKCG6n3ckCunIz+RRxTbzS3pHObyytZLIv3fGVuMuVvFVCklJJnVzy4jjMYQAh
         JiUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796815934; x=1797420734;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vFYOaV17q8wRq9AoP8CbTkOFqnK8TYmoMVZcIBGC1FE=;
        b=sQ8ZVUWFUd46LLDlCgZi+BrfXJmstjy9rC7kvEWS+un66sbLzI3mIMl8a2yX6mn6rN
         jVxeykhiL2sZBkD0JLEvY/RuYFBtVI93Boxbz4WCy7jzfhtlPnOB+MnxAPNmF8wyYorK
         7EOd/lDox5bK5JcPFE4+H5/0oYYclOcaDgu+9Jkh8Q7VWkBlMwnlx+ZqEP1QT8+Z5z2U
         xBhuBPUyQ+rNbWZUfQ0UFwnqM+SB3uA5bV+ZwZ5Nw+tYvsI5wgeMFF5cw2EVLs6OKYsV
         jIRxtvQOdHqzuZQIqOYeTMF20i04sobX+EKQef7a1PjByTB2Fagz2tIgngNb4ngJes7E
         QIAA==
X-Forwarded-Encrypted: i=1; AL+hErH2/MlMUQbV8EFyBKMgKyHS/VZml8hMr5vagENXIvZHvbXfH9atgE8cQLPif+r3H3csLakRgs3Xi7nC2vnUD41w@lists.infradead.org
X-Gm-Message-State: AB4q+uE7vC3Xvwfxo5WtyzyXKP3lF4Mn4Dq4kIUb8EBWEY7tXKa3YTc6
	HlSSEVkQQCOh31Gf9AN3rvnGcDO0lfTINuRAupVvxUjzssoOr0VHIlg+
X-Gm-Gg: AZFdTZeX+5yixLRLuk9/bq69j96Bepnl447wm1avAEhKEBvmCEk3nx2h6nRXAS9PVFu
	h/8s3Occf6xAXQLR9FvP/95Uwzsz1WezfTeEUr60TUwrA2hZMFmxNo3AA1AD5lVCpQPAXb3jhrK
	KkEq4mwSsKPvQ99rpw42BkxfnvxjqiTJ3JmerP3IiA0dYiC3rtKnvPp/kPBgWMa+ojPm4j9Gnul
	LC5WdH8svXG3617GLcG/8yFPUvyrI6a+PLfmtcxL5YjdaLc4SbiOY+HAK4+1fVKAF+UnAXjfXTF
	fVEblm3qvr2nWLd44DqPt2oX4TxzUfUErc0era3PXwMIKqDzTFdJgkbcChF6MASoLK9WwExh/h2
	HcWfi7Aut7sLxBsBoLgbn0HF1S32YgpfAtdJ+UaknCDNAou+m7saQEN60aUW3DTEKfuAfmQiMLJ
	eKlayWZduFE7iXBUnt8ZsWSERihca0J03b5gV8g/kOqtXmGKmzM+d5xuGxN4iyh0emVb1z1vBHg
	f3qGYgzle//vAX5i1oIGlVvWl0Hp8cGTwMjLgbRNiVOSUZu0dEl45QJMVQJRf4h90sLvmptPtrs
	bsjY5HDcF5Qu8CWYSpBArK0HVvkg7WDVWb9dkaQh1nFXW7fFLTYaVL0=
X-Received: by 2002:a17:90b:2891:b0:3b3:c3b9:7de6 with SMTP id 98e67ed59e1d1-3b86f6b85b2mr2715392a91.13.1796815934140;
        Wed, 09 Dec 2026 03:32:14 -0800 (PST)
Received: from server225.. ([39.170.101.209])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b884cbcf9asm1837549a91.14.2026.12.09.03.32.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 03:32:13 -0800 (PST)
From: leeonion.muyu@gmail.com
To: Ben Horgan <ben.horgan@arm.com>,
	James Morse <james.morse@arm.com>
Cc: Ping Li <leeonion.muyu@gmail.com>,
	Reinette Chatre <reinette.chatre@intel.com>,
	Fenghua Yu <fenghuay@nvidia.com>,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: arm_mpam: memory-side bandwidth QoS questions
Date: Wed,  9 Dec 2026 19:32:08 +0800
Message-Id: <20261209113209.2440430-1-leeonion.muyu@gmail.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_033216_843428_2F4FEE9B 
X-CRM114-Status: GOOD (  15.16  )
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ping Li <leeonion.muyu@gmail.com>

Hi Ben, Hi James,

Four questions about resctrl's memory bandwidth interfaces and
tooling, from a platform we are bringing up with five DSU clusters
(each with its own L3) and ten DDR-side QoS MSCs (memory-side).
The real DRAM bandwidth is around 600GB/s; each DDR MSC sits on an
interconnect port whose theoretical maximum is 512GB/s, and traffic
spreads roughly evenly across the ten ports.

1. MBA granularity through resctrl

MPAM's MBW_MAX is a 16-bit fraction of the bandwidth at the MSC's
location, but resctrl's MBA schema is a percentage, so the finest
step userspace can express is 1%. On our platform this is coarse in
absolute terms: one schemata step fans out to all ten MSCs and
represents 1% of each port's theoretical maximum, i.e.
512GB/s * 1% * 10 = 51.2GB/s - about a twelfth of the real
bandwidth budget.

We understand the percentage ABI is x86 heritage, and on x86 mba_sc
gives userspace an absolute MB/s target by steering the same
percentage knob underneath - the driver does not enable it for MPAM
today. Is finer granularity, or an absolute bandwidth target, for
memory-side resources something that has been discussed or planned?

2. The MBM overflow worker period

Our monitors are 44-bit. A 31-bit monitor at 10GB/s wraps well
within the 1s period, so the worker is clearly needed there. For
44-bit the wrap interval depends on the traffic rate: about 29
minutes at 10GB/s, but only ~34s at the 512GB/s port maximum, so
the largest safe period has to be derived from the worst case
rather than the expected rate - for our hardware that would be
~10s, a 10x improvement rather than 30 minutes. For 63-bit
counters, 2^63 bytes is about 200 days even at the port maximum,
so the overflow worker cannot serve any purpose. Since the sticky
OFLOW_STATUS bit only reports "at least one overflow since the last
clear", whatever period is chosen has to stay a safe fraction of
the worst-case wrap interval for the counter width.

Is making the overflow worker's period depend on the counter width
something you would consider - a longer period for 44-bit monitors,
and no worker at all for 63-bit ones?

3. User-space tooling

On x86, intel-cmt-cat's pqos provides a friendly interface over
resctrl: monitoring views per core and per process, and allocation
control. On arm64 we are not aware of an equivalent - today we
read the mon_data files with scripts. The kernel's resctrl
selftests have grown some architecture guards but still assume
CLFLUSH and CPUID in places, so they do not run on arm64 as-is
either. Are there plans for user-space tooling for MPAM systems,
whether porting the existing tests and tools or something new?

4. Multiple DSUs and multiple DDR MSCs

We currently run a single-DSU, single-DDR-MSC bring-up
configuration, which works. From reading the code, as far as we
can tell the full topology is not supported today:
topology_matches_l3() requires each of a class's components to
have the same CPU mask as the corresponding L3, and
traffic_matches_l3() requires exactly one L3 for a
MPAM_CLASS_MEMORY ("There is more than one L3"). Neither
mpam_resctrl_pick_mba() nor mpam_resctrl_pick_counters() then
selects the DDR class, so neither the bandwidth limits nor the
monitoring would be exposed. We plan to verify this on hardware.

Is a multi-L3 system with memory-side MSCs within the intended
scope of MPAM's resctrl support?

Our understanding of MPAM and resctrl here is still incomplete - if
there are holes in the above, please point them out.

Thanks,
Ping

