Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE401606A325
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 04:02:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sca3/tMy;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nB+fdzPj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=EExVSsRLzPGEwpnFP6QibFZUHP0itqfedxPyLZyvcrk=; b=sca3/tMydM1+09USd5zN92Kwo9
	RJg/2D2oYeaJFuRrDZYLu7ZKCVXbF+xH5lINGHYIbUhu6RLWfDkAGaMKvHfSMCzYbKZX+nvV2iBwT
	Se+53Aw9epoBzBPJsiGpfVYaYvyBmGj5OJ/lXGSyuqgO4YEDEQToXqvl2F5SRvVq3MWyIiJD/noTW
	LpEjsOVDt6cIvDz6/uPQNMNe7eNJhsPMzwvBQAFcnXKUm2MgH1TSsE5c+IENnYBLQ9IvnClJ3v8k4
	s7wdeiWtuBFMUS8vPi1Fs5Nklso3Y685TfK0r7QOqFc5+lgYT6ruShXl5JGjTDa7xS7VlaUmZgxTS
	sG/pIojg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbrpw-0000000HEiq-2IR7;
	Fri, 11 Dec 2026 04:02:24 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbrpu-0000000HEho-27hy
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 04:02:22 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id A2D9A60DB3;
	Fri, 11 Dec 2026 04:02:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B488E1F0093B;
	Fri, 11 Dec 2026 04:02:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796961741;
	bh=EExVSsRLzPGEwpnFP6QibFZUHP0itqfedxPyLZyvcrk=;
	h=From:To:Cc:Subject:Date;
	b=nB+fdzPj0ih6hZemjwdBsv6fIKDc2/H/PIuFJkgXFnDYOgK2B5ui+SgQZxWNPJzEV
	 T1MnKHR3EFvLKXanB2m2ZAVLVrjxya2cSBfp1DDuhuX4ao2n7ebkvXEvIzIvTuUhYq
	 ieozV3QgdgcVyU9z30bwtchbIeeULDW1UF/u7effBl5QoxYV+Ai0n2PbG93PWDltMr
	 C+wV4ZMyXsrELHdUZWREK58x5w9K+57Ms+0F8ajIzBXQS4Qf0B333V1kk2E7fhuipy
	 ZulpKL2lieQTRFy0zQm3KCwRmEzFkE+IKxtA66k4mednDk31R+UzMLQEX/8x32HdzJ
	 15bCtKWOCNxfg==
From: Bjorn Andersson <andersson@kernel.org>
To: arm@kernel.org,
	soc@kernel.org
Cc: linux-arm-msm@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>,
	Shawn Guo <shengchao.guo@oss.qualcomm.com>,
	Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Subject: [GIT PULL] More Qualcomm Arm64 defconfig updates for v7.5
Date: Thu, 10 Dec 2026 22:02:17 -0600
Message-ID: <20261211040219.828692-1-andersson@kernel.org>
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


The following changes since commit 1ff72de9902a955b8446bba2c56942028c1425ea:

  arm64: defconfig: Enable Novatek NT37705 panel (2026-11-16 17:44:40 -0600)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/qcom/linux.git tags/qcom-arm64-defconfig-for-7.5-2

for you to fetch changes up to 0b7588cf614726a2e1ec445975d63813e34daab7:

  arm64: defconfig: Enable PCM1681 and ADAU1977-I2C drivers (2026-12-09 12:47:46 -0600)

----------------------------------------------------------------
More Qualcomm Arm64 defconfig updates for v7.5

Enable the SCMI-managed SGMII/SerDes PHY driver for Ethernet on the
Qualcomm SA8255P Ride board and the onsemi FUSB15201 USB Type-C
controller driver for USB on the Qualcomm Nord Ride SX and RRD boards.

Enable the SDCA class driver and WCD9378 codec for headset audio on
Glymur systems, including the Qualcomm Glymur CRD, Lenovo ThinkPad
T14s Gen 7, and ASUS Zenbook A16. Enable the PCM1681 and ADAU1977 I2C
codec drivers for playback and capture on the Qualcomm Nord Ride and
RRD boards.

----------------------------------------------------------------
Bartosz Golaszewski (1):
      arm64: defconfig: enable the SerDes PHY for Qualcomm SA8255p

Mohammad Rafi Shaik (1):
      arm64: defconfig: Enable PCM1681 and ADAU1977-I2C drivers

Shawn Guo (1):
      arm64: defconfig: Enable FUSB15201 Type-C controller driver

Srinivas Kandagatla (1):
      arm64: defconfig: enable SDCA class driver and WCD9378 codec

 arch/arm64/configs/defconfig | 7 +++++++
 1 file changed, 7 insertions(+)

