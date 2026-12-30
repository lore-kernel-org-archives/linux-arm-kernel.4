Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C927606A69B
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 30 Dec 2026 22:31:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XFMdlPd9;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=YFqkQGFH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ixcC+DLp8m9X14N1YakIo2QzVbpWeTsqnN3tMb2axVM=; b=XFMdlPd9n28+Bq
	BHTOTVweIQWqXPiKJFtqJFxX4aUTg+aAueRZ2VQvWuHEY5twBtfanMYQ3etFrxHYDhC5KFTrpTcRO
	1wTNwfqlZWqkUIn6NmC7vwncm5V15mENGP3dE49/3X1ffCP64rVZrSEAPSfjzq1L0fj+qE8+IlUA9
	eORQTj+YHCew2BkaZ3iUpZjpa9JW9GD+YfagDylOwAyWdjQ3Ea1W6DbAel2df9516Guxo4mY+rGHr
	2Rpw+HSBEYQLOPX05y2arcKWJIOhq5qaqYrmGl/2p60q0Bbyu5vUZnRXMMEzr+7fGUx0dHFhugWY4
	frEtwJzki5yRtB9Ra2Eg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj2Ca-00000006VHN-0rRA;
	Wed, 30 Dec 2026 22:31:24 +0000
Received: from mail-wr1-x434.google.com ([2a00:1450:4864:20::434])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj2C9-00000006UqX-310E
	for linux-arm-kernel@lists.infradead.org;
	Wed, 30 Dec 2026 22:31:00 +0000
Received: by mail-wr1-x434.google.com with SMTP id ffacd0b85a97d-4eff2ca98bdso4647464f8f.2
        for <linux-arm-kernel@lists.infradead.org>; Wed, 30 Dec 2026 14:30:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798669856; x=1799274656; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ixcC+DLp8m9X14N1YakIo2QzVbpWeTsqnN3tMb2axVM=;
        b=YFqkQGFHgFUyVM8IfYbtvDKBUboHjccHhy4YIyWfyQTpVV0jVubdXwsaM3JeZ2aA83
         KhXc4+cxv18orbou3gbtHzn1vyt48PxckbajWi/uxwwsyMaTiH+gt4pXPJu3j2MEKdsq
         tLO9KMsOkYvgan7s3p26R7agu12/Th9R3V77WaJF71qzERtGqRRSx+1CnNsbEUEx+n41
         GnhP+I5h0QbaAL106L3CQsYdRtHzmpadjq7piCmskCMDGSltUREv8s/DFFmMUnICkwi9
         fs8eXbDQ0Db0FVpz5yCyFAhniq6I8U1eTCr0dfXhbqRCGqZFo1xy3flr+kURr4iMH8NY
         q/Aw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798669856; x=1799274656;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ixcC+DLp8m9X14N1YakIo2QzVbpWeTsqnN3tMb2axVM=;
        b=G8cOrOWIOyyLQXkxa52BM5l9SGVoQaISq/x/yfh17DkX6YbQ1QUum1gKI8r0FNo+xW
         az6ZkgXRq028WyfjSeM1Nr6CGXt66Y31coEjxpmHywpRzfCINtHhgAA3OARFZBnNXPsS
         GwUIFgHePDAENyeEbHJrL498ZOUXeav/1SUJq4eIXWP+X3UIlb4w0O/0WHGHAFm1uw1O
         3O4D9jjjNzHVGDL3o9QUat/nR9EDMRAJw9r8PLoClQ94akMs1zhWZ2P7S/NpD53XujX2
         dojlndu/Foa6CBIfVhIHFu2mxlgIhtZhebDQ6hT6qGJ2qQqep/Oca/dn/FIRwWDvXzAj
         Xcaw==
X-Forwarded-Encrypted: i=1; AL+hErHMzUZkf44s3huOgZLl6LToFKeVwqTFoPaaAMTJyFY4HFbgQtDMao1Myjs7I5jRm4+VpWSvW9kx6LNPb/WWKBjp@lists.infradead.org
X-Gm-Message-State: AB4q+uFp+m7svq6B79xtqWP7DAgYD9cNkpkFToiGQyPqve0AiQVT2yzz
	j5tY8OnUwovAtsPyYJXgVEhU32hTjMXlQfm+jeyA0xstow7BzVQ8Bq4O07ZYD7EepFw=
X-Gm-Gg: AZFdTZfjImkOEtAMg9Sch8Y5Mnu9B+TXOP3G3jxMn9AJeaBx0QiQyw37+ryv4ZndLCC
	0sIJ0Of9iQPcXXiLbZ2Quf0h7BzQJAcxASNYA+7tI0HLcyD0WJjkqYbmLHGHUo1rmZp84A5lKLK
	NRgOi49b1toPGzqlajsh6+Wumv5ypOlC6U+atlKNDY2SYE6RqZbd/TOYW0qlVxWPa1QYXsBYDdy
	FGczhDUJ+jqHySvuqDvkyGU7SgrtuQqstoRftj6fIlAo+DeIq8A5s1puD6HitywBL1IS9tUoOhJ
	YGNEwvHSJmye4rKAE6wLd7jrivRXjZRY6ZncRDU1Kr4QNeKkF5DppDiMcOvSoLnxajhPXV+U+hn
	NsAzIYteLkkwqBI43XgcT+zwGb/G/UP7oHL8Y8IkCliGkJR1nnQKjoeMsUznwY0vBFddd0bZYLn
	FiqwuWOVsXvo2ucRFidqqUcF4+ZqBzxq/vaWN5fzFeLf2EJ82Gou9dVkbEXynhIyiimmhAtSbn2
	Hm8cX0WIh/OWP/75rLJKrMfuwBUnHLn9GIrvMomAU18tZTslNBQP54cZLsibObr5MOfWTtZbk34
	YbHJai0E5xQ83YAagJpRri20KXl8A2jCttgiBc1r/Owj37Nbc+aNyENPnH9G07Q+z0eOilPWV/V
	+wZ+RkkN/JA29US8=
X-Received: by 2002:a5d:5d09:0:b0:4f1:4ed1:2626 with SMTP id ffacd0b85a97d-4f14ed127b2mr32328429f8f.55.1798669856185;
        Wed, 30 Dec 2026 14:30:56 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efef94c775sm63163757f8f.31.2026.12.30.14.30.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 14:30:55 -0800 (PST)
From: Jerome Brunet <jbrunet@baylibre.com>
Date: Wed, 30 Dec 2026 23:30:37 +0100
Subject: [PATCH v2 02/15] clk: report a rate of 0 when a clock cannot be
 resumed
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261230-clk-ccf-range-fixups-v2-2-bfa55375deb0@baylibre.com>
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
 Sashiko <sashiko-bot@kernel.org>, stable+noautosel@kernel.org
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1607; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=cWnp36sdgoBK+X0ImJMFPXbUX7CUrS8VXpnW3k/M6hg=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNmmbZJ37WZdDl72jIOB+5XpZMma5y+E5zVcDtlkxTm3p
 TKf+YtfRykLgxgXg6yYIksNd7X4O0mtL7Om69yGmcPKBDKEgYtTACbyoJHhr3hinf06r/nrVnMv
 5QpsV72r6tU3/UYd7wobnqsbXnV8EWRkOOS4buXNFTd8rBbGWbyZMvv0rm+HBE7dOP787+/ZMez
 XctkA
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_143058_063633_90D9E617 
X-CRM114-Status: GOOD (  17.90  )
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

If clk_recalc() cannot resume the device of a clock, it returns the rate of
the parent. This is just a guess, likely to be wrong, and it silently
ignores the problem.

Return 0 instead, to report that the rate is unknown. recalc_rate() already
has to do so when a driver cannot figure out the rate, and the clk core
does the same for a clock whose parent is not known yet.

Fixes: 9a34b45397e5 ("clk: Add support for runtime PM")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/r/sashiko-outbox-278496@kernel.org
Cc: <stable+noautosel@kernel.org> # unlikely error path, clk_get_rate() behaviour change
Signed-off-by: Jerome Brunet <jbrunet@baylibre.com>
---
 drivers/clk/clk.c | 16 +++++++++++-----
 1 file changed, 11 insertions(+), 5 deletions(-)

diff --git a/drivers/clk/clk.c b/drivers/clk/clk.c
index 9ed58c088d02..6f6ef93a6339 100644
--- a/drivers/clk/clk.c
+++ b/drivers/clk/clk.c
@@ -1979,12 +1979,18 @@ EXPORT_SYMBOL_GPL(clk_get_accuracy);
 static unsigned long clk_recalc(struct clk_core *core,
 				unsigned long parent_rate)
 {
-	unsigned long rate = parent_rate;
+	unsigned long rate;
+
+	if (!core->ops->recalc_rate)
+		return parent_rate;
+
+	/* The rate is unknown if the clock cannot be read */
+	if (clk_pm_runtime_get(core))
+		return 0;
+
+	rate = core->ops->recalc_rate(core->hw, parent_rate);
+	clk_pm_runtime_put(core);
 
-	if (core->ops->recalc_rate && !clk_pm_runtime_get(core)) {
-		rate = core->ops->recalc_rate(core->hw, parent_rate);
-		clk_pm_runtime_put(core);
-	}
 	return rate;
 }
 

-- 
2.53.0


