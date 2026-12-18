Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C56A606A686
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 19:07:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yfu1eby1;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=c1GXfq9I
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=w2Y3doJVfmhFPS5/zOhj2J57zdUMDsmGDkXdFSjrgpE=; b=yfu1eby1d4iPjJ
	KPiNmOQs3j2AXunqePNF2FMOweV3gxIpk0I51sS7Ws93XhbCCzTK4pNqL7j+h6MwpSsIYftVUrGH4
	8f0twA1o9gou5itUc5BneLGzxtOMTMlq3X8LZe6dj3jQtWsfJNr3Imkcl0B0yOhkYmxQXQ7Z4OkGG
	Om6VwLV2Grx98dHkFZ/Bg65Epnv0pk/bwvuE+xdRKmzYfoGsYOZCsSi+olBqdiUFmbJlyODxpekHX
	3Lv9eMPelETYFMXexWT53Y6q3YJuyTBEfN2DVOCWviXqn05orscEYB6mhr37f/lg3fPhsRt8UN/8d
	OLdy2FOPGctY0dKYTjPQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xedI9-00000003ULg-0gUE;
	Fri, 18 Dec 2026 19:06:57 +0000
Received: from mail-wr1-f45.google.com ([209.85.221.45])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xedGj-00000003TBY-2znF
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 19:05:33 +0000
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4ed8035ab61so738979f8f.1
        for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 11:05:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797620727; x=1798225527; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=w2Y3doJVfmhFPS5/zOhj2J57zdUMDsmGDkXdFSjrgpE=;
        b=c1GXfq9IfIqXua0ZQZJ1GpG6xt1gsDx/a8UJk6XaQ8CWuHqQEAZj9qLb8Il2zP5P4+
         Bai2L/anxpaFNDH/R3bo0IUIca4Y5zFO+4zuR2qBFPKMjDj7cD1NZCqY1kpIJ4YV+QQp
         NyYlH7GRYtCgz3MLlxLw/Gim11at1KTQiYzRJBJR5qNbnJj6txBngTOw8xOR0uS3DNBh
         AAYpkAhQqZsHrgKxRMasXkppDd81k0MPsm3cvexSyrOp+Nz7EnCflrNBS8QPrbd1Ww+2
         Ox6ILqvyd3Z7oO0lua9oK0dWpEbiG8n77vW15JO9BlqWWjUAg1FoHwVwBZDfy6iS9CTa
         JaRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797620727; x=1798225527;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=w2Y3doJVfmhFPS5/zOhj2J57zdUMDsmGDkXdFSjrgpE=;
        b=p80YNqUlhK8ktd75f+a42r+yRDhKeZJTCkLkaetu4LsuZ4o7blesWopNTvkikYMnRj
         mjyN1sxVChWEP140j11q5pm2FhWqyqsdSMwJpZHtoYl6b2tJu6oJIpInPqsjSsM9tALv
         xfUGEWj/ykyMjCGEPAFAoa9MHhg9qzxONH4CeTe4W8dSTYUTGPkf02L7A6IkntX0KPUb
         O2GlEdDoHoVGEUWLntNdLzqNBkqyJE6HEsdWr8Z2ZOe9ulvBZCjv+xsdGIy3PYmatRd7
         rUEP2ffUDGKvxKs8iF2kbWFJJDduThS9Ly8+NueEa9IrSn7y8aGNlhvjkyHux3Yj1V4j
         TWqw==
X-Forwarded-Encrypted: i=1; AL+hErFKrQnk8Wc57hOykl/w2tRUjSALxJsOe41yJiOkS95pdaHPcbHh+0t/hFSbRJ9H0e/O+XSWuolPFJCwCVavH16e@lists.infradead.org
X-Gm-Message-State: AB4q+uFdALaPhT4UcdHsmfcsNsZqiwnUQlHHBzAh2nJUk4fh2/jhsnPL
	DaLMAmoZhD7xNzAW+kEjCsakrO6vY88ampCGrYrHwFdpGQeFnno74tKkN3p3Xj8Cx3M=
X-Gm-Gg: AZFdTZe32qIYfnyYfTHfWy9lcqoKJJosP95IxicHXukYJuXqYziuZ0OSYCSmeTSMvQZ
	xSUSUE4SmM2kx5/01RXOs5MfGZsABHc8z9x56Y7dnrypEaVinO5ypkHDt1UhA+Dkpwy8wlyY9xx
	fb6eRCPljrBkiYkR8gqfRqCPMT++JgxaCaep39ILQied8gYgLT2HRzP2rXFUcesngU8tLkL7t1j
	6KfbW9iVVGjAwTAL3qEi9MjZCeNC3leSqD41l/c7njB6XY60aTje5yhytZwIftxkT4h44EAxLQy
	WDtaHPpAPDur45iZKNKgXkva5m8pZMHusPc0dXTIzf0DeSIyOmWu3E4Aeg+I7j8K6rY5HFeaV87
	xqqdWYprNlINzGYZuD5CE8Kwlf0RyIk+nsbvBCbLvaG03Gm7HZzyE+MGhU6lDby1f0Dsl2ZXAr/
	7IBcbW94Brl5VSattR1zJRrFZ5YkXZI7bUAgLhrYjyt2FOzzSNWUsIreYB6paQ5dFBxIiHhoeHn
	+lx166s3rHrcz3YwXQO4LWKGOECXXxZN4Qt7mvKUqlcw+n4gZh0h8oJLgnYmedPpScwYYC1XTHV
	QU4w3TlNRsA9h/3nCLqaT7jceI7JpgspZm4XBkBMhNNEWXTrGEF1j9vBIV/6NtCe5NwBKQ==
X-Received: by 2002:a05:6000:1841:b0:4b5:7aed:6812 with SMTP id ffacd0b85a97d-4ee5041dc40mr1801336f8f.4.1797620727500;
        Fri, 18 Dec 2026 11:05:27 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89e60bsm20254818f8f.11.2026.12.18.11.05.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 11:05:27 -0800 (PST)
From: Jerome Brunet <jbrunet@baylibre.com>
Date: Fri, 18 Dec 2026 20:05:12 +0100
Subject: [PATCH 6/9] clk: ralink: mtmips: drop the recalc_rate() of
 peripheral clocks
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-clk-ccf-range-fixups-v1-6-3c515a04a7f4@baylibre.com>
References: <20261218-clk-ccf-range-fixups-v1-0-3c515a04a7f4@baylibre.com>
In-Reply-To: <20261218-clk-ccf-range-fixups-v1-0-3c515a04a7f4@baylibre.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, James Hogan <jhogan@kernel.org>, 
 Mike Turquette <mturquette@linaro.org>, 
 Michael Turquette <mturquette@baylibre.com>, 
 Krzysztof Kozlowski <krzk@kernel.org>, 
 Marek Szyprowski <m.szyprowski@samsung.com>, Ulf Hansson <ulfh@kernel.org>, 
 Sergio Paracuellos <sergio.paracuellos@gmail.com>, 
 Heiko Stuebner <heiko@sntech.de>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, 
 Miquel Raynal <miquel.raynal@bootlin.com>, linux-clk@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Stephen Boyd <sboyd@codeaurora.org>, 
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
 linux-amlogic@lists.infradead.org, linux-doc@vger.kernel.org, 
 Jerome Brunet <jbrunet@baylibre.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1230; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=Kr7H2H0WQ3BIo5cYWOBUFJUMzEfW6d+1eWrpPHFVNrw=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNmqza8aUl5dDeztef3n06eVDaILXyfFbba/ZLl+d03Wu
 sdaUsrlHaUsDGJcDLJiiiw13NXi7yS1vsyarnMbZg4rE8gQBi5OAZiImwAjw82DexTvm2mH/Knz
 ZJjmYMeUlyjA09oaZvkp7IB8VYXmV0aGe3ziKerZkTkMmx5/eptSkrrlwlKj7V6SE0RuzggJEdF
 mBgA=
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_110529_854982_169BD80E 
X-CRM114-Status: GOOD (  11.79  )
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
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The peripheral clocks have CLK_SET_RATE_PARENT and no determine_rate().
The framework handles such clocks as pass-through clocks. This is
correct only if they run at the rate of their parent.

The recalc_rate() of these clocks returns the parent rate, but the
framework cannot know this. A clock without recalc_rate() runs at the
rate of its parent. Thus, remove the callback.

Signed-off-by: Jerome Brunet <jbrunet@baylibre.com>
---
 drivers/clk/ralink/clk-mtmips.c | 10 +---------
 1 file changed, 1 insertion(+), 9 deletions(-)

diff --git a/drivers/clk/ralink/clk-mtmips.c b/drivers/clk/ralink/clk-mtmips.c
index ef0e14f25a32..d5d9fff3a9c6 100644
--- a/drivers/clk/ralink/clk-mtmips.c
+++ b/drivers/clk/ralink/clk-mtmips.c
@@ -132,15 +132,7 @@ struct mtmips_clk_factor {
 	struct clk_hw *hw;
 };
 
-static unsigned long mtmips_pherip_clk_rate(struct clk_hw *hw,
-					    unsigned long parent_rate)
-{
-	return parent_rate;
-}
-
-static const struct clk_ops mtmips_periph_clk_ops = {
-	.recalc_rate = mtmips_pherip_clk_rate,
-};
+static const struct clk_ops mtmips_periph_clk_ops = {};
 
 #define CLK_PERIPH(_name, _parent) {				\
 	.init = &(const struct clk_init_data) {			\

-- 
2.53.0


