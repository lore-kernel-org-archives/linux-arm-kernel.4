Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFA88606B285
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 12:48:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xLgc6ySg;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FMtk/SEa
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=Q0vybhLo76EByBrgDt+TmSPQoPVjYKDHSf2ZYUOO+RA=; b=xLgc6ySg1YM3/lzhEsVhOYUUTI
	XvXI7FVoifF5HhUJq/X1EtHj9Iw8u77thGIQ2+TeWUbnXyE8P6gBZE/VeSSlemTp7Ih9y+Y9GyG1G
	M9PO5O19YXUxdLOlsTckpOAfXm5USp5h/99s94xvoYxBDzOKic/jM9wp9xZGMxucG3a2Wl3KtCD/F
	tJfxKXwWN35b/Tsc9LwkVlGaiDJ1eLYeLlRUXt6lvgOCHCclbntjBryUmKHiZZF4kcixvWOQ+QmjA
	yn+IETzjAhi5JoadTIRE+/SdFSP/DZzpPldWQYJgI8FIiyIn1wEOfFZXGzzKAzVBcMXfUetaTgHYh
	8u6h0FQQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaY9C-00000005fwz-0PeH;
	Mon, 07 Dec 2026 12:48:50 +0000
Received: from mail-pj1-x102f.google.com ([2607:f8b0:4864:20::102f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaY99-00000005fwD-17u0
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 12:48:49 +0000
Received: by mail-pj1-x102f.google.com with SMTP id 98e67ed59e1d1-3b59bcb3301so2232220a91.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 04:48:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796647726; x=1797252526; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Q0vybhLo76EByBrgDt+TmSPQoPVjYKDHSf2ZYUOO+RA=;
        b=FMtk/SEal54nQ6wkAXGsCmbe9Y+ugm0jp7+0ovf+QnXzXKrUqDAbkQdEbJw3iBHHXa
         wlN+kkkKSahDW1j4nbg5n6Qvo2+E5YtS65ZUzxLr/dG7F9MnfLKqp+KqbZ21foh0M7b0
         NEIwftOhjkWK0KDWJrYS4ukekSPnbEgaUfvj0GJ2sg1n13k/PbcwY4E3kLGXSBICU1fy
         UtKCKkLELjL+mHWXEnYFN+neMFntxZ/MFmh6TwRg5/Z4nfr38f2Bxc1zKuAGDarrsTS/
         DvDkgxSeAL7t59Bb8LuTBnVaRK9gnU/D4wvrawt4HaROX+CoW+FUTcVlNKog7t9dWMZ4
         hI1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796647726; x=1797252526;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Q0vybhLo76EByBrgDt+TmSPQoPVjYKDHSf2ZYUOO+RA=;
        b=jSaqsTlW5su4l7AHqPEZRLnobH6j9cDCaeM8zfc3EzJcthxnl0N5arQA4I6BI8vf9r
         veajtICmqXEiCXwj6X8cGbPBLwx2VnZQMtr80hdh3N1yzfgL56KUq3RZc2r7FAzS/lxt
         c12yvmUfiHYGvoBJLYPjkVbwt+pVb6rv7UaqcrnP5F591/JdXzV7/im73ZKvnCga4bWw
         ZGgGJd2KZyBM1DtsNcAjS2kRPiilaeNs/Gw0b9ZfBXPtX8JnrwhfJqYAbWPtrx74GX0/
         I01FboL5Aw6FOEiani2vNmA2HuTvIHKGTHG+RpjsiCAJFnk+pez9Czmh+dA88gD0VcpZ
         HRCg==
X-Forwarded-Encrypted: i=1; AL+hErF5qBA1fC2Mcr8wVpXvgFQQNN9o0e4akElA94j5Q/GU3i087OKseAHsfuf72u1n1EdvWkECgGUftHiZJlKiXzgr@lists.infradead.org
X-Gm-Message-State: AB4q+uFTQUd8+IBjr1wvuyJc2famI56sxxofWjQAbdhXmXg67g+7u6Ke
	HJnF/ucy7AwEqSINCSRkMpZ5xF+RBt1JpcZ/tTKJeSM3GsGJFQ82B3MbgNS5lMoj2EQ=
X-Gm-Gg: AZFdTZf5uPuXUnd91cudcvzRDJLrINj9ToY7iPqcGE+LEyQhBdieeYyQjNSVQ3nSqOH
	62/AQQdRIv4FWkPEEKuJkWN9VHlL90cstBVU9gF1fJTOrqCx/qVFx3TNTen2oNcjvfKp7gBhi/t
	l8FmUtfa1CZQrprs5sxcTtX+QML+7Yxqk9rPuf4uQnvz823Qs7FmNTOkqwyTo2UAT1NzH6h2H8c
	x7aVjETxpp+meU8DgR8x/bJ5oc52rNkepr2xnGQXdjqCKzEljU+UEiVqqyK2YReNbMi3j8+wx8r
	C9wgR4b1d/dYdY7dJchLoyzmaLOrk8OxE3vrqOhF8PzNHViKH1pRJaSQFWnymD7YNxD8z0xIHXi
	HMNb6wFC27RXJSOvCwV3OoOp4DSonoLfMeJxC3gvARVPR80dmDW6Ip4Gj14LcdCgt8jfCP0hseJ
	rmvc2gQKP8qtO1DDhhOxUL0CfICEgPK6K0vQa9vOHq5Sj9eNcZ5af/lJkW/MdJn3mzPY4A3DR0H
	TNNI/Dll/j7HLTWJ7z2zaJjSm7MNqPQePmbD7yM3H87UYNBy8CP2ojmeo8ieG9Gt2kE5atzuTst
	PzRYIT0xvLeQEMqcFqH6OT6eVuIiJ0OZfz4eZEo=
X-Received: by 2002:a17:90b:5190:b0:3a8:3f1:25db with SMTP id 98e67ed59e1d1-3b5cba76899mr9740622a91.16.1796647725769;
        Mon, 07 Dec 2026 04:48:45 -0800 (PST)
Received: from arch.localdomain ([152.175.35.92])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de128bf1f0sm5925705b3a.22.2026.12.07.04.48.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 04:48:44 -0800 (PST)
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
Subject: [PATCH v3 0/3] arm64: dts: rockchip: Add Meibeike BeikeYun P1 support
Date: Mon,  7 Dec 2026 20:48:35 +0800
Message-ID: <20261207124838.434594-1-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_044847_309215_CB924220 
X-CRM114-Status: GOOD (  13.17  )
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


