Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6189606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 24 Dec 2026 01:32:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DlOEF0/w;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gEigOoFc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=vpQ98XTXZtFgEj7coWLanLcwKyPg13T8NrDGeoBKVhw=; b=DlOEF0/wtEXz/0
	/ScaXjU8RspfxIse/YkK4pn2dRCijmG5+zrt2jWwzoEpqthJRJqmwDgj+jAUtVFPbB0m+zxZsdxKv
	nejsDt1zVa3XF99in+uDSTZLolzyn0ofZFjYJoVFkbSWKPgETqFePJbxQhBucZT0Zn3fBwtldxKgk
	ijBYhxSazD3LEDtKpBvrC4ZzxWGo52kKFOfB9gC1BHbURyy/drcGYEU33p7XqkPMMbWtiDEb9nkGM
	9yRe95wRVhIUouDF2U6Vo7IKSSbLg2FU+6d5t62aVnEPwAN1pEtyQfW8NvD6Qj7QE2SxLvsnyFu/j
	/YdgbNHKoMfKwGyVUaNQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgXgl-0000000EHgl-1jwA;
	Thu, 24 Dec 2026 01:32:15 +0000
Received: from mail-ot1-x332.google.com ([2607:f8b0:4864:20::332])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgXfx-0000000EH4b-2UWY
	for linux-arm-kernel@lists.infradead.org;
	Thu, 24 Dec 2026 01:31:27 +0000
Received: by mail-ot1-x332.google.com with SMTP id 46e09a7af769-8654b652497so1500310a34.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 23 Dec 2026 17:31:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798075884; x=1798680684; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vpQ98XTXZtFgEj7coWLanLcwKyPg13T8NrDGeoBKVhw=;
        b=gEigOoFcg5P7GBhlxkkKsd22Klyolns5SCcVbp/RAktfTZRQMGvvVPzQDKK+qilNw/
         gBm02mzT+VuVGS6gCZSoDo5KAl3sPPOtWNJzozDZi1ZH+GiBHi3Pkg6oE3TWx+klPpuV
         rlsYbrQ+ovfsz7lvZEZdJELuYV9A02qXX16WlZnMgB7neeD6a/GJ7+ZpPOId3hJc3c9m
         tdRAJJPMuyKuCmY4mms97TcQSa5d/UvpC9i+eL0Z3vIMxSjaBUUqxvCQu+mrGo4zHCul
         1wI8QbkvNcYYoju1zRnQPaeWw+QSol8c5oFznXXrEQ0+WFE1l7dCRSYcgp7bGntijakN
         uEIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798075884; x=1798680684;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vpQ98XTXZtFgEj7coWLanLcwKyPg13T8NrDGeoBKVhw=;
        b=W4g0TG7fl0NfepBCaIlYnMDkRn2PxtSWReWcHXCJdWOq4wsiZ1KNzy9oN6k05JT9oO
         VL+raM+TFQY8191uSizFUHN6LcWvs6d/GSZDkivpiLnOZnQGEQpPWmVX037c/rdOd3JJ
         sxbJYN1jKyTtEY+tOnQqvF69M0pSJ1u8I3XkEMFcARIdLPZjdYd1kC2hp/rnL9KljJH/
         RvbZ9NzZRsER3mleJAsUwn/AWW6aCOnUtS+CLlmLQs05U2bVK9CoumOF35DjXZxm2wme
         OacyfTOiY4TSNal6JAZtPzSsL6R1h3HEzcGExbJJnjfHcbLfrE5I+uBSs/9zXgAcOoJx
         patQ==
X-Forwarded-Encrypted: i=1; AL+hErF6Yq5tBiJyxSX6aOma/yxZq+kdaaQ0xe/Zfw+KScdO78LEwFdiocyM9HN3C1rDneBEFg69iRkERlBstwkQ7dmC@lists.infradead.org
X-Gm-Message-State: AB4q+uESAYpyy9daQ63hrJzHrFoHO7nTFpSUWi6CNPkM989noe8TMCEQ
	V6qVMtyDH7g+0Ps3PdfYfV6wb+tnkdhyXBgMhjpMmJvtl+FVMPUWKj15
X-Gm-Gg: AZFdTZfm231rWbo+ZKFTsXClRdwkBzEZv9ZV86W5P0EiiefyCyaCFeqJ04/W8eif/wR
	6bxGJI2DcRz2TWDwf8+fzXUnY+r0VzC4UME9E4mhItVtmtLyWLmgjGkedpLjwK6bE8mkDIXvqbj
	N97cMcGsOQWRiaZujF5qo/uvkLStee/j84087GcAeTBGS8DmBmOl41ZiVVWZWPQkjrBStRk5mmH
	4ONBhlT1YC5P6oO5nxVmpFASDoQwYLB118P1belg23+P64Yk0zxUlptM6eAjvtDIbqZodAvropT
	zhVw6OO/rO/LN+/e80M+Wep47tN7mbKZtfDgJtbn2cWpU0qwx3gjAD7gxbDbpZfb9xDx+upQ4kp
	d1YeqFPk2B5oI/3Sde9fEawvfT8xdzRx0DrjSbg9jpGBv68iosPLKJWJRhzt5FYNwPARML9gB08
	wL6MJ9lxQV819KphN7pqgxlm0DOZUv3X+yRDGL98FhajoKu2zwqFnBa4i38dVIUqVwq+af0POWs
	+asYAFv5fLFfja/NedSrsNROjw2NXpNz4tXwykcciX4SPs87H3Lg8apacTzYo8IR6R5LPxuzfz0
	4dbePFtSseTpHUgJM41EHQA0DG/Juj6yxWO75KYMFW4xBL3tXYNyyho5HdINgW1ZqiwIeaVWojo
	K3nH1RGWlSOuBnr1AptRPwoExFo//M9pySIAScbz4KPq5BrdiVDm1HGCOacwnNsaKurwpfKrhwx
	FE8fRBwEWt1igCzY7QP2N1c2n/yNAm77nwIg==
X-Received: by 2002:a05:6830:719f:b0:864:52e0:cca0 with SMTP id 46e09a7af769-86683ee78c1mr6925871a34.4.1798075884536;
        Wed, 23 Dec 2026 17:31:24 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-866802b66b6sm6477851a34.16.2026.12.23.17.31.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 17:31:24 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: Daniel Lezcano <daniel.lezcano@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>
Cc: Patrice Chotard <patrice.chotard@foss.st.com>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Peter Griffin <peter.griffin@linaro.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Heiko Stuebner <heiko@sntech.de>,
	Linus Walleij <linusw@kernel.org>,
	Alexander Kochetkov <al.kochet@gmail.com>,
	Srinivas Kandagatla <srini@kernel.org>,
	Vineet Gupta <vgupta@kernel.org>,
	linux-snps-arc@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-msm@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH 05/12] clocksource/drivers/orion: Put the clock on init errors
Date: Thu, 24 Dec 2026 01:30:21 +0000
Message-ID: <20261224013057.3518964-19-oss.patchbox@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261224013057.3518964-14-oss.patchbox@gmail.com>
References: <20261224013057.3518964-14-oss.patchbox@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_173125_635243_D60F185A 
X-CRM114-Status: GOOD (  12.44  )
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

The error path of orion_timer_init() disables the clock but does not put
it, and when the clock cannot be enabled it is not put either.

Put it in both cases.

Fixes: c1e6cad00aa2 ("clocksource/drivers/orion: Add missing clk_disable_unprepare() on error path")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
 drivers/clocksource/timer-orion.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/clocksource/timer-orion.c b/drivers/clocksource/timer-orion.c
index 61f1e27fc41e..c66968d8f145 100644
--- a/drivers/clocksource/timer-orion.c
+++ b/drivers/clocksource/timer-orion.c
@@ -133,7 +133,7 @@ static int __init orion_timer_init(struct device_node *np)
 	ret = clk_prepare_enable(clk);
 	if (ret) {
 		pr_err("Failed to prepare clock\n");
-		return ret;
+		goto out_put_clk;
 	}
 
 	/* we are only interested in timer1 irq */
@@ -184,6 +184,8 @@ static int __init orion_timer_init(struct device_node *np)
 
 out_unprep_clk:
 	clk_disable_unprepare(clk);
+out_put_clk:
+	clk_put(clk);
 	return ret;
 }
 TIMER_OF_DECLARE(orion_timer, "marvell,orion-timer", orion_timer_init);
-- 
2.56.1


