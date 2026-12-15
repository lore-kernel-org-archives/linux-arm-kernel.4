Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E084606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 23:50:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=w0Lo4VYL;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ozUoKIs7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:References:Mime-Version:In-Reply-To:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=bayGcAu5WaLVhCLKdRTE+JWgsVk760Y37+xav8XnGf8=; b=w0Lo4VYLhCWB58IOnOUrDFXL6M
	qCzQ/i9VCcaq1aYpLivnDDq6XpdRiv1PGaFyxSShXbgCswWZVFzwZM2Bl1BBd00ZgWPf+LIiMNjis
	HAZC7s5zWAP5tEk5MZHep8i9x7yeH0/vwCxRqqFb0FLGYT+q2LpTiXgtI9uIYnDUcr8fih/aY/0c7
	mCxErn/ixUaJIuZoycrjSyedO4O57z7Rp+gC8WYEHOvZ1KGxtp7BIgYIE30Owznokc0Adtevo4XRy
	NMLZnRON/OTrdp1TLRLN3HhUfh1sie+2VPHgO8DjyCZ1s03S1xpkGohs0VK0YUebpd59y6dAUKsbU
	W/+F7OaQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdcIH-0000000BrIs-0PYu;
	Tue, 15 Dec 2026 23:50:53 +0000
Received: from mail-dl1-x1245.google.com ([2607:f8b0:4864:20::1245])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdcIF-0000000BrIU-0D4S
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 23:50:52 +0000
Received: by mail-dl1-x1245.google.com with SMTP id a92af1059eb24-1b608b74904so1223602c88.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 15:50:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797378650; x=1797983450; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bayGcAu5WaLVhCLKdRTE+JWgsVk760Y37+xav8XnGf8=;
        b=ozUoKIs7onlHmgVpSAEZGeQELR9rM4y9ycIs9+wGcHGLABoEANCMHxtoXzqczR+tTU
         nD9jgGK67DL81V4PdRwC4Sb3ECvf0PKWmWdpopx0OJn+tFKo1i9O1B2jM9gPLTwTYg59
         fjSgxD7ES2zan5temRtQw/ublYfYCBe+/TMuM+NUifKi8ywGxU6XRB6g+yTiiLTXtZPg
         EaAvIKUoGDJvr/AkTvZanpp1iSU0hERwrDNeVEE9UFZ25R1W+aWwU3YkckOuFC2WEJ65
         qYOUmW2bxkboZ2Xa/oZiKCZ2QHNdg1X9ttXdG4IjUYK4JL6d+cDq3U1Ei81syGCkR1NX
         Y5+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797378650; x=1797983450;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bayGcAu5WaLVhCLKdRTE+JWgsVk760Y37+xav8XnGf8=;
        b=BsQN2FRN8BpDA+tljWuTqx24W2oyWxbMrHHyIZsmu4haZu7DfZyuueY+RbM1TipBM3
         xOoFzmtd7wn44F59I75wzaOlUnkHNy2K98qdT6Rl98p7OUijGSe3ZHqmFsKxR6/gpdTk
         baYzU1Vc9/iXNnvu02mn94Blc/zAXr2hzFPXXJ2kLll5v9jlSnX1zV/vc1OCdjW13Crx
         YE218VN/qp//GhhCCSTuLTW+YoMYRBwJKnRlEeDxMyOYYCENLXZ2jdiq9zGs5Aj0BP7x
         3FeHEAWGkKxbhtdd33LAat/fHQIfrwDuhxuqXCqKNR2HrSCbYB6mVGUKvVvWa2UAaKxF
         6n5A==
X-Forwarded-Encrypted: i=1; AL+hErH2ATV92q/txIw9CZ7mq/YnQCmp99vO++VqPJ4o9r9EraO17XHuiphxL3KYYpiFeLPkGyl36reUqrrnBK6106R8@lists.infradead.org
X-Gm-Message-State: AB4q+uGgKCqCnpSlgsYTYWKU7298DBHZetTEprW15nCVWg8CL9bQ3yKB
	4P6RXeD71wS1mqA+4lDbmGXWKTEaZJK7XJzJae9ebixfALqURJFYht3kG6WAy4Mlvf33xnSgvN5
	MALBZtVy9YGMdeg==
X-Received: from dlbdm31.prod.google.com ([2002:a05:7022:6b9f:b0:1b7:761b:f89a])
 (user=elbadrym job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:701a:ccd4:20b0:1b2:42db:8a1d with SMTP id a92af1059eb24-1b8ee5b7f8cmr329695c88.29.1797378649537;
 Tue, 15 Dec 2026 15:50:49 -0800 (PST)
Date: Tue, 15 Dec 2026 23:50:48 GMT
In-Reply-To: <1797374303.series_2_clk_ast2700.v2.elbadrym@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <1797372954.series_2_clk_ast2700.00.elbadrym@google.com> <1797374303.series_2_clk_ast2700.v2.elbadrym@google.com>
Message-ID: <1797378648.series_2_clk_ast2700.withdraw.elbadrym@google.com>
Subject: Re: [PATCH v2] clk: aspeed: ast2700: Fix orphaned BCLK and MAC clock
 gate parents
From: Mo Elbadry <elbadrym@google.com>
To: Ryan Chen <ryan_chen@aspeedtech.com>, Stephen Boyd <sboyd@kernel.org>, 
	Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: Joel Stanley <joel@jms.id.au>, Andrew Jeffery <andrew@codeconstruct.com.au>, 
	Billy Tsai <billy_tsai@aspeedtech.com>, Yongbing Chen <yongbingchen@google.com>, 
	linux-clk@vger.kernel.org, linux-aspeed@lists.ozlabs.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_155051_093657_125B4DD4 
X-CRM114-Status: GOOD (  10.69  )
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
X-Spam-Status: No, score=-15.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_IN_DEF_DKIM_WL autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi all,

Please disregard v1 and v2 of this patch; I am withdrawing it. Sorry
for the noise, and for sending v2 so quickly after v1.

Problems I found after sending:

- The changelog says PCIe and MAC drivers see a 0 Hz rate. I could not
  find an in-tree consumer that reads the rate of bclk-gate or the
  mac*clk gates, so that impact statement is not supported and the
  Fixes: tag is not justified as written.
- I have not verified the SCU0_CLK_SEL1[22:20] divider (parent and
  divider table) against the AST2700 datasheet.
- The devm action added in v2 unregisters the bclk divider while its
  non-devm child gate is still registered, so v2 is worse than v1 on
  the unwind path.

I will only resend if I can confirm the register description with
Aspeed and show a real consumer. Ryan, if you can confirm what
SCU0 0x280[22:20] selects on AST2700, that would help.

Thanks,
Mo

