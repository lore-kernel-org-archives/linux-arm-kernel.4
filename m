Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94674606A332
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 09:14:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nrif5urf;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=Zk5RI+Lw;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=FGS9gR0K
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=SGRAbY0qtt4B/SIR3p5NB3tb/5wWc8AuGvCJz1fxZM8=; b=nrif5urfzI0RCV
	I/dAD1/u85OlcjDfO/zqiaZ0tmTNjTizbUjz+LRy0VS4JFRSCccq4TmSuEiDj6mEjyTZBEpE8oFVG
	t0Yc0DzVIAyIBTG4KtO8BD8PEB0wyge5OS2iVAPf2bV19UWmxSp8MdThOvcVM00schql0hHcJcW6q
	ebkExCY3kzuU1+k2lmtqTedROQJJNPSS3C4G9OWNZACkjZy7tVAgcFpxGWRRzGefh4suibsUggZzi
	BtF+6EWzoL++hRpJp5vJ9FmNSh5JXRYMJRK7qK9MXSDlD4Mkh/suRp9kCXZ+IHvYTRa1vsVLMjS3l
	zrs8YwlMdm9DeOXj/ZAg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZPN2-0000000HJms-2NDw;
	Fri, 04 Dec 2026 09:14:24 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZPN1-0000000HJmC-2soX
	for linux-arm-kernel@bombadil.infradead.org;
	Fri, 04 Dec 2026 09:14:23 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:Content-Type
	:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:Cc:To:From:
	Sender:Reply-To:Content-ID:Content-Description;
	bh=SGRAbY0qtt4B/SIR3p5NB3tb/5wWc8AuGvCJz1fxZM8=; b=Zk5RI+Lw171pP8kTdzan5h8DQA
	JAb4znB7zh0DnC47F4n+pF9erFzxc+X1dVbOKL2+0hqKC2oe+9coqLOAKGc2NGPNdpk8cbZwUga/6
	gmrLYdV6+rQNbqsFknEYE2TDaD5Y7r6/Da5JjCndem5sI/hBqDd9ojbJ3eUTOIvZC8wniUp23UZKs
	AmMY4FsQrKGgaFcyOeCNT1jT7uR7Hgqm5OWx7hSHfXbzo1bQfUquNOfQNuvQecoe5z2PvgCA52XYv
	5Oco9zI99L0OvNzVmu/I9Dh/2Z52emGzJPgBAHOHFAiCWbWb5XHGIMHiVdKADYn5KIS3YIsHBCn8g
	EjHtisiw==;
Received: from mail-wm1-x32b.google.com ([2a00:1450:4864:20::32b])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZPMy-0000000ECfR-2iNZ
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 09:14:22 +0000
Received: by mail-wm1-x32b.google.com with SMTP id 5b1f17b1804b1-4bb5b8ef642so6212245e9.1
        for <linux-arm-kernel@lists.infradead.org>; Fri, 04 Dec 2026 01:14:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796375658; x=1796980458; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SGRAbY0qtt4B/SIR3p5NB3tb/5wWc8AuGvCJz1fxZM8=;
        b=FGS9gR0KUiTpG/XC4+L/7Phg07THqOj1nO8ZjvP7/2DVY0JW1Gcz0Adw+yiDmLu/W8
         evbkVkDSP7Jcz67Ikv0/ilmfQcJjG+k7seIVDq4o5owFi9X2JIJxwmE2cYba4Kp9L7gH
         1t5JwNlAvFjq9EEsxRq+AwS2Mj7eno0/WFumkcIZmbUGy+R+GNysjzzC/u0BkHB3hYoD
         gC9q+woFxJCXK3RAAxnmEhNsFMSIySLz+GT5nRJNfz2Kgd1GhPWJ8F5Nc8RVlCTbZpZ1
         8lrRW14Vxueuu6sRt0pPWJDviTy5Z4leLKoP68+9SUT4rg3+ntVegMJALxMhak49s1+O
         o66Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796375658; x=1796980458;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SGRAbY0qtt4B/SIR3p5NB3tb/5wWc8AuGvCJz1fxZM8=;
        b=JvXsPZ8aj4KfFVvXASyud6zCT4Z1INkce7xPi1aS3JDT4fjB1f/znz4Yl5ueklVE5E
         767kZs/Ma29ZSQRLzp7oVfq5VqbWyOHCSTg596RVzeUE0IuerBLRO/ZHmoZ4rw+djCm5
         Iw/nWTc33SqpCqMu3y+9XHq/YHPHkjx7P4ft4NMrfVhWYYQGug2Kg/uGoRm5L+Vl89yc
         JCw+YT0CmmEU/tDLErUwYH2272t4Ud5CaNRCJs8pxcjYEU/PEpvN9Xw7Z4td+BiNxfOo
         Eui2o1tAlkrFx4ouaQx7VSsIoD8dcHkGIESMTPUh7HJLIj9Aw71+KkPqCTLt23kjYYD7
         u2Ow==
X-Forwarded-Encrypted: i=1; AL+hErESgrt3Q7p93rDKHe2WCjixBkz/uEaBIEQY7xEDgXtXvsUDoZFZ9Q4xeazmjGEP2ta53xm1FTYag4g0UG2VNLcB@lists.infradead.org
X-Gm-Message-State: APuU4Z8QEV3wR/DGGHjlgEYrYQKY3/lRnpoYIK8baq6jpw4o5K24DnNt
	aJfsNtWktiaCqJa6HOkwFYSYIAViYtHIlVaqptwBzOaTYy3852VqFuLhu9x1DBCXvPck5k6nIYk
	GPA2y
X-Gm-Gg: AZFdTZcXXcjwhYi5iQEemf8VzVhiqnpNKbPoD3IGtrzWdJ+yQu5f/1D28v0V4kLtQu/
	9cjfZB3hj9etfGkntP/ivGLv/c9l2GPhjD+Qz02Z3AqPgV3qUys/coQmAzOf143pNGiksaFQep3
	okGLnUlQxL2MSy4COfLEhUIE9mdXTWXN9LWs9kSp/5OrnzHe4gRkmfovTijNbaCMlndqAdj32vT
	ugc/lPigioZfUHAcSVdjImHxY1kcljGnzP5wu3yW1op6FXvTraXbHUqak0RQ50nKZuBzsfa3EPs
	sQva2zRMfh3kPCaKX2dcO30vplm/cP8LVovmDXvIAH+mJHeCk3qOjomMeMpJGtznGBV1IBCsiRu
	o78grVM5CTSjlKzj4lmS355mDHC+PJwtILYnRCmiW1YKs3kIcOZPM7xb/W/sGwdac2fHj+ARzBt
	oo9kxverFwk0RKYXnb0acbzZnH8sdb+XFRn4PNna0EJN+m5dVniSIfFvcDc5f1llZMIRS3EjmaK
	TdHPRiO4k2J2wQ7j2gNxDkO2yw56Xfi0AKwN6bmxfs3bNMVovXY/xMF3L6dFeReihA2610J6b58
	r7rzbwvGa3EPjcPM0+toyckehhsACVRVNJkwqtKZCY3dStvW
X-Received: by 2002:a05:600c:45c3:b0:4a3:59c9:a744 with SMTP id 5b1f17b1804b1-4bbeb876ff4mr22482685e9.7.1796375658559;
        Fri, 04 Dec 2026 01:14:18 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbdff53b41sm161182875e9.0.2026.12.04.01.14.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 01:14:18 -0800 (PST)
From: Jerome Brunet <jbrunet@baylibre.com>
To: Santosh Shilimkar <ssantosh@kernel.org>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Nishanth Menon <nm@ti.com>, 
 Tero Kristo <kristo@kernel.org>, Andrew Davis <afd@ti.com>
Cc: linux-kernel@vger.kernel.org, linux-clk@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org
In-Reply-To: <20261203224910.861331-1-afd@ti.com>
References: <20261203224910.861331-1-afd@ti.com>
Subject: Re: [PATCH] clk: keystone: sci-clk: Remove firmware based clock ID
 detection
Message-Id: <179637565302.3916230.17049823675789612274.b4-ty@b4>
Date: Fri, 04 Dec 2026 10:14:13 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=204; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=9LCZ9maUwG66kjUYhEb3uPGZr+b7e/oFtfFsO2OCU0E=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNlCLZkXuFb1CRxRztYua1y+9cFrmeKN+sp7ojSdlbm7F
 POP3LnVUcrCIMbFICumyFLDXS3+TlLry6zpOrdh5rAygQxh4OIUgIn0pDD8z9yx/Vqp7653C04e
 frXZ6tvhFapKfjLrmiVbfl6V2vLex4Lhv7veIvl7CtOSX2+bqmrhcfvz1VKLFTMfLynNTzZS33K
 qnxUA
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_091420_602918_296A4E4F 
X-CRM114-Status: UNSURE (   5.85  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-14.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Applied to clk/linux.git (clk-pile), thanks!

[1/1] clk: keystone: sci-clk: Remove firmware based clock ID detection
      https://git.kernel.org/clk/linux/c/d44c6130fbac

Best regards,
--
Jerome


