Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E9A8606A683
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 01:00:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2tlWqLYX;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Nc3EcmhE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=D0BnkguCE62hd09B9J8XMGkQaSGo4lY0q+1mihokLxc=; b=2tlWqLYXZr7RcK
	djLyAz+ISzB4uLbK3U7ZKJO207IQJ2Qk4f9N7L8lO5Uw4UpqmFPmCR0HGikrwamDeJGmtuOJcn3ci
	+Qp5NpaIvv7N3YeVQuTVyh9xtoPqpbSWfICElib27q6PCZIhIDNXvz+rr048fjCNeSZfeFkXDjXIq
	WSb24HBgsBkFHV646DE3GOMrtJlj4PQQvdfiadpf1N2IW117gRpVbgwIvz/HyyowxWw33lFpj3M0g
	njLkwpYlZ1R7vZQGAoTNqn0zJJUDldpnuXo5wozUzAYtztd+tJ73cqntzUatza8wonjZdEvqwFSFa
	Yp1QgA0/MbUj7wvELJDg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZHeb-0000000GIGP-3fkh;
	Fri, 04 Dec 2026 01:00:01 +0000
Received: from mail-pl1-x62e.google.com ([2607:f8b0:4864:20::62e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZHeU-0000000GICP-2SfN
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 00:59:59 +0000
Received: by mail-pl1-x62e.google.com with SMTP id d9443c01a7336-2f0621eec70so1419225ad.2
        for <linux-arm-kernel@lists.infradead.org>; Thu, 03 Dec 2026 16:59:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796345994; x=1796950794; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=D0BnkguCE62hd09B9J8XMGkQaSGo4lY0q+1mihokLxc=;
        b=Nc3EcmhE9UnTV/h1dBZZZFAjlQ1ZpXHepMgWr2PrhH6rli9wiCz/nAQhqmDp66XLve
         ETv2QaK91I9T4ef19JOTwUvmVPT8wwjI4nf9pfwMcBrZjOCHSidR0Tt2tIMDyzZY31Xm
         q+/wsmg3l2RAlypmBr0R/cmmBKtusYKkcnLM9cGTGARItNPlyq1ZrXXAQGL1210SSCsy
         0VNKadampvLqtcpNuPlmlkF2kT4owtEqyy1m5EywUQPNbexYgqhdW5v5IbKDN8WP70M0
         X2eagfhqd5fuf9Luxlw1uJHuxrG/H/xOraffB8q2+olaP240I2v5NKvWmZhjuz7O0FMG
         6JNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796345994; x=1796950794;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=D0BnkguCE62hd09B9J8XMGkQaSGo4lY0q+1mihokLxc=;
        b=lUtsr7JevzaT9/bFv+cuQlbmaaQZoe92kf6fDGT94wuaBrJtHEx9FSqusStsXmDQHK
         WvXfIzeqekMvu3QW7tQHifIxzo7VA9q1b2nyINRk6ASAx6YoHxleeas9MkmkrhU6FN6o
         ZmwjRUEWf5o0FyE/Oi6i5kENUSTa8e/og5fQgOPD8oPymCSFHMuwMYnPQ2hJulwnBue5
         QysrrewQBNSUcSw1mnEvrrM0Sipjai7my17RPKfW4QcmQi+kYSx0w5VzyyxGbjrPEes/
         cFlv4agjPfs0OwjxBoVxOB+/t5RsKxv6zzZenRkffpwyyfyvBPd7pKgAMCTFptpfLX2B
         CENw==
X-Forwarded-Encrypted: i=1; AL+hErFyS7Mt6cV2WPm1aiRNVWw8xeEfQNeM6F+7ixFDYGS3fm8iA1jBttG4hRMzzS54Vn5syWmL7LIVl8BN0HCUdt1c@lists.infradead.org
X-Gm-Message-State: APuU4Z8OL7u8dTxlJ1cLq2rijvz/GdETIjLzRMOBd9paNLvYf0mmwaEI
	9H2dwGBmiOfhC5x4VvBBwm62x+bvJx/peygrFtkRVzWATBGR8l5Pf++m
X-Gm-Gg: AZFdTZebrGDRHF0KqoxBSSXqSPwnZjv7EEec4THesEqjf1IrF2mTScqLqwD+MquVYNS
	Uzgb78c/ywvLJXmysLa4eJRQv1Zw70TZBqtNLLG5+aXpLgYVaGE3/hYCwSZvDeVY3zWq2XHbtZU
	JMp6yxwmL2qz96dJaEURfVlgVIJFiOI4EfvUK7/HIOBFkP2jEImaASG31gwZ0nSzVT2UCaywIs5
	B6m34c81v/Ufa8q4XS47XLeL7Ws1XAvytplwsO0H6q1tSXj0nI0TRLlnT8jODvlgUIpQ+lI7EZY
	pei225Rs3s+QXAARL1AGd9Ru1sw3F1I3LwduQ80AdQyCuJ1rVacfRsDU6mqA7+bb2RTOYlnjiY2
	E5Hse02USHEYCEhTXD8fSCT+ehRKbwhOE6gzYlU4e0Y4/wKIl456vHghze1UXBn6uTUvtws9Mo+
	laHm+z5htDJqJr9zaNtOf8YYYJTltoRniknIfDy2WEzxqiRiRnu3mOb96A2tYIjcLfmhvY+hSFZ
	sZ9qFXns5sKX+PYeG3z9qdLYrKk8yTay4EaR8MbTwlY4Hy0Fpjv917ITh+3rt/M52eJdTZ2L4JB
	AMCfvIGv6fdvFcQIiRfM7ck477iLaVlzsX+rhA==
X-Received: by 2002:a17:902:dacf:b0:2d7:107c:917b with SMTP id d9443c01a7336-2f1b9bec464mr3476935ad.0.1796345993684;
        Thu, 03 Dec 2026 16:59:53 -0800 (PST)
Received: from m3pro ([36.110.14.169])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b7940772sm2148285ad.48.2026.12.03.16.59.45
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 16:59:52 -0800 (PST)
From: Harry Bit <idleassetsd@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Arnd Bergmann <arnd@arndb.de>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Linus Walleij <linusw@kernel.org>
Cc: Drew Fustini <fustini@kernel.org>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org,
	soc@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Harry Bit <idleassetsd@gmail.com>
Subject: [PATCH v3 5/9] arm64: Kconfig.platforms: add ARCH_PHYTIUM platform option
Date: Fri,  4 Dec 2026 08:59:01 +0800
Message-ID: <20261204005905.29740-6-idleassetsd@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261204005905.29740-1-idleassetsd@gmail.com>
References: <20261204005905.29740-1-idleassetsd@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_165958_539793_A18450FE 
X-CRM114-Status: UNSURE (   9.67  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add the ARCH_PHYTIUM platform configuration symbol for Phytium PE220x
ARMv8.0 SoCs.

Based on original work by Shaojun Yang <yangshaojun@phytium.com.cn>,
Chen Baozi <chenbaozi@phytium.com.cn>.

Signed-off-by: Harry Bit <idleassetsd@gmail.com>
---
 arch/arm64/Kconfig.platforms | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/arch/arm64/Kconfig.platforms b/arch/arm64/Kconfig.platforms
index 49dcd7be82..bea5ebb5ac 100644
--- a/arch/arm64/Kconfig.platforms
+++ b/arch/arm64/Kconfig.platforms
@@ -331,6 +331,14 @@ config ARCH_PENSANDO
 	  cores for a minimal latency/jitter datapath, and network
 	  interfaces up to 200 Gb/s.
 
+config ARCH_PHYTIUM
+	bool "Phytium Platforms"
+	help
+	  This enables support for Phytium PE220x ARMv8.0 SoCs,
+	  including the Phytium Pi (PE2204) single-board computer
+	  featuring heterogeneous FTC664 and FTC310 cores and
+	  integrated platform peripherals.
+
 config ARCH_QCOM
 	bool "Qualcomm Platforms"
 	select GPIOLIB
-- 
2.47.3


