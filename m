Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6978E606A33A
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 12 Dec 2026 00:29:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ltfQHrIV;
	dkim=pass (2048-bit key) header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=LiwW3V0A
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=hwg0UC9EdMHk3+KD2vchG4gi4nfg5+Yvj8OA6K0iiK8=; b=ltfQHrIVPiawKoWp65kgL5vuj5
	DaHjElcojaffnazUIr4B5xcOi/bLyDoZqILPOQmk72U2M3K/Y96QiIIMXR3zfv/f957ozF/v7Ij6/
	HGK9cExvxbBBUfvx/0hoCLwmbfX9/sRtvViXElAjP5p4thBBQdzq5Eicn7jG00iI/2C3wZtMdgxO4
	kQgljD9n/j0xlDDU5v2fMQMSpubyYqg4gPwNrDzEHacTBd5s+ffe6uPIkJe0cNGosAgP7S605kelf
	c8YahLPl1qRn3l/N2oIImqetaQX0oDDD8HUEZ37SuZjGUptqGZ8P3myh2SyC2pQgctkzhtWAaneE8
	8HwxgOfg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcAzE-00000002FV1-33QT;
	Sat, 12 Dec 2026 00:29:16 +0000
Received: from mail-pj2-x0a.google.com ([2607:f8b0:4864:39::a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcAzA-00000002FUM-0tq7
	for linux-arm-kernel@lists.infradead.org;
	Sat, 12 Dec 2026 00:29:14 +0000
Received: by mail-pj2-x0a.google.com with SMTP id d9443c01a7336-2f1a3901066so5670835ad.1
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 16:29:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=jclark-com.20260707.gappssmtp.com; s=20260707; t=1797035351; x=1797640151; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=hwg0UC9EdMHk3+KD2vchG4gi4nfg5+Yvj8OA6K0iiK8=;
        b=LiwW3V0AtIMhZhd3S9r4vPB7WppBh/EE/UnkFnayygRvSbIDt5e5d5PFF5BsOCiyER
         OGK9cSyIwZx9ZI2m/1jCwmWGf6oCyjCaaKX6NndzrR+wBAkhgRBjoJXOrBO7OyjxIomT
         4gBUPXDq3ryVG/rYGw0gHIlINMySplvpmTIdYr6rI09IFlA9hLZ0T4MPDCdeT+7o4Iae
         4YWpswZi96LWkk148JBiNrWmPgaslGVkfRPndmiVxUMrIbXWC4pRelbP4p2v39iuRl/l
         OG4m8YB+Gt/c+WIEh1kSP4WYw2PpzX2HCAOunE516Cvc7+N8BZjMXW19UWucqHKDqb7h
         eZBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797035351; x=1797640151;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hwg0UC9EdMHk3+KD2vchG4gi4nfg5+Yvj8OA6K0iiK8=;
        b=E2Yv23+5g8L/g78n7IbwL81RU3ZOOPt71ttcBBHE7WENc5tEhnowDRCC6NugssnPUw
         MKFqgnPajlcwpMbeQ7aTV7hwfWG6ALuy/PN0Q4RfIrkigDJngeMWz/jNCJSbgPIhwOfL
         ZH0h4hpm3VPswlsuKSRRXIFb3UTAICWJWuhgZAjnucGGCmpk0vskgrofXNFDhIBvQw/c
         6clpE9Ob/yuyv9ceG5G7YT4K4NR9s5FaIIvkLnTNCvdi187B9a2cyAMMkWbxA9c+9wtq
         aFuYO48ACvu1xoo7D2BA36F9S735LQLEf6uO+SavXc2vE3b2AdSfTxM/mqujnJTlVMkB
         7klA==
X-Forwarded-Encrypted: i=1; AL+hErFaywhtITWKXsyFNfFD2FnG5dABS7Ktlm6aSz/g7lFc2VUxx7PVz7rHiiY20Yk1YKFZlP7zAtijRnQwds0qVBMg@lists.infradead.org
X-Gm-Message-State: AB4q+uEw6+tYnJtCqUJzWJexLis6yg3xE4mAkzzcexcIxuOqF05cFvQJ
	Ancca7NUwBlAZwVZsABlSNEm/GQoFrP33k1QGSex3VOd/61WqC24sq8A7hHN7QX1hQ==
X-Gm-Gg: AZFdTZdy6ENz9wZ6ngtFG8tghLODWws1iQXbTNaNTK6cptt1iKJU32Av1frzm9OwCO0
	FhEp3UPaaYXItYeZ4v/8gZunZGb7yDgQS7w1GLhSKdAA7Z/PZyrKTZLJn9mBJCZDsQQVlqEKXLN
	4l0P/gOyjBUqnppb8r17zXuFNap9V3hOkYYO8ki/o/rVZ5mX1osgrb6pwWbx0ItEcxU5rdvWnd/
	Sd6CqBNmm/3qIZm3aNyiaVL2JxeX2ZAYEPQAPY0x7J7Sp6M9VkP9MOu+JBoHwpXk/u0c+eEQ6Df
	fSWtHZ7jombXkBW65ksERapduVWyhDO5xOcSR60aFpQBUw2k3HhAhDu+ZPVWJ/2gcycI4JNKhOW
	wZ8XThS70YXdSObUNhuFdhvz1F96cTlwg0lAFj6guYadJW0YadTZG9cAnFo/k3CQKhj85zln7Fa
	VE04Vu5v+oUcAjRSPhyHSBd4BA4XEzXOQCOqa3L7woIaJVwJTiy5yCkVWnSMnz08ZtwXRUKm2HD
	RUv3ArCsBw2FyboIat+IsSluBJ37U4/KeBHxJXz5XICB8M9AUNSLjG3gMLRng1S+rob9V37o6I8
	VHMX7Ka1Il5r0GtShdHt2e40oHThEc5I69Q+bVaXxzhO7s2XfHB+BphydiCbRpeAg4NFriT/6oR
	ICK3vrUop6XJF27GDU9Q=
X-Received: by 2002:a17:902:d2c2:b0:2ef:d9b8:463 with SMTP id d9443c01a7336-2f47ba0535dmr45879275ad.35.1797035350876;
        Fri, 11 Dec 2026 16:29:10 -0800 (PST)
Received: from cantal.lan ([58.136.231.126])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d990f52sm28102965ad.31.2026.12.11.16.29.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 16:29:09 -0800 (PST)
From: James Clark <jjc@jclark.com>
To: Maxime Chevallier <maxime.chevallier@bootlin.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Richard Cochran <richardcochran@gmail.com>
Cc: netdev@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org,
	Nazim Amirul <muhammad.nazim.amirul.nazle.asmade@altera.com>
Subject: [PATCH net-next v3 0/2] net: stmmac: dwmac-socfpga: route the auxiliary snapshot trigger from the FPGA
Date: Sat, 12 Dec 2026 07:29:02 +0700
Message-ID: <cover.1797033254.git.jjc@jclark.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_162912_338006_D1F702A1 
X-CRM114-Status: GOOD (  11.41  )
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Agilex 5, an external timestamp trigger driven by the FPGA design
never reaches the EMAC. The EMAC's trigger input takes its signal from
an HPS pin unless a bit in the System Manager selects the FPGA fabric.
Nothing in the kernel sets that bit.

Patch 1 adds a boolean device tree property for an EMAC whose trigger
is driven by the FPGA design. Patch 2 makes dwmac-socfpga set the bit
from it.

Tested on a Terasic DE25-Nano, where the trigger can only come from the
FPGA. External timestamp events on XGMAC cores also need a separate
series, which will follow.

I used an LLM coding assistant to help prepare these patches.

Changes in v3:
- Rebased onto the Agilex 5 TSN GMAC support (Willem de Bruijn)
- Patch 2: set the bit for the Agilex 5 TSN GMAC too
- Link to v2: https://lore.kernel.org/netdev/cover.1796460469.git.jjc@jclark.com/

Changes in v2:
- Patch 2: set the bit in a set_phy_mode() for Agilex 5 (Maxime Chevallier)
- Patch 2: note in the message that fpgaintf_en_3 was disabled during
  the test
- Link to v1: https://lore.kernel.org/netdev/cover.1796106489.git.jjc@jclark.com/

James Clark (2):
  dt-bindings: net: altr,socfpga-stmmac: add altr,f2h-ptp-aux-trig
  net: stmmac: dwmac-socfpga: route the auxiliary snapshot trigger from
    the FPGA

 .../bindings/net/altr,socfpga-stmmac.yaml     | 10 ++++++++
 .../ethernet/stmicro/stmmac/dwmac-socfpga.c   | 23 +++++++++++++++++--
 2 files changed, 31 insertions(+), 2 deletions(-)


base-commit: 82560a7ce5dd73a01856b11124e81fd868e7bf54
-- 
2.56.1


