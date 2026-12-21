Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B40EE606A333
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 11:58:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fpaVErIF;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dlH3//n9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=wK5Mwbl6O0Ly3CaPUEpySH1WffkriEO1ry/PVNpjdQg=; b=fpaVErIF0IVK9+TfvXKUuabkWG
	/O6jeP/5GaGyEpXYB6FcliBKbGXf5d0ayk03XcpCkOyxpzTmSeSEW007dCYFDL1l+ubq4J0QI0iYd
	PfxGbBAJbj2c08C4SnGMsixebmibZRVlPw+c+u9AQTM02Cer1l3BDAa6UxiwmnXOK96nD4l1UAWwT
	s4aY6Y161gMTxBW4MEWuwnhqEMnrmCowoI2Ax/88DdwjAzPvkAIo+ICeoWXVkyhhyrvE8YLzoawzH
	9+J8Pq5trYud4sS7+8UbzDbncVhW7M+hbigb6FEuoKhgPgnGw0YAWi9AkvnxF4wJRQcIEUjKVvV7V
	grM224kQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfc23-00000007uCj-1C6H;
	Mon, 21 Dec 2026 11:58:23 +0000
Received: from mail-wm1-x332.google.com ([2a00:1450:4864:20::332])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfc10-00000007t64-0CMG
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 11:57:19 +0000
Received: by mail-wm1-x332.google.com with SMTP id 5b1f17b1804b1-4bbcb9bccf6so477605e9.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 21 Dec 2026 03:57:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797854236; x=1798459036; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wK5Mwbl6O0Ly3CaPUEpySH1WffkriEO1ry/PVNpjdQg=;
        b=dlH3//n9hIiUQ2OHbhvpIAS6ZGKOc3hnS+4e51sQgJwZrU/OerDNPSc+BAiCKZko0V
         V4JNPtKIM/HkZGvsW9lPADeXRdcSuUvab3SCWz/E/tkMF2A3VPnAPPqc0mj0Jh2VAkbh
         CLXYinLPvAH/4O4hB4nJZOk9Z/5utaULNkkDFhI6YYnraAj+D1WvmklX0GvSxd9YtvyV
         BnRRtNzfprI4djV5RGJajWfioiCyl3UFDvjDXWUTSMljr0wQaI95a7LusMt6xcuZ3MVh
         2P5QmS0HEPk6h9FDBgP2X5Ak/VwZnyDxC7GD+xNTe7WUix/5bj0I1JeaRH+iIsCqJ1sA
         6sJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797854236; x=1798459036;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wK5Mwbl6O0Ly3CaPUEpySH1WffkriEO1ry/PVNpjdQg=;
        b=tu5LDPebQRpX2Q2ojqy2ikbRIHTGrWTE0xpMxhQ9ZmyH9GJUkOT8/GTNaVHMEGA8G7
         c8ACAiF1U8CipN4YBg/UAeTglqHhDKVOsQeaN9RfcOKinGPee3g5V2ZFqlokH9taUG5X
         KKtSClcSyG9ZhRe+AkGMYAFQvBiC3ckbTI3bdgJFCgd/gGs3XRw/42DMaxw3xzhceW/e
         R1toPeCE9EZmluhprYoHF1Bff+5Sy+WeHlwkPDu5YYPK9rdZ2fSUGdI8M1kVydGagC3h
         21h5iiIiUv7inH1KrjnRATr0sFk16iGy+mAmbBlUh9Oy04OWX+fbaVJOsklGqqfDJ9O8
         7Agw==
X-Forwarded-Encrypted: i=1; AL+hErFXysY5xvBPUf8sZkaqIHSiOhe1W0bxHFmfBEpk/og7JoOfha1TynAAw/caqYo/ukX7TWfGhM1F+FtrOszpcH3y@lists.infradead.org
X-Gm-Message-State: AB4q+uFkrXtubMW9Q2fm/iIYo+kg2l2e+fSyJ4vftZUCqYIgaXsUzDLj
	+sjeOil3xTgJ89fy+W0JRQvKVG+WDbV1Wm32yyodjYpMjxdkXuVXATil
X-Gm-Gg: AZFdTZf99aQL450+R3/3fYBHLLlTot8ZLTgNmXpasqyIC8Js5qQ7ugSXOPA4PmCbDti
	QOj+4L0E8NwD8WvFB3iGibx39iwfc+Ivuit3VOUKyGa007ObMKvEXulB/i219QrofkBrIBpE8JV
	R4IYZYd9SmcFn90q2F45EmrKDOLPGcB7K7Vp6MOCS3BUthjg3t2qYau6STgZPgd4GjfBI8Ke1+m
	UzuWtLLv6nAtk0qYq++63Qtyp/cLHc5czL/gJBT+zvFWC7doISKBZMCAdCQESH0H6TpEvfvO/CN
	5CwPMnFmQWzOIBK6/Sqc4IvcTEB0DSqNKKJsUx6pkoH5eGLgNJiJrZ7Y3eHeJdHJTxpG+zh3F1q
	BKxQR1j8r7jgihc2P20RS5kZil/hvCRgCB+nPjH+NuLWnRKqCBxqoDB2tHmdPp9jJS9q5nyose5
	bcpHhPrWQBa4JMsnDTBvwjFfotiKpn6OXPH88sKnMtcW9pNv62va5QTEEQfj1GBjSZ+1UOblfpP
	d4t64PlxKL4w7VgqlQDLfG6eRSo6EQH1O+4ksukZHUq96AadAe8D0BO/v0aT3KUJlX9x5twyVcE
	816o9B0OB/mVyymjtOPJrhLRDIdL7v89gSk8fIva1c1YVO9bCl7DtTW5QgJsUDKPNXJ+sdQQ7zB
	PWftNS7MzzhXC7wygS3EFpg==
X-Received: by 2002:a05:600c:468b:b0:4bd:8348:62c1 with SMTP id 5b1f17b1804b1-4bdb258b829mr117197845e9.15.1797854236317;
        Mon, 21 Dec 2026 03:57:16 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4edd25sm210194635e9.11.2026.12.21.03.57.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 03:57:16 -0800 (PST)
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
Subject: [PATCH v11 00/05] RK3568 NPU device tree support (DT series)
Date: Mon, 21 Dec 2026 12:57:09 +0100
Message-Id: <20261221115714.99826-1-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_035718_108786_AF9B62F2 
X-CRM114-Status: GOOD (  13.25  )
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
series ("[PATCH v11 00/09] RK3568 NPU support for the rocket
accelerator (driver series)", sent separately to dri-devel) does not
depend on these patches.

This is a NEW thread on purpose: v9 was (incorrectly) threaded under
v8.

Changes since v10: NONE — the DT series is byte-identical to the v10
DT series (00/05); v11 only changes driver patches 05/09 and 07/09 of the
driver series (Sidong Yang's review), which this series does not depend on.

Changes vs the DT part of v9:

- v9 04/13 touched both the rockchip,iommu binding and rk3568.dtsi in
  one patch (checkpatch: "DT binding docs and includes should be a
  separate patch").  It is split here into 04/05 (binding only) and
  05/05 (dts only).
- The whole series was run through scripts/checkpatch.pl and
  scripts/checkpatch.pl --strict; no warnings remain.

Same base as v9 (v7.4; also applies cleanly on v7.4 final).

Verified on a Radxa ROCK 3B (RK3568, 8 GiB) with this exact DT content
(deployed as extlinux l25/l26 on the v10 and v11 builds): the NPU probes,
powers and submits cleanly on stock mainline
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


