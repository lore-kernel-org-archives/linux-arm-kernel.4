Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E0B9606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 18:25:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vABV+CL0;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c6i0+63U
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=tJz79u4qE5edDz21+lkbjI3vyRjFyqyw4Lhgi0aAebY=; b=vABV+CL0pjmpRc3yPmn8fJdkFZ
	u29XFFiBsXE7wcTeGExx4NwnN9PXDkI4ldewACVXJ6H0SwhOT8gft4dX8c+7g1yXNrsavZEj2aXZ8
	bjo/40fYuOPX+D/5n8NCLra8U88tygodQ65XOi+IRYUeoLVvhf6hDLzX/Q7Qe62jGqMh10/jGw/3x
	CfI4DqCcgUp86lJsCw3TKOQm7SbJZ4ahntUGhQZmHviTXlK+cPCaA/tVKhiWKanxfJUFeTKWeSZ9k
	Eb9dDcZGaGpnJ1AlGNgowJCSIduo3yRLinnr+ZNla2wum9WBB/kHwfgsMWHh0LZr4DRBvr1rqZwrb
	EB35U3VQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeG9u-0000000062Y-1VSw;
	Thu, 17 Dec 2026 18:24:54 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeG9N-000000005SW-0Oxu;
	Thu, 17 Dec 2026 18:24:21 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id C474A44EC7;
	Thu, 17 Dec 2026 18:24:20 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797531860;
	b=WNW7Vnv4I7CBA9EajD5QRA212tlVoPaR8MA3Ft54znt6G+uni7CuVQttiM/wMK9XcDWW
	 3/e3M4yWhqnrCvBOSVl3F7uF1KmO2yJN8YoRJyjzCcm+CiXOFdEe1nTshrEvi8QREz56v
	 mvoap/st3zBrFBitzl9/cWv1eh0+D8Lad/XatHbiy6xq73+Xa5qJ6syBi8E5xqIRMksjF
	 0/A+oq8NtYL+EutWS/to1ZW9TZ6yyJ6Pd6z86IcP+2WUSMhN/mITqjoUPnbBwSPJtVVgf
	 SCQ6HXdUqjw494FMxWjaZ9jR+MsYSqBPMBg/2/CrJy6zGK5WiKXpdYARfgGyYQUm/Sw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797531860;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=tJz79u4qE5edDz21+lkbjI3vyRjFyqyw4Lhgi0aAebY=;
	b=kpFGcZClna/qyIS6y6Q+ADe6+3lZsMTXEbO1sH+AD6T4b/gALrbg/vg51PcRdKsb/+6M
	 IkZD24P9IW9XxqgX3/XJ/H1Pwfkyii7mleT8PMrOLqt6TXkycnv7BxtEFZgIqZjFEHyna
	 XwQucccX3iwR3X9+PUPy+AeT5tQSfzssiz/c8SlgboOxrJka1W199fXD7SCfOBN8gLvPA
	 qamgJTR/pg/vWaiD39QpwHditgUxsYsHqixOnVnp9HXtRJ41pA3SmV6RmZind+26uSz93
	 xRCcKEgjXNaiB0t+2pgtp1EGX8tH3vfTOdUNFKY46IOJOs8MKFJDLTDrfE+56XYxIrw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 1CDA91F008B5;
	Thu, 17 Dec 2026 18:24:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797531860;
	bh=tJz79u4qE5edDz21+lkbjI3vyRjFyqyw4Lhgi0aAebY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=c6i0+63UzdNlaDLiKbGpN4NMfY5l5ZZYwcp8X4HaQ6nKdR7rrtC1b3H+L6/jUpndR
	 rHbQqGuTltGIGlVTinl9Os4ahoMonHat5nRCjH2hV4VnWCxmd87mRp8oYiEDpmWe/w
	 U2MFV0f6pHd9H60znd2Qv4UB6BJJbkd3Vui6/+UFRkriWvJzippb5puD7E9ewrHAOX
	 fMG5Iy0pYbNCnWK5f07MPqoF3+1+T3nABZBTFA2JW5wt8RibrROnA643LL1lb4eRQq
	 xwuNtXIVJWA2WwdETA3drcMS4Lo0AsCZl11irrghQmkajtWBiXBMEX8qBHjoZa9Q7p
	 nh7Elv1ejHxpQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A10A3411EE;
	Thu, 17 Dec 2026 18:24:17 +0000 (UTC)
From: Ronald Claveau via B4 Relay <devnull+linux-kernel-dev.aliel.fr@kernel.org>
Date: Thu, 17 Dec 2026 19:23:57 +0100
Subject: [PATCH RFT v3 08/11] clk: meson: gxbb: only expose vid_pll input 4
 for vclk2_sel
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261217-aml_pll_clock-v3-8-a4a73d5a8d9a@aliel.fr>
References: <20261217-aml_pll_clock-v3-0-a4a73d5a8d9a@aliel.fr>
In-Reply-To: <20261217-aml_pll_clock-v3-0-a4a73d5a8d9a@aliel.fr>
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Jerome Brunet <jbrunet@baylibre.com>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Jian Hu <jian.hu@amlogic.com>
Cc: Lucas Tanure <tanure@linux.com>, linux-amlogic@lists.infradead.org, 
 linux-clk@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-kernel@vger.kernel.org, Ronald Claveau <linux-kernel-dev@aliel.fr>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2207;
 i=linux-kernel-dev@aliel.fr; h=from:subject:message-id;
 bh=C9i/4oyh0KUDMvQ8DIMHgeDecMS+mQp2YT1cFIT1mKQ=;
 b=owGbwMvMwCWm1SvKXP3cUInxtFoSQ7aKxilvob31nUs1G54azJwiryXkcsti78HiDNkbompHz
 BSXPF/RUcrCIMbFICumyNI/1/LEu8tHz3zdo54CM4eVCWQIAxenAEykMYnhr6zH+rLG1ise1jUT
 ff5b3j7w1lQ28svj3ieCh3TPVYWlvWdk2BPc86rXpP27plCqaPtJ+V3CeR8OsqubZ+73Frwt8jy
 CFQA=
X-Developer-Key: i=linux-kernel-dev@aliel.fr; a=openpgp;
 fpr=DFD863F61375BF917F0012173953305EF1D0EC3E
X-Endpoint-Received: by B4 Relay for linux-kernel-dev@aliel.fr/default with
 auth_id=744
X-Original-From: Ronald Claveau <linux-kernel-dev@aliel.fr>
Content-Transfer-Encoding: 7bit
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Reply-To: linux-kernel-dev@aliel.fr
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ronald Claveau <linux-kernel-dev@aliel.fr>

On GXBB/GXL/GXM, the vclk_sel and vclk2_sel muxes expose vid_pll on two
inputs: index 0 and index 4. The parent array currently lists
gxbb_vid_pll.hw at both positions. Since clk_set_parent() resolves the
requested parent by looking up its clk_hw in that array, it always
matches index 0 and the input at index 4 can never be selected through
the clock framework.

As a consequence, the meson DRM driver has to bypass the CCF and write
the mux field of HHI_VIID_CLK_CNTL directly to select index 4 for
vclk2 on these SoCs, while G12A uses index 0 and could already go
through clk_set_parent().

Describe input 4 as the only vid_pll parent of vclk2_sel so
clk_set_parent(vid_pll) reproduces it.

Signed-off-by: Ronald Claveau <linux-kernel-dev@aliel.fr>
---
 drivers/clk/meson/gxbb.c | 17 +++++++++++++++--
 1 file changed, 15 insertions(+), 2 deletions(-)

diff --git a/drivers/clk/meson/gxbb.c b/drivers/clk/meson/gxbb.c
index cd3bc460e042..ae459a0badae 100644
--- a/drivers/clk/meson/gxbb.c
+++ b/drivers/clk/meson/gxbb.c
@@ -2077,11 +2077,24 @@ static struct clk_regmap gxbb_vclk_sel = {
 	},
 };
 
+static const struct clk_hw *gxbb_vclk2_parents[] = {
+	&gxbb_fclk_div4.hw,	/* hw value 1 */
+	&gxbb_fclk_div3.hw,	/* 2 */
+	&gxbb_fclk_div5.hw,	/* 3 */
+	&gxbb_vid_pll.hw,	/* 4 */
+	&gxbb_fclk_div7.hw,	/* 5 */
+	&gxbb_mpll1.hw,		/* 6 */
+};
+
+/* Input 0 is a duplicate of vid_pll (input 4), leave it out */
+static u32 gxbb_vclk2_parents_val_table[] = { 1, 2, 3, 4, 5, 6 };
+
 static struct clk_regmap gxbb_vclk2_sel = {
 	.data = &(struct clk_regmap_mux_data){
 		.offset = HHI_VIID_CLK_CNTL,
 		.mask = 0x7,
 		.shift = 16,
+		.table = gxbb_vclk2_parents_val_table,
 	},
 	.hw.init = &(struct clk_init_data){
 		.name = "vclk2_sel",
@@ -2091,8 +2104,8 @@ static struct clk_regmap gxbb_vclk2_sel = {
 		 * vid_pll, fclk_div4, fclk_div3, fclk_div5,
 		 * vid_pll, fclk_div7, mp1
 		 */
-		.parent_hws = gxbb_vclk_parents,
-		.num_parents = ARRAY_SIZE(gxbb_vclk_parents),
+		.parent_hws = gxbb_vclk2_parents,
+		.num_parents = ARRAY_SIZE(gxbb_vclk2_parents),
 		.flags = CLK_SET_RATE_NO_REPARENT | CLK_GET_RATE_NOCACHE,
 	},
 };

-- 
2.56.1



