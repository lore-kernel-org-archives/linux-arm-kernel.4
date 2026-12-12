Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19608606A330
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 12 Dec 2026 08:26:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=q94A0HYl;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GBVyxD6c
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=9TzQmL/Ze2wIKJ3h+j+mgTeP/W0kalJ0iDuHOYMIMDk=; b=q94A0HYlo/wGfKlJqa+zQ1/Uay
	MElYfElpAtlpd/sP6U0Ujg7fQB1xq6jdSiH6zQqR77xMT6Y1vb/37T+NR1S3cQCtJDtKvAQZeA9oi
	1w07+oC60ITIDE7ml9bzq+U8+ocHmrRCnVCiCAzD9YMz12CDA4f2/ZifzZPMlzg8oIlDmiQuJ4mN8
	DpUtVnVD0qA4sivnav3XyjARPKZ2SJtkYlINIOCamHvpD77DxGV+M4rMzaUHM3WWwNvNoqMEgg2xo
	LRX7DTTFWRfYglL3jmqmIEbUU/tHwgY5oechQ3bC2PjbXebIP9qty/RP/SBLBM7S/sBY3awV7P6Pb
	Qz3zNZUQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcIRF-00000002gsH-3JRs;
	Sat, 12 Dec 2026 08:26:41 +0000
Received: from mail-pj1-x102d.google.com ([2607:f8b0:4864:20::102d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcIRC-00000002grS-1LRH
	for linux-arm-kernel@lists.infradead.org;
	Sat, 12 Dec 2026 08:26:39 +0000
Received: by mail-pj1-x102d.google.com with SMTP id 98e67ed59e1d1-3b3fb193c03so753280a91.2
        for <linux-arm-kernel@lists.infradead.org>; Sat, 12 Dec 2026 00:26:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797063997; x=1797668797; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=9TzQmL/Ze2wIKJ3h+j+mgTeP/W0kalJ0iDuHOYMIMDk=;
        b=GBVyxD6cqy0dX/Xqo937eHDujrtQmEciSEdnfH9VGdPsuFw4KlmHfBBbKuneqUIFwP
         O7zK+9eg2EKgqIkNgw6ncrwCdj57WQNEtgkGVbuTWfDcxsKSsC/K00faGhK+VaPcGqIM
         R1rmUw9esL2Jjd/cl7d2aWzi3HCXXzILSeSmdxWpY1vH2znwS7ChfPtGuzxhfwrbkorc
         NK/w0p5m/t5KUL4gIGXTfNnV+u2NCV5EKM29VJMZFky4upsOhScS43JSdwfCNDPs+zf9
         7YDltPBeXuxxIdOI5o8THxlvG6UyExlFy3g64Z3xo4p3Q4aTmsY4t7CU77dBBNWbFfcy
         lcBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797063997; x=1797668797;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9TzQmL/Ze2wIKJ3h+j+mgTeP/W0kalJ0iDuHOYMIMDk=;
        b=vUGJzMcMRDt2GsXMF7TILV1F5O+ews+++ZTg3IOeGl5LypPhiyE5pf3Cdjoc366RQL
         vjodDWtivJSh7Rw9pnbTee/l4rS/wpj2B+3i/VE6NDj94fpQra8M/gK91VqAM9BG8MVO
         MXOgSxC8EikHztc2gaQzFik7CCLDxFtB/HyiDj7VFagfm2UqddQGFAUhqSwJzVCCXjLD
         FUG9vRSRA2oBIRPqjuOT7435yz82oZs017ziWHXDa4gBlzhLMe+dIzaL5Mt4qnKsi7lf
         ZiRWGs9K+8u5soSI/h4DJFzV8CDJhi93F0KxtDhaA6CF6f9vDB7gntpv0mvCTiAVjJel
         jIgA==
X-Forwarded-Encrypted: i=1; AL+hErGF+udW75D1SriowyJ/r855aACU93iI0xfdG+H8punXVEi/psKxY67COs/dmgnnp7qpNPm5dMvMatU4e8ppe1Co@lists.infradead.org
X-Gm-Message-State: AB4q+uHZEv2ZJS66hIuJfyxU4fMGpz5j1AbNUQiWLWNgxSW/CjZ/mqn3
	lEd8O6Bz1m4VOuccaVyRzgtYTG4OPv5KmW4Gl2t71MN5q7p//fouGcpy
X-Gm-Gg: AZFdTZcT+hchM0NRZ74DooByS+uM8IxnMyocXH2q+MrrLdqO4rrOYqHUeoDWeb4eE01
	h/sBTZMbGUT0qMiagfiLoAuBRsu+KDojQjLgH2mjQZM01tNQcShA5bAPQVTnY+3FiS4pXUD3U7e
	WPQeK0XHRIsV6bD1ovElvlCLm3kDozAZdxSizsU5GRFWwNJ73rzKbnUtaVRSQc+KD4y4s4YR3xe
	NDjsR2BQvITXtTy6iLmsb5dxoitIJT2sZftqRVlHCraXctp/r7t7jLVs85gSE7ewdxnW876RFCI
	uNXlxivPmhFRQjvOgHjIuMDe6QCDXO15+9C5dg/YPjwHTDYyH+UM5t2bkVy+Qb3pg+S9or4QkgS
	q2LLAqKGza7wAE14UylKOYKqsDkHpuc/JUYvISAcuz1mejxUrZZjpKs0UWVVgyjEprRgxIdOSf4
	mcH2CrGUHDntYDDMc6FRsJC7N4VB98sWCcqLg6OLbh+UtLWjjnSAGDkNmiRl+q2Rm4lCTQV+hJ0
	ss615Zou23GbVzED2h7XMVWXL/k6s3gwLBhWho5JRPq8nF3dMPXkxQkczUVqZt411cMX5tgIck+
	BzV+IIjoOEq5WmeeJWuTljLypifChIt7tJ0LLQ9UUHulMaowILHtZc2fWG50m7xnrhs1jeFybUd
	GeKw0SpQLd/pFr940OO22/gd7XlI0sbI66/5U3NqV
X-Received: by 2002:a17:90a:e7cc:b0:39d:f08e:e6e7 with SMTP id 98e67ed59e1d1-3b8e03f782emr789401a91.9.1797063996926;
        Sat, 12 Dec 2026 00:26:36 -0800 (PST)
Received: from arch.localdomain (ec2-18-162-110-22.ap-east-1.compute.amazonaws.com. [18.162.110.22])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bc3cabc9sm4125160a91.2.2026.12.12.00.26.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 00:26:36 -0800 (PST)
From: Jun Yan <jerrysteve1101@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>
Cc: devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Jun Yan <jerrysteve1101@gmail.com>
Subject: [PATCH v5 0/3] arm64: dts: rockchip: Add Meibeike BeikeYun P1 support
Date: Sat, 12 Dec 2026 16:26:26 +0800
Message-ID: <20261212082629.81478-1-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_002638_540770_295F9D1E 
X-CRM114-Status: GOOD (  13.15  )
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

This series adds support for the BeikeYun P1, an RK3328 based set-top
box from Shenzhen Meibeike Technology Co., Ltd.

The first two patches add the Meibeike vendor prefix and the board
compatible string, the last one adds a device tree based on unifreq's
out-of-tree Linux v6.18 tree, reworked to follow mainline bindings and
conventions.

Changes in v5:
- Drop the snps,aal and snps,pbl properties from gmac2io.
Link to v4: https://lore.kernel.org/linux-rockchip/20261209142015.722249-1-jerrysteve1101@gmail.com/

Changes in v4:
- Fix the Acked-by tag of the vendor-prefix patch.
Link to v3: https://lore.kernel.org/linux-rockchip/20261207124838.434594-1-jerrysteve1101@gmail.com/

Changes in v3:
- Use generic node names for the vdd_arm and vdd_logic regulators.
Link to v2: https://lore.kernel.org/linux-rockchip/20261206034545.183825-1-jerrysteve1101@gmail.com/

Changes in v2:
- Add the new DTB to the Rockchip Makefile.
- Add the ethernet0 alias and drop the redundant serial2 alias.
- Use generic node names for the fixed clock and fixed regulators.
- Add vin-supply for vccio_1v8 and vccio_3v3.
- Drop regulator-ramp-delay from vdd_arm and vdd_logic, their settling
  times are already described by regulator-settling-time-up-us.
- Add compatible = "ethernet-phy-id001c.c916" to the PHY node.
Link to v1: https://lore.kernel.org/linux-rockchip/20261205121507.52434-1-jerrysteve1101@gmail.com/

Jun Yan (3):
  dt-bindings: vendor-prefixes: Add Meibeike
  dt-bindings: arm: rockchip: Add Meibeike BeikeYun P1
  arm64: dts: rockchip: rk3328: Add Meibeike BeikeYun P1

 .../devicetree/bindings/arm/rockchip.yaml     |   5 +
 .../devicetree/bindings/vendor-prefixes.yaml  |   2 +
 arch/arm64/boot/dts/rockchip/Makefile         |   1 +
 .../boot/dts/rockchip/rk3328-beikeyun-p1.dts  | 256 ++++++++++++++++++
 4 files changed, 264 insertions(+)
 create mode 100644 arch/arm64/boot/dts/rockchip/rk3328-beikeyun-p1.dts


