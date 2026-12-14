Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BBDF606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 22:24:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PF8XcAMC;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dQhCCfCB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=uJfdGRtsSKee0iKG6IdUinGHWBaPBqBrLCzkusX/iuE=; b=PF8XcAMCFthKWdh37mAynXAzCN
	Frw861W/WGrwG6UOZAbJRipA4q4PQFsbpOVK9c3TcSjWI4dQV9wX98kcgMVurQJYbA+Xkvs8q71IB
	gidrQQcj3HgLXjANofPCAoX21RY1jx7tVvrq7l3WgL8noRZVS0vZe8LZGsbYmpNXeW9aGjg6AqzCf
	hqHLVP1yb1nLNDn6k448bChnWoyZMva0ZhFMV1UKQ5kVtsq3wcsHFGSPWAshX34ksKb6q/kyTH2oS
	MTscdw0UZHC890PMkHryXRZGdYIGFqwDrhsAzbMZYpumRYLK6uNoz+dMgmJgiTuZc6BznALRrFbYI
	uGDGYONQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdETH-000000092SC-0cqT;
	Mon, 14 Dec 2026 22:24:39 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdETG-000000092Rx-0TcQ
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 22:24:38 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id CC08440C59;
	Mon, 14 Dec 2026 22:24:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4F75F1F00936;
	Mon, 14 Dec 2026 22:24:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797287077;
	bh=uJfdGRtsSKee0iKG6IdUinGHWBaPBqBrLCzkusX/iuE=;
	h=From:To:Cc:Subject:Date;
	b=dQhCCfCBq4G82ezM6z5OPEi+wcuuTOgEX+aURg7NQLAK4cx+8QQ1cimo2algKICx3
	 PiD+f1EFhtSvLQylqDBLutoQTgY0d9VJCKIQAFj+YNFHX4zaa+n6hldVjXNCZresN6
	 OUtB7saL3CN2PpqsTErhQ7cPfa4frLGun8odBA1IIqCUKhqFet2jtroQfRfSLwcbOY
	 3fHZJFfgoTjuRwltaM7a2liA+k47JimP9+bPsRZJBkbZiNnu/qRKxjVumAQOaiiBDz
	 SfyhcUawKWjXvWFDcD0BOqMrzjhKM9xOZEpdK14C0Xyd1fVrGayOtsbytEXaKVkC1o
	 pmiRB3wmIgjnw==
From: Bjorn Andersson <andersson@kernel.org>
To: arm@kernel.org,
	soc@kernel.org
Cc: linux-arm-msm@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	David Heidelberg <david@ixit.cz>
Subject: [GIT PULL] More Qualcomm Arm64 defconfig updates for v7.5
Date: Mon, 14 Dec 2026 16:24:34 -0600
Message-ID: <20261214222435.1457879-1-andersson@kernel.org>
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


The following changes since commit 0b7588cf614726a2e1ec445975d63813e34daab7:

  arm64: defconfig: Enable PCM1681 and ADAU1977-I2C drivers (2026-12-09 12:47:46 -0600)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/qcom/linux.git tags/qcom-arm64-defconfig-for-7.5-3

for you to fetch changes up to 03074d04ddebcff4b0f2a78f8b135dbfbcc54bcf:

  arm64: defconfig: Add modules for Qualcomm charger and RRADC (2026-12-13 10:16:54 -0600)

----------------------------------------------------------------
More Qualcomm Arm64 defconfig updates for v7.5

Enable the Maxim MAX17201/MAX17205 fuel-gauge driver as a module for the
Google Pixel 3 and Pixel 3 XL.

Switch the TI bq27xxx fuel-gauge driver from built-in to modular and
enable the Qualcomm SMB2 charger and SPMI round-robin ADC (RRADC)
drivers as modules. These changes prepare for linking the fuel gauge
to the charger on the OnePlus 6 and 6T.

----------------------------------------------------------------
David Heidelberg (3):
      arm64: defconfig: Enable Maxim MAX1720x fuel gauge
      arm64: defconfig: Move bq27xxx into a module
      arm64: defconfig: Add modules for Qualcomm charger and RRADC

 arch/arm64/configs/defconfig | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

