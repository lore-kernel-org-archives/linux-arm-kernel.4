Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06244606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 03:39:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3ZVzTvjj;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mpa0z3CW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=qTMUrPNd8wCpllof4l/rt5/rZgOlEpFqdsaxc/K3DVY=; b=3ZVzTvjjI13cvr52lqpApBJm3x
	ahsMfxFKogAdm+FOViKHbqAjvFr6iYS/P1puTH6FD0rCkewBo2cREgB9k7df1WKot4jlodDwMIzc/
	KEy2hfDaE5+Lmz5VDeT76SCMpYhGETvhtbsmyMAHhxEOMppsByFwxPLiydlfDYIJFa9eBvyqtgI9n
	BcuhjMDUtIO4ZddlQzPFdZEZeYdULxiSR/+awaJOc9cGJiSSiOst9hLN3tDsgnfoH7+o/DOY05PRc
	u7o1riLWDfj6Tw1XZxsyb0hUcE08kvjk3c0Ak2kaYTEZThojTDV/URbXVKhWATeKfEP4InQr2ihc6
	nxR97aRw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbrTg-0000000HChM-0LOQ;
	Fri, 11 Dec 2026 03:39:24 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbrTe-0000000HChE-0GCU
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 03:39:22 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 70AD4457C8;
	Fri, 11 Dec 2026 03:39:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D9A261F0093B;
	Fri, 11 Dec 2026 03:39:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796960361;
	bh=qTMUrPNd8wCpllof4l/rt5/rZgOlEpFqdsaxc/K3DVY=;
	h=From:To:Cc:Subject:Date;
	b=Mpa0z3CWOvQlKFL0FbfwErBVUXPboDi81ghiPSId0nN3Udi+nFq/cX1aAE4kc7cep
	 j2VKlV9poZN2epXdQRs0z5d1NNz+UpOK/kvk1HNHG3fxu8BWn163EswDBMEgonMyIz
	 mTTRp3qgsphIArjMfdP8iTS1vvgpNX3vC+KBvZ9KrVG7zjcqSMiyTx0T2VyNwqn/kF
	 ep+oPYiMdwOc2STuLvQrf/tsiYkEepypO+RYM7zcS6Vet8Y1m492JnhIjvLQBojjxx
	 Ml7guwM+Lx009St2KKx8Xi0i5SfSQffXfUC7YaUE5Ydwzb1tNzx8U30cwd0cTp4MDU
	 wVnsaF9E4P3Lw==
From: Bjorn Andersson <andersson@kernel.org>
To: arm@kernel.org,
	soc@kernel.org
Cc: linux-arm-msm@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: [GIT PULL] One more Arm64 DeviceTree fix for 7.4
Date: Thu, 10 Dec 2026 21:39:17 -0600
Message-ID: <20261211033918.825137-1-andersson@kernel.org>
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


The following changes since commit 67b58fac77db8d2653e53266f62964cba96397fb:

  arm64: dts: qcom: ipq6018: Drop undocumented 'qcom,ipq6018-wcss-pil' (2026-11-07 18:49:24 -0600)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/qcom/linux.git tags/qcom-arm64-fixes-for-7.4-2

for you to fetch changes up to c9ce314711bc587963f3a2d90400df95eb4e4cf0:

  arm64: dts: qcom: lemans: fix iommus SID mask for ethernet nodes (2026-12-02 16:16:27 -0600)

----------------------------------------------------------------
One more Arm64 DeviceTree fix for 7.4

Fix the incorrect SMMU stream ID for the two Ethernet nodes on Lemans
which are rejected by the hypervisor and results in the platform failing
to boot.

----------------------------------------------------------------
Bartosz Golaszewski (1):
      arm64: dts: qcom: lemans: fix iommus SID mask for ethernet nodes

 arch/arm64/boot/dts/qcom/lemans.dtsi | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

