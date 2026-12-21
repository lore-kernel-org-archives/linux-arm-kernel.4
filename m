Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEF63606A334
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 09:17:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OcXeo0iY;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xzikaRdc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=rwszHForAK+swyQWqPLacvZU9hPMtrZNAWB3rMWUMfg=; b=OcXeo0iYNkdtJS1sbaTvyVbOAz
	4R+0h0HZ7cE8VeRXQrKF/zI5kf7BQr//DdQYN7tB4x8KvcA5CdlQQe+aYK1MRpIdqRJW3LzPaAula
	sR3d9Hwzl6UkdBJ/sskfSU0wQ55GSQjSlstyudRt25jw/bnerNs0F3lbNP1atG7d/4ohARxrgI7NL
	dOIA6Hp5pVumn2CRGrofgip4bJrXiRMkhXJx1yK7JF1oWVu/XhezsYJDENtMmI6mY1hfNefTQOzCj
	Dl+unY1LDIY0pZqRTBLoCApBf26FPo5BMLCOGPeBrwtT+eYHj/q8lV1kI5RjUfWZpWzzYz9Ml1QJY
	PXwfWjWw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfZWe-00000007aHn-2QdG;
	Mon, 21 Dec 2026 09:17:48 +0000
Received: from mail-wm1-x329.google.com ([2a00:1450:4864:20::329])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfZUm-00000007YiR-2mhJ
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 09:16:02 +0000
Received: by mail-wm1-x329.google.com with SMTP id 5b1f17b1804b1-4bd97590eb2so34643775e9.2
        for <linux-arm-kernel@lists.infradead.org>; Mon, 21 Dec 2026 01:15:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797844551; x=1798449351; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=rwszHForAK+swyQWqPLacvZU9hPMtrZNAWB3rMWUMfg=;
        b=xzikaRdcSCyBhtevm7W2uKjjto7erKyZumAFX0GKrkugcBeZl+SM5TQ2auQK8J80YY
         FGEckF0C8ewOo0yl5qPc+e69v86dJl1oZYNINQ6/PxAfEjO6dwrzDU/BcDDM8PEnb9Bb
         dUoEAEbHNLFHAiEcBdVubMEDW7TvVcDl6mIGlOZZQjETbSCGVF49FWa+NQJ0uJbi1Evq
         017KHs5xwDMH0K2UpS1EwqN8twL2VyWKexhqQSGXsYyCEp1VJ4RbCe7ag2hnqRffncAZ
         WIZXxostATgw5q/CAwgwbkK3aIi+QQ3Y3vgNeXPr0uqPvvd7XxMGlxwXH52fWFIo7zip
         gtPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797844551; x=1798449351;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rwszHForAK+swyQWqPLacvZU9hPMtrZNAWB3rMWUMfg=;
        b=Gzn920c4kUpT8e5uL1jk6SALSwUUIiPDLxIvzjIrpVJ0bQGiftECapUKRmqfWTGwQ+
         cibRBPTfxWpC0UZvO/7TP8N+KKGa4FAt0jPX3DZDAFgFemuBtNbeqLU5coK6iyUmml2s
         qrjZrrHx7LlOof40Q2pM+qhUawKgaOt4NHDiIchyEzIX7p7NhS2AbcMMGEjo4jhUjwCh
         VsNJZnFmupRjahyYEY9lne2Lmfw9kaOleY57ybY7JrmDCz2HkUeSmGxWT2tTiIfpctWP
         urq9zo+eDX4XKu5z6rrB2lnaYtyGYvfEZGaYj5O7/1HRtuaJH9KfAYsGEQEox9LPNorn
         kurQ==
X-Forwarded-Encrypted: i=1; AL+hErF1GZKgbLp0zyzjKul30ZllnilRQBxLBAuw1xS9WL7tPpVDmg60xcyN0BcwIg8rmzgYdLgftVAUVF6dgsabcoal@lists.infradead.org
X-Gm-Message-State: AB4q+uEjYTt1Vb+xYVRoLrAXrrZdgSktrUDwLbOq6fSo4FFasZrV6PsH
	TE/bTGKxHqeyHgqM3DvV8SeSZSoXmTIeKxHPNdjP9+klpihG3dEniWN7yfuK0QDb
X-Gm-Gg: AZFdTZc2M/W72DvSEiaFaLaEcIXw9MkoPSTLaYqblav0GYp1InrVeyee8tj/V0/4L6+
	Uw2j8+nDeB2V0rQh7rQSUpgb0mp7HjZeSbxjkEzdFfg8bQ4hj0WeaGLqB5r+nfL8jtbcNIoG3zM
	ZCSpwLt2YdjbUvGWfP8o1xA7mT0mznZtq3DFRIkYgq0gcReoslCiKbEdroKEDAHNGxhOCLoJLEB
	1KvCf+q2Y5OzhCT0rn/HfVB48svFBcKuHGDYWsZKK/zmu/D8/oy8ew78VjxCEhTXCvwlanTot/p
	3hL09f1UgQzbZgVOWAh2REyvxvtVo3ABbgYXqBojmA/s2AeY+MuGx/Hr4gHvKsFWH29qgLFc0Mw
	QLS2inpjYJm4dSB772R4hc4ef01Est2i3S5mzJbXyw2Vjra9paX/MFPWUGDlNMDv1MnX3yWOGoz
	HDaYgRQPLVJNI+D+OtWglkZHPWHlSEowre1dOpWdSEwhV3Y0h4hz5G/nAZL9a9HE1wd2f3Ldz+B
	7qL/siOJLZvXIYHuXxWniVE1paIuVio0NDO6mcJYdrlRrigaz/9mbDZWg1bo2HDlzM9u2Hx6967
	+stc1pl8Ir2l+t17dQxhH9fWZTaUfkXHj+hJXN91REDv2zwE22zXP4KscmyJvQuSBOFoLmsiRUH
	Nv/yOXJfDMAo4NyXEhHA3nwoz0mITO46j+FgrzVp3zA==
X-Received: by 2002:a05:600c:6748:b0:4bd:94ef:40a8 with SMTP id 5b1f17b1804b1-4bdb259ec78mr101595225e9.31.1797844550627;
        Mon, 21 Dec 2026 01:15:50 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efd74898d5sm7793469f8f.25.2026.12.21.01.15.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 01:15:50 -0800 (PST)
From: Midgy BALON <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: Heiko Stuebner <heiko@sntech.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Jonas Karlman <jonas@kwiboo.se>,
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH v10 00/05] RK3568 NPU device tree support (DT series)
Date: Mon, 21 Dec 2026 10:15:44 +0100
Message-Id: <20261221091549.17221-1-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_011553_747598_7908CB2A 
X-CRM114-Status: GOOD (  12.21  )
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Device-tree side of the RK3568 NPU support for the mainline rocket
accelerator, split out of the combined v9 series per Krzysztof
Kozlowski's review ("DTS CANNOT go via accel subsystem"): the driver
series ("[PATCH v10 00/09] RK3568 NPU support for the rocket
accelerator (driver series)", sent separately to dri-devel) does not
depend on these patches.

This is a NEW thread on purpose: v9 was (incorrectly) threaded under
v8.  Please use b4 or a fresh thread when replying.

Changes vs the DT part of v9:

- v9 04/13 touched both the rockchip,iommu binding and rk3568.dtsi in
  one patch (checkpatch: "DT binding docs and includes should be a
  separate patch").  It is split here into 04/05 (binding only) and
  05/05 (dts only).
- The whole series was run through scripts/checkpatch.pl and
  scripts/checkpatch.pl --strict; no warnings remain.

Same base as v9 (v7.4; also applies cleanly on v7.4 final).

Verified on a Radxa ROCK 3B (RK3568, 8 GiB) with v9 (identical DT
content): the NPU probes, powers and submits cleanly on stock mainline
(v7.4), conv2d-cal int8 maxdiff=1, MobileNetV1 int8 top1 match
(class 550), 0 WARN; Fluster-verified above-4-GiB behavior of the v2
MMUs on the 8 GiB board.

Tooling disclosure: drafted with AI assistance (Mistral Vibe), then
reviewed, modified and verified by the author on a ROCK 3B board.

Midgy BALON (5):
  dt-bindings: npu: rockchip,rk3588-rknn-core: Add RK3568
  arm64: dts: rockchip: rk356x: Add the NPU and its IOMMU
  arm64: dts: rockchip: rk3568-rock-3b: Enable the NPU
  dt-bindings: iommu: rockchip: Add the rockchip,rk3568-npu-iommu
    compatible
  arm64: dts: rockchip: rk3568: Use the NPU-specific IOMMU compatible
    for the NPU MMU

 .../bindings/iommu/rockchip,iommu.yaml        |  3 ++
 .../npu/rockchip,rk3588-rknn-core.yaml        | 15 +++++++++++++-
 arch/arm64/boot/dts/rockchip/rk3568-rock-3b.dts | 16 +++++++++++++-
 arch/arm64/boot/dts/rockchip/rk3568.dtsi      | 33 +++++++++++++++++---
 4 files changed, 67 insertions(+), 4 deletions(-)

-- 
2.39.5


