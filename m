Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0782F606A686
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 19 Dec 2026 15:55:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=SkA8271d;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VBGjKxX4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=WFL9EC/b1SbaVzGzXAUMbC3UFxwl1zXG4IfiPcxnYAo=; b=SkA8271dYx4TbD
	rOxyLYvap0EPZIopHI0WGyC2p1vG/vGnFS1c4w3hQ0CjVkLRt9IenJTbydBkFy8uWak9sl4+zPR/2
	3vOvs4lm3YsfuKgIPSgVeZMPiAUwMALblA+VLTjWg5WhU8BZ+JF10T1ZYo/ZY1DQfbbkZHcvHyoe0
	/pZbcZr0Cq/8OTRhMS9TrACF1Qp83HS9tUiPzwJB+w+bz2ORsPylZqpUB/8dbaRM6KiPnzMSZGOhC
	UlOs10JjQciUlwhjvz4KgqtbcMY/FHWBj7ImDXVgZntfeb/sYtrTdtaUVWfmdFU9FORFnkhWXHIhu
	M8uDo9noz5Zj5Hc5liAg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xewm2-000000054NF-0w9Y;
	Sat, 19 Dec 2026 15:55:06 +0000
Received: from mail-pg1-x52a.google.com ([2607:f8b0:4864:20::52a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xewlp-000000054HY-31fy
	for linux-arm-kernel@lists.infradead.org;
	Sat, 19 Dec 2026 15:54:55 +0000
Received: by mail-pg1-x52a.google.com with SMTP id 41be03b00d2f7-cc4be0e5351so1329838a12.0
        for <linux-arm-kernel@lists.infradead.org>; Sat, 19 Dec 2026 07:54:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797695693; x=1798300493; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WFL9EC/b1SbaVzGzXAUMbC3UFxwl1zXG4IfiPcxnYAo=;
        b=VBGjKxX4bzdlrKORt0cK0BRokxeckzdS9gyiGwJKNv0N8l5Xy/tic/4Aaaw//wVhtE
         NUcXC/LDgfmlSRRtLvDVG8XbhaZpDoaWwWKayohnbTlD38YVV9ci0c5NpRIoohQsbOy2
         fkNfA/9vmz/Ff01PPIwYKj/3kZ3/CPbNZJuL3F+DKCQq9/ur2YfiFVJw2jXZEw+id7D7
         tmbmb6URLh/eP1+/a4q7kVts/D9KnuC0IDyAQ8zCi71LWc839RMt1wNE/lnJIABNV+An
         LzZ4gwW8r5GVrTqKF7PB7SlSyV67noLL1Quq8P6xwDzEbmMTquUyoIpUR3xN0a7j3otN
         PLAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797695693; x=1798300493;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WFL9EC/b1SbaVzGzXAUMbC3UFxwl1zXG4IfiPcxnYAo=;
        b=ZexK7sd40diw047Q4uy8Yhwx7GuJHQsdo5P3S7Dz2S6YDuTr82EId5KZyGMez5OBc5
         XkU4j93JWEPP3zX3+fhK80p70B/cgjXKIwx+3UDXaj0z+uoduNplWiQ2PqIUB73Wz8Bf
         +Z0BqIjLIk0MF4i1tCV3idhDmeAMQvBjAY1xf45EicfCH0EoL4xVykquKX14Q4iqOUS3
         UOKFULWXsY11fbUXkDUfOiJOQiqW6GMBEK+gIArQ2oHb9fj8EoGTBEofbPn3sG5OOACf
         Ldu0CAYRIB0PjenMEKpEbSg0m3NRlaxhPBgfgIixzzXzGb8rR0BzHrHh8kkF6OjQnBHA
         gpEg==
X-Forwarded-Encrypted: i=1; AL+hErEUCvuUcg7NjMQDkTDjUEz3+D/Y471sjuaHMaquvQrAAeKWxk/I6/YRk6fp8GbFJ0m26IbvUxt1HsmJfWGcY3bc@lists.infradead.org
X-Gm-Message-State: AB4q+uHVsjPkEbtXPaL7/zkC1Ew8fXGEWQuD1G3oRBVHsOzFFPM9o7Sj
	UqykBwcKm8MAvKUiXq9yS1QK5laYyQEoV2UIUq3IOjHO25+Er+N5FLV7
X-Gm-Gg: AZFdTZeBTrCc8utwlelQwIBa5Xu47aB6iyLZWghesuJ7zMJ38e4Xirxu91VexILkA/P
	AKp310fMOY0E4KJNHhCJuMi2EtSGWMsQU4djXkNkCqWAtP6Qd1f77X5knOAcxrgkbZOY8Y0VBkr
	H4uL6yujNyN8UYEWgbTF5HSNPLyV+VLTptgV0zymxBiPDbNwT3OJXSTgMjgE7GTQfbn8lBWTRFB
	x3vuwshBfPZzw50WLsWBbIpMwjygAI4EnaHusfjJWdAmo7ohYgd9cmd9i3DxJc9hVd9NdLz0rGz
	Tb5B+KkQ4ZKPb15QVDJi4kBRvmvyhk9xvdS7B5uxpq38uu3cO/SWebdyEWq3GunHo+YfdMHBkgy
	Pj6DDIoZnnqXVHBwR46qNYU2YMlsKlSGBAHJKwfJpHG4il4W2VYMXOjCmc3dfC9YEDGICPM+utb
	3RklUrZLCfjpscEHb2tSlPUEQIrrafgaTSF2ynHLMwEIWlb+15K6MpAiqkDrksjik2qMw897vJI
	ccESEnruK50tUBixY36/nItLvYRUJxv/W9tekGqKqHK6qw6uiYmArik8dRPnZ7rS9aE9t2tRJzu
	K0wEBcSWjxnAlfaqNKrIe28SQNJFfKUgY30ElINqOAf4SblZuW0PrMqf2MPGGgpa6tjc6ZdOOGi
	FoNnr
X-Received: by 2002:a17:90a:e184:b0:3b3:b858:cc92 with SMTP id 98e67ed59e1d1-3b9b43502f3mr1544235a91.63.1797695692701;
        Sat, 19 Dec 2026 07:54:52 -0800 (PST)
Received: from m3pro ([36.110.14.146])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b98c4f5ffdsm5243464a91.3.2026.12.19.07.54.48
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 19 Dec 2026 07:54:52 -0800 (PST)
From: Harry Bit <idleassetsd@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Arnd Bergmann <arnd@arndb.de>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Linus Walleij <linusw@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>
Cc: Mark Rutland <mark.rutland@arm.com>,
	Drew Fustini <fustini@kernel.org>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	soc@lists.linux.dev,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v5 4/7] arm64: Kconfig.platforms: add ARCH_PHYTIUM platform option
Date: Sat, 19 Dec 2026 23:54:02 +0800
Message-ID: <20261219155405.37268-5-idleassetsd@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261219155405.37268-1-idleassetsd@gmail.com>
References: <20261219155405.37268-1-idleassetsd@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261219_075453_814734_A35AE2C0 
X-CRM114-Status: GOOD (  10.02  )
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

Add the ARCH_PHYTIUM platform configuration symbol for Phytium PE220x
ARMv8.0 SoCs.

Based on original work by Shaojun Yang <yangshaojun@phytium.com.cn>,
Chen Baozi <chenbaozi@phytium.com.cn>.

Signed-off-by: Harry Bit <idleassetsd@gmail.com>
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 arch/arm64/Kconfig.platforms | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/arch/arm64/Kconfig.platforms b/arch/arm64/Kconfig.platforms
index c52dc955df5f..db16fe9e67a2 100644
--- a/arch/arm64/Kconfig.platforms
+++ b/arch/arm64/Kconfig.platforms
@@ -332,6 +332,14 @@ config ARCH_PENSANDO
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
2.54.0 (Apple Git-157)


