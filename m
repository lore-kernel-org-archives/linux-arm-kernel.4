Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CC75606A334
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 14:20:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=06mU0y2U;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h7rSJDFS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=4nlJRfnj7/ZvamhYbZhZ+LXeXeTzgJv9hhiJ+wM581s=; b=06mU0y2U7azCSI8/7rzv0espbn
	eMSAUFbRiwFpyQAP16tDAX5waJPvuNvuCJ/6SupfGo5J121cqMC8EB0aP74aWi907V1NbBfnQVUGo
	yxA2ljjsHMF3vwh4Ltyvl9URVcXBHs45jc8QfWdynjRXAoRnjHwbhfzGK+oBYkKUALX2jH85LD042
	xNGhPnDsp6D3wSFc0IWz6aBL105cUiukoqWa3EsgkuLrNWSv1IJzPpCMpuGcg9G2rQVJXWOGga6MF
	KT2hqZKoRq+p7A6iUDw4e9fxi/aEQT7tQe9CZk3IGV/DbioxCKJYt8o+j+1ERXDTS6q7t/VSnGsAQ
	aw9aeYGw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbIWy-0000000CEqS-0ja5;
	Wed, 09 Dec 2026 14:20:28 +0000
Received: from mail-pg1-x532.google.com ([2607:f8b0:4864:20::532])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbIWu-0000000CEor-3GMP
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 14:20:27 +0000
Received: by mail-pg1-x532.google.com with SMTP id 41be03b00d2f7-cd69954c755so626278a12.3
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 06:20:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796826023; x=1797430823; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=4nlJRfnj7/ZvamhYbZhZ+LXeXeTzgJv9hhiJ+wM581s=;
        b=h7rSJDFS8IY82Ct6gvVcD0JrgDKT6APAqgc/OI6j1rEF2KLSjPeXxZnsyJXdDPlM0x
         iE4NXDtIGj7KcXz5uZaM0FCSdRRMBXBt1hrPS2xyZGwhtvAkvdxnELNaOWCwLIUHMHc7
         CE4CLIM5ckGsx5v6WALwNKwhrNYG/ZCF2ot+MoYnEJl93gUo+2RCsxpMYqX2wsL3QJDS
         IlbpD7y15n0lfV89A+ZFt7mZWc+swL57v1w2MDW8jsrlBBrWTDu5dT4y6Llg45FKTC8l
         qkOO5yVdlEN1kmRvRhuBiH4r9CSXwbGWysjGV88LJopud4BLVEoBL4Vr5qhpcROIdW0O
         QgAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796826023; x=1797430823;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4nlJRfnj7/ZvamhYbZhZ+LXeXeTzgJv9hhiJ+wM581s=;
        b=Z1R0LBvmPh3d1yssfhMf6W5Xq3KyqkAXmqweB5W8yQJ2mi5vMvhtMX6fdteoHT+IjP
         oCccikI4MEAOD3ezxBEcKcIiGNeUog+rQ0898FyhWDZPLHhnl+dGC+LbzdIidmNN7O+J
         +6wr1ZOarN9WrRv8K4IHzQ7aN7399hp2eMuDlQl7pmGEUEsfy7CSJ/J+afqnSPpyAfTZ
         pUitkXBVXcokIKTFRJmB6XsSG5t6qlv34oiUosmOBCaCbKIUejGRFUvpMB+8HE2Q93f+
         SM2/O4b1tO+5lNdCytl+nDqysIoHXbWPWZ6Nt76oURnxhPyrVHzI6b7Y4Drd4XDU2x80
         N4VA==
X-Forwarded-Encrypted: i=1; AL+hErF79hgfU2uN2w/mhxSGQ9bmus7t6PyOnGwcxDaGlj2lc3jzoNzcKdFJxV7LYGtNjW5lUOef/JFT8T/iLMISAetE@lists.infradead.org
X-Gm-Message-State: AB4q+uFRGtbZSi6SqIRvSAIzEyT5NZI3Y3M17OP6Fh1wAvT3aKPyX+vq
	vSkMg2kh95PlAI3KIWybMczvF6C8VwaO5naLQmIon3Fvqb34VQG38i0A
X-Gm-Gg: AZFdTZfM0vPqbO2actkAX0dNRpdZMUV94TeAtfqXb74tZ0Ody9ygfPzpApz0q9sHYm1
	eVlWehtDeci+s4vYahtzjeBbIBY28zxcJov62FE9DgWm+Tmf0Rb6lnoTDbOnYck7YAEf/bexZ4G
	aP12TIKHFPIkDhY5oRyyowMB7u1j8IJCw29MxreVsumdfOpbwscC2IlrhZDcz1whvYFAgJGQ2Ih
	BCYY55E/IoSQ6LLpymgIL3tbybL119d4ygMCMM8q1Gd4AG3o8eRowMHthG9gReQW/t80PWOJxOa
	g65nTIOo/nbNpfEkSeUh0reu1oUNB9zvSZBaykhZj1r51udkYrMU6U7Reel4Z+y1jCVbRzR2EHP
	3yYiGLU43a/AgyZ5um683glj3urUonpA/bh9TTmE1MX8ynGP7mEyv4TMnRJW8wyZp5PB8IHMRN4
	U/6YIi0SqXBqyMPh7cUp3FAVMpUQcgAwRX8BFcgEpef7hwP7pD+pgE6RvGoHIAcqQxYPVoaXpvM
	al8FaShKsiZAlTJpuWeheafSAYdBxrspE2h6CcEjLoOcRU+d/ofLlbBUbJDkQGLynepduZH8AEk
	o8OP3abx5ZvuiRZ+jaUil0tS186oufyK5Ii0qyULWkh5dbGxzgn0MmqVXQjgWM/IYDjKmgdarQa
	8wMCZFUEFBT9L73w=
X-Received: by 2002:a17:90b:5803:b0:3b5:c67f:1aad with SMTP id 98e67ed59e1d1-3b86f35a6a0mr3457000a91.21.1796826023260;
        Wed, 09 Dec 2026 06:20:23 -0800 (PST)
Received: from arch.localdomain (ec2-95-41-72-88.ap-east-1.compute.amazonaws.com. [95.41.72.88])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b884cbb83dsm2353790a91.13.2026.12.09.06.20.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:20:22 -0800 (PST)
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
Subject: [PATCH v4 0/3] arm64: dts: rockchip: Add Meibeike BeikeYun P1 support
Date: Wed,  9 Dec 2026 22:20:12 +0800
Message-ID: <20261209142015.722249-1-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_062024_820797_BFBC93EC 
X-CRM114-Status: GOOD (  12.76  )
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
 .../boot/dts/rockchip/rk3328-beikeyun-p1.dts  | 258 ++++++++++++++++++
 4 files changed, 266 insertions(+)
 create mode 100644 arch/arm64/boot/dts/rockchip/rk3328-beikeyun-p1.dts


