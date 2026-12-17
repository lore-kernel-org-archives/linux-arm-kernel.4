Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E600A606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 18:15:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jIBKUCNC;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=a2weHrkT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:References:Mime-Version:In-Reply-To:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=k4zPzD4Ob7ObbnV15yMyZnp1/1yZ0OG8coR94iiSCjc=; b=jIBKUCNCcilB7e1MEevUGw+GR3
	ySKsvLm42YZ7K1vCU+tWNLil21HTBTPBC74/hL0uT7HC7saKfR1xF7weP9z1u+yfRZdbBt6Z2Iet+
	S6RdO4Z7R58GAI/4RJaNalBRPUZSUzQbY2DETIx7q2U3hccDMKHcDUEcKy3s7IXA/I5AOSqGhvi2t
	+1PWnyjspUso9cB+8Le7mQxhhtmcm7zEXLfOQ34nLbHHOOxY6jSh4+yWMnf4M0ezWGtciZLoEa+Cl
	CHIxz6gXsZWfnxA/eWWNa7u0bsFcIF27KM0QjnhYq3JL1fmyTsHHPZf1v/NDK4cMiKht/cTJuHJj6
	wYufaa8A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeG0g-0000000038S-3k3S;
	Thu, 17 Dec 2026 18:15:22 +0000
Received: from mail-oo1-xc48.google.com ([2607:f8b0:4864:20::c48])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeG0M-000000002wX-2IVv
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 18:15:03 +0000
Received: by mail-oo1-xc48.google.com with SMTP id 006d021491bc7-72738a1bea3so805635eaf.2
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 10:15:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797531300; x=1798136100; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=k4zPzD4Ob7ObbnV15yMyZnp1/1yZ0OG8coR94iiSCjc=;
        b=a2weHrkT6AI/EFgQbQ93UgNlmwZ35D16urQUnN03s2k07fShX0mcVxfB+InAsQBmLG
         Z89KmCttxFPdf0pxQcLmHZdX7ezi5U5sPnWpb9ygov0lr1l6pGr4mvsEpYajiVfCpTWe
         rKj5IBXUm9IzgZtzfrq+322qzHipNWWrA1iOmJRBBBvWjFQ308r1Bek5S3ufZuZT/pyF
         4AvVfTbmBfdlS/lyhPdoctC1d03OI2T4WM/dkWU9gPqiEyayNb3BDHq6LRyj8734P62w
         558BTNCh4WIsSOGUxv8RWftEWROHflziwSHZ3u1LP681MHDbGb60O71asPyB/VvtmduF
         E4XQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797531300; x=1798136100;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=k4zPzD4Ob7ObbnV15yMyZnp1/1yZ0OG8coR94iiSCjc=;
        b=pFwZmbRFYUDRcAkH2ZwckAFYeOLBrRaVWEqYvzFG+A8WFxXvjY9YLJvMHl9A+RSZKg
         tHhn7tfDG2Q/nvqLC44rVJkEC3nu4Pm44I7krZ5NRxOcYIR22cUEyFKHt257IOvXlWJz
         3aY2BAhNP5RVKx64njEyDsEParhfM7cVOnBP4sEkbJPbccMEJM9LXHvhxENqmRNnn38P
         VDUwnUXhE3CT/QkQcXexVCols715z4lo4b5+pHuQZJ1oysQmimznFrNYb8DB7gZ344qb
         jLFL5HXz6kHp1yZRFZa0kquXv70/a7WV1oJxCj14HhCgmjqwZvkjOES3g89qyhuS1iMD
         UF/A==
X-Forwarded-Encrypted: i=1; AL+hErHHpibAwG2Uf3OoXWboU5dqJqZCFvkKC8E3ZeQkhnLEwyPDvUbp5Cn27+pyVONj0sEt0EaJ/a3LNkbcS90bExGo@lists.infradead.org
X-Gm-Message-State: AB4q+uG0shqnBot3zJr3BB8kb32NshhYOegafHSXoZWdMGacRgpf6J/m
	VGp7+RDDccDU5zKQxBbZQUpW7+mYw2GZ0vLCKzJBNk6a07gaVdv6wKkWTNmL+PhJZsEFi8xhGH/
	nej/+aUryxTJmyg==
X-Received: from otnl4.prod.google.com ([2002:a9d:7a84:0:b0:864:acee:74b4])
 (user=elbadrym job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:16ac:b0:71b:c1a8:d01e with SMTP id 006d021491bc7-725d7a843c8mr2097279eaf.48.1797531299518;
 Thu, 17 Dec 2026 10:14:59 -0800 (PST)
Date: Thu, 17 Dec 2026 18:14:54 GMT
In-Reply-To: <1797378648.series_2_clk_ast2700.withdraw.elbadrym@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <1797372954.series_2_clk_ast2700.00.elbadrym@google.com>
 <1797374303.series_2_clk_ast2700.v2.elbadrym@google.com> <1797378648.series_2_clk_ast2700.withdraw.elbadrym@google.com>
Message-ID: <1797531294.series_2_clk_ast2700.ping.elbadrym@google.com>
Subject: Re: [PATCH v2] clk: aspeed: ast2700: Fix orphaned BCLK and MAC clock
 gate parents
From: Mo Elbadry <elbadrym@google.com>
To: Cooper Huang <cooper_huang@aspeedtech.com>, Ryan Chen <ryan_chen@aspeedtech.com>
Cc: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
	Jerome Brunet <jbrunet+clk@baylibre.com>, Joel Stanley <joel@jms.id.au>, 
	Andrew Jeffery <andrew@codeconstruct.com.au>, Billy Tsai <billy_tsai@aspeedtech.com>, 
	Yongbing Chen <yongbingchen@google.com>, linux-clk@vger.kernel.org, 
	linux-aspeed@lists.ozlabs.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_101502_591989_956C00DD 
X-CRM114-Status: UNSURE (   6.22  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -9.5 (---------)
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
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_IN_DEF_DKIM_WL autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Cooper, Ryan,

Following up briefly since we saw Cooper on the spi: aspeed thread:
could you confirm whether SCU0_CLK_SEL1[22:20] (0x280) selects
MPLL / ((div + 1) * 4) (divisors 4..32) for bclk-gate and
SCU1_CLK_STOP[10:8] gate SCU1_CLK_MACHCLK for MAC0/1/2 on AST2700?
We have a clean v3 rebased on clk-next ready whenever you'd like it
posted.

Thanks,
Mo

