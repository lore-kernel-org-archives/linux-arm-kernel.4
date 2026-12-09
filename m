Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F37B606A334
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 10:41:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kxHdyXXm;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WVOhz5Ci
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=K7D29y6l9iSfoshGegTlLPhlwpKrlH4XDeSPHgE+QpY=; b=kxHdyXXmNOLt73/XK5YH7s7sRI
	z6ALikZNYmst681rU/OYvCn3K9vvmJCwtO3NE9KkpFJO8sgP66LMClQFNkIpmT5HgZROoE/r38vz5
	qH1/aM89UuBoUIv/1qGNKbCtZU1D+VXmZQNO19NG1vuqsK83Ot1XPU5VjjlMvrCyljMjGBt4CkitE
	Uq8ZxXygNeLudkp7jmyeeJx26EV+HqnoEsih9Y8/TCwQndp5BbTgkMqaQnFTxh/9Xo8jBPb6bPVGO
	FZfN36ldZIbY1xO35jCplMdihhx9NIpgOcHza7AjUF9+ka8WnsytOHcxaSc+24Kzzos03swsh8yq7
	0jN5O69A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbF6j-0000000Bc0c-122z;
	Wed, 09 Dec 2026 10:41:09 +0000
Received: from mail-dl1-x122e.google.com ([2607:f8b0:4864:20::122e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbF6f-0000000BbyO-1lPM
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 10:41:07 +0000
Received: by mail-dl1-x122e.google.com with SMTP id a92af1059eb24-1b5ffcf1681so576762c88.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 02:41:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796812864; x=1797417664; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=K7D29y6l9iSfoshGegTlLPhlwpKrlH4XDeSPHgE+QpY=;
        b=WVOhz5CidQILBV1S9MtR2uDrnVMeZ74rNDaAOPPTJ2vLIKpgvZhJJEWzi5KzmF7VEL
         yxY26yWXp2Dwd5Kj5YIIZ3REuuvM0IkYKGQcRHTmYI2syvH8C4gdScFe4WR7T0Ty9WAZ
         TY1JgbLVBJqXbJ8qp5LWaZUbEJfgyOD8njZVRPzx+j+IWhK4Yy/jCimQ+8S3ZnMiXa9C
         J6SKeVCAG/g/OHl5UHIw+bFzpO4noXFEAIsnKbuHABiKQ8XMphkriUPGyyrQOEXYjFuY
         p1fmoADNxhfsPoVlAVGY+LxTEFBgdJ/18jrdq5sj0tiA0URJlGwtHtc+JRVpKYQHlBIz
         Hx6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796812864; x=1797417664;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=K7D29y6l9iSfoshGegTlLPhlwpKrlH4XDeSPHgE+QpY=;
        b=vkJC6BlZu+mn1kIXikmOhE8Mae+X7sanhy9nAUA5yhr9OjiswlCe8S2RccuG38wpYp
         dmgpE0rJ1bZXAtRW0YY8YBiLlWiAuRidF8MyxL1cnAYT3/a78iOnMbBJbbc5Cq25soYw
         a18kzmuLZK/LObiB2cOMllBbu2q+xF9xwuHV+XnPTx5EN1wqJLChvLwAhsVzSb8WSsxN
         3nsACmdNNO6Eo+c1PwyyqnrQllqJZL6WmJQmoWVAcg6Ni7dzVMvesKnk9hM8dI8h7rsf
         z7UJwKZHOxobhU18jlxiR84V/FUwFLT4k/zkAf+KSKBc3eBWrBkpF6atg7qbfKM52vfg
         C0Zg==
X-Forwarded-Encrypted: i=1; AL+hErHd4laiLqAVkhl8aPlW+wcrcqCqF8PhEFnGnhRZLkRt8qkwnTRVnxIy6kTE8nTkhbO8GGUGALPS2ziwR710lkn7@lists.infradead.org
X-Gm-Message-State: APuU4Z8/nP3y+cr1EYMaBcRHdNF02MxQ0cO68+VF0KJ3p3i+o37s0j3f
	Mui4qXtTrvRPLL356EEVPKlWxIiLBmtaRaxT7pZDkupCWHGsyljXDvkt
X-Gm-Gg: AZFdTZc99A4wrkHU+32dBWuvnjFcReDg0Ke70ZRamyrz4ZBFjHV1nm/9VifQE9yIiu4
	2nT6bcQzqCDt9vLC6398/vLmrkEfc8c4xh1uGXI6MpKtf57bh37Pdu+/vMjfZQTN0vOiH6kV86U
	IKBoANih/0oE8DMspTRYeFy9H6rEVLJxf4YYu8/SVvHCkLbGlKB+HR4gWjA3DifScQ3VXi/SUlj
	H/v3ncbwCCUZpmwRYM5CWyrfjGg6NZljSh1wN+t/V8L505pQ7My0EHciypPzgulPxDUzqwkXLSS
	2DlWztRmM468jCxPRkT3kI0FGjBTdwu93rM/ju9AdO1HzPTeX7tsNeHrv9h0bxq4VAagNorw/IB
	PLuf8wlTRxdigiX1DHCJIUKyG48mOeRzwKwF907LK2Dz4ChsA+xI99tOd6hzkwwHgOYig4RoDLX
	kMbLoebGQ298wS60dWSTCHhrbdujEXspqDjcM5yX1R/o1lpsRwHs5bvj3Jvhkhk8sTrWEv2+ndv
	D0MXBjypkjndAK9MyvHj+sblg4USXq7dB3WRauITtW3BLT2NiMTmAQzW/KMQSduLY6xWhRugAQ9
	MoQzeNgLtmt9qqm/OulH3Yruqw4SfqO4vfcob9qROIGAwMBDVD7YTbEsLciU4Hz4GEVmTtmuYRM
	PdygQ79e2m8HS2+BPPJ5zqyg1qBNh815hgzZCDn+1UdD5NdU=
X-Received: by 2002:a05:701a:cc84:10b0:1b3:ad63:b9c2 with SMTP id a92af1059eb24-1b5fe84d2b8mr1632112c88.22.1796812864008;
        Wed, 09 Dec 2026 02:41:04 -0800 (PST)
Received: from localhost.localdomain ([2804:1b2:aa43:7765:423a:731:7698:85bf])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe6b4e7bsm6933158c88.15.2026.12.09.02.40.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 02:41:03 -0800 (PST)
From: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>
To: Vinod Koul <vkoul@kernel.org>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Maxime Ripard <mripard@kernel.org>,
	Alastair D'Silva <alastair@d-silva.org>,
	devicetree@vger.kernel.org,
	linux-phy@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 0/3] phy: sun4i-usb: A733 USB PHY binding and OTG bus clock
Date: Wed,  9 Dec 2026 07:40:22 -0300
Message-ID: <20261209104025.84201-1-vinicius.eduardo.pedrosa@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_024105_470529_B2DD77C1 
X-CRM114-Status: GOOD (  13.90  )
X-Spam-Score: -2.1 (--)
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

The A733 PHY0 control registers are behind CLK_BUS_OTG. Alastair
confirmed that accesses to those registers require the gate to be
enabled. Following Rob's review [1], patch 1 requires a third "bus"
clock for the A733 compatible while retaining the D1 fallback.
Patch 3 enables that clock for PHY0 from phy_init to phy_exit.
Patch 2 is unchanged from v2.

I tested USB1 on a Cubie A7Z using two lab kernel configurations,
alternating six warm boots of each. The previous configuration was
the stable lab kernel, which uses the D1 PHY setup with a local SIDDQ
fix. It is not the v2 series as posted. The new one used the A733
configuration with the v3 driver changes, adapted to the lab kernel.
The onboard AIC8800 enumerated at 480 Mbps in all 12 boots, and
bus-otg remained disabled. No cold boots were performed.

These tests used a lab-only DT, not the exact upstream DTSI. It has
an additional pmu1_clk in the USB PHY node, which isn't in the upstream
binding, and local PHY tuning. With the required "bus" clock removed
from the test DT, the PHY probe failed with -ENOENT, as expected. The
USB1 EHCI and OHCI controllers stayed in devices_deferred because
their PHY supplier never registered.

PHY0 was not exercised on hardware. The PHY0 clock handling has
been reviewed and compiled, but not tested on the board.

The binding passes dt_binding_check, and the driver builds with
W=1 without warnings. Alastair's proposed A733 USB DTSI also
needs the D1 fallback in its compatible to pass validation against
the revised binding.

While reviewing the PHY0 clock lifetime, I found a pre-existing race
between the detect work and phy_exit(). I sent a separate fix for it
[2]. The patches apply in either order, but taking the detect work fix
first avoids late register accesses after the OTG clock is disabled.

Changes in v3:
- Require the third "bus" clock for A733 in the binding.
- Keep the SIDDQ patch unchanged.
- Add PHY0-specific OTG bus clock management.

v2: https://lore.kernel.org/r/20261116105544.669029-1-vinicius.eduardo.pedrosa@gmail.com
[1] https://lore.kernel.org/r/20261207203810.GA3287559-robh@kernel.org
[2] https://lore.kernel.org/r/20261208135332.2032644-1-vinicius.eduardo.pedrosa@gmail.com

Vinicius Pedrosa (3):
  dt-bindings: phy: document Allwinner A733 USB-2.0 PHY
  phy: sun4i-usb: clear SIDDQ before the PHY reset on A733
  phy: sun4i-usb: hold the OTG bus clock for PHY0 on A733

base-commit: 6bdfbe223ed4735073c299a6645ebd3faac3f51f

