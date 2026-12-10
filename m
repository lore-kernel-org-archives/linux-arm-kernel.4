Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97AA460A2638
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 11:26:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=z12mjVb3;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rkb2BPHB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=4dVmgcqePnYXqHpkwSykvTH2t/Zpc5QOvOwOYLUwYgo=; b=z12mjVb3Gz8BsLBuGuYkJIhk8V
	U+jpv89QnP4W7LWw63wt6XbV3J1Z8fwxowd0tNeeZqTn0EdpB3sly/CJvSA2jLQ0SbWp5NVtwPual
	42FP2fF2E4q8eXXe1jXuUQb1Yc7Qktr3XDkigFQt5U4QT2nTqF3j+eKhg3mS52l89Te4zUr9PKsra
	/8uTduLplaiJWbBhvAgSHYeazH/DTEckJFER0l8et64OtGsELCEx2jp5QSEwtlm0X9+w9Xw1Mx3qc
	hLiEfYKkoWeGainnan8QyXZGcgIgPGlm+FewIpvsU+V7QezGeBoqpkA2czApYq48Mfs+FHQIBbdIb
	g7KKMm9Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbcHx-0000000Ejjo-0Ejr;
	Thu, 10 Dec 2026 11:26:17 +0000
Received: from mail-dy1-x1335.google.com ([2607:f8b0:4864:20::1335])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbcHu-0000000Ejgj-3Uu1
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 11:26:16 +0000
Received: by mail-dy1-x1335.google.com with SMTP id 5a478bee46e88-38190551625so3119431eec.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 03:26:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796901974; x=1797506774; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=4dVmgcqePnYXqHpkwSykvTH2t/Zpc5QOvOwOYLUwYgo=;
        b=rkb2BPHBrPW0HHeMcedWRvLYxfs9/hcKTqErda+3anfEYEC8wGWCo51bo7MesoMCtT
         k4wWcTB34vug8xzgSgWR2DVKzH0gTtUCEN+i1xB4EVCubkUPGOYzHwnNvEXWWgP37oU4
         NDyv2qbU4aP5KkrJ5hQnCgr6LzwC+XGKDey10MAUZ6JxVzfZiTLJzjLkKiYt+9x58ae1
         2M9VlZkCQxdG4o925MUTzrZUKAQqZ/SHOG5q0EoO7x7icW6piIKwZrbVJxHWBpJRzd7t
         bVd4/nOKiwBgtcbR0+RmIdY0P5sOSHSg72omqkp3YWmaFhc7kRG1zk8meRlVeVeeu2AI
         re7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796901974; x=1797506774;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4dVmgcqePnYXqHpkwSykvTH2t/Zpc5QOvOwOYLUwYgo=;
        b=t1flgm8RWDz9LHi7oHl67/BMfFSWZJxPkIetHEMidSepoClMu3qrVAu+WYUUd/Jgfz
         JEhAkdueJwdfFEUy4o0jbkk0oCtgObPE4+ACZ19F9qJb/hLYvltBrvwt6Xy8XOSQR7Es
         YxuANLct4a99GaDh9SU1H81FvDOSlb9MdYp6VlTU3kDQV0Bsi5QeOp192qZ/QqvkwPLy
         YcYeeBDGITJtUbXId3kDJKBWGwiTKArgnq2gYsBpHq2Fjy+ql1MuAFADKyVlamH4mIS+
         R/3iIfw3KsZ3C9BIlOyQ3SLZhQokbZXHOjWZkp6L9ohAbDErTP4oPKbSr3rhy3gn+y+7
         /NEw==
X-Forwarded-Encrypted: i=1; AL+hErFuJ3PRf3EPX75XgsI0CSVdX1xHaWuPnIzbBPhpWysIAeC2PHDt9tCaUCZ/rD/8WpFxGUQ/cJvtS5aAEm1jN1st@lists.infradead.org
X-Gm-Message-State: AB4q+uHBvGYtPP8foyZLdrXXagouaL+Sg2ezRXnymfhJRg+sB+JmUZyV
	x46BQcuvcxZNy2f2mf+8LI+8QBDuG2fj6O96s7eSwY/OtahuD75WU18p
X-Gm-Gg: AZFdTZeFIil7SbzLErRy5tXDOmmFBRwTVl9PiTz5fiEJldj+2k/TLllFAzn9k2HbxIz
	Dxk6QY0SBateVQO5J+f9/1+L2k9ZqzODoCllhAYM4WIFFe3DzSr64/xj36vHDYYf/Hle7CRd/qb
	FA+jaFibKpnd+056otVrSJ9SpeALpQKewWUTwikAY6/a4zxe1tEKG1l9xQZZ+ey+VwYsxldaxnT
	wR1NMihyGp51a0AyKVwDlfQO+S+Fll+qrNMvFEI1MHNE/EFSiCCewMoxE1ZDTfgBjM0NpsM4jVe
	5KEcV2IcAuFEM6mdJZ4CGX1FWdtaNBXRJVgDYvGsLUP55Niwci/5z7RwW/bvNip8vFjqEVz4clU
	gLjMdXGRJHPv22H+87aiATYrCWUAgIINuZju2iYydEc260PPxJ4kFs493KYOszzUP1yrCw4oyIK
	qVCpeb2GHrvJPeqakgd4wJAmJf1E8dOs38NGfWEPtTnCfYKPQ6Phm4cxR3VjoBIZyEvDIZgvOyt
	6yTqVB7HMjvgy4uqa73KonpEfraGFq72InynLirV4oTMnGX2xIrcTj6oeSsvz0GlxbViLhgpSEu
	nreoxr0J9SU/Sfa87H2ouY0xZU0J7U5YYch0fgeoCvNAuYwuZzPPUgEZT9RTtHa+j0LyteuZefo
	7haAXDnRUjiZJNPsXc9IshMWrmQuBqJLW+DtUzuIeletSXCnJ
X-Received: by 2002:a05:7301:618b:10b0:386:cef4:1ffc with SMTP id 5a478bee46e88-389bc56039dmr4758346eec.12.1796901973939;
        Thu, 10 Dec 2026 03:26:13 -0800 (PST)
Received: from localhost.localdomain ([2804:1b2:aa43:7765:61d0:b481:740e:d1ea])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389be5382fcsm16600683eec.0.2026.12.10.03.26.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 03:26:13 -0800 (PST)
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
Subject: [PATCH v4 0/3] phy: sun4i-usb: A733 USB PHY binding and OTG bus clock
Date: Thu, 10 Dec 2026 08:25:54 -0300
Message-ID: <20261210112557.36960-1-vinicius.eduardo.pedrosa@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_032614_874169_A7C38A76 
X-CRM114-Status: GOOD (  17.06  )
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The A733 PHY0 control registers are behind CLK_BUS_OTG. Alastair
confirmed that accesses to those registers require the gate to be
enabled. Following Rob's review [1], patch 1 requires a third "bus"
clock for the A733 compatible. Patch 3 enables that clock for PHY0
from phy_init to phy_exit.

In v3 the A733 compatible kept the D1 fallback. Krzysztof asked [3]
whether the device works correctly when bound by the D1 compatible. It
doesn't reliably: the A733 shares the D1 register layout, but I saw
intermittent USB1 enumeration failures with the D1 reset/SIDDQ order,
and PHY0 needs the OTG bus gate to reach its control registers. v4
drops the fallback. Patches 2 and 3 are unchanged from v3.

I tested USB1 on a Cubie A7Z using two lab kernel configurations,
alternating six warm boots of each. The previous configuration was
the stable lab kernel, which uses the D1 PHY setup with a local SIDDQ
fix and local PHY tuning. It is not the v2 series as posted, so it
isn't evidence about the unmodified D1 code. The new one used the A733
configuration with the v3 driver changes, adapted to the lab kernel.
The onboard AIC8800 enumerated at 480 Mbps in all 12 boots, and
bus-otg remained disabled. No cold boots were performed.

These tests used a lab-only DT, not the exact upstream DTSI. It has
an additional pmu1_clk in the USB PHY node, which isn't in the upstream
binding, local PHY tuning, and it still lists the D1 compatible after
the A733 one. The driver matches the A733 entry either way, but the
A733 compatible alone, as in this series, was not booted. With the
required "bus" clock removed from the test DT, the PHY probe failed
with -ENOENT, as expected. The USB1 EHCI and OHCI controllers stayed
in devices_deferred because their PHY supplier never registered.

PHY0 was not exercised on hardware. The PHY0 clock handling has
been reviewed and compiled, but not tested on the board.

The binding passes dt_binding_check, and the driver builds with
W=1 without warnings. The schema rejects the A733 compatible with the
D1 fallback and the A733 without the "bus" clock, and the D1, A64,
A100 and A523 forms still validate. Alastair's A733 USB DTSI [4]
already uses the A733 compatible alone with the three clocks, and the
A7Z and A7S DTBs built from it pass dtbs_check against the USB PHY
binding.

While reviewing the PHY0 clock lifetime, I found a pre-existing race
between the detect work and phy_exit(). I sent a separate fix for it
[2]. The patches apply in either order, but taking the detect work fix
first avoids late register accesses after the OTG clock is disabled.

Changes in v4:
- Drop the D1 fallback from the A733 compatible, and explain in the
  commit message why sharing the D1 register layout doesn't make the
  two compatible (Krzysztof).
- Patches 2 and 3 are unchanged.

v3: https://lore.kernel.org/r/20261209104025.84201-1-vinicius.eduardo.pedrosa@gmail.com
v2: https://lore.kernel.org/r/20261116105544.669029-1-vinicius.eduardo.pedrosa@gmail.com
[1] https://lore.kernel.org/r/20261207203810.GA3287559-robh@kernel.org
[2] https://lore.kernel.org/r/20261208135332.2032644-1-vinicius.eduardo.pedrosa@gmail.com
[3] https://lore.kernel.org/r/20261210-gleeful-cockatrice-from-sirius-cc326a@quoll
[4] https://lore.kernel.org/r/20261130011623.3475209-6-alastair@d-silva.org

Vinicius Pedrosa (3):
  dt-bindings: phy: document Allwinner A733 USB-2.0 PHY
  phy: sun4i-usb: clear SIDDQ before the PHY reset on A733
  phy: sun4i-usb: hold the OTG bus clock for PHY0 on A733

 .../phy/allwinner,sun50i-a64-usb-phy.yaml     | 24 ++++++++++
 drivers/phy/allwinner/phy-sun4i-usb.c         | 46 +++++++++++++++++--
 2 files changed, 65 insertions(+), 5 deletions(-)

base-commit: 6bdfbe223ed4735073c299a6645ebd3faac3f51f

