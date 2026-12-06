Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE32E606A330
	for <linux-arm-kernel@archiver.kernel.org>; Sun,  6 Dec 2026 03:46:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LL2+DU15;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m/7yRuHd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=rKpXOHEPduPjL2Gcjt0TXwZfTz+yTCeTrzJ758wWSRc=; b=LL2+DU15/CnmRrw3e1y1ntriYc
	P9cEV6/Lr4Kp8NmeBA1Gggxz3XKAvGTMp6WATwozqZ1pSdpLaoI55lIwlv/AQ7fO7ifvZLATRc5+Z
	G5ShXCe+UkHmqkl7ZRThLoD55InrOqFi5+83p74CCRFBkyDwqZuWU2XQ+h5/mtgLdQO3EiZbXyTHj
	t8YxMPaZ1IFtmzNrWq4+Yu4wvycCZPVP2x675tVhqgr3aCDO317JMtKASB3k0w1dItES4HkIgjz8w
	h33UZr/gBdvPiDhZqUGZg2yVVCaLBElHkPNlqt8xbtbAxzfECsvjSKuxMpcON3udZ7YQtQq24bTyX
	p0wHt4LQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa3CJ-00000003CFD-0bOW;
	Sun, 06 Dec 2026 03:45:59 +0000
Received: from mail-dl1-x1231.google.com ([2607:f8b0:4864:20::1231])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa3CF-00000003CE4-1FVF
	for linux-arm-kernel@lists.infradead.org;
	Sun, 06 Dec 2026 03:45:57 +0000
Received: by mail-dl1-x1231.google.com with SMTP id a92af1059eb24-1b5d5f3d5b8so2309851c88.0
        for <linux-arm-kernel@lists.infradead.org>; Sat, 05 Dec 2026 19:45:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796528754; x=1797133554; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=rKpXOHEPduPjL2Gcjt0TXwZfTz+yTCeTrzJ758wWSRc=;
        b=m/7yRuHdtMihiC2p18QfA7A74o1BZYkGkxT+wtg0ABxpTsIhLGfxTX2qZikqHHa3B8
         NtEgvRXg/xy0E4HLlLjLovWiv3llZttx/1+RrEptgTJtmDwhrsnkq9thN6rdeJPTVTzG
         Q05UHqpdTFp5nI49Bq7wUREIWCO/DFdKLocOZLR2EfzFrVCVR8hD3DEvPdXttNR/n5NX
         fBazM8iBcJSiPXxD+htVOfhuGnVkDl5WQQ+zi/rMW5kKX/5zejm1+B69eXGIT1CUzjT4
         F6dTrpYdYbTBnZ+Mo9DNT/u5w98vnlYWj/bFbA602wGxB/4AwjleCLKOh/Ol98UDwiK7
         AhsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796528754; x=1797133554;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rKpXOHEPduPjL2Gcjt0TXwZfTz+yTCeTrzJ758wWSRc=;
        b=mIW/9zI26RfUHuMYFGfvxwxOIKYCBHpJq2/XR9hSnQQn9uI0KqW2kr1KGh+m8AMGKU
         Hoj4aDU9f1gL0Hp+0wtyviCeR4XVgLh5k4MvxB1naDLA3kZPf96IkScI1ZOIx1UoD2sP
         eVePrU/1c437/orpSKGaNYklLBWzageNgeA+ssY2eoMb/CEPj+BhhJwnNSOcq6PdQTqH
         nhxo1zcSJVf0USR6k+wUWIieJ5UxoaxJgvO8rj7Mj6M/ChdM1GK+ohW36U9kjWaJyMPd
         Gpal/T6SACuuFH8a9ZViNadltCBA+OwyHM+F9w2o0IrevY/I1u3ORljYIZ9D/gI3QmIM
         RnWw==
X-Forwarded-Encrypted: i=1; AL+hErERQRCosODlAoLeH/NwxJ76kuDSIK1X4L1o8zjUaXWuxFwrX+KqOq1aaHh/saVRD2MTUa2lLCEmapzKDadSc3FK@lists.infradead.org
X-Gm-Message-State: APuU4Z8N3Ian8eyC9zs2I5Xn8zcC/tq8Y6twTGK0w3Eftak4UH2lQpyx
	jGIyySiuq6iALu2ESb3sOWNKirn3OYc8i6emluw4bPmZWZOAL+11eiwbe/7iB6VF
X-Gm-Gg: AZFdTZcD19CC/dWtS1j9OWScdXcD53371lPRdrEsOqQ/bRLKVI6IGDI27WG9IB/LCCQ
	qHPqj3j4cqPEhX7K5IBJ02lpMFF9P8Kz8gZkXuv8TRYd0uUpjnauBf+BRybKJHGj/S1yT4Olj1u
	7pcgQPN5aVBEmgog0ri2xhFBLIuC00qthAMFROyZpEPhRqTRQw0XfUCzvplU77nWhT2s+9y1cND
	Pf+1YYwNOlD14x1LDBlgnv80XHL4/FBEEir+aRM/yy5SabdUKVi0BdsTpLVnsqlsH9ZqKqSojpO
	2Y68TlDTo0L5wYfuTJKxvLK8zB6SP9nhIKYe0f7KRRafY2BX4mspshYichm3dQx+n4ES5Kbk26L
	lMrYyq2ugVs5H3LxL/V5C/vvRA564vMoTy9t/X6iZk9PWZ6hXprGgReugQDVK7koSgzHM4XLu15
	ApKBfztGBV9AHCFh26e1TP2WirHl4265W7/bi+bfzoLysptZnpX2psA5AtBoT9oNHZ7wUFWojnO
	J/6rYBiPKKTVomp28J80/9nD/2M9mTO8rwjOxGlehKjYRZUCJu8tGyFkoo7tHYZrol3JxVMYJw/
	/uiQK2zCXM2zx3+EEWgMqUsW0PXxZyj1etbMqQ0=
X-Received: by 2002:a05:701a:ccd5:20b0:179:a1d0:be39 with SMTP id a92af1059eb24-1b5d724773bmr5484924c88.29.1796528754132;
        Sat, 05 Dec 2026 19:45:54 -0800 (PST)
Received: from arch.localdomain ([152.175.35.65])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d64706d3sm21586625c88.13.2026.12.05.19.45.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 19:45:53 -0800 (PST)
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
Subject: [PATCH v2 0/3] arm64: dts: rockchip: Add Meibeike BeikeYun P1 support
Date: Sun,  6 Dec 2026 11:45:42 +0800
Message-ID: <20261206034545.183825-1-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261205_194555_375668_6AE0A7BF 
X-CRM114-Status: GOOD (  12.07  )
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
 .../boot/dts/rockchip/rk3328-beikeyun-p1.dts  | 258 ++++++++++++++++++
 4 files changed, 266 insertions(+)
 create mode 100644 arch/arm64/boot/dts/rockchip/rk3328-beikeyun-p1.dts


