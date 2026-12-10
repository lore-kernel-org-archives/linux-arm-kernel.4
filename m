Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D42E5606A327
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 15:28:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=b5Z3novn;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OkdSAcYG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=HaALZ9NZHNcNs4d9tEaC8nv8AgMN/B24wuE/leSUP94=; b=b5Z3novnRwKNxM
	VhTNBdvtUBrAH66hBAoTSnkm5xwCf180VirnGJfNLf8RD0G3sENlIQ1ykD+EdFV7RPjBv809JYgLr
	BLXGYi6XI6Ntnkh1pDK22xYEvsNtMfVaLL79JKwSrmayrM2PGpP1VLEbIDEtRfc6mprxgI/u9J+NT
	rOJz5+dsRK8Ruo40tYSvC06C+uUyyPP6BitsrnQHcpg47HU1Cyz02IrcCcVEVBYs8fMIis1UeS38c
	TO5CL7+ENir7uDujSPdCzCVSRVCRZPJjofxluWJzMMzQfWjnRhvgDdziNgUSLhc6+6fERXONj/h7o
	SM0sjkSVLRCr0n6vOL6g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbg4a-0000000Fjcz-2pWU;
	Thu, 10 Dec 2026 15:28:44 +0000
Received: from mail-pl1-x62f.google.com ([2607:f8b0:4864:20::62f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbg4S-0000000FjUI-0yjW
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 15:28:42 +0000
Received: by mail-pl1-x62f.google.com with SMTP id d9443c01a7336-2f0464dd6b6so5015445ad.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 07:28:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796916515; x=1797521315; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HaALZ9NZHNcNs4d9tEaC8nv8AgMN/B24wuE/leSUP94=;
        b=OkdSAcYGin2QrbLpldsK+u4DVbVzr7MqyoStcyT5CPGXpDhPzmK1Iu5ojqaJMZRpig
         HLg4kLOMvn41/EdTsogls6wxLD0uA8iDtOh/Lq3JM+onvxS5hOtUIEWdCI42VjcPQVB9
         HXlJn7VTeemKf99aejZBAQ3wfGGjkAeb2R37ncHfrADHV93KVeMmix3ra4dV3kKaWKGJ
         P1kvwYVgvR1Jk5zeysy2IliM3k1GPOlhUYCacuy3HObd3Z+EkgdBtefXmj/T+I5cP1IK
         jHOZbeAqc/7JAiHNCNEjhvLOytDmRdDd2SEXLyQK8ry71dtmHb0cxUarh5wqLHT125NM
         ZhSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796916515; x=1797521315;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HaALZ9NZHNcNs4d9tEaC8nv8AgMN/B24wuE/leSUP94=;
        b=0usQx8ZVHW48DfZdOHr9CKMBx5qdijggz5ZXVZZlPtPKASVUOJnlBNbYmKPFpRrb7D
         OHlH9zPTPU5nxzZTiMZM2vHjqriofBx04mSdtcwPv2sMeMVPV14vh14s8cdb96jsJ8nf
         UBkjTGDjKtHKaVDBT1uO4Bxyh7ZaEwi5lSiP5r+YxaIU1a2pX5DfYnU07BeyyxKLDve+
         gLLDswyORR9UXqs0x6cQfnXLhIGR/FgputcSbPiUsZN1EilUxafIDEyuLnsNDNHsUxQG
         5oUr7Y+KZoixvpEKM3wJdpyY6kLs47pB2eYO4xEQAIpbgt0YWDpM27fBkxIxKc2efqt8
         /Mpw==
X-Forwarded-Encrypted: i=1; AL+hErFaoB/eC15rIjTDPuzRp5PXJdpcOnLp2Bw8wcxElpTIXlG3kPY5OWBW6XrAKBN3RmuL8ChOaSMXiFE1HaX/0/Pb@lists.infradead.org
X-Gm-Message-State: AB4q+uENIcaCJgJR0pWIMbbNH5HDK/sEPT0B4chPC0IOLWBeSwyB7Sf1
	Yxrs0aZ+b5lIqZpvatRfQLt4yr/Tg+lAmsw8KyQakxfjH0+loTPHoHHH
X-Gm-Gg: AZFdTZfEMvxchi7gu2gTA7dJnM0qtjRWBMwu1Fs7n5DO+vjsWjiiiwpjMYkUcDg4go1
	P/HbNiBRrB3Dycz+azkfWVNOIgQ5Alnm/lTk03aDl8y4nuMUEKhsUGhPsSugeKJLoBjWFYXz7Zc
	+sx3y9u1KoVfg1bFRg7IS0Zkdn1sUty0tVrKsU4iLL02CPGrSuTM+gMxDdPVuzLenxfnN/ILpvH
	d4agyktj7Fnhi2Niow4M08YigHNJr8xYZhV58VrSnUXjjkb9EoTxdWwQJvHxX2+IKjxhz1WQ8ht
	rHZehvDfDONBtGmVfGm0YAyWutodq6xQyPlsowxtWr03JrnUVDY7eJTO7pTkEsE74TlL7k+HS5y
	1AVH/PPCOI+xE/ZZeXTcK3X1KSN0EgOtVFYOSjovkLIhSi3NWWE7mwh/8yaUzeafqXsp/5eEIJh
	BBg+j++xsTqEPhcIf4lS4Up/jHaB08K+5IeVQYCBKTtkyv/dKeftyyN3f4v++lnOWgHu31wtQrp
	Qh104qHBkc/ifsXDhEFSrEysd5DrYgQcVAyOAc/eUHbr7miAskz1wGg3se1dhtSgl4QI4bM6e1B
	J+EXsWBNMgOJbRmDtU+8Bk6S
X-Received: by 2002:a17:902:e547:b0:2ef:dc24:c726 with SMTP id d9443c01a7336-2f42c595ebfmr63772395ad.51.1796916515570;
        Thu, 10 Dec 2026 07:28:35 -0800 (PST)
Received: from m3pro ([192.227.246.212])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3b587dsm42142135ad.26.2026.12.10.07.28.28
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 10 Dec 2026 07:28:35 -0800 (PST)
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
	Harry Bit <idleassetsd@gmail.com>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: [PATCH v4 8/9] arm64: defconfig: enable ARCH_PHYTIUM
Date: Thu, 10 Dec 2026 23:27:30 +0800
Message-ID: <20261210152731.95070-9-idleassetsd@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261210152731.95070-1-idleassetsd@gmail.com>
References: <20261210152731.95070-1-idleassetsd@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_072836_280567_8C981760 
X-CRM114-Status: UNSURE (   8.84  )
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Enable CONFIG_ARCH_PHYTIUM in arm64 defconfig so Phytium PE2204 Device
Trees are built by default.

Signed-off-by: Harry Bit <idleassetsd@gmail.com>
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 arch/arm64/configs/defconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/configs/defconfig b/arch/arm64/configs/defconfig
index 7b4985b29b21c..704713ad96457 100644
--- a/arch/arm64/configs/defconfig
+++ b/arch/arm64/configs/defconfig
@@ -67,6 +67,7 @@ CONFIG_ARCH_MXC=y
 CONFIG_ARCH_S32=y
 CONFIG_ARCH_MA35=y
 CONFIG_ARCH_NPCM=y
+CONFIG_ARCH_PHYTIUM=y
 CONFIG_ARCH_QCOM=y
 CONFIG_ARCH_REALTEK=y
 CONFIG_ARCH_RENESAS=y
-- 
2.47.3


