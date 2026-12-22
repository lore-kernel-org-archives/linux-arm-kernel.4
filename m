Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49DDC606A337
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 13:45:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=TshqZJjG;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n3vPdgXJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=4fGcrjbwMyDHim/xUbWkg5Y7U/OCftxoNoAZ4OQP/6Q=; b=TshqZJjGk6ZnH2mSrD+tRaBiTr
	xOOFCW6NlVTjhI5gBgyakWUPjTtmxgkbhhjplQx0fawrX8a6CafL8rKKwJ0wWDhF5JmsXTz/qSNW2
	yFaXRh22Yb08D0d8FujOo6QIO9HwiuYa3VT4ys8DyBMGT4EXhKaGPW6kidziTBD/Hz8lQ0ZAw2mYd
	V4DOEPtwu+nv7OzCl6SOod+Rtu5GweJLayO+K3DHcoYC3QB39d07g4BEj3XfURBK6AMkg4zlHWxtS
	apZOk31dbBhMT1jJReXshiDQZZJgOEzE7IsEuq58o2Hax9EZkyrCJUYAlrTeAm34FD3a7XgO5UguZ
	SWqJC5/Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg0Aw-0000000An7N-30BQ;
	Tue, 22 Dec 2026 13:45:10 +0000
Received: from mail-wm1-x335.google.com ([2a00:1450:4864:20::335])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg0AY-0000000AmeS-1K4e
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 13:44:47 +0000
Received: by mail-wm1-x335.google.com with SMTP id 5b1f17b1804b1-4bbd2c5931bso5610605e9.2
        for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 05:44:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797947085; x=1798551885; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=4fGcrjbwMyDHim/xUbWkg5Y7U/OCftxoNoAZ4OQP/6Q=;
        b=n3vPdgXJPTrlPf4Rf7uyzZxuBjXbwp8pHXsL4iGAR/tRqLItrz8LOQJn9lyZyKWaA1
         R1xVm1uC/MT2jPcw0fNnj2XXQZk9UXmwaA7jAr62laTlmMRI+yhU3qwMnAay6McfLMRc
         uZK21Be/e4gMHWQwABlyEcbWmgim1yPdW2pgCIjb0llKYmQzE+V2FuWfTfdH9hjacjCv
         u45z/aZJT1BOBRIcaq90D/TOIsMb3YWz0g4pxjoa2BAUlWvjS5CAbPvBhfDd+sVifTyE
         13W13Wa/j9Ezpj2vkz5ICakAfI51s+d6Ws9YGw7kbm5JFdeNtlxP8mqncUfBZLv05Dki
         f84A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797947085; x=1798551885;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4fGcrjbwMyDHim/xUbWkg5Y7U/OCftxoNoAZ4OQP/6Q=;
        b=MJbgi0Y6Z3BJX3afwI+GNaPvYedi6mYzKdMmXZvvnfuJU3VIecCfa8s/r91VHLFEIe
         zN4f99zYZcG0xymg6lDLFMiSZWWKzAtvKRk2YICgKCVYAH8QPAsP8Zn7fFGHRWLedO1l
         HoPLWyPD/y3QqCpFXcFuMzZ5+2i5KsUolhyRfH1uj4Ik3BMSvxNuZRPv5J0Y+3U6PFEk
         7/DkS+GFSjQksVRdI3zKGuAxcxA6kwKWmWVYLIfQyaQJHMut0oaEd5RPakl3Sg7LxfG0
         IoAglEwYv52UYGbosm7JI96sG9BO3DNl4GzMPJR1wyxHHfOxFxGJV/6hIRx00ww4JjCb
         dYqQ==
X-Forwarded-Encrypted: i=1; AL+hErGrDjR8HIVuV/zR0tngE4E/tXfX8pb+faDDCDvpsCl68Dl3x2F4Antp6+Qg9Rnl4H+3R+3mwLy9lRmijYVmqta0@lists.infradead.org
X-Gm-Message-State: AB4q+uE/luCszc5ABu2Y8FwPNS32fxbEEYrZnh4L1FPDC0qj+lUwJhb1
	B2TQ/5iL7ZFDqsZnlCMjdFPoGKspNWZLkQWO8Jp+uwUdleXFWvX9h86g
X-Gm-Gg: AZFdTZcadtzkp+SeYbL/b4WDdlcS1/bfiUwYmoKG9veXCDcwFiap4RPvpynF9QeHXOc
	tAZDM/PCBRqoqBeQWzxkjnGKhVfDsCkwq8/8ZZylO9ORRdO2dH1dmw7eC47p9JodekQVjTefnxr
	H6Hf02RNEo8zvHfAQVzL0pSiPYwVeaI8b8QK9B6BnivMa38lLxC35/2a4wonox/mU2MMYRtA6o1
	pY2io9pzefQP/qZdsljsQdIbC07SCDtvJvSoBCZ6pEdx5xs2kLd1aqvo2imrR4DVM3R6FcnR//U
	OHzfkmyiX0XNWF5YbxeMMH4OAZ66M71w99NE3EEq5VyIVU8vEmuYtlVn3y+CD0oqkPCfmH31naW
	84nh7tnxrmmkJRzU/KEsOa4S/A7gc/xZ+41K8QkpYbtZPPfThQntfCFUxGatEmeFSGZmZCESFDI
	L2d8GeZrmeQPdXa/2HXe25BpBqfpMHI+P5i3mCGZFSlyUq6x68+6yxgc5CefUfI1SS5d/yR2RN0
	cAv3LiwE/Fj7LPl6jzznPWY6HrZxt9bIOhTvhvwSUyT34FVoe1S9QOjBdXtaUkK6jKVqJwfKMF7
	orOjtpZ/BstY5nRquBxQWOrDONoxXKtYmuUZcT2gAzTy42erecQN6/7ATjMlZUfc1c1fDpROmed
	0S/3JVG+ElaA/pEeZLIa8
X-Received: by 2002:a05:600c:470a:b0:4bc:23a9:d35e with SMTP id 5b1f17b1804b1-4bdcf8beb35mr41700385e9.10.1797947084702;
        Tue, 22 Dec 2026 05:44:44 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef9d2c7288sm19280295f8f.58.2026.12.22.05.44.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 05:44:44 -0800 (PST)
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
Subject: [PATCH v13 00/05] RK3568 NPU device tree support (DT series)
Date: Tue, 22 Dec 2026 14:44:38 +0100
Message-Id: <20261222134443.120120-1-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_054446_398716_D17DF441 
X-CRM114-Status: GOOD (  10.39  )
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Device-tree side of the RK3568 NPU support for the mainline rocket
accelerator, split out of the combined series per Krzysztof
Kozlowski's review: the driver series ("[PATCH v13 00/08] RK3568 NPU
support for the rocket accelerator (driver series)", sent separately
to dri-devel) does not depend on these patches.

Changes since v12 (sashiko review of v12, 2026-12-22):

- 02/05: assigned-clocks on the NPU node now lists only the CRU
  CLK_NPU.  The PVTPLL compute clock is SCMI/TF-A managed and must only
  be programmed while PD_NPU is powered on, but platform_probe() runs
  of_clk_set_defaults() before the PM domain is attached; the rocket
  driver now sets the 200 MHz rate in its runtime resume callback
  (driver series 03/08).
- 04/05 + 05/05: the NPU MMU node now lists "rockchip,iommu" as a
  fallback compatible (also allowed by the binding), so rknn_mmu_0
  stays bound to the generic v1 ops even if only this DT series is
  applied without the driver's rockchip,rk3568-npu-iommu match entry.
- All other content identical to v12.

Note: 05/05 still benefits from the driver series landing 08/08 (the
rockchip,rk3568-npu-iommu compatible is matched by the IOMMU driver
change) for the below-4-GiB page tables; with the fallback the node
binds to plain v1 ops without it.

The whole series was run through scripts/checkpatch.pl and
scripts/checkpatch.pl --strict; no warnings remain.

Same base as v12 (v7.4-rc4; also applies cleanly on v7.4 final).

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

-- 
2.39.5


