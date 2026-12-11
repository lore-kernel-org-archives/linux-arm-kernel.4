Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AED2606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 04:04:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VwhH83rk;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b482Vo6e
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=r/4qBx3DIGWWBytDm0/dy2Dzf8lWttaMTy2FlWW8gBU=; b=VwhH83rkhwQE3xwaCsL+BE9Odz
	0JX/1NM0j0dTnsqNMerEsCBBD7WQfV6AOmipuJ/IQEIx33dcbA1vSPn+upGhXa2G8lI6qNGH3pyFc
	dWdWW/UoLJP68o/f0tLnebVCDvZPHX7yFAtJmKO+M1CoDLS/zD6Qz6rTpSH28TAfMxT1DnYMXsL60
	u4gePmlI7Nm4SIWo6pXF6fqgb5ottaP+w2+S46aBNBaJFsLnePKSEKU6c2Jrav6vajqrdwrNe1fYw
	Up0N/WAKObZHWUY8Zkqn1wm0opbdLojxLgLxh0vrGP8fClyzSi3UQx9xzULcmHBlPsNwY19JBePHz
	xwztDXVA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbrrh-0000000HEyK-3yCH;
	Fri, 11 Dec 2026 04:04:13 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbrrh-0000000HEyE-1vuy
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 04:04:13 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id F15E2402DA;
	Fri, 11 Dec 2026 04:04:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5CFD91F0093B;
	Fri, 11 Dec 2026 04:04:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796961852;
	bh=r/4qBx3DIGWWBytDm0/dy2Dzf8lWttaMTy2FlWW8gBU=;
	h=From:To:Cc:Subject:Date;
	b=b482Vo6ejb9lFQNetMEXWl22nQrmymINvx2j0Je37i4YKABbWZ+o89KLLpfFLL12v
	 ZIKb23jaePXyP+zAFE2PElnxCDPkY75CvWG1M98rdbfC+HK52r6QaOPtdx5j8qi/+F
	 ieBRL6PZglhP4Wh6KR76lfh5UAnsvoGAUEddfRIMWYq9W4bTqnx3lyH261QW1Ab9WU
	 qsIW3KCrlqUFEPY50XsqPgxdscGZO4l2m+orK+FA0rAD2kgB3d8MVgKERQ19Rz4UCc
	 cDir1VvCsyJKzsptfShrAe+gkkKOu1Zdwmu64RLprXHe2f2+LRO0m12l9/NtZr1+qW
	 h4nqZDGyrmdyw==
From: Bjorn Andersson <andersson@kernel.org>
To: arm@kernel.org,
	soc@kernel.org
Cc: linux-arm-msm@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	Alexandre Rapaille <arapaille@atlr-engineering.com>,
	Hardeep Sharma <hardeep.sharma@oss.qualcomm.com>
Subject: [GIT PULL] More Qualcomm Arm32 DeviceTree fixes for v7.5
Date: Thu, 10 Dec 2026 22:04:08 -0600
Message-ID: <20261211040409.829149-1-andersson@kernel.org>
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
X-Spam-Status: No, score=-24.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,INCLUDES_PULL_REQUEST,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


The following changes since commit ae2005cea2e4f84692268e54199bb03f5c6f4558:

  arm: dts: qcom: sdx65: Align multiple property data (2026-11-07 16:00:03 -0600)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/qcom/linux.git tags/qcom-arm32-for-7.5-2

for you to fetch changes up to e610bb097b5d84dd4e988da2495753bfc67a77a7:

  ARM: dts: qcom: kuno: Add unit address to memory node (2026-12-02 21:34:32 -0600)

----------------------------------------------------------------
More Qualcomm Arm32 DeviceTree fixes for v7.5

Set the MSM8974 WCNSS Wi-Fi transmit and receive interrupts to
level-high so the driver can probe again after a WCNSS restart.

Add the missing unit address to the Kuno memory node to fix DeviceTree
compiler and schema diagnostics without changing the placeholder that
the bootloader fills in.

----------------------------------------------------------------
Alexandre Rapaille (1):
      ARM: dts: qcom: msm8974: Fix WCNSS wifi interrupt trigger type

Hardeep Sharma (1):
      ARM: dts: qcom: kuno: Add unit address to memory node

 arch/arm/boot/dts/qcom/qcom-kuno.dtsi    | 2 +-
 arch/arm/boot/dts/qcom/qcom-msm8974.dtsi | 4 ++--
 2 files changed, 3 insertions(+), 3 deletions(-)

