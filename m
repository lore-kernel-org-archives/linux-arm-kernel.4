Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07957606A68B
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 30 Dec 2026 22:31:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=v02VWrmx;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=PKOWPRX5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=UeCq96FkxmDGBzjB48C/hHmWaXCMYPw8LAaZF51ethw=; b=v02VWrmx5KuHhj
	FahmCCKp7XVG7CzTYGDQ1hoV53yi63elENAEx9k3Y3bBqU3+hoZd5cHu7u+d1dzEb996uc8gc7nNW
	wEg/H5kXXH9i0jcagVejet5UCGGe1wNfFG87pgBxshN3EIR6cMBD/yjwfpwr1BfaHWWKoz8KE1ma7
	s04ryis5lsCDaavJqz/F9MAqDzGlFZXyh6UicywL6GiUMdLC9jok8U1Ixq9NDGqiHqjjd4Z17PeWj
	b5pAq/MgWuxh1Yrp2rYmWWVqyPcr2pb4rprEsIEDdBfswx1J4OOehxsWNKsLzuOAlGByZj68K1RuY
	dSOBbliCXtpjzo+9B6fA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj2Cb-00000006VJM-2ked;
	Wed, 30 Dec 2026 22:31:25 +0000
Received: from mail-wr1-x42b.google.com ([2a00:1450:4864:20::42b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj2CB-00000006Uro-0CCL
	for linux-arm-kernel@lists.infradead.org;
	Wed, 30 Dec 2026 22:31:01 +0000
Received: by mail-wr1-x42b.google.com with SMTP id ffacd0b85a97d-4f13ac1b5e1so5276554f8f.2
        for <linux-arm-kernel@lists.infradead.org>; Wed, 30 Dec 2026 14:30:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798669857; x=1799274657; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UeCq96FkxmDGBzjB48C/hHmWaXCMYPw8LAaZF51ethw=;
        b=PKOWPRX5cZwpkKihbfF7jROz5axq/r+rD9oDy+WBHUkPJHxGMap1XkKe7gk9mu5RgY
         xYbP+49x12yt6o7xJVsq7xe5sDWPVO+hcwNRA6WnQniVUE3aJKsWsukrndOUrTD/WDZE
         D7rRC7WZUQWnI8qVqmTH0Iipy+C0sUwuK5wT4m6mM0HL+wxEDyE65+2X4vxl+ZQmnYoU
         7myzCMaUD7Ngl58VtdGXIB0m5eAKZwd1OW4kNayXtmxXQZjPBZc+SbVxvPEmlKYkJkRb
         sWzG4xFwTTEC1COcrnuMqafZ3sR8CLPmrta2L8Ox7q+1cIYILqEq4N7j0Pc3aC46SwFW
         daLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798669857; x=1799274657;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UeCq96FkxmDGBzjB48C/hHmWaXCMYPw8LAaZF51ethw=;
        b=YtiPiZai39AYnHKca7gG9yvV4aJW/jdTRj8mjvf7scNazJa2u/hAxdQp9LsS1tY1kK
         6PKKLKNEoqI/ULqOlue8qOwsexPIJPOOexcJr69myZTqRpwBypkMGM3BvNNLxwPEz2fO
         EVgn27w8qrkBcLeoFaRGB4F4iwo5cEQ7xHZIetaYJEI7vmmsiGi7qvd0TIp2nHdQWkeK
         FM8SNck+eSJfMBV7qTgCAZ1u2IYYuMYvP60JD5hQ4hhNsrU2YBvycEqXKy19Kpzb5wP8
         1es5w6UKnNNhiJ2Kl+4/Lm3ol60oHKJKL+Lior20O25/MZQM+XvuSSUyzwPXvorrTZix
         m+6A==
X-Forwarded-Encrypted: i=1; AL+hErENHBmXn4gqlY6du0aLOhlz0Ca1I1H4rmR+uvOLcwG6zMUA6eKqGXohE0q8+mwhFGfFYymiS7u7tN3Ookl9EPHE@lists.infradead.org
X-Gm-Message-State: AB4q+uFfnCbw3xXwrOiSpapsQmsTw8s2xTHarv5MZFSW1vttMT5dyXBj
	36lSeVSBR/6P85LhcT+Oc9bm471kDy24qwPwZBcp5oGN7p6zwP7uEfFp3nICo3Ddi5I=
X-Gm-Gg: AZFdTZfUc/OCDqsfsCrMosC9s7ZGhY3G2NFWHClibvzmP6o6JaASiysBE6fRHc6Btyg
	daDslnYTQznExlVFW6AAQG8d0pGu2wcoKKN/8/zaKcTXZ+rxSc1zSzocWgV3OV8VsuMFOKfsNSg
	BPr1pRchDZxTsWU76VnhHTgdi7u/DZr7AZQFd7YfjNh53jUk6tQ9xzkoSfZORSxyLWoHkBDaKXT
	pqy9EV7kwAgETiGNI8HyFemQHDFXTLHufy2oodSGRDPTBmefYGW5IbP/pA2Un0K3i7uXLYYStWl
	4Ber0mZ9yAAG/QN1QyXTRB5E74a7p5iXsdXIQKKjnSONjmFfbbgO+b7J+AuU+6CXCAv9OhoaAgy
	qq/zoPBQzfnNWb8Oh1jmDx9+4UiuCHsgOT6VSmwOKBkICaJoVSFERGwbBQWJs6irG5xTn4SWSv9
	UZLGepm1j7PkBmDXqdQ2a8M2ZSx5Pvlguw5RCfqucqKH7PfSrPplAqVKcTYvEsjVH+UKyuNgYZf
	y8KiSS+f52Mu9JXwTEvRxALlyGpg7HxYJ5f7Q75o+FeUJqn9QGKwoBR+0YzkTd5GVVcLVw2sr57
	JPeNjonwRapeWAbxUfQoqsoi0bYSXcgRmdWAaW4f74JUPLkpDIEd3zfDFd1NltgV9+KbOg==
X-Received: by 2002:a05:6000:240f:b0:4f1:5c53:aceb with SMTP id ffacd0b85a97d-4f15c53af0cmr26845237f8f.44.1798669857521;
        Wed, 30 Dec 2026 14:30:57 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f14e68a620sm44643140f8f.2.2026.12.30.14.30.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 14:30:57 -0800 (PST)
From: Jerome Brunet <jbrunet@baylibre.com>
Date: Wed, 30 Dec 2026 23:30:38 +0100
Subject: [PATCH v2 03/15] clk: return the rounding error from
 clk_set_rate()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261230-clk-ccf-range-fixups-v2-3-bfa55375deb0@baylibre.com>
References: <20261230-clk-ccf-range-fixups-v2-0-bfa55375deb0@baylibre.com>
In-Reply-To: <20261230-clk-ccf-range-fixups-v2-0-bfa55375deb0@baylibre.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 James Hogan <jhogan@kernel.org>, 
 Michael Turquette <mturquette@baylibre.com>, 
 Krzysztof Kozlowski <krzk@kernel.org>, 
 Marek Szyprowski <m.szyprowski@samsung.com>, Ulf Hansson <ulfh@kernel.org>, 
 Sergio Paracuellos <sergio.paracuellos@gmail.com>, 
 Heiko Stuebner <heiko@sntech.de>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, 
 Kishon Vijay Abraham I <kishon@kernel.org>, 
 Linus Walleij <linusw@kernel.org>, Tomeu Vizoso <tomeu@tomeuvizoso.net>, 
 Tero Kristo <t-kristo@ti.com>, Russell King <linux@armlinux.org.uk>, 
 Chanwoo Choi <cw00.choi@samsung.com>, Jian Hu <jian.hu@amlogic.com>, 
 Yu Tu <yu.tu@amlogic.com>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, 
 Miquel Raynal <miquel.raynal@bootlin.com>, linux-clk@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, linux-amlogic@lists.infradead.org, 
 linux-doc@vger.kernel.org, Jerome Brunet <jbrunet@baylibre.com>, 
 stable+noautosel@kernel.org
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=2151; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=aDxduL0HEUndMr1bfwQKlLHjWg6R3uNe/j5nyfaIDmc=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNmmbZKrYp2lFS8wPOkTNJ5Sqj75wbXV/twnn6gW9ppNe
 zzFrFm3o5SFQYyLQVZMkaWGu1r8naTWl1nTdW7DzGFlAhnCwMUpABOZup3hf8Wn+XY7Vkbaf8j4
 q6VUlfnvVt8ST4k5cwtaNZKyuKSlGBkZ7mSVOk/U3MxW+yxIumDpFVHh+q0GMayMX2JXFko7X17
 DBwA=
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_143059_148343_AAED5854 
X-CRM114-Status: GOOD (  18.03  )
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
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

clk_set_rate() first rounds the requested rate, and has nothing to do if
the clock already runs at the rounded rate. If the rounding fails, the
error is replaced by a rate of 0. For a clock at 0 Hz, this looks like the
current rate: clk_set_rate() returns 0 and does nothing.

Return the error. clk_set_rate_range() now also fails for such a clock, and
does not keep the range.

Fixes: ca5e089a32c5 ("clk: use round rate to bail out early in set_rate")
Cc: <stable+noautosel@kernel.org> # clk_set_rate() behaviour change
Signed-off-by: Jerome Brunet <jbrunet@baylibre.com>
---
 drivers/clk/clk.c | 19 ++++++++++++-------
 1 file changed, 12 insertions(+), 7 deletions(-)

diff --git a/drivers/clk/clk.c b/drivers/clk/clk.c
index 6f6ef93a6339..bb6b3aa6807b 100644
--- a/drivers/clk/clk.c
+++ b/drivers/clk/clk.c
@@ -2548,17 +2548,15 @@ static void clk_change_rate(struct clk_core *core)
 	clk_pm_runtime_put(core);
 }
 
-static unsigned long clk_core_req_round_rate_nolock(struct clk_core *core,
-						     unsigned long req_rate)
+static int clk_core_req_round_rate_nolock(struct clk_core *core,
+					  unsigned long req_rate,
+					  unsigned long *rate)
 {
 	int ret, cnt;
 	struct clk_rate_request req;
 
 	lockdep_assert_held(&prepare_lock);
 
-	if (!core)
-		return 0;
-
 	/* simulate what the rate would be if it could be freely set */
 	cnt = clk_core_rate_nuke_protect(core);
 	if (cnt < 0)
@@ -2575,7 +2573,12 @@ static unsigned long clk_core_req_round_rate_nolock(struct clk_core *core,
 	/* restore the protection */
 	clk_core_rate_restore_protect(core, cnt);
 
-	return ret ? 0 : req.rate;
+	if (ret)
+		return ret;
+
+	*rate = req.rate;
+
+	return 0;
 }
 
 static int clk_core_set_rate_nolock(struct clk_core *core,
@@ -2588,7 +2591,9 @@ static int clk_core_set_rate_nolock(struct clk_core *core,
 	if (!core)
 		return 0;
 
-	rate = clk_core_req_round_rate_nolock(core, req_rate);
+	ret = clk_core_req_round_rate_nolock(core, req_rate, &rate);
+	if (ret)
+		return ret;
 
 	/* bail early if nothing to do */
 	if (rate == clk_core_get_rate_nolock(core))

-- 
2.53.0


