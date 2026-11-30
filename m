Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C403B606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 06:02:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MQAMobwt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=liLWuKLenzXKXqoiFMPZTmhZagSFxi+gB7ZMDc0TfFw=; b=MQAMobwtsni99CrHTJMwvhUHTI
	lJfHDcTiHSm/ckY1SXDYwIWALKtE4Wxw32xL2kSsUlikIutN5n9gWDIhdKNDT3pRfN3ufNJj7aMhR
	/o6YE6Xy+bYQ2E5ke+bhq3eilxB2uPT168B2anH+iLIjeNMb1+qFdtzMmGmiiEzJxnowIzbc2NjFn
	dgRqR2u1+KfcyAHVXqFIt1oUMW00VVU/EtJaLPq/+UDy/notT3xXGFmFontxMLQcSqFquFhsKz4JF
	ogjoizo+f89ktQ0fm2T8+2YgsxlRXix5x8jO/1KdKMubL4ieWGGtLAy5imH8MYzfkWVCEwgLy+a0D
	VAQDMbpg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXuT7-00000003LqO-0aR1;
	Mon, 30 Nov 2026 06:02:29 +0000
Received: from d.mail.sonic.net ([64.142.111.50])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXuSu-00000003LjZ-3Zv4;
	Mon, 30 Nov 2026 06:02:17 +0000
Received: from fred.murgatroid.com ([70.134.61.105])
	(authenticated bits=0)
	by d.mail.sonic.net (8.16.1/8.16.1) with ESMTPSA id 6AU61sb5032693
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT);
	Sun, 29 Nov 2026 22:01:54 -0800
Received: from murgatroid.com (tare.dyn.murgatroid.com [10.0.1.21])
	by fred.murgatroid.com (Postfix) with SMTP id 08CC92A60349;
	Sun, 29 Nov 2026 22:01:54 -0800 (PST)
Received: (nullmailer pid 4049026 invoked by uid 1000);
	Mon, 30 Nov 2026 06:01:53 -0000
From: Christopher Hoover <ch@murgatroid.com>
To: Heiko Stuebner <heiko@sntech.de>,
        Daniel Lezcano <daniel.lezcano@kernel.org>,
        "Rafael J . Wysocki" <rafael@kernel.org>
Cc: Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, linux-pm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-rockchip@lists.infradead.org,
        Christopher Hoover <ch@murgatroid.com>
Subject: [PATCH 0/4] Add RK3308 TSADC support
Date: Sun, 29 Nov 2026 22:01:43 -0800
Message-ID: <20261130060147.4048953-1-ch@murgatroid.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Sonic-CAuth: UmFuZG9tSVZCkqx0EHccRH7B7MYk1d1PvMeu3Q3Au5oIe6swhrGUYHkUtXkGhXFpmmrnjHOMjM+YVpABWoFqykWjVAa8cDMy7PpUv7RrA9M=
X-Sonic-ID: C;/tUKi4Ps8RGMoIDlbBew7g== M;4nMui4Ps8RGMoIDlbBew7g==
X-Sonic-Spam-Details: not scanned (too big) by cerberusd
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_220216_900117_65B87CAA 
X-CRM114-Status: GOOD (  12.45  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The RK3308 TSADC is not supported upstream: there is no compatible, no
driver data and no node in rk3308.dtsi.  It is an RK3328-style TSADC
with two channels (channel 0 logic, channel 1 CPU), as in the Rockchip
vendor kernel.

Patch 1 adds the compatible to the binding, patch 2 the driver data,
patch 3 the TSADC node (disabled) and thermal zones to rk3308.dtsi,
patch 4 enables the TSADC on the Radxa ROCK Pi S.  Patches 1 and 2 are
for the thermal tree, patches 3 and 4 for the Rockchip tree.

Tested on a Radxa ROCK Pi S V1.3 (RK3308) running 6.18 with patch 2 and
an equivalent TSADC node and critical trips in a board DTS: both
channels read, in daily use.  The passive trips and the cpu0 cooling
map were not exercised.  The RK3308B variant is not covered.

dt_binding_check (rockchip-thermal.yaml) and dtbs_check (rk3308-evb,
rk3308-rock-pi-s) report nothing for these changes; checkpatch --strict
is clean.

Christopher Hoover (4):
  dt-bindings: rockchip-thermal: Add RK3308 compatible
  thermal/drivers/rockchip: Support RK3308 SoC in the thermal driver
  arm64: dts: rockchip: Add TSADC and thermal zones to rk3308
  arm64: dts: rockchip: Enable the TSADC on rk3308-rock-pi-s

 .../bindings/thermal/rockchip-thermal.yaml    |  1 +
 .../boot/dts/rockchip/rk3308-rock-pi-s.dts    |  4 ++
 arch/arm64/boot/dts/rockchip/rk3308.dtsi      | 70 +++++++++++++++++++
 drivers/thermal/rockchip_thermal.c            | 26 +++++++
 4 files changed, 101 insertions(+)


base-commit: f4585067150b85e33f60876149a6e742928da75e
-- 
2.53.0


