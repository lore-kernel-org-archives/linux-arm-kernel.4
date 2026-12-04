Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14DB0606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 20:32:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wwplJX/H;
	dkim=pass (2048-bit key, unprotected) header.d=c127.dev header.i=@c127.dev header.a=rsa-sha256 header.s=purelymail1 header.b=dN5aJzAv;
	dkim=pass (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail1 header.b=gGOI7Stg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=yYQ0ufiBVmH+Jy9kedczttYt3fkwMOS09jmbKn2F2cM=; b=wwplJX/HqsLCy8yq/47NouBQOu
	6MeoMJJzFVoH/kQ6WUBiMlTTiX9ePcgsnMfC1Pg48B4Gg/4CBNF3ybio5kN2BwEEwHPtrkA4DW1wj
	JjHhDHxwXM2goZETAeDbyPd32SWiHfCxZIGPpxs6audZ16ab3MmdZ324EVitn24OeCVIWPqUkYQcz
	Wq0Zk99mfImswZpZVnQfoKf0iml7B2VsisKBHXJAoDa89yCx7qSv3tmyRFANN+X/3QOyDEiYaHlvq
	nNtulkmC5AK8tkV/1Ks5I3ccHbhhp0gp5NPp+hZ1Zy8CZ9IlDaFvjGsdc4NDCvfvptqQzd4E9Facd
	fnkyWs0w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZZxD-00000001S16-12jp;
	Fri, 04 Dec 2026 20:32:27 +0000
Received: from sendmail.purelymail.com ([34.202.193.197])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZZx7-00000001RyF-1M7I
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 20:32:25 +0000
DKIM-Signature: a=rsa-sha256; b=dN5aJzAvI8RdtxMQGcd14sa6WDb7SAjBrFWGCL8i+WaPe5X2rt4V8x+OnV9X1/ffVPaWgujL4e+9asj0ZVvy3ZjdD3+YWQIiNyR0BK2xO0uqXQvclRlHp+BGZRCJiwAnK6GHdzGHk62wFtl59dmBJ8IRb15gZPOFfLwiZTup8lQfamJFzdwDXYq5GnkKfPUF0UZVGYrUArb+cNsDoTzerpUJselJMdFGihAWd0PhxZCqKzj2kuihLr+CwAyQxmVewkwzEw6sOgDJbfA0D60cbjrsxooexBU8chXBuy56asYXBx55p8ufMmpCF/mEk39VbcG7kKLYCl2GdMTyUVgmpg==; s=purelymail1; d=c127.dev; v=1; bh=1XTwd85LUPkwBmfDSKWHR5VMankxa2I+vsx8PhAmFH4=; h=Received:From:To:Subject:Date:Message-ID;
DKIM-Signature: a=rsa-sha256; b=gGOI7Stg/yclT4cBm/OXazW1zuOGh7aeftpe6cHmkoSBzZUZYx9an1ok1qbpwpYi04yYCpXFSi5kMQqliIDqN/1MENRGZVEnK6x9YfF7YT1/Zsts3Hp5njEFDwyJ8nm7OFzyX4NyJfXm7rs7LKzFZRQktP2y2Kjc73ytEn1C+VkJqAYNN4YmsSf4gpuXY5LU9Vwn3qRRmklF/lx4E+xM0AZ+T756SWLQ/nR6rr7OUpt/f8a/R9SJWvkQnEgIzkqoICH980fRIKgDWz6+9zZdvXIikz9LKASZihaAB7IKYb2wBl0lgqlRuCGLPyMzntgNvPkhHEXak2MSazS8Y82Kbw==; s=purelymail1; d=purelymail.com; v=1; bh=1XTwd85LUPkwBmfDSKWHR5VMankxa2I+vsx8PhAmFH4=; h=Feedback-ID:Received:From:To:Subject:Date:Message-ID;
Feedback-ID: 1017243:43747:null:purelymail
X-Pm-Original-To: linux-arm-kernel@lists.infradead.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id -1539170925;
          (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
          Fri, 04 Dec 2026 20:31:39 +0000 (UTC)
From: Johan Alvarado <contact@c127.dev>
To: Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Eric Dumazet <edumazet@kernel.org>,
	"David S . Miller" <davem@davemloft.net>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Maxime Chevallier <maxime.chevallier@bootlin.com>,
	Yao Zi <me@ziyao.cc>
Cc: Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	netdev@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org,
	Johan Alvarado <contact@c127.dev>,
	Pengfei Zhang <zhangfeionline@gmail.com>
Subject: [PATCH net-next 0/3] net: stmmac: reduce DMA interrupt latency on YT6801
Date: Fri,  4 Dec 2026 15:31:27 -0500
Message-ID: <20261204203130.287919-1-contact@c127.dev>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
X-MIME-Autoconverted: from 8bit to quoted-printable by Purelymail
Content-Type: text/plain; charset=UTF-8
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_123221_477045_377E5043 
X-CRM114-Status: UNSURE (   9.83  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-14.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On the Motorcomm YT6801 (dwmac-motorcomm), an RX or TX completion that
happens while stmmac has the DMA channel interrupt masked for NAPI does
not raise a new MSI when it is unmasked. The glue's 200 us interrupt
moderation adds to the delay. At high packet rates the RX ring
overflows. With the series, ping RTT to a peer one routed hop away
goes from 0.82-0.86 to 0.60-0.66 ms and 64-byte UDP RX loss from
0.65-1.60 % to 0.01-0.06 %, with more interrupts. Patch 3 has the full numb=
ers.

Patch 1 stops dwmac4 from reporting TBU as TX work, as commit
305deb54c6c2 ("net: stmmac: xgmac: do not treat TBU as a TX event")
did for xgmac.

Patch 2 adds an opt-in flag to mask the per-channel MSI vector during
NAPI instead of the DMA channel interrupt, as the vendor driver does,
so the irq core resends an event raised meanwhile. Patch 3 sets it for
the YT6801 with MSI-X and turns the glue moderation off. Neither change
is enough alone.

An alternative, keeping the DMA mask and rechecking RI/TI after
unmasking, performed the same, but needed a new DMA op, an MMIO read on
every unmask and about 2000 extra acknowledges/s under UDP TX.

Only the YT6801 is known to need this. I have no other multi-MSI
dwmac4 hardware (dwmac-intel, dwmac-loongson), so only dwmac-motorcomm
sets the flag. On an affected device, bpftrace shows gaps over 2 ms
between stmmac_napi_poll_tx() calls during a 64-byte UDP TX flood.

Tested on an Orange Pi 5 Pro (RK3588S, YT6801 on PCIe 2.0 x1) with the
series backported to 7.3.6. Build tested each patch with W=3D1 at
net-next d5cf954cebe4.

Johan Alvarado (3):
  net: stmmac: dwmac4: do not treat TBU as a TX event
  net: stmmac: add an opt-in MSI vector mask for NAPI
  net: stmmac: motorcomm: mask the MSI vector during NAPI

 .../ethernet/stmicro/stmmac/dwmac-motorcomm.c |   8 +-
 .../net/ethernet/stmicro/stmmac/dwmac4_lib.c  |   2 -
 drivers/net/ethernet/stmicro/stmmac/stmmac.h  |   3 +
 .../net/ethernet/stmicro/stmmac/stmmac_main.c | 105 ++++++++++++++++--
 include/linux/stmmac.h                        |   1 +
 5 files changed, 106 insertions(+), 13 deletions(-)


base-commit: d5cf954cebe4f175dfd834e1dc471a3aa203ec7d
--=20
2.56.1


