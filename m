Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41C43606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 22:26:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=n9SrFSIa;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qfur8Epi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=XdmDua7tLw1OWGcRvZplwRUsMlDGzNM6qlWnfbJRAaA=; b=n9SrFSIaH8OCLerhgHNldWSiKQ
	flOV2NUVlKk3h71N3uC6TUmymrgUN4aFhHWJbbJBC/vVnJoAyU28bSr+VMSQLQUeHposHw18j2SAT
	I6Ur0wpVT8oAg1VG0onpd/gv9XIlOqaqm/TexGapvGCxkey+OOC7mO1MKSRxmTXjhJ19EptZsjj9p
	4LEFkyLN4Ob8NT3TAQrwQNtHz8SG3meoAwtXJHUQpLHtF8YMvYscZOlTgAotYDv8cewrOkTXj/pGC
	YdHPeHf3i8lEo+ojeXO6gSJ9ri0qOaucotcjVKhvAeVd8L/mc2Y/xLIECyJDKGWw3iQaS3S28mzCU
	8CozE28Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdEUV-000000092cH-1Ocd;
	Mon, 14 Dec 2026 22:25:55 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdEUU-000000092c9-0aQk
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 22:25:54 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 87BFD44257;
	Mon, 14 Dec 2026 22:25:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B22401F00936;
	Mon, 14 Dec 2026 22:25:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797287153;
	bh=XdmDua7tLw1OWGcRvZplwRUsMlDGzNM6qlWnfbJRAaA=;
	h=From:To:Cc:Subject:Date;
	b=Qfur8Epi2R+06QFEiJxjwtDf54bswJB/Z+nqc35ItKd5HYOEkJmlIoBLAl9Cxr6CC
	 4jDmEVxklH7YBoL7tddTaeYjmiKASO4Yq4KR+/eGeZ+wfSqE6ueb7VOAE2lNM6gM/y
	 WcU8LL6hznf4/9Px2eu1r55uLPCHbsIV96rXfbohywAxyssp8/3uQKXFQvw3pz2IGg
	 YNQNHtnnrzXOLhuG0Ea67YMiu2krAYpLxLd4PyCXQAQArb3ze8Uuc2gCNLBX/bvdSC
	 1Sn6RFmaViE/8YyekJ35jZQSyyf6e24x3ZyeGuAHvsEmol+8C8HOiwPPRYhLAOpw9a
	 yfrpbZLmV02TQ==
From: Bjorn Andersson <andersson@kernel.org>
To: arm@kernel.org,
	soc@kernel.org
Cc: linux-arm-msm@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	Lorenzo Golluscio <gollusciolorenzo@gmail.com>,
	Shawn Guo <shengchao.guo@oss.qualcomm.com>,
	Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>,
	Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>,
	Sreeshankar K <sreeshankar0910@gmail.com>,
	Xilin Wu <sophon@radxa.com>
Subject: [GIT PULL] More Qualcomm driver updates for v7.5
Date: Mon, 14 Dec 2026 16:25:49 -0600
Message-ID: <20261214222550.1458062-1-andersson@kernel.org>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-25.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,INCLUDES_PULL_REQUEST,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


The following changes since commit 584226828529dcf48627161c0f89d170fbb33c37:

  soc: qcom: pd-mapper: Add support for Qualcomm Maili pd-mapper (2026-12-09 12:48:52 -0600)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/qcom/linux.git tags/qcom-drivers-for-7.5-3

for you to fetch changes up to 6a303ed5f5d03d367491956d2c0cc996df75ef0a:

  dt-bindings: firmware: qcom,scm: Document SM7250 SCM (2026-12-13 21:48:46 -0600)

----------------------------------------------------------------
More Qualcomm driver updates for v7.5

Recognize the Nord-based IQ10800MD used on the Dragonwing IQ10 RRD
board, and distinguish the Nord SA8797P from the QAM8797P and QAM8397P
Snapdragon Ride modules in socinfo.

Enable EFI variable access through QSEECOM on the Radxa Dragon Q6A.
Preserve VMIDs 32 and above in the SCM memory ownership bitmap so
memory assigned to those VMs can be assigned back. Let PAS callers
initialize a context in caller-provided storage without allocating it.

Install the GPR receive callback before client probe so synchronous
commands issued during probe can receive their replies. Drain APR/GPR
receive work on device removal to prevent callbacks from accessing
freed device state.

Document the SM7250 SCM compatible in the DeviceTree binding.

----------------------------------------------------------------
Lorenzo Golluscio (2):
      soc: qcom: apr: Install GPR callback before client probe
      soc: qcom: apr: Flush RX workqueue on device removal

Mukesh Ojha (1):
      firmware: qcom: pas: add qcom_pas_context_init() for pre-allocated context

Ramon Jesus Miranda (1):
      firmware: qcom: scm: Keep VMIDs >= 32 in qcom_scm_assign_mem()

Shawn Guo (2):
      soc: qcom: socinfo: Correct SoC ID for Nord SA8797P
      soc: qcom: socinfo: Add SoC ID for IQ10800MD

Sreeshankar K (1):
      dt-bindings: firmware: qcom,scm: Document SM7250 SCM

Xilin Wu (1):
      firmware: qcom: scm: Allow QSEECOM for Radxa Dragon Q6A

 .../devicetree/bindings/firmware/qcom,scm.yaml     |  1 +
 drivers/firmware/qcom/qcom_pas.c                   | 26 +++++++++++++++++----
 drivers/firmware/qcom/qcom_scm.c                   |  7 +++---
 drivers/soc/qcom/apr.c                             | 27 +++++++++++++++++-----
 drivers/soc/qcom/mdt_loader.c                      |  4 ++--
 drivers/soc/qcom/socinfo.c                         |  4 +++-
 include/linux/firmware/qcom/qcom_pas.h             |  2 ++
 include/linux/soc/qcom/socinfo.h                   |  4 +++-
 8 files changed, 58 insertions(+), 17 deletions(-)

