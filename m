Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9B29606A334
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 01:58:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4TJC4evz;
	dkim=pass (2048-bit key) header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=jvbqIv7M
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=nl1ej5QUcbNyr/t3WsmuZoObsC8ylWa9u+emqEZA6Kc=; b=4TJC4evzCFnOLZ
	/60PFXdBHJn+HPHNTNDBUGt5feM3fPF9ip9Nfuel2NQo4OBAVohNPfIGAIJ+JnkGcphvkelE2Nk3B
	IHtpJAvUVgiDgUOHFsfAeBLeo6ZEm8syE9ixqkLMjIsXtnN5G2bwqjCEg4xkyjiduXbdsnS+5rrCE
	Zj9QCvOnqbiw0E1svl1+HCa7GO3Q0FNvg5TT1mP73qb5Da32xk/JtYLDMHq75Rl+jvc1MbSv3xEu1
	ltrVDVk2eXPZpqeZN5w5oCMiSfxejMHoWr7xyfK1YoAQ2cdmzE+l5ChJihu2c1rpv5tvn+ODYXZjG
	oxg+i/exazTDzmv/xZHA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xf6Bp-00000005b06-1h4L;
	Sun, 20 Dec 2026 01:58:21 +0000
Received: from mail-pf1-x434.google.com ([2607:f8b0:4864:20::434])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xf6Bl-00000005ayt-2jEK
	for linux-arm-kernel@lists.infradead.org;
	Sun, 20 Dec 2026 01:58:19 +0000
Received: by mail-pf1-x434.google.com with SMTP id d2e1a72fcca58-8c70c2ab5a2so1481680b3a.3
        for <linux-arm-kernel@lists.infradead.org>; Sat, 19 Dec 2026 17:58:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=jclark-com.20260707.gappssmtp.com; s=20260707; t=1797731895; x=1798336695; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nl1ej5QUcbNyr/t3WsmuZoObsC8ylWa9u+emqEZA6Kc=;
        b=jvbqIv7MD6gM2fFCR4G0m2KWa2qj2zu/MLhkyPkwZiZtqmIBrIW7R4EUwmqGDi4rJm
         2dADOKBg/EbUSawlQc5KjrSn2ze83+fQadNbgx8oMg2biUNmITmMb08eZo7ub7ttLiVR
         Gk4G87OPSfkKtwW/9z4wTi9YV1JWCuxJI+lB0pRp21ngEz9Iy3BMNet/RlR8Y4R+USgd
         WN+TiVi5kKc5Z0JCfI9JrCd5iR5rUCotI0rmrpDNO9a/80AQVk9sjLJ6Doigtr07ucGO
         LBJhh701G6RvWzoyghb9dYnF3mr2dvw3w+NZP+s3o9WqNF1ZHlz+hI5xK1tUZud3+kAj
         IoIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797731895; x=1798336695;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nl1ej5QUcbNyr/t3WsmuZoObsC8ylWa9u+emqEZA6Kc=;
        b=ZnWeewLU7maGUgrEupwehCVJisAtzPSeyteses7pE3Jwd/2VwMt1SqS5OJJh//IDnc
         i/f2uOPTzFrB3qkKWI4kRmCHyE4ZC2J3fvrTyJDNiQcxJmDzNLN7LzwzUlpMokWE1Vpt
         XuOscjvVDajf31zy4WCPyeRLA4vmOsH2m663vEDXNefsXYM+zyuURKix2MZqQIiURtoT
         zPqPWR8Ife3dlQFumDSqkkvXpiOupVQOfErhp0UDmN9tiFmrWp36RItxqrbt6LeLFw5x
         nr1CHBH4qFSQ8ngdXPKvgVfrY0cf8kyDDCtA6EXWzO5oPOhPqrdGiP88SbkXtC8MeyLj
         6vtQ==
X-Forwarded-Encrypted: i=1; AL+hErFi28+1lb7irvZj7qsO6LA3tQCGv/gWPkk/zNmV5rQma6AXaaBZF6k8+NGU/UnmjuxcPTnQAZv7NyCOsUfRBcT8@lists.infradead.org
X-Gm-Message-State: AB4q+uE7KNTyLKQ2xkZIUAM1zQii90lAKAypBYUP0NcEmmEroU/YCBNT
	3FMtuxyUhw6XMY7XrHByVkpEhu/pL+4PJd6SCaona2PExl5eVJ5JObIQeqXpR1RXTw==
X-Gm-Gg: AZFdTZeMtG+GCKpKhUPojyf2X9qgXhOvRDjTGlYo3mzhT/ArQ8REw37lAoVNejLhidN
	EiYGBTHE01SqrDQxe6kcY+5ovtiHmGW52Sdtbv/l34JbNSy8xMhCj2PfmlMCr2RrH33iC9G2/z+
	UJEhNo2FpWeZIhMwKWDQZNxqUPZxlxnz8wAPkLaLXKT1gwu4DHPcFv6cZdkLL6W45JoNQIKcHXl
	B5msEc01xHHzh8lKTuFPTyXXTLO3ow5g4g7oK+wdioaOmYla+TbeIY2d8rmvJ2Um/ZClVK1au8n
	DiKXhYAm61E0GvBSLC1uCCqgX+C5y3q7EiKwiKn0uAz1drt1Ii8Qom6IhSUwMKBJYd18acqdiFF
	5zpLbiRd/4PdpagpJ8BAsFfeDMuOrrtOWaOxa3E/j8n6rxuZmhejVbuc1L5qkmr23OxvSolnkTq
	NCspvw3MJuduNQ62dinQiMG8QMQD2vx62+1vB+bSLa8fj+32HvRNVP8zeMJdpo/jfgisbISbJXs
	YS7VVOn1DQfiiazcALW+KxBQDkhB+iaQcgaGl0FIG2e5ljxNgpkdAvXNG6i24HpQpkUCPg20AVY
	Z8xW2ALfHH2rlhc7ctiUDpaDEJ5otLF6PGCoGGHvFBGSxEuv6v4tvyi3QzKx3PiKpsiUfM11EVo
	n+f9VQeqHPiwgEzKpHxmb8arrf0a1yQ6O2q9KFg==
X-Received: by 2002:a05:6a00:2d99:b0:8ef:6ab:454c with SMTP id d2e1a72fcca58-8f24612d307mr2700933b3a.34.1797731895463;
        Sat, 19 Dec 2026 17:58:15 -0800 (PST)
Received: from cantal.lan ([58.136.75.69])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623aa64sm2126061b3a.10.2026.12.19.17.58.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 17:58:14 -0800 (PST)
From: James Clark <jjc@jclark.com>
To: netdev-bot+sashiko@kernel.org
Cc: maxime.chevallier@bootlin.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	mcoquelin.stm32@gmail.com,
	alexandre.torgue@foss.st.com,
	richardcochran@gmail.com,
	zxyan0222@gmail.com,
	muhammad.nazim.amirul.nazle.asmade@altera.com,
	rohan.g.thomas@altera.com,
	netdev@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH net-next v2 1/3] net: stmmac: xgmac: read the timestamp status register at the XGMAC address
Date: Sun, 20 Dec 2026 08:58:09 +0700
Message-ID: <20261220015809.1753995-1-jjc@jclark.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <179772744365.3147.5990565625174466189@kernel.org>
References: <4bde13cf59e3b53c828cc86871b6f78cc0f8d1be.1797505982.git.jjc@jclark.com> <179772744365.3147.5990565625174466189@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261219_175817_745580_B8F03DA8 
X-CRM114-Status: UNSURE (   9.14  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-7.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> [Severity: Medium]
> Can this FIFO drain race with the dwmac-socfpga cross-timestamp, which
> uses the same auxiliary snapshot FIFO?
[...]
> Should the drain be serialized against smtg_crosststamp(), for example
> with a lock that both paths take around the flag check, the PTP_ACR read
> and the FIFO pops?

This was raised on v1:

https://lore.kernel.org/netdev/20261210053606.855102-1-jjc@jclark.com/

The race is a bug in how stmmac_enable() switches channels. It affects
the GMAC4 timestamp_interrupt() handler in the same way, and is only new
for XGMAC because external timestamps did not work on XGMAC before.
Fixing it means changing stmmac_enable() for both cores, so I think it
is better done as a separate patch.

James

