Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07420606A338
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 04:11:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Mt4XVQ+I;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=Uu7jc+aF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Date:Subject:Cc:To:From:Message-ID:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=PEtoaL/TFNO+S2ijoP8TODGjNyI/+Su1sJ7WO5uJeso=; b=Mt4XVQ+I14Tz/XP53hTGExtCR2
	+z/IFga7hAZ1lGbHM23fTBKCGmntvE3HyuSUdQFhjPgwutlvDBQ4ULEcy9p/SyymU0gU7FbvTlMAC
	uATEooz71sBlkmjwchn0D98NOzyz0KlZxkZhTlT2gd9mS6fErX/wBAi343VmBGdVwklhz5ILDTkHE
	rCAcBieqlsDa2zsV4sM7R2TApQokJWQsttCwOaJ9JtW/guPZ9A9BD2wt3D6F6maChzEEm/D3NTa6G
	7UGX6kDv5f53OsqOF13UevIlD8nvB9yqUo7UE+ww0ZST/KNw/x//BApKCExrz5CXlgN54qXg6q9W1
	0sXjCiVA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcavp-00000003wYc-2Zii;
	Sun, 13 Dec 2026 04:11:29 +0000
Received: from out162-62-57-137.mail.qq.com ([162.62.57.137])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcavl-00000003wXs-2vWn;
	Sun, 13 Dec 2026 04:11:28 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1797135076; bh=PEtoaL/TFNO+S2ijoP8TODGjNyI/+Su1sJ7WO5uJeso=;
	h=From:To:Cc:Subject:Date;
	b=Uu7jc+aF5icfW2++E4kSJo7vjJtNm4KrT7S9/jvC37hBJISB33CFG8CiHKpaH099C
	 BVOBJ/Bb61Hxz4LzgBXXM99rFMr8Dfwfd50Ol7j4h2dt99HxmQpnndj4oHz6LTEwHB
	 f6EDhUwTXStZE6rrHmFv7H2SK5JcZH1q8G/bm/3Q=
Received: from DESKTOP-6LNKCJL.localdomain ([111.199.66.152])
	by newxmesmtplogicsvrszb43-0.qq.com (NewEsmtp) with SMTP
	id 2C830E01; Sun, 13 Dec 2026 12:11:08 +0800
X-QQ-mid: xmsmtpt1797135068t77rwyvvr
Message-ID: <tencent_19927BAEEE7A459290017C005A770BF9A906@qq.com>
X-QQ-XMAILINFO: Mfa2ogpi8We77J7aPkfoz3P2Rr46AosPYo4sbXKjg6iS3Bc83xbjQ+MUwD4Rji
	 mapG5ZYZHEj+8dFO92jKwvb+BAhOz3Hbp07+lZ6YTVzWgLTCjr219aI6fpkhPZXwRXJFkVO3pZ0C
	 U6oc8fbnOh+hlY0iXUmwcOkqmA8Cw3vIl3kkUZNrvZP2iX2zQYhmqVaYZIqwQ9fbHKlXS+GdQOJG
	 FQooHvXM+7NZ5Ttoi5VMkZyi4zDa4AJ4ud782Tmo7QVyhBSY0qLJOKhtJrmz9jGyV+IzgRWEzYDZ
	 qP3WP1NEm4PknGBATr3Z2fpB1YHtHpGXAvW7sSG0NiQ4pTEN/HYUGj32rCoNDtt6AO6tffyNYlUQ
	 V2xbMTbMCD71XdCtFnu8j7Qi8yxzfTtrW49EJFdB7mJzHVgQpeBFQa9LBNkfpNRTIoP5kSEAinJc
	 yEt3HOUjluht64z423AD7ImngMHQhtnMK0xYOrzmqsLwhp8UN5xUQpIftt37D6993z+lmlGtXzns
	 QsEIuJjTs7b+IVqpUCDAVVx4TenSpKk1Jl+gdToWon7GvnrdHQDz0ZvHwnUXSEkSXce2L/j6XgRE
	 LAeoj5kt1eh7o5DKp9A7OkCJPq9ErjtD+IE9XNDqY+I67Anj6UEfwOgEQc1hS+3bORoAreeNpbqE
	 ctv/8vkNBMzrrrAKghk4uUr3F6ICCgPn6ZrCFitXCISMTNeP4EDtBUnkgPHPYK5wlLc3POubLKPu
	 JdGcypGhMXV/8dYDOxEYYrA7IGQzQYwkC3+DrJCxmB2bXfq5Q7L65IKbfJLnrp3pZG1YYyMzUuXZ
	 sGUpXFAGAh5xnQcjY6n/R+F85iGNAZnSYbku1aG3Nly6EE1Vdtm7Ffexd7i5lu6kimrPBCi1qtND
	 gbBp8W+v0YBwfYN19B8+zZES5IuOjft++974otkwQW3BiWwydc0VCVbLQ5zYirvsa5iXxQU/w9uF
	 TJhxZW92h0OzVpk3cNjPbSmWVHkLgeIPJB7SwWflqx+nApxRx0VdZl6OnhV9NehAfHXxpszMyImA
	 trO4K4lvTKZW+HcA8Y8TFV238w05FXBeStVJsWPrnkgej5dBhaH/w7BaktVSqUoSx2v7VLZqedKp
	 1H8qYi
X-QQ-XMRINFO: Mp0Kj//9VHAxzExpfF+O8yhSrljjwrznVg==
From: Jingyi Sun <1045704958@qq.com>
To: Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Heiko Stuebner <heiko@sntech.de>
Cc: linux-clk@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Jingyi Sun <1045704958@qq.com>,
	stable@vger.kernel.org
Subject: [PATCH] clk: rockchip: avoid 32-bit overflow in fractional PLL rate calculation
Date: Sun, 13 Dec 2026 12:11:05 +0800
X-OQ-MSGID: <20261213041105.29764-1-1045704958@qq.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_201126_269504_9CD34B05 
X-CRM114-Status: GOOD (  10.24  )
X-Spam-Score: -1.8 (-)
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In both rockchip_rk3036_pll_recalc_rate() and
rockchip_rk3399_pll_recalc_rate(), prate is an unsigned long (typically
24 MHz) and cur.frac is a 24-bit unsigned integer (up to 16,777,215).
On 32-bit ARM platforms (such as RK3036, RK3228, and RV1108), computing
"prate * cur.frac" without a 64-bit cast performs 32-bit multiplication
before assigning to u64 frac_rate64.

Whenever cur.frac >= 179 (at prate = 24 MHz), the product exceeds
UINT_MAX and silently truncates before the subsequent do_div() and
">> 24" shift.  For example, cur.frac = 2^23 (0.5 fractional step) gives
24,000,000 * 8,388,608 = 0 mod 2^32, dropping the entire 12 MHz
fractional component.

Cast prate to u64 before multiplying by cur.frac, matching the 64-bit
cast already used in rockchip_rk3588_pll_recalc_rate().

Fixes: 9c4d6e55377b ("clk: rockchip: add new pll-type for rk3036 and similar socs")
Fixes: b40baccd236a ("clk: rockchip: add new pll-type for rk3399 and similar socs")
Cc: stable@vger.kernel.org

Signed-off-by: Jingyi Sun <1045704958@qq.com>
---
 drivers/clk/rockchip/clk-pll.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/clk/rockchip/clk-pll.c b/drivers/clk/rockchip/clk-pll.c
index 7204b09243d4..fe75e469bc1c 100644
--- a/drivers/clk/rockchip/clk-pll.c
+++ b/drivers/clk/rockchip/clk-pll.c
@@ -180,7 +180,7 @@ static unsigned long rockchip_rk3036_pll_recalc_rate(struct clk_hw *hw,
 
 	if (cur.dsmpd == 0) {
 		/* fractional mode */
-		u64 frac_rate64 = prate * cur.frac;
+		u64 frac_rate64 = (u64)prate * cur.frac;
 
 		do_div(frac_rate64, cur.refdiv);
 		rate64 += frac_rate64 >> 24;
@@ -664,7 +664,7 @@ static unsigned long rockchip_rk3399_pll_recalc_rate(struct clk_hw *hw,
 
 	if (cur.dsmpd == 0) {
 		/* fractional mode */
-		u64 frac_rate64 = prate * cur.frac;
+		u64 frac_rate64 = (u64)prate * cur.frac;
 
 		do_div(frac_rate64, cur.refdiv);
 		rate64 += frac_rate64 >> 24;
-- 
2.43.0


