Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEBF1606A33E
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 19:06:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=f2DyLCZu;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=N4dvMSuk;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=RzD8NhbS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=mnXpcB0OYRQRZnj3O/uGUNxXz8h8vmQ1z8XutOZOjHM=; b=f2DyLCZue/01E3
	P4Gmvc8ycg/CpEhPUi+UEkyv6bUuH99DwMQ1uDylYUXNN5nJVf54VLn7//a4blWnzTHpjRsZqV/bh
	6fdQdPOUCBd9vh/q7dnPIwudgd1kn8eWnLx4yMDT0sqYP0mVJQ8ZAL1V6OvK+FmZpok796977hzd7
	Po4PMPWTp6N1sRbePFgIoJ4t2kLXitNo8BLGecRmINLuq+QKZ856CGErNR4IC3pTGeNWx9MOkmmj3
	0mqUFrRBpsn44bEpQomoLXY+AmJboQOJgQGBOhH3BH+ZCXdL1N98OVbsC+008BqyZ72KHoGBtip3l
	I3r+7U65gWwrcrhOdsFQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xedHx-00000003UDt-33Gs;
	Fri, 18 Dec 2026 19:06:45 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xedGp-00000003TIQ-3FwK
	for linux-arm-kernel@bombadil.infradead.org;
	Fri, 18 Dec 2026 19:05:36 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Cc:To:In-Reply-To:References:
	Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Sender:Reply-To:Content-ID:Content-Description;
	bh=mnXpcB0OYRQRZnj3O/uGUNxXz8h8vmQ1z8XutOZOjHM=; b=N4dvMSukEJhYAc1o7VSYzlGDgu
	zIeLNRmKjSG0dXRyrzWgxhnGeGMJwoZs9vxEfPDhgJfjQcn65Il9yty7Kf3t7La0S7qPaZzkibSJv
	E6IdP6/a+IiP8nBsaFkXH3KdNR++WefSTDUp02/0CuNFNiaserltyjMFadkTMoZDbDL8WDvCLm6CL
	rtvE9V2JWbGdr1+78fS/Z2LMkk90Gceuih5AAbN2kvj55m/EBCYD+832bvBtjjv9aUXdVueErSHjg
	AdwspaKLdlMmAPs48v7+VZ6zPas4AUmGqzOjl9wdt/UwB3G5VSybudM/TAGz/ZWRcVvB6qper7fmv
	ePJ9JS8Q==;
Received: from mail-wr1-x435.google.com ([2a00:1450:4864:20::435])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xedGn-00000008wIA-0kBE
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 19:05:34 +0000
Received: by mail-wr1-x435.google.com with SMTP id ffacd0b85a97d-4eb1151b3easo1620219f8f.3
        for <linux-arm-kernel@lists.infradead.org>; Fri, 18 Dec 2026 11:05:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797620732; x=1798225532; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mnXpcB0OYRQRZnj3O/uGUNxXz8h8vmQ1z8XutOZOjHM=;
        b=RzD8NhbS/ZMerjrvlHp2E21otaUd1/Zxa1nz7MeUFX0wqp0xvmHFGEblVZAk/+k8JJ
         mx2wTyBSl/11hNbzqq3UXr0a+9IiGOprs7r0IDcZZGHlWvbv6EmuDWsln0iBcXhV3Dvh
         /ccZTJNu0jqcLOsyt4oc3tx7wO0cSczFbJV001kbMCc8eBHnzg2cDJLpfSmsB2h7TMHg
         KFhnebEsVAnLd8+SBk4UNzdNrlDz4n7pHq8icDN/ThRWsZzzRD+c8RovzyKEAwaxDpDd
         aDJRr5zLQDyMOIhqqr0l1EB1fQvxDhgOr7rdhrePuxFxxZ9t7WFUvLfyFU1OgR0So/kK
         ENMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797620732; x=1798225532;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mnXpcB0OYRQRZnj3O/uGUNxXz8h8vmQ1z8XutOZOjHM=;
        b=vMhQ1pXQ5+dxfA8nTsXTEu7peJ4GA1SnlH/BwkxI1QAKRc6iwxQWOTbypzYuurVp77
         tFNPEQktmt7vQqk+nMySiObtwsSj3cowIL7yUZg9pJFzsrVX/1HdNfUqwfm1PEhGBYZ5
         4F6MjomCHRK454rQs+FRW/H0nzk9bJp151wZgglxxRn3fKR3U9yZ+iZK/t0ZIFCGZA5+
         hf0IcFrJgGFwhdQmnpRjVh2U0i+EpA4GIlo3Kh/wBhCYdDzV5e5AnT3G7nVYOLnljIXI
         epZ3/cdt3HjMCmivVPD5fPIxxOPdA5N01q6UqFLGYnsaMFo+HGJJWK7qWCl18NwIw7om
         icFg==
X-Forwarded-Encrypted: i=1; AL+hErGHYoKi3NCmWkkjAnxxZymHpoI8LDEsfvidlC2JGeIW4ccn9EYyYYRsG6DukAkXlUOQ9jsPP6tiQL9g3DvRPhK3@lists.infradead.org
X-Gm-Message-State: AB4q+uHYkXp45ho2Z6JrKXe+PkaISTLnpNqJ3OnII23R+xuqAjottoTy
	ukIgIql2dIkWct4sp52bgpRm4yoxgtP7tO0hqDGbp1T6sZH/HhnSTJXg7bYFoZLzoyE=
X-Gm-Gg: AZFdTZcasdhbxtqcqI0tuuEb7vw4FgJPzKDC8poj1V0nFuQnbK8xeEpYvSExx0IZHs1
	ueEWu9tG6zBtWGG3GrBq5P8vDm84iAHlhp/MX3oaqwKNo9ZO7ROEScUbXbxk6AlKTHo/NmXvqBW
	67Dna0aglu+T/SUAME5M7UePl2ONi1bXHB0YJwKCs4hHhAu+ybfpGBCxVxGE/iUBzdBoVaZYrkP
	SoQti/Z1KMBmFqXhnXrthMykO5EuttMed9OsNoehd7UPDybwTCkZAijxzcvUn29njm7QOIYGnqY
	Hw/XyqZkd9L5v5JzuW3Avl48lN52sbPFYwhk6j1IgjeLB3U9o43cyGMy2aS1FDFYKGYsk1d+VtS
	varqK5HtKbmhRrLBvyDYa5gNHZYQ3RCzpMaw5cRYDkrsZTG7fRt34J3zP/UhBCkI6KGboHAFwwE
	gnaHw/F8QjfYPBCMCFL4uVXGxtptBUJ6NFHqlZeTTY4F7hkMBwa8QQkyuzfa0tqbWSDir9SOJ2D
	VsAdfa3XyVOSMQdesGY74q3exuT10OT+DlUV4tiL962lniLgdeFZfUX2DfDMui2Os3HjSq1/fvg
	ShBTflLohwTzJEhlOUqlIEoDYBn94EbkTAhMcVPZgxSUlcPx/1F+brQwaj9+jrlPkC60ozAjser
	Qw/+LrJvNDhgY5Wc=
X-Received: by 2002:a05:6000:4545:b0:48e:412:3813 with SMTP id ffacd0b85a97d-4ec1df53f8fmr8627355f8f.20.1797620731845;
        Fri, 18 Dec 2026 11:05:31 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c3280b0sm23469479f8f.39.2026.12.18.11.05.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 11:05:31 -0800 (PST)
From: Jerome Brunet <jbrunet@baylibre.com>
Date: Fri, 18 Dec 2026 20:05:15 +0100
Subject: [PATCH 9/9] clk: warn about pass-through clocks with recalc_rate()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-clk-ccf-range-fixups-v1-9-3c515a04a7f4@baylibre.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2326; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=yBVJujqMS0npfA6ycbE4Jyb9JSZLdp4C16ddfSKQdgI=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNmqza9Xir1ffqlytszZnqaLy8tPlBpIBdeEqi1dnPv75
 Ptk7aptHaUsDGJcDLJiiiw13NXi7yS1vsyarnMbZg4rE8gQBi5OAZhIgQcjw5IsvUpJ+YlWhusL
 bHW+MZ+oDqqWKDMvu9NpzcS0yLPWiuG/O0NZRPHCJs3Pn9gT2KflLN+Sk/akKOzIinnBzDo7vr3
 gAwA=
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_190533_237250_31D247C4 
X-CRM114-Status: GOOD (  14.33  )
X-Spam-Score: -0.2 (/)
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

The framework handles a clock that has CLK_SET_RATE_PARENT and no
determine_rate() as a pass-through clock: it sends rate requests to the
parent without change. This is correct only if the clock runs at the
rate of its parent. A clock with recalc_rate() does not guarantee this.

Give a warning when such a clock is registered, and add the rule to the
documentation. The framework still registers the clock for now.

Signed-off-by: Jerome Brunet <jbrunet@baylibre.com>
---
 Documentation/driver-api/clk.rst | 7 +++++++
 drivers/clk/clk.c                | 5 +++++
 2 files changed, 12 insertions(+)

diff --git a/Documentation/driver-api/clk.rst b/Documentation/driver-api/clk.rst
index 294ead519bbf..f7d21b1296da 100644
--- a/Documentation/driver-api/clk.rst
+++ b/Documentation/driver-api/clk.rst
@@ -199,6 +199,13 @@ optional or must be evaluated on a case-by-case basis.
    |.init           |      |             |               |             |      |
    +----------------+------+-------------+---------------+-------------+------+
 
+A clock without ``.recalc_rate`` runs at the rate of its parent, and a
+rate request made to it is passed unchanged to the parent if the clock
+has ``CLK_SET_RATE_PARENT``.  A clock that implements ``.recalc_rate``
+may run at another rate, so it must also implement ``.determine_rate``
+to use ``CLK_SET_RATE_PARENT``: only that callback can tell which parent
+rate gives the rate asked for.
+
 Finally, register your clock at run-time with a hardware-specific
 registration function.  This function simply populates struct clk_foo's
 data and then passes the common struct clk parameters to the framework
diff --git a/drivers/clk/clk.c b/drivers/clk/clk.c
index e33f99c29f9b..e21057e036d2 100644
--- a/drivers/clk/clk.c
+++ b/drivers/clk/clk.c
@@ -4094,6 +4094,11 @@ static int __clk_core_init(struct clk_core *core)
 		goto out;
 	}
 
+	if (core->ops->recalc_rate && !core->ops->determine_rate &&
+	    (core->flags & CLK_SET_RATE_PARENT))
+		pr_warn("%s: %s must implement .determine_rate to use CLK_SET_RATE_PARENT with .recalc_rate\n",
+			__func__, core->name);
+
 	if (core->ops->set_parent && !core->ops->get_parent) {
 		pr_err("%s: %s must implement .get_parent & .set_parent\n",
 		       __func__, core->name);

-- 
2.53.0


