Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 498FF606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 29 Nov 2026 19:34:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RbHWEZo+;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=htvju3en
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=XXOmYALJ1Al9Z6SIWyOyNkX9LqQD5oR7y0L4KSzj+S0=; b=RbHWEZo+jPsDDp/CvPmZ8nZJI3
	LMP3bNINpi2B9CNDljrLIdIH/VrfqYAqQOik/r3BtvmNHwpq8dSbRM4N0xyP0pNStdVBoIjbgv8VU
	asVl4v40GTfL3KuSNNWqfp5KVQWP/qlzAV6AP5OzrejOWSJE5qJ6YiQiTcdZUbX6XbeIlN2vp+WtE
	GwYdxWOthursZAWznPG5U1RoNDvVojAjpXvFVcGgLJ6bkQ2Toi1qUdIw/EX07mPHoE9/yLb/0L92z
	azk07V2X99dj0k1yszCWVrImqQG5CR3R7HGmL5hoZfpGOz+o+dxcbsP1skmcMhbB1DRZ4yojIgw+R
	Uio6iyBg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXkeq-00000002OuH-2Xr3;
	Sun, 29 Nov 2026 19:33:56 +0000
Received: from mail-lf1-x12b.google.com ([2a00:1450:4864:20::12b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXken-00000002OtI-2oBl
	for linux-arm-kernel@lists.infradead.org;
	Sun, 29 Nov 2026 19:33:55 +0000
Received: by mail-lf1-x12b.google.com with SMTP id 2adb3069b0e04-5c126fa1e3aso7308366e87.2
        for <linux-arm-kernel@lists.infradead.org>; Sun, 29 Nov 2026 11:33:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795980831; x=1796585631; darn=lists.infradead.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XXOmYALJ1Al9Z6SIWyOyNkX9LqQD5oR7y0L4KSzj+S0=;
        b=htvju3enN539yJEY/h1abj33+W1smP5UjjEFOhceu41mEqQLx4j9JaSLoWUeUdYdpC
         HI6zMlOxV+9L2cWchN+lJZ6C0dPArVfwWnBjFQWRZjvLeQp5zAmSjst4ABmKeEOTMipx
         4IfL7laJR5ZzMkBFgianlwgPRrw4DkuDeaI2zR15aDGlBa1W16iQk5a3lt+IFiExFmSs
         wD2RMXmfoHYqqhCNpaHRlSC4SK1JUGakNjWFvbo+qgwu6occiMX6MRlbYntE05Pzk+a4
         oTXLU21aABp4okXR58oQfM7jfWVDJ0ISLIjm94BUVRdFs0ETRPfcRqRpA2N9Lw6gtd/9
         eqhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795980831; x=1796585631;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=XXOmYALJ1Al9Z6SIWyOyNkX9LqQD5oR7y0L4KSzj+S0=;
        b=jdGHvELy+6BhaCla9uMFAbFBMg3K3amT/bazHlLidC1+aiK5Iyo7EoBz2dfRNGfF9L
         vuzM46Owu5Lu06ICtRoYQkmF0xrZmPbOK3VYCo8+KEvLlBxyXpTruhg4Fs7Kn4fZkiRu
         DtaoLNlPq7x8l9/TxgO6mTaCyosVysgDgYbrniBe0iLb2mQ9PeySVGUELiPm6sKStwxY
         26dhWuccqugZ3gntGWsfltT6Yn0uLn4XRJBjxJoAMhGqe03Q+XuMCHQ57nGjocJa3fE4
         SvAg0q3DzlxIf4agYfsVK985UlX4zVu/bLI1yBo6NQ1RjzDsM1Va9dWsTcA0AkHqnIMU
         EBFg==
X-Forwarded-Encrypted: i=1; AL+hErFK4FB2cfOF0rwISTw0+SPkeZcn3eHFgWR7BDYi7wjpVcICDGEZ7ecp1dud0nLShEy+uD84ODPBiWoNCZChMgkg@lists.infradead.org
X-Gm-Message-State: APuU4Z/4LiTiJAK46ekEktbatME0sn6lIA6RyCmltbgr5HfuZEXaq7FT
	/7VeGCyA+07NjPcP/elFz63l5MIgVAupGH+vfjjGnJNiFMqJ5JHXR3a8TaPmWVQO
X-Gm-Gg: AZFdTZeM7sY4c7JHCYPH9Auyht6fUfy6Pi3zIVyMZBMqvBKXPs3BzyKq87ObTu7l3ZO
	H1wJ6A9IAghyBIuSMBgX/Gvbd0iFpQADgFzTfH2dnGEenrkIueaGrO/wISELWV3LswZp5qHwvM/
	YPzj5SnT09WofMpmb3If3/jM02BMUlDStYfjql4A2sI7HVw7NW+xsKPLaMacsRjPw4mQgM4dDLc
	tVWd52mp9V5MvzdN+Y3q8qaZkVy/hQ/Xa9+Q1qUMQ1sfc0HNWwCpZAX2YKgDFOLSaGqRb6kviBb
	iVmDe30mMgUNShRH0sFFIBCGyZyQ2KcZdqdA/DV0InoOT6mPS1cGr1pIu1fNzUmjd1dioEO7ulI
	06anOYkhvx476GYQ6yLCPJjjR019KwCqm5aSSraLXMwecR436BmXcis1VLAR/jIPFOGQhUSVZc9
	Qi/nzSHeNOtnekWY1orKKFJb9926HmjuRY83vA86URONGm8NnglUZsnidPcybmeoW1EhDXRE8ob
	7MmQ9kSJ+g6vVwoFC5QXaPG6T9KxxckGpinvevXSQ8JhuERGqQOBpzz92beB5GrSP0zI+7xxY/p
	H41TP0OefNWvOHDnGuHh5dwx4JZqbQ==
X-Received: by 2002:a05:6512:3f18:b0:5c1:56a1:9549 with SMTP id 2adb3069b0e04-5c1bc7fe767mr9182024e87.11.1795980831259;
        Sun, 29 Nov 2026 11:33:51 -0800 (PST)
Received: from [127.0.1.1] ([5.195.0.150])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bd043420sm7561895e87.57.2026.11.29.11.33.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 11:33:50 -0800 (PST)
From: Jiawen Liu <liu1298662399@gmail.com>
To: Krzysztof Kozlowski <krzk@kernel.org>,
 Sylwester Nawrocki <s.nawrocki@samsung.com>,
 Chanwoo Choi <cw00.choi@samsung.com>,
 Peter Griffin <peter.griffin@linaro.org>, Stephen Boyd <sboyd@kernel.org>,
 Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: Alim Akhtar <alim.akhtar@samsung.com>, linux-samsung-soc@vger.kernel.org,
 linux-clk@vger.kernel.org, linux-arm-kernel@lists.infradead.org
Subject: [PATCH] clk: samsung: exynos-arm64: Propagate CMU resume clock errors
Date: Sun, 29 Nov 2026 19:25:33 +0000
Message-ID: <179598033933.2.16274950563244133260.pattern-ext-106.14@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_113353_725804_DEBD97FF 
X-CRM114-Status: GOOD (  12.97  )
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
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When runtime PM resumes a suspended Exynos5433 audio CMU, enabling
fout_aud_pll can return -ETIMEDOUT if the PLL fails to lock. The
resume callback ignores the error and can restore registers without
the required clock. It then reports success to runtime PM, allowing
a later suspend to release a clock reference that resume never acquired.

Return the error from clk_prepare_enable() before enabling temporary
parent clocks or restoring registers. The clock framework rolls back
preparation if enable fails. On success, the callback keeps its clock
reference until suspend.

Verification included static
review of the clock and PM paths, ARM64 builds of the Exynos clock
objects with and without CONFIG_PM_SLEEP, and the kernel patch style
check. Runtime and hardware reproduction were not performed.

Fixes: 523d3de41f02 ("clk: samsung: exynos5433: Add support for runtime PM")
Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>
---
 drivers/clk/samsung/clk-exynos-arm64.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/clk/samsung/clk-exynos-arm64.c b/drivers/clk/samsung/clk-exynos-arm64.c
index eac59c8df6fa8..e7e88df15e53a 100644
--- a/drivers/clk/samsung/clk-exynos-arm64.c
+++ b/drivers/clk/samsung/clk-exynos-arm64.c
@@ -359,9 +359,11 @@ int exynos_arm64_cmu_suspend(struct device *dev)
 int exynos_arm64_cmu_resume(struct device *dev)
 {
 	struct exynos_arm64_cmu_data *data = dev_get_drvdata(dev);
-	int i;
+	int i, ret;
 
-	clk_prepare_enable(data->clk);
+	ret = clk_prepare_enable(data->clk);
+	if (ret)
+		return ret;
 
 	for (i = 0; i < data->nr_pclks; i++)
 		clk_prepare_enable(data->pclks[i]);
-- 
2.34.1

