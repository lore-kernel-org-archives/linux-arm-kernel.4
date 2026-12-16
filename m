Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02307606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 13:46:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WrTROYE2;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=vzAf7Iky
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Message-ID:Subject:Cc:From:To:Date:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=IbZ9OY8G7riHOqjGabBUSDW/EDSedemkMAuYBuVAlno=; b=WrTROYE2XYUwhZQY30aUG7zng/
	8ZQUv035kg4RL6hVtSO/zEucVtol6y6tNL1aVEoZyVx1W2eUN2gyy5IYwZteBGUjEq7rBLgxb2CvS
	mR+QjW0oEEwDywclZbQzXMR4r0g8nCtyHb3U3mEKevbn5E5yn8ZT2hcVNQHrJ2pMTu2N2GeYvmse8
	A19cqy2lHzThFMpbCAsIZNwt62i0VEkmnVttIF0zK1tJGp2EQW2zy/Rzigm6fEjaPFE5W/NVhfeoL
	NtImznqpMG5dvs7/nFfWrG0J9V100a5s1v4QuYAlDrpV03j3pLTnUI2WJzEKccyTGtxqSSCclD3+n
	UGu0CqHg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdpKm-0000000DuSB-41Eb;
	Wed, 16 Dec 2026 13:46:20 +0000
Received: from mail-43167.protonmail.ch ([185.70.43.167])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdpKj-0000000DuQh-0w2y
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 13:46:19 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1797428772; x=1797687972;
	bh=IbZ9OY8G7riHOqjGabBUSDW/EDSedemkMAuYBuVAlno=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=vzAf7IkyNTTqe4+piQJBjmQUH2AI5DhwaXSCEhDEvHH2o/S+Vyb+OzSjUtUru4xz7
	 m0osPb4FCnkKOCJyHeqVjinoAvU4pO4swyEKyIu6rJqpjoY3ELhCv6MXugPRd/oVz9
	 4zlgejL1PySF71MZ6PKDMks7JIVClRQrqSZCRwV68lkSZ1DQfVtB8jWb4TsqQ0pIO0
	 MOjzlirkRLAcdiEz1MQvmrHfXvA+jI0xWQ+9qiWeO3Sh5+QPYtJg+HlcRXrm6j+M2G
	 dmOlA9+dYtyfbFoQc3Ipbh5XEX723NUhPccNK8hBwRW2zt+lc9OucVAZko1GxLZYbh
	 027WZuXa/6cvg==
Date: Wed, 16 Dec 2026 13:46:07 +0000
To: Abel Vesa <abelvesa@kernel.org>
From: Minwoo Choi <binast.c@proton.me>
Cc: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet <jbrunet+clk@baylibre.com>, Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>, Peng Fan <peng.fan@nxp.com>, Pengutronix Kernel Team <kernel@pengutronix.de>, Fabio Estevam <festevam@gmail.com>, "linux-clk@vger.kernel.org" <linux-clk@vger.kernel.org>, "imx@lists.linux.dev" <imx@lists.linux.dev>, "linux-arm-kernel@lists.infradead.org" <linux-arm-kernel@lists.infradead.org>
Subject: [PATCH] clk: imx: imx6sx: put LCDIF1 device node after checking assigned clock
Message-ID: <TKchf5eIjBfTPsQd0bRV6uzM8KtEJSxHZ6yYQ8KKGvBxFCfhB6F51modzqsQGFGHHcU6Sfp_24NrhAWrJFoxwF7LylrqvuDX8ZYYH-D2uSs=@proton.me>
Feedback-ID: 240701770:user:proton
X-Pm-Message-ID: 91afdf22c173442dc3433e952d87b837ee9f7b8a
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_054617_898641_845988C5 
X-CRM114-Status: UNSURE (   8.08  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.8 (--)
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
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

of_find_node_by_path() takes a reference to the LCDIF1 node. The clock
init code only reads assigned-clock-parents and never releases that
reference. This leaves one extra node reference after initialization.

Put the node immediately after the property check. A KUnit reproducer
running the LCDIF1 lookup in imx6sx_clocks_init() observes the node
reference count rise from 3 to 4 before this change and remain at 3
afterward.

OpenAI Codex assisted with source analysis, code and commit-message
drafting, and KUnit test preparation. KUnit was run in QEMU.

Fixes: 0a22b3a6f446 ("clk: imx: imx6sx: Allow a different LCDIF1 clock pare=
nt")

Signed-off-by: Minwoo Choi <binast.c@proton.me>
---
 drivers/clk/imx/clk-imx6sx.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/clk/imx/clk-imx6sx.c b/drivers/clk/imx/clk-imx6sx.c
index a7266e20258de1405d6d532e002b4b2776cb3904..db95223bb6be94fe4148d300368=
1f3455246b8ca 100644
--- a/drivers/clk/imx/clk-imx6sx.c
+++ b/drivers/clk/imx/clk-imx6sx.c
@@ -500,6 +500,7 @@ static void __init imx6sx_clocks_init(struct device_nod=
e *ccm_node)
=20
 =09np =3D of_find_node_by_path("/soc/bus@2200000/spba-bus@2240000/lcdif@22=
20000");
 =09lcdif1_assigned_clk =3D of_find_property(np, "assigned-clock-parents", =
NULL);
+=09of_node_put(np);
=20
 =09/* Set parent clock for LCDIF1 pixel clock if not done via devicetree *=
/
 =09if (!lcdif1_assigned_clk) {

base-commit: b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f
--=20
2.54.0 (Apple Git-157)



