Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7849B606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 26 Dec 2026 19:57:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=e/K+SRE4;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YzHzlfsD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ZwlfIYFVdzhjhAPUp2HUU7QkuUX+izWG1FaVdNy/0sQ=; b=e/K+SRE4bbNh+S
	OPwsoDYijbCgpqIx01WknVt0n2pgP0UbKaY5elmpMxUZQfs8HrB3VCB+js3xT9NXHPY7AQWAJIcWF
	4zHYRtwsLQ7gZOfLJMZMcdDiqo1NRvhpXpo5TIb094K+QPnXi8Q+2OyePVrTe1Cn+DKLslWUb2AV4
	ZghXpcP/gCy8NJumeRC3Q4PI75EDdsG6PjOfxYKns/aSYYR/Xw1tdDXAGldUd4t8gyySkRDrxkE5m
	Gp9zwHAfDSTOQNZ778Oyzeet0c6I2OBc+CmHX2lK9/blv0VU5NLmcZhl1AAIPASmBAxvut3710aEP
	JcnrIcUmxCnrmamr4WLA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhXtd-000000009Dq-3XeR;
	Sat, 26 Dec 2026 19:57:41 +0000
Received: from mail-ej1-x62d.google.com ([2a00:1450:4864:20::62d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhXtb-000000009DD-28gF
	for linux-arm-kernel@lists.infradead.org;
	Sat, 26 Dec 2026 19:57:40 +0000
Received: by mail-ej1-x62d.google.com with SMTP id a640c23a62f3a-c566eb60272so660043666b.1
        for <linux-arm-kernel@lists.infradead.org>; Sat, 26 Dec 2026 11:57:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798315057; x=1798919857; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZwlfIYFVdzhjhAPUp2HUU7QkuUX+izWG1FaVdNy/0sQ=;
        b=YzHzlfsDlvNtyuJ5NAK6oc3MIYMrsqnO5IFoACtQCYZRv73mbMy8Zp8RJglKAkJBTN
         PZcOlhnTPKA3WXIKoC78/mLiISTS9d48INQwKVqkAd4ral1Lq7uLyPLyFr8yRc6b1OXG
         ca45WX12BI9IXRJB2AW40i7BbKDgCzSOIWksBZj8W0SlWdrego1V2Ew20od+mL+ScjB5
         DuGWcOY1s8Ig5lX4J4bO9re8HciLZgQIUkMHa1FnPxLo8fJoKIHWzxXfYFy1P1FdZZlJ
         2w6Ri9B5PcqhpyYDf0XfWNuaF4rpVxL/bCgBs5GTnEVBYlkRg01CExBwzRvuA7uestez
         22Mw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798315057; x=1798919857;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZwlfIYFVdzhjhAPUp2HUU7QkuUX+izWG1FaVdNy/0sQ=;
        b=zvBiSgsxzyj2XTfrKPmTHgxX++ZXGXJtF6o+nRXo6aIdvu2oWrBn8oLAQEJUIdj8RM
         8m0DmFkCak8WXRNsoIOlgAl1ypBXlx7CunNBE9+xVZezwTWiIKREU0670Xaq8/Nvj/xQ
         gEdmJ/IRpX+GHkg4Bclv9Pz9H2urRhZJyxdV5LJzix1Ap6Oarc6i0E5jtHod63vlceMF
         IQwSulkREee6ybjbCzvXOjlnm+0LGONf+bHSE+k5Uu0qjD7oHuXsCVMVUgFGIVgv9M7L
         nKRmHn3nbieb6Xt8VqfTuSr6YCg9mLFhcMe+Vikrn2A9l5PC/WdTi3OstrdJ09IF1+Rz
         lvlA==
X-Forwarded-Encrypted: i=1; AL+hErEf/koxWkR1uzOvdPpFTx0guy+SBMKjj4p1Wzzdz34wcpcELPqYjXcXWRsbEyFOGPjxoREmmpzfqkgHs7CZSWnw@lists.infradead.org
X-Gm-Message-State: AB4q+uHV//E0mmrzIXim5LlZNK/78JbKRJ3Rkr+2Or/Ojy01bzrEJYm9
	YfPAnfoY4vZM3/1+8ERt1diJI5th65vf4BUildBTYVvIffERTXDF22UM
X-Gm-Gg: AZFdTZeVp5QL9i9vDpZBBniOPM9drRmcj4f+en9bKC6ZBY8xzYDDn0pl5PqOwbXJhuq
	P8UDgskyJ5JB+xsvlZp7xQU0ehe3xmNwrZmAlSJglz8znvDCXacalGiHbh3aLMwVNCd7IQJIQL5
	1m6m62AokJxzO1+s0qKlvBY+/hCefpJ88gAbFcrxoESEWchOItwX1U80tMCGmaQ95lV59TxXBqw
	uqQndMrLPZHud0bEpQaiYEMNJTVHlOMhg2RRAzfLboUw7sLdE0yHjLVZIoML7tGiY/WqhK1oa5c
	2guFRSQLYv6U0mIbOdyHsm/SOwDIO5uKzF0dStcMohWVuTkzqw8dd7cn+hmXkrEieGUL8QEaiFq
	/dOwM4uTP0y4kqFMFngXsW2FYpYGfcgEL6Den1FJBNDYxQvxxDpeBz5WaYNA1EaHViodzV6cQYG
	QPEy/qlTI8t4FJ7WUUigJ5k6Pk5t7YIm7//vTFoFC7/gRMZI//Vc/quAWix+L40ogZ6RV3YUnrl
	FLsFh5ju92DgF8S5ozbEavAWplIQJiQismTwrMhnInSztJdneOqq5H7pdegLeyVz2Xs94acXRzj
	GYW5FeCr/jS9nYrsIDWNIDpGST5bFBv98thKRPL1kKoEUBNs2LOj3lrCV5/K5Wfrf1+XpdRQepc
	bJ/cGN2hFZt/ZqQ==
X-Received: by 2002:a17:907:9605:b0:c52:701c:eab3 with SMTP id a640c23a62f3a-c59ea82da53mr849390966b.43.1798315057211;
        Sat, 26 Dec 2026 11:57:37 -0800 (PST)
Received: from localhost.localdomain ([195.155.170.199])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a438e2fsm627920866b.5.2026.12.26.11.57.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 11:57:35 -0800 (PST)
From: =?UTF-8?q?Adil=20H=C3=BCsrev=20Tepe?= <tadilhusrev@gmail.com>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: =?UTF-8?q?Adil=20H=C3=BCsrev=20Tepe?= <tadilhusrev@gmail.com>,
	Sam Protsenko <joe.skb7@gmail.com>,
	Alexey Klimov <alexey.klimov@linaro.org>,
	Sylwester Nawrocki <s.nawrocki@samsung.com>,
	Chanwoo Choi <cw00.choi@samsung.com>,
	Peter Griffin <peter.griffin@linaro.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3] clk: samsung: exynos850: keep APM RTC PCLK always on
Date: Sat, 26 Dec 2026 22:57:31 +0300
Message-ID: <20261226195731.2164182-2-tadilhusrev@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <ed714090-fec9-48f2-9e17-545ffd33d962@kernel.org>
References: <20261224-clk-exynos850-rtc-pclk-v3-1-3100b968f26c@gmail.com> <ed714090-fec9-48f2-9e17-545ffd33d962@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261226_115739_563027_A870377C 
X-CRM114-Status: GOOD (  15.80  )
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 25/12/2026 08:39, Krzysztof Kozlowski wrote:
> So maybe clock should be taken by APM/ACPM device? Does the firmware
> operate/needs the clock regardless of kernel driver?

Yes -- the firmware needs it regardless of any kernel driver. The APM is
a separate always-on microcontroller; it reads RTC CURTICCNT over APB
from its own power-sequencing handler, which runs on coprocessor
(WLBT/GNSS/CP/CHUB) power-up independently of the AP -- before any Linux
driver has probed, and while the AP is suspended. The consumer is not a
Linux device.

There is already a Linux node wired to this exact gate: the RTC
(rtc@11a30000, clocks = <&cmu_apm CLK_GOUT_RTC_PCLK>). But it is
status = "disabled" in exynos850.dtsi, so in a default config nothing
claims the clock and clk_disable_unused() turns it off -- at which point
the firmware's APB read stalls and the SoC warm-resets. Leaning on a
board happening to enable the RTC to keep a firmware-critical gate alive
is fragile: the firmware needs it whether or not Linux uses the RTC.

Modelling it on the ACPM driver instead does not really fit either. The
Linux ACPM support (drivers/firmware/samsung/exynos-acpm.c and its pmic/
tmu/dvfs clients) is the message transport to the firmware; it does not
own CMU_APM gates, and tying this gate to its probe would reintroduce
the same probe-order and AP-suspend gaps -- the firmware's RTC read is
internal to the APM and is not driven by any ACPM message from Linux.

So this is the case CLK_IS_CRITICAL is meant for: an essential clock
with no manageable Linux consumer. It is also how the two neighbouring
APM gates in the same table are already handled -- gout_i3c_pclk and
gout_pmu_alive_pclk are both CLK_IS_CRITICAL for the same
firmware-owns-it reason. This patch just brings gout_rtc_pclk in line
with them.

Thanks,
Adil

