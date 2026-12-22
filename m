Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B02FD606A333
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 12:34:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yasa05IJ;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s9jCh5S/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=rW/bl6g9368DCwjYG+ViNHHno7uLhi4Rrsbas9+KnlA=; b=yasa05IJWG5ACQY1LRYu+Y3kiZ
	yoi/LXeg2A0iJjYrWNidnZmzYpN2raX6bk4VyNa+nMTdd5RGtWUHM53DBtmFAbU8tp79Dox1C05zt
	ekwograZLISgGGd3I0jTtzheXnui0iuPfAKbgod/fbrkgF3JaHrjzN916IHgMc4+p3Hzi6XfXqlYz
	H9/mR7falw8cf8f++lAUuQRngxO/R2SVdWx42zvf0ptpfI98FJ1CbWR0rWYSw8nr7WlcZA3U9CclK
	eO2un1iLJDS8fQf/qDlzjWTFqKq1ymZclBDmSJjdxn/YTjuAzVnGj8QqGhwxwabOJndj/efJVUzgo
	1t5BiKSQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfz4O-0000000Adtm-3w9x;
	Tue, 22 Dec 2026 12:34:20 +0000
Received: from mail-wm1-x335.google.com ([2a00:1450:4864:20::335])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfz41-0000000AdP1-1Gv5
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 12:33:58 +0000
Received: by mail-wm1-x335.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so6678615e9.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 04:33:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797942835; x=1798547635; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rW/bl6g9368DCwjYG+ViNHHno7uLhi4Rrsbas9+KnlA=;
        b=s9jCh5S/EGKC0CX4GVoNHT23ru3/gWnslNPvi01lCQ3qk79JU4WS8J0IJYPzGK8euT
         9o9iUtAJH93l7/WTAxbY+hIDH9Ir0pDfqapUtkvVzbH83baXX9aXm41B2VL4hbiOD+UI
         2xEzTnqrZjulU6vxp0TxImPFhMc2lA7s5feQTR+CWPNAF8koLFLatenyipljYuHMe7n4
         gtA5Nz2VnfNLnprna5erJTlmbxJCU8TXwJgUNPEBKcuu3DBiqSjKXhPfaQMFwed2Lit4
         QAp9qqmqSENkTT60w7HQJ+BNply5I1lbC6O7u1COcP9/ApByuK/+hPCUkxKpm7VGiUtQ
         Nu5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797942835; x=1798547635;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rW/bl6g9368DCwjYG+ViNHHno7uLhi4Rrsbas9+KnlA=;
        b=zp5tWAkExqNOvy/+apu/2Yu6R9bhgbpwjjLBm9dmz/+Q6EVEEakZr/1x16dW+1avV+
         7NIlfsV7O1kZkc+b6ZWl6yTji/9R15jqbViSVvLnjM5GHPFuaDmLBu1yoJw4HCXWiSxS
         jPwbdarti98vyoXDIWVCeHn28RYj40459NNNAAkmLfY1wr8iveUwnEpOeIaqzZkfTsE2
         YD4ZfDib2/eO2qh4ceLN6xQoqqc2a48P+U7uyDtq6miA7gVcAD267gYVr7JqtxNEOY/j
         WwhXlcBY7vSG4wz73ehVqlGWRK16RiHCXzX7fK58r5tjFOjnNj7/X6b+qmtcosrkRfVG
         inbQ==
X-Forwarded-Encrypted: i=1; AL+hErHIRCfm1J3pn5O8PQPWhSw2vCvFzTOU5MmSeuVSWi/YM2Mwh0LdmqEC1Vfk6NEtW+K3vn6bbJYX0+uyRDVDQY9b@lists.infradead.org
X-Gm-Message-State: AB4q+uFxBPMqNT9G4+yMn0unqgC0BIAtqPnN1xJvQSopz1ajW3t9Elvo
	7JpSCNTm+4hqmp84LijdKcMHCqaGHq/JlgLEfIfLVq1wS+BYlWNPVpW5
X-Gm-Gg: AZFdTZdBxXCeYI+ne8sFA8HTv3iAyJ/y6eRt8qkW/YrT/XXVUEmeaY/fJxsweUj18OU
	OOmpAxSQeB/UhC+5BBChBLEZ7OorlufVHX+wueZPgr0CucK4NK/dQODkb4UypuzIgi8aYX1shFh
	OJI7Xkfda7D4as/OvLuwr2R4VeeYz8r27KvuyCqKXuBZF5mLx4wxQrSc2NkDFUEbFHJKZSgn8Zm
	souaO2nni7uGVbMyOPqbiFrspq4m9aVG1fSg46CC/0Hjyum1A7f8xzfryYQpskeHjkxYiyjMiNW
	a7PbC2ufk2ZWpkUEneQysQUS7uRlJ52Y8Pkxhg1T1Qk3bayptR1UaNCjzNxWqJ7xcQM6K3PSJDx
	ekOfpLY0pJv8f7lxWgTjhyekCO3gmAdbQhKeVC2/72padF+FiO5s5DduxdO80RDKly3J4QYj9zU
	EK3LbGY5BJ8HsHQjAnhbQmXo/sOSGw01MlV+CZKw8TYrrY1sRBuOg6sfOza+IXavOyMgvmh5vbS
	MQWvoxJW5X1DHOrFuUGhuqslx+FK4SH7beycogu4FG726cLMf/NoHuk3rC+ClvjR/EtbGoX1DNI
	ZQT8JEKbuXYhG7c6skWS2Z64iK4bqrjKp/fZtXPlvouy4ZZnSeGw/gedLrpGcxYNnqp1Nxb/71K
	pTPyYwkrHIExv+LPI4S7E
X-Received: by 2002:a05:600c:350e:b0:4bd:b5ad:cc74 with SMTP id 5b1f17b1804b1-4bdcf85c52fmr39421485e9.2.1797942835255;
        Tue, 22 Dec 2026 04:33:55 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb1056a43sm266809355e9.14.2026.12.22.04.33.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 04:33:54 -0800 (PST)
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
Subject: [PATCH v12 00/05] RK3568 NPU device tree support (DT series)
Date: Tue, 22 Dec 2026 13:33:49 +0100
Message-Id: <20261222123354.89289-1-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_043357_365236_6CFAC948 
X-CRM114-Status: GOOD (  13.93  )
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
series ("[PATCH v12 00/09] RK3568 NPU support for the rocket
accelerator (driver series)", sent separately to dri-devel) does not
depend on these patches.

Fresh thread on purpose (b4-style).

Changes since v11:
- 02/05: commit message and the rk3568.dtsi comment now reflect that
  the RK3566 has an NPU too and works with this driver (Jiaxing Hu,
  TaishanPi 1M), but its MMU is a v2 revision (rockchip,rk3568-iommu)
  while the RK3568 NPU MMU is an earlier v1 revision — so the nodes
  stay in rk3568.dtsi and must not move to the shared rk356x-base.dtsi
  (Dragan Simic's and Jiaxing Hu's reviews of v11, 2026-12-21/22;
  rk3562.dtsi does not include rk356x-base.dtsi).
- 04/05: the YAML comment no longer references the driver series (the
  binding stands on its own).
- 05/05: added a Link: tag to the Rockchip lore thread documenting
  why the NPU MMU is an earlier revision with 32-bit DTE/PT fetch
  (Diederik de Haas' review of v11, 2026-12-21). All other patches
  are identical to v11.

Note: 05/05 depends on the driver series landing 09/09 (the
rockchip,rk3568-npu-iommu compatible is matched by the IOMMU driver
change); the driver does NOT depend on this DT series, so the DT
series can be applied after the driver one.

The whole series was run through scripts/checkpatch.pl and
scripts/checkpatch.pl --strict; no warnings remain.

Same base as v11 (v7.4-rc4; also applies cleanly on v7.4 final).

Verified on a Radxa ROCK 3B (RK3568, 8 GiB) with this exact DT content:
the NPU probes, powers and submits cleanly, conv2d-cal int8 maxdiff=1,
MobileNetV1 int8 top1 match, 0 WARN.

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

 .../devicetree/bindings/iommu/rockchip,iommu.yaml  |  3 ++
 .../devicetree/bindings/npu/rockchip,rk3588-rknn-core.yaml | 15 ++++++++-
 arch/arm64/boot/dts/rockchip/rk3568-rock-3b.dts    | 16 ++++++++-
 arch/arm64/boot/dts/rockchip/rk3568.dtsi           | 38 ++++++++++++++++++++++
 arch/arm64/boot/dts/rockchip/rk356x-base.dtsi      |  9 +++++
 5 files changed, 79 insertions(+), 2 deletions(-)

-- 
2.39.5


