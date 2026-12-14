Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAF1F606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 22:27:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=p6uVj0Ia;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ixeaBJoz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=ZxYKvgKWQiM+Jrl6TONA17pkzwTiIOiWf4PZT5up5qs=; b=p6uVj0Ia4P7TrfgjzyETEL/sEG
	6WMfqgd7+9RZCdFYXvXvP8JUZNh3x2yxvpVlsMoIYsWlDJzZhnF7XpbzorK/NjYRVP2hXfCCxKFXF
	PyvxnZhsNVw554Yy1fT+u/CH2Hh+dJP3fCvobm+YMU40trh2WI758+jOkbcgKdW9QufyNK0mNmv+D
	EtUGGf4HQYV3GSFWXVEz6prjm6g9+jdpP6qYtPg6+ShC0/gVwCm966OY+k1d5QYZqBKeosGynRa3E
	8wo8aEEpZ0Uyd6aNDvABJlrUKm6edPMfHuQnfC2K9ruVc9tw+gp086TJPgSJHbfGBNF/y+h0vQh7Y
	B6eH3U0w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdEVS-000000092lN-2Knm;
	Mon, 14 Dec 2026 22:26:54 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdEVR-000000092lF-3dSk
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 22:26:53 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 1059760DE7;
	Mon, 14 Dec 2026 22:26:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 23A6B1F00936;
	Mon, 14 Dec 2026 22:26:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797287212;
	bh=ZxYKvgKWQiM+Jrl6TONA17pkzwTiIOiWf4PZT5up5qs=;
	h=From:To:Cc:Subject:Date;
	b=ixeaBJoznwqP5DqxATC2yZdyo/fuevY9p3xnE2hYqM97iiQR6T7G1Zl1bhD+fZ0Pv
	 HZz0bVQ1YPacMIZnhIhf3SKhMEzp+sYs1+pZ80AO95rP4vgdq+QDJpQktfbQFwq4mF
	 j/n4pVj1xP62qX24iiQLzdfe9d2YqFwi3SI4lsxsyMP3HtmERl1H2MGKSlkC8Q6t39
	 PqVB7QsiaHE+uhV0rG4yTHHrpbkdT3h4XBHdwZdFb1bhXsPPZtcs/bCuYsCBj2d0I/
	 lgL/mksvt77J/vhdP8zFvFmfKKVsKm9cp/BcmAZ02jzyy4g2E0740nYv0zjdNl7Jgk
	 Gv1cB5FkkIsjA==
From: Bjorn Andersson <andersson@kernel.org>
To: Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	linux-clk@vger.kernel.org
Cc: linux-arm-msm@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	Sreeshankar K <sreeshankar0910@gmail.com>,
	Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>,
	Yong Zhang <zy349931@163.com>
Subject: [GIT PULL] More Qualcomm clock updates for v7.5
Date: Mon, 14 Dec 2026 16:26:48 -0600
Message-ID: <20261214222649.1458224-1-andersson@kernel.org>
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


The following changes since commit 75fb3114613c6f05b3662deccd4b34746b958e67:

  clk: qcom: apss-ipq5424: fix 'ipa' typos (2026-12-09 13:11:01 -0600)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/qcom/linux.git tags/qcom-clk-for-7.5-2

for you to fetch changes up to ed1e900a76e022c96be0cbd9254bec998db1fdd3:

  clk: qcom: Add Global Clock Controller (GCC) driver for SM7250 (2026-12-13 21:41:42 -0600)

----------------------------------------------------------------
More Qualcomm clock updates for v7.5

Add the SM7250 Global Clock Controller and fix camera interconnect
power collapse and display clock probe issues.

- Add the SM7250 Global Clock Controller driver and Device Tree
  binding for clocks, resets, and power domains.
- Keep the multimedia interconnect voted on while the TITAN_TOP
  camera power domain is active on Eliza and SM8750. Prevent a stuck
  power collapse from causing subsequent RPMh bandwidth requests to
  time out.
- Leave the MDP clock source unparked at probe on SM8550, SM8650,
  and SAR2130P to avoid a spurious clock enable failure while the
  display PLL is being reconfigured.

----------------------------------------------------------------
Sreeshankar K (2):
      dt-bindings: clock: Add SM7250 global clock controller
      clk: qcom: Add Global Clock Controller (GCC) driver for SM7250

Wenmeng Liu (2):
      clk: qcom: camcc-sm8750: Declare icc path dependency for TITAN_TOP_GDSC
      clk: qcom: camcc-eliza: Declare icc path dependency for TITAN_TOP_GDSC

Yong Zhang (1):
      clk: qcom: dispcc-sm8550: do not park the MDP RCG at probe

 .../devicetree/bindings/clock/qcom,gcc-sm6350.yaml |   13 +-
 drivers/clk/qcom/Kconfig                           |   10 +
 drivers/clk/qcom/Makefile                          |    1 +
 drivers/clk/qcom/camcc-eliza.c                     |    6 +
 drivers/clk/qcom/camcc-sm8750.c                    |    6 +
 drivers/clk/qcom/dispcc-sm8550.c                   |    2 +-
 drivers/clk/qcom/gcc-sm7250.c                      | 2277 ++++++++++++++++++++
 include/dt-bindings/clock/qcom,sm7250-gcc.h        |  163 ++
 8 files changed, 2473 insertions(+), 5 deletions(-)
 create mode 100644 drivers/clk/qcom/gcc-sm7250.c
 create mode 100644 include/dt-bindings/clock/qcom,sm7250-gcc.h

