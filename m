Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0270C606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 15:13:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=w4hHjRaE;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LSNzOtZG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=RSJVMNuW3weUdO5entK96ZU+iR7o2t9x+wYiL23J06M=; b=w4hHjRaEHMbrPCkZDMd3mjUW1U
	pJ3S9HJ47iaf0A27U0dxJ75wq4SdFXDt3deW66JUkkYQI/LrM0XzouUrAIxr52BPd3uZ3ljCMPLlU
	U+8topXO7ZBwmxc5Hoz3XcEZXtF9AdwwZTQddZlNTNIxCWqUT5H0YqG0wwaUdBrdq2mPzMBSwCQag
	jGryb+4bkLkobhA1OmADGAfp5w9UWwQ4bACEPwGJfzC29Qssar7kSfOO9l+Ihx4CmRUWLvvr+fCCX
	2/fiN/QfNzFmqXwRS1YB6nAqZ6D6zav2aAGWP8d56kIF7AWoBJNXTvXN3tuJg7T4GWVPbv3b+LzwT
	45LkhDZg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xff4N-00000008LIH-1CjP;
	Mon, 21 Dec 2026 15:12:59 +0000
Received: from mail-pg1-x535.google.com ([2607:f8b0:4864:20::535])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xff4K-00000008LHa-1ukj
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 15:12:57 +0000
Received: by mail-pg1-x535.google.com with SMTP id 41be03b00d2f7-ce1525052a1so1735119a12.2
        for <linux-arm-kernel@lists.infradead.org>; Mon, 21 Dec 2026 07:12:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797865975; x=1798470775; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=RSJVMNuW3weUdO5entK96ZU+iR7o2t9x+wYiL23J06M=;
        b=LSNzOtZG6bSwd6uZep+NjIPcuwVQWkHv8VS31X61S+WBsySsmo2fwZSxlnLVI4+pSm
         +uAW9salssJ+teAAXGaO+uypHvyl9upWGuKp/4Dt15I19ypDEB/VHwdpTobZZZBQVbF/
         97HMI9oopsrxJrNQDCjtW1cLC0Xh983iQW23zafDRAk/KCP/wG3lUow5vpVFDNndPZTU
         Pf5DdIEH2BCUFRmIHJ4X8zFiDUFo+aVmNi1S+RkMDz602dKLCd8gH/gedUq6y+G+q4Q/
         cJRPyvN8Baz5/qDV+N4vVWBZUGyPRtuxqSL7nemaAQQ/1oRZ7q/x5nF9jnopB7VRNCno
         ocGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797865975; x=1798470775;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RSJVMNuW3weUdO5entK96ZU+iR7o2t9x+wYiL23J06M=;
        b=E4zugc4iyjie6v5C1forK1mnH+Nw+pebD5/2k/fFRhqD7o/kyV6/tiPUKBUMrZqRDT
         49Cb82MA0ZrVXpDn/iD8rw4x3yyf23qsjZywY+ymDqEDYfIQUu9ug4Zy11CIjz44rmaP
         uzsl+1lYXtOst53ISvUzKigcxLB+hUVv2m6Kk1BVJG4uOcrFIVBMAY6hwyFctJcormfB
         np0eJz3xP7IGiYIaRBofxa2PyL9TTxCDWMBNmn3mjrDeFxdsCRBupLQLE0Du9QF63qyz
         tn//kAjbwt0V2/B3sLoYbQwVp1de2yxwxvlkD3foSaAIRoOhqd/3nvSInfbZjtX3mbcr
         81Fg==
X-Forwarded-Encrypted: i=1; AL+hErEJZ2upnIFVvHW7Up9zvK1CLsO/w0WXm2bOu92ZpcuaQ/z7AdyQ33icLAZtkk12OHRB13rwYCJtP9Yov93UlQdV@lists.infradead.org
X-Gm-Message-State: AB4q+uGmB/4fwEtcdsXqO/T0nEmjB1c0khyGQStSMoXLo02IiZNfXc+m
	pPKLAAAa3q1Lni594PzBSTUR3COt7/hchwuOpyuaTe2q+Gjt7n3OinaCa4FtRsH3vQ5mmg==
X-Gm-Gg: AZFdTZdwW3mlnTcpOBkIutBrlwRUZQyQxnd2GbRfc0dMlOyShUy/oBrhtBv2vXcVU6R
	rKxUqXSyaeufrBW/10NuPwlW7dVjEDcfuyvWN8vLu342WxGQRhCmI+ArrSNJ4u7EWttuozLzoY+
	r73s+vsoWebNM6D/6Q4m/2FbEnJ9wsP54KqZzfuC0UmAsYEQ8fxOvLXX4wEH3sTXfUtJgAOcBzN
	fSBrLezDDq7HF7teoP8M/JQlhtNoiNvpjHfFUfBBFLTyRUcaV+0v/jNgiQZvvN3RZECb1lLgvjs
	EY3uOgGgu7lOwIjFddd1ZM1JCKnE9mgMq9BKInKDOlMMqQHlMzSkhdZtauGqjHTlDr5xxww52To
	YFE0aYQgIUp0RPXSaMiW6P60ICOxmd6s+4SesXa1jD2NCsot50/TScXsxeztv13HyaeVO2wH+4z
	d/YO9GAV4NxqmgmHfFEs7OhSva98Bt+igVWW9q/Hk4IH0yYhC8lMuaHRbh+xo9kUR6RcPxATkOq
	8TDLiTNzt+NYnTLYy1r7VVKlUsw740+W0oP5zCydS+Fi15ZbGx5ii4jeaNgYW1t/FDOZnu6LrTG
	WskPzOEVhZOaj3zx6xHi2tRVZhsHWxTsYlKw+UAbW7V6AQXT6ZeR0TKbLhtb9jOV0doPxKNqCci
	4eSwbmXP0LbPUOKP5XBhWE46FfldsIKNgmEy1D6NceNmHYAQ9JLwSIZl44hMrHcqRZAasNSTf5R
	vIfe4=
X-Received: by 2002:a17:90b:1648:b0:3bb:72b1:2444 with SMTP id 98e67ed59e1d1-3bb72b124famr3725469a91.62.1797865975295;
        Mon, 21 Dec 2026 07:12:55 -0800 (PST)
Received: from arch.localdomain (ec2-43-198-225-241.ap-east-1.compute.amazonaws.com. [43.198.225.241])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6f38fab0sm7749447a91.1.2026.12.21.07.12.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 07:12:54 -0800 (PST)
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
Subject: [PATCH v6 0/3] arm64: dts: rockchip: Add Meibeike BeikeYun P1 support
Date: Mon, 21 Dec 2026 23:12:44 +0800
Message-ID: <20261221151247.245950-1-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_071256_499565_243BCDDA 
X-CRM114-Status: GOOD (  13.13  )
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

Changes in v6:
- Use phy-mode = "rgmii-id" and drop the MAC tx_delay/rx_delay
  properties.
Link to v5: https://lore.kernel.org/linux-rockchip/20261212082629.81478-1-jerrysteve1101@gmail.com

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
 .../boot/dts/rockchip/rk3328-beikeyun-p1.dts  | 253 ++++++++++++++++++
 4 files changed, 261 insertions(+)
 create mode 100644 arch/arm64/boot/dts/rockchip/rk3328-beikeyun-p1.dts


