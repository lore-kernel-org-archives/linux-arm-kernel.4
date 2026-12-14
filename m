Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93963606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 13:41:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hJiSf1s1;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=RyJlrP96
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=VIKGIdFW0avSQMNJ3KQSRzmHuMB0eoaIfM7ttLX2qNc=; b=hJiSf1s1io7vSWp8+IoWqexviN
	PyC8Ke6zhfIper2j4wSWpSnleenN7ulSdZlY1kWVCK9ctqhtQucCUK13Qxmv056CDJVCViwTD2irW
	oQcLRLIOxbc8aBp8G7tQAUw3tK/icekMjLYtAIQTtQd3VxLCU+bjcsSqqxtHUhcTdr2wZ/2+cRS07
	/xCfjTvsCDmirmrWc1sOgnt2sRR5NyVNvybCLb/l8xuAs+i4Pet4i7+4C9K9E0s423LlTPd6QzRBy
	MY1QQshXzwy2FDiIScYuzvA7pw+eNOKD3oRdScgYJbaKCn60OwitejUNDhxTk0z/0jq9cGov6xA2r
	Ht/WbRiw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd6JG-00000007hua-0RVn;
	Mon, 14 Dec 2026 13:41:46 +0000
Received: from out-127.mta0.migadu.com ([2001:41d0:1004:224b::7f] helo=mta0.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd6JC-00000007htx-1zzI
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 13:41:45 +0000
X-Envelope-To: linux-arm-kernel@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=7AAR7Pgil8fiLuTkmU6ZRMkFw9CdTtcpLY6GA3gcOAQ=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797255698; v=1; x=1797860498;
 b=RyJlrP96dS92cdnBzrCBf/jczeeBx32pfd1g/40KdrWFupEuFEyNJ+RUURSVscRiatf7sHkn
 LLwCN4yRxfdkxfbesZKtM60uQpijaeecYMulPZ3Vtn1DVU/gSaE/zrZnZv63I61V0Odg68iq1OB
 NkJVlFO4C/AkYXjCnTB0/JY8=
X-Envelope-To: linux-arm-kernel@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id fb12559c2ed73905;
	Mon, 14 Dec 2026 13:41:37 +0000
X-Mizu-Trace-ID: fb12559c2ed73905
X-Migadu-Flow: FLOW_OUT
From: Peng Fan <peng.fan@linux.dev>
Subject: [PATCH 00/10] clk: imx: deduplicate identical clock parent tables
Date: Mon, 14 Dec 2026 21:41:18 +0800
Message-Id: <20261214-imx-clk-improve-v1-0-847cca65b083@nxp.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDI0MT3czcCt3knGwgXVCUX5aqm2acZplsbplonGRkqATUVVCUmpZZATY
 xOra2FgAV/A8lYQAAAA==
X-Change-ID: 20261214-imx-clk-improve-f3f9c79a3b21
To: Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Frank Li <Frank.Li@nxp.com>, 
 Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>
Cc: linux-clk@vger.kernel.org, imx@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, Peng Fan <peng.fan@nxp.com>
X-Mailer: b4 0.14.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_054143_565385_3DAC6447 
X-CRM114-Status: UNSURE (   5.68  )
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Several i.MX clock drivers contain the same mux parent name lists
repeated verbatim. Replace the duplicated lists with shared static
tables for i.MX5, i.MX6Q, i.MX6SX, i.MX6UL, i.MX7D, i.MX8MM, i.MX8MN,
i.MX8MP and i.MX8MQ, removing 396 net lines.

The clock topology is unchanged: every registration site resolves to the
same parent list as before. The per-driver table and byte counts in the
individual commit messages are net changes.

The i.MX7D driver also drops the SPDIF clock registrations at offset
0xa680, which is reserved in the reference manual and has no users. The
corresponding DT binding IDs are kept to preserve the DT ABI.

There are checkpatch warnings 100 columns, that is expected.

Signed-off-by: Peng Fan <peng.fan@nxp.com>
---
Peng Fan (10):
      clk: imx: imx8mm: Share identical clock parent tables
      clk: imx: imx8mq: Share identical clock parent tables
      clk: imx: imx8mn: Share identical clock parent tables
      clk: imx: imx8mp: Share identical clock parent tables
      clk: imx: imx5: Share identical clock parent tables
      clk: imx: imx6q: Share identical clock parent tables
      clk: imx: imx6sx: Share identical clock parent tables
      clk: imx: imx6ul: Share identical clock parent tables
      clk: imx: imx7d: Share identical clock parent tables
      clk: imx: imx7d: Remove SPDIF clk

 drivers/clk/imx/clk-imx5.c   |  35 ++--
 drivers/clk/imx/clk-imx6q.c  |  27 ++-
 drivers/clk/imx/clk-imx6sx.c |  10 +-
 drivers/clk/imx/clk-imx6ul.c |  34 ++--
 drivers/clk/imx/clk-imx7d.c  | 268 +++++++++----------------
 drivers/clk/imx/clk-imx8mm.c | 326 ++++++++++++++-----------------
 drivers/clk/imx/clk-imx8mn.c | 291 ++++++++++------------------
 drivers/clk/imx/clk-imx8mp.c | 452 +++++++++++++++----------------------------
 drivers/clk/imx/clk-imx8mq.c | 303 +++++++++++++----------------
 9 files changed, 675 insertions(+), 1071 deletions(-)
---
base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
change-id: 20261214-imx-clk-improve-f3f9c79a3b21

Best regards,
-- 
Peng Fan <peng.fan@nxp.com>


