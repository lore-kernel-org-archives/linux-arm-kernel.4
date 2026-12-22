Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AC99606A33D
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 09:36:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=v/aSI1Zl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=50uIV0TN6Hx5jXV6WuIpmSF8al0CxBXu4nY/kLDH79Q=; b=v/aSI1Zlv3Adltlfh3ewp4mtKV
	hId33MPbnitDKVx+pr3QiSRBWFMtCCTaYbiFCekXPyLOPOys34RbCN17+FaQ+JjVr7ifNKvjeDL/R
	jvPFxu3c3EdTBArO4myHRw5mTGGEVsRIvu87ibI9ro2cjn23U9EY8BqZH6qP0gK2AxdGjzabIoyGQ
	gYTYerNpDlk8P7JSBznB4dkelCVa+6YV/4NsL4xiR4HoSTwgq4IBSYjoR0XKmhJ5H2VdBmGeDBQJC
	qb4C/u67HqnFs6LktRVug3On6QPoUdVEsc58Lp9clwYH0nZe2lNvIikE8Qu68+RaD3666YAagEj2C
	5P5g0tHQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfwIF-0000000AHwy-28TZ;
	Tue, 22 Dec 2026 09:36:27 +0000
Received: from pidgin.makrotopia.org ([2a07:2ec0:3002::65])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfwI7-0000000AHu5-0Y6S
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 09:36:20 +0000
Received: from local
	by pidgin.makrotopia.org with esmtpsa (TLS1.3:TLS_AES_256_GCM_SHA384:256:X25519MLKEM768)
	 (Exim 4.100.1)
	(envelope-from <daniel@makrotopia.org>)
	id 1xfuZw-000000004zx-38Hz;
	Tue, 22 Dec 2026 09:36:15 +0000
Date: Tue, 22 Dec 2026 09:36:11 +0000
From: Daniel Golle <daniel@makrotopia.org>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>, Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>, bui duc phuc <phucduc.bui@gmail.com>,
	Kees Cook <kees+treewide@kernel.org>,
	Daniel Golle <daniel@makrotopia.org>,
	Ryan Walklin <ryan@testtoast.com>,
	Andre Przywara <andre.przywara@arm.com>, linux-clk@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev,
	linux-sound@vger.kernel.org
Cc: stable@vger.kernel.org, Marcus Cooper <codekipper@gmail.com>,
	Philippe Simons <simons.philippe@gmail.com>,
	Krzysztof Kozlowski <krzk@kernel.org>
Subject: [PATCH v2 1/2] clk: sunxi-ng: h616: Fix the audio PLL sigma-delta
 rates
Message-ID: <bda63b6bf8e81f9f91c91fac57ee481f863a1ae6.1797902264.git.daniel@makrotopia.org>
References: <cover.1797902264.git.daniel@makrotopia.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <cover.1797902264.git.daniel@makrotopia.org>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_013619_167650_9BD3A76E 
X-CRM114-Status: GOOD (  15.63  )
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
X-Spam-Status: No, score=-15.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The sigma-delta table of the H616 audio PLL holds the PLL_AUDIO(4X)
rates of 90.3168 and 98.304 MHz, which already include the M0 output
divider of 2, and ccu_nm divides the table rate by fixed_post_div once
more. The PLL and the 4x, 2x and 1x clocks derived from it are therefore
reported at half their real frequency: N = 40, P = 5, M0 = 2 and
pattern 0xc001eb85 (a fractional N of 40.96) give 24 MHz * 40.96 / 5 /
2 = 98.304 MHz for PLL_AUDIO(4X). Store the rates in front of the post
divider.

Fixes: d0c322b6e4bf ("clk: sunxi-ng: h616: Add sigma-delta modulation settings for audio PLL")
Cc: stable@vger.kernel.org
Cc: Ryan Walklin <ryan@testtoast.com>
Cc: Andre Przywara <andre.przywara@arm.com>
Cc: Marcus Cooper <codekipper@gmail.com>
Cc: Philippe Simons <simons.philippe@gmail.com>
Cc: Krzysztof Kozlowski <krzk@kernel.org>
Signed-off-by: Daniel Golle <daniel@makrotopia.org>
---
The H616 codec was tuned on top of the halved rates: apply this
together with patch 2, which doubles the module clock it requests.

The real rates follow the PLL_AUDIO_CTRL formula of the H616 manual
(3.3.5.12) from the register contents (0xb9042701 with pattern
0xc001eb85 for the 48 kHz family, 0xb9021501 with 0xc001288d for 44.1
kHz). The same halving made sun4i-spdif play a 4 s file in 2.01 s
whenever the codec had moved the PLL to its sigma-delta setting first;
with the fix it played in real time when the PLL already ran in the
rate family of the stream. These S/PDIF runs predate commit
d0cd486a2b64 ("clk: sunxi-ng: h616: Let the S/PDIF clock set the audio
PLL rate") in linux-next and were not repeated on top of it.

v2:
- split; the codec change is now patch 2 (Jernej Skrabec)
---
 drivers/clk/sunxi-ng/ccu-sun50i-h616.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/clk/sunxi-ng/ccu-sun50i-h616.c b/drivers/clk/sunxi-ng/ccu-sun50i-h616.c
index 8f53605eaafa6..f18a025d20275 100644
--- a/drivers/clk/sunxi-ng/ccu-sun50i-h616.c
+++ b/drivers/clk/sunxi-ng/ccu-sun50i-h616.c
@@ -223,8 +223,8 @@ static struct ccu_nkmp pll_de_clk = {
  * frequencies with less error.
  */
 static struct ccu_sdm_setting pll_audio_sdm_table[] = {
-	{ .rate = 90316800, .pattern = 0xc001288d, .m = 3, .n = 22 },
-	{ .rate = 98304000, .pattern = 0xc001eb85, .m = 5, .n = 40 },
+	{ .rate = 180633600, .pattern = 0xc001288d, .m = 3, .n = 22 },
+	{ .rate = 196608000, .pattern = 0xc001eb85, .m = 5, .n = 40 },
 };
 
 #define SUN50I_H616_PLL_AUDIO_REG	0x078
-- 
2.56.1

