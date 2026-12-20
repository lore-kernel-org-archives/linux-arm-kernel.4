Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9215A606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 22:59:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2KuX59t1;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n+dWq1KB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=XaKo73IdYcpsP/TGIVyIFpmqrcpSCYRmkh6dzfGCT+A=; b=2KuX59t1csjgJk
	DY0jQfO2y/ATGFWCGSbndej6Vs+3HqwkAS43jpyMPwuyZESxYdbwQIFhlgCQIepf3Pl9R5QJhgxK1
	5neaJ9LiXon1aRj+0GrzhwRcUwZUcpKtGU9vkZEt7RoZctxDvX47qGBJ5pj+YpZxCO3SQf54LkZx1
	ywdFZwlGaVZEMRDpCKD+7Pm/gHApW2fthKtRLL2uVHhyJZ3PksWlwsvbcIGjukf4DfoVWbLxoww9n
	AGLbck8IZpzVQyvUx6CRRETFyhiE9PLlz63kRhqt7wUGU215IstOx3/ZmMYIW5LAsbyA3T1cG3GL0
	VpixvG2guUTwkJ9DmE/A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfPro-00000006rZl-19J5;
	Sun, 20 Dec 2026 22:59:00 +0000
Received: from mail-pg1-x529.google.com ([2607:f8b0:4864:20::529])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfPrf-00000006rXb-32sy
	for linux-arm-kernel@lists.infradead.org;
	Sun, 20 Dec 2026 22:58:52 +0000
Received: by mail-pg1-x529.google.com with SMTP id 41be03b00d2f7-ce1a838a5b6so2015433a12.1
        for <linux-arm-kernel@lists.infradead.org>; Sun, 20 Dec 2026 14:58:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797807531; x=1798412331; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XaKo73IdYcpsP/TGIVyIFpmqrcpSCYRmkh6dzfGCT+A=;
        b=n+dWq1KB0KAUbi/i7f30Iti2UOHcjGYbEC1I6R9WjqEPg7phvHDUcvmbeah5g6srR+
         5koIvW0XmsAQYE9bv/PoKRjgRrPWmQgEkqYg8dY7eixZwFjPo2tb4uEJpGjNATaHZ3Zy
         ng6o3nCUdJi8jXpiBvwWJ14R2witlhC7J345MTyH3Fze+Af3TN5+IrZ259n7mHNDpdDp
         y5swUQiQKqh3j62916UoZWA66SxtssjbGll250TrmqlQ8Ndc6T8oP3I4ALjOCJRwfqea
         l90sg+QIhjd2ZGWlIoNa7Q0fC0fApLseBfaCnFzu0wKH4J/odi6kbOS57DeIPKe/x/fy
         82vA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797807531; x=1798412331;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XaKo73IdYcpsP/TGIVyIFpmqrcpSCYRmkh6dzfGCT+A=;
        b=Yov6D6oM9xWxzbe32Shzs+Bn1XSCFovlrISl9DkD0p4gpRCDSFtIibfIX7ZqFYZAtZ
         Fj3qxx15YyUvMy57hG/LwTrjnqpyD2FX+Gn1koYhyqZDU5Hvd+pZLdy4dtdYIxJlFJi1
         hm64WxdKobyXa79gMJuacsHHcBYpqz4la2PSPYCrvWF876ouLyLtxRzx4yhBl4oE/Vwi
         oAH/5fBKDIghUtwoSOS9EFg7BNiKzvyHWQtBZva8/KYThaDsRTGE4brvLG7LxURwwDTV
         CS3IXaIPc5dwu3+VDz410krJ2TXkxGdV7U8+gDeyvSAjkJt3LTiNP0gp96r9LWxF21/e
         NARw==
X-Gm-Message-State: AB4q+uG5N5RrCXajp4V83ekaXR0wC9aK7V3PQA5yTEJ2EBtvPHcN7oQt
	cnT4ondg6d83ysVuqyGcpornUlsZIxhWwO/mpe/gLa8ul+2NJ4ZMXVCM
X-Gm-Gg: AZFdTZdG2WtMmWuzp/lE1ahMAJ2zVh45L9pyQWVx0r9kTJHh6Spcr8Gtou6yhpxNDTC
	C/jPjWXjt4xT13xPIN1O449oIjmTBCK2ziBSOpftSU1nTtiQ/6ekacHRlNbRurIP/gmdNd4a01+
	jAMByBn+ktJkjBC34Gs24sAtjy35eOG4TZaQcgvGpb58lh693Sw3mI1QDoxjT4EJrd1902V6jDA
	Jdf2V8wXIY4PjA0mKgJDp7h/k8x3sJ8A7aq+ytzkF6szNkv7HginR9XI5XlWhnJlNuoZ4m43nyn
	a0He+jCl6QU4dGD2KvwPtHQ1gTRCvQ0OXz+58apG3WoShupsVbcCaQXKrPHemCzNw2h4MzVEo8s
	yxcX8KQvsRfFt9kEFhdj1LhYyjl9x5yMkRNDNEJWmR++TRmg0s0xKpZUcPAICXTGM9Vl0A0SOiH
	WvLOoOe+eLFeTnL2MAwPe34pCZnbTKxfJBSEcvtc8AaAhJ+qy5/NMRrq617ncJmlb0z44zgHUEi
	LkvrLMPXuZ35ePR/cEp6tixHYGYo15kym7yag9zSYDxEpxxGcSvykz1ktQiyqyhvV1y6ySUFCxm
	6qe+fUnNHDHd2CjSUA34tS86lOxKQuZ7rKtSrycYLfi1DuiF5T7JndI7NdUz4ZYBsVsBDXvzihI
	m3EGRm1Lyxe5jUeeFD37FT7sASLzRNsmsel2RleO0r2UYPXXtVMK0hmK5QXT0HWlwcWnKNSTcMw
	mB466XZIph8hK+hve8Ot+dpWxA8egcN282kgVdWiWbwjLHevYGeCVAKWr6kIbopUswpIxuW1cGl
	iC9n6Eg
X-Received: by 2002:a17:90b:384b:b0:3ba:d4e:f344 with SMTP id 98e67ed59e1d1-3ba0d4ef3e6mr2665439a91.29.1797807530711;
        Sun, 20 Dec 2026 14:58:50 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6848067asm2806949a91.4.2026.12.20.14.58.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 14:58:49 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Andrew Lunn <andrew@lunn.ch>,
	Gregory Clement <gregory.clement@bootlin.com>,
	Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Thomas Petazzoni <thomas.petazzoni@free-electrons.com>
Cc: linux-arm-kernel@lists.infradead.org,
	linux-clk@vger.kernel.org
Subject: [PATCH 1/4] clk: mvebu: skip unregistered gates in the gating clock lookup
Date: Sun, 20 Dec 2026 14:58:36 -0800
Message-ID: <20261220225839.275525-2-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261220225839.275525-1-rosenp@gmail.com>
References: <20261220225839.275525-1-rosenp@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_145851_786415_B462BBBC 
X-CRM114-Status: GOOD (  12.97  )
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

mvebu_clk_gating_setup() warns when clk_register_gate() fails but keeps
the error pointer in ctrl->gates[]. clk_gating_get_src() then passes
every entry to __clk_get_hw(), which dereferences the error pointer, so
looking up any gate clock after such a failure oopses.

Skip the gates that failed to register. A lookup of one of them now
returns -ENODEV, as for any other unknown gate.

Fixes: f97d0d7aa8f8 ("clk: mvebu: add clock gating control provider for DT")
Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/clk/mvebu/common.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/drivers/clk/mvebu/common.c b/drivers/clk/mvebu/common.c
index 0f9ae5f5cefd..397133d67da3 100644
--- a/drivers/clk/mvebu/common.c
+++ b/drivers/clk/mvebu/common.c
@@ -206,8 +206,13 @@ static struct clk *clk_gating_get_src(
 		return ERR_PTR(-EINVAL);
 
 	for (n = 0; n < ctrl->num_gates; n++) {
-		struct clk_gate *gate =
-			to_clk_gate(__clk_get_hw(ctrl->gates[n]));
+		struct clk_gate *gate;
+
+		/* Skip a gate that failed to register */
+		if (IS_ERR(ctrl->gates[n]))
+			continue;
+
+		gate = to_clk_gate(__clk_get_hw(ctrl->gates[n]));
 		if (clkspec->args[0] == gate->bit_idx)
 			return ctrl->gates[n];
 	}
-- 
2.56.1


