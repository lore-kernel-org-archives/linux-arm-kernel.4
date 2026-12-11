Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96BE6606A325
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 17:48:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2zhI4SAd;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=E/Lt5WNS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=mwaPZNM9YqcgYZbA3uKNQ0xYVuVyLxQm34/PB/bZkxI=; b=2zhI4SAddLNB3j
	mGy/r0P/+32K+tp2NJ/uXX3la8oBjH30ZU+y93Xf0wTJumrBs6KK8bcBcFhshzzWAXOnZ8w7bkEPf
	2h5LNruT58nL742l5k6kS3DpyNkI90/rS4DCnF3X0kRaKsAN86J+k74pvyfJYB0a/9mcNEDiF0ALH
	hjK7F8Y02GSK59Av7knHBoUIAfbudRjO9svoo0yMLg+xJ0C0HL2e1R/Eh0tSUHC4xN9uF+rddi2If
	3qGPOzcaTaFx/5oAWjuEHgpyDxfUAvZwwVyPuFLHtqoQiJR/W2eVt/ahd31CKt70kmkpuc9ZG0dpy
	wQZM/A/ujDPK6ttJMHWA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc4jK-00000001XUC-2V36;
	Fri, 11 Dec 2026 17:48:26 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc4jI-00000001XTk-2RAF
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 17:48:25 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id CD08A1476;
	Fri, 11 Dec 2026 09:48:20 -0800 (PST)
Received: from ewhatever.cambridge.arm.com (ewhatever.cambridge.arm.com [10.2.197.99])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id 3F0C83F7B4;
	Fri, 11 Dec 2026 09:48:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797011303; bh=f/rTo+ze91bKnS5DE/ai6XXZQUP4erIa68mdQ+KeDyA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=E/Lt5WNSqacxs053zEiL4tGsnPOt8n3b38iRJ2YbCEUDde1U9E0DgNgjFmG6A7iRX
	 3JXFtErmrqdlKPJHoFmL0oOuhj3OL2Fd+nPuKXckMBQrGuv0nPtT839+29JpO3qDkf
	 6B3FjKXgkpZgQ9tEZ8U3CbH0xHOJJNk00WR12NPQ=
From: Suzuki K Poulose <suzuki.poulose@arm.com>
To: gregkh@linuxfoundation.org
Cc: coresight@lists.linaro.org,
	linux-arm-kernel@lists.infradead.org,
	james.clark@linaro.org,
	leo.yan@linux.dev,
	mike.leach@arm.com,
	Suzuki K Poulose <suzuki.poulose@arm.com>
Subject: [RESEND] [GIT PULL] coresight: updates for Linux v7.5
Date: Fri, 11 Dec 2026 17:48:14 +0000
Message-ID: <20261211174814.932880-1-suzuki.poulose@arm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211174545.932808-1-suzuki.poulose@arm.com>
References: <20261211174545.932808-1-suzuki.poulose@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_094824_694815_5537CD1E 
X-CRM114-Status: UNSURE (   8.79  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-29.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


Resending with the Git repo fixed, apologies.


Hi Greg

Please find the CoreSight self-hosted tracing subsystem updates for Linux-v7.5.
Almost all of them are fixes (majority of them reported by Sashiko).

Kindly pull

Suzuki



The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/coresight/linux.git tags/coresight-next-v7.5

for you to fetch changes up to c6ce787f576b493595a65dfd80e74955fbb0d118:

  coresight: tpda: add missing MODULE_DEVICE_TABLE() (2026-12-11 17:37:56 +0000)

----------------------------------------------------------------
coresight: Updates for Linux v7.5

CoreSight self-hosted tracing subsystem updates for v7.5 is full of fixes,
most of them reported by Sashiko, better PM runtime resume handling and
others.

Signed-off-by: Suzuki K Poulose <suzuki.poulose@arm.com>

----------------------------------------------------------------
Chao Xu (1):
      coresight: funnel: inport schedule by priority can not take work

James Clark (10):
      coresight: etm3x: Remove redundant NULL check on perf event attr
      coresight: etm-perf: Serialize AUX topology access
      coresight: etm4x: Remove perf symlink if config registration fails
      coresight: etm4x: Fix truncation of nr_ext_inp
      coresight: etm-perf: Fix sink device reference leak in etm_setup_aux()
      coresight: syscfg: Take csdev lock when removing owned features
      coresight: syscfg: Fix deadlock in cscfg_create_device() error path
      coresight: Fix resource leaks on coresight_build_path() errors
      coresight: etm3x: Don't ignore etm_parse_event_config() errors
      coresight: etm3x: Prohibit modifying seq_curr_state while session is enabled

Jie Gan (4):
      coresight: tpda: fix race between refcnt check and register access
      coresight: Fix clock refcount imbalance on platform remove
      coresight: tnoc: Fix clock refcount imbalance on platform remove
      coresight: tnoc: fix trace ID path assignment failure on non-AMBA tnoc

Leo Yan (1):
      coresight: perf: End AUX output when an event is throttled

Qianhui Xu (2):
      coresight: ctcu: add missing MODULE_DEVICE_TABLE()
      coresight: tpda: add missing MODULE_DEVICE_TABLE()

Randy Dunlap (1):
      coresight: coresight.h: add '*' to kernel-doc lines

Yuanfang Zhang (1):
      coresight: handle runtime PM resume failures

 drivers/hwtracing/coresight/coresight-catu.c       |  8 ++++
 drivers/hwtracing/coresight/coresight-core.c       | 39 +++++++++++++----
 drivers/hwtracing/coresight/coresight-cpu-debug.c  | 18 +++++---
 drivers/hwtracing/coresight/coresight-ctcu-core.c  |  9 ++++
 drivers/hwtracing/coresight/coresight-cti-sysfs.c  | 10 ++++-
 drivers/hwtracing/coresight/coresight-etm-perf.c   | 49 ++++++++++------------
 drivers/hwtracing/coresight/coresight-etm3x-core.c |  9 ++--
 .../hwtracing/coresight/coresight-etm3x-sysfs.c    | 10 +++--
 drivers/hwtracing/coresight/coresight-etm4x-core.c | 14 ++++++-
 .../hwtracing/coresight/coresight-etm4x-sysfs.c    |  5 ++-
 drivers/hwtracing/coresight/coresight-etm4x.h      |  2 +-
 drivers/hwtracing/coresight/coresight-funnel.c     | 17 +++++++-
 drivers/hwtracing/coresight/coresight-priv.h       |  1 +
 drivers/hwtracing/coresight/coresight-replicator.c |  8 ++++
 drivers/hwtracing/coresight/coresight-stm.c        | 15 ++++++-
 drivers/hwtracing/coresight/coresight-syscfg.c     |  8 +++-
 drivers/hwtracing/coresight/coresight-sysfs.c      | 15 +++++--
 drivers/hwtracing/coresight/coresight-tmc-core.c   |  8 ++++
 drivers/hwtracing/coresight/coresight-tnoc.c       | 18 +++++---
 drivers/hwtracing/coresight/coresight-tpda.c       | 19 ++++++---
 drivers/hwtracing/coresight/coresight-tpiu.c       |  8 ++++
 include/linux/coresight.h                          |  6 +--
 22 files changed, 218 insertions(+), 78 deletions(-)

