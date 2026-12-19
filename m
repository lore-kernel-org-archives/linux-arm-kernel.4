Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DED13606A680
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 19 Dec 2026 15:55:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NYKPGWP/;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DZbHtSXI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=MHRUmL/CAVeJERkO4iY0bl6IsPDN3hy04zgIH9NkaPg=; b=NYKPGWP/9YtgVu
	UYgOxZSv3mLYPKM/T1+KotrGnlGXCJpdr7vQBY7PjFvjaFc2Ci2fYxsFJ/ThbPnjDKMpW0Ir1CtRj
	0OrSRB6RfkXVzc004+Bgc2nqsxmNAfWqQs9tSJ9kHwwnpsI/Ay8ej8jxOclaLLuDAZtjw46yFH2Z/
	79630KxwqNeoHGYealSnmJHywE25CMCaK0dhdJVJWVE94ti8FgCHTAMVUVm4JQ8hO/sHPqa7B3Bds
	C7yqxqar9209Mm6130I5KwYOQBaTbX+EF8LaBtFuXmGZCcRbDVax3cswhkUM8y0/YnTxNPVEuaFgm
	DaJoP7cvyDX7izQ8ZLwg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xewmL-000000054Xc-2d6e;
	Sat, 19 Dec 2026 15:55:25 +0000
Received: from mail-pj1-x102c.google.com ([2607:f8b0:4864:20::102c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xewm3-000000054Ns-3Ny0
	for linux-arm-kernel@lists.infradead.org;
	Sat, 19 Dec 2026 15:55:10 +0000
Received: by mail-pj1-x102c.google.com with SMTP id 98e67ed59e1d1-3b413d04c93so1832256a91.1
        for <linux-arm-kernel@lists.infradead.org>; Sat, 19 Dec 2026 07:55:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797695707; x=1798300507; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MHRUmL/CAVeJERkO4iY0bl6IsPDN3hy04zgIH9NkaPg=;
        b=DZbHtSXInCpQgOi3PnGlTBaUlENV6k6APMND/Xk5mqEDaNp54Tnf9YxO20lViN3JLa
         skU8p3O0Ghv3xJWaoqnNzzfVRLnnj0HZl5Xm3JCVPJ1yHf9ZE6TdEayNB3LDuXpqpKSd
         4RStBWtBODumY4Vruq575AK4oDRHNUOaE54W277tvuAdDbR/SYcTNlAKNzWmX3UdLkfZ
         JpfVf8e+FJ1Dm6n+Cgin61nf3V/BRAn7wS1YnSVe8CeBsD7+HMOHjQDoxSwHhtatv717
         1DHHS/WaCghsad4CzericBPOeObQ7fKcXlnWcgBNKmFWfp/n9xE+SObwdwpOK2eVFHyj
         +cQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797695707; x=1798300507;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MHRUmL/CAVeJERkO4iY0bl6IsPDN3hy04zgIH9NkaPg=;
        b=I9JQSW5P7NCIGB0LXiWRzcgDgPrUXs5iqjxabRFhpqfYz8RJ8tjPc/No/15BPN1nMu
         BPY4ZshvO9LVhIQBdt3EcAUk4W1JzuJaQKdJCtaj+rMb3XK2IIm3fkvI20yF+NVfDAKt
         m3lFXcKJTCQ5uNal8uqnsV+doZQIhiUuwgh43hSKOx7w5/nyrIPNRQbIvJ2aQ2rQaZbB
         NjC+2I15XRSdPRQYYJhBdH6I5mLHuuucEuPDywivwFAKnV4dmgvbyjftooI56IhpUsh0
         kc/As2VEio/FlR/1hpEM1LNZ0nbeMsTNvPjmOFq8H/7QpMHGzeNneG2n4prm4gu8HAtX
         k38Q==
X-Forwarded-Encrypted: i=1; AL+hErGQ2m0D1baO6M48hRFXOlhF5OUq4e844NdIYvODBJpWyy3lWTcWDwgzsbgpo/haL5LZtNPM9OKFGl+yMdiIl9K/@lists.infradead.org
X-Gm-Message-State: AB4q+uH9qyecU7ApyGRpFOJQTM6A+UJuYUDvIJMZXOjMGcpFikUG/Gsr
	AvWR7DuhTVnHotGAv8dIJfbCMLh9lWqQpLRwl/HAOSZpvh6RZWXmkDw6
X-Gm-Gg: AZFdTZdvYGZiOgwGFHP4QEgSLSyVUjRRoCEnhn/IQ+4tKok8ADiNQwQj5YchsxSDNc5
	PlcGKZ910C9MEI5FINu6NbK86ZO39HxXUpgi+ZInHU7AZYXca4gKa/GuHvTt0zPjMHurU4uv9Gn
	7V9iVNLZhe8VycxfwQkO235J8l3nJYdurYIbS0qZj7NWYnW79bQPuzj220TO+6gXMc8UoFdgsFB
	7cBDxKBAXatGjwERAGdgS43Vi2q2UZBjS5EBmtCKC+ogx89ClGGyZTJK/SpLvTyc1+PxlSGQaAb
	Nnb+8AiAH5jRH3+RUR4ZVCIdczo8BfgNVu1cpucAK4bvstSm2QUXd+lCrjthJ2QWMOO9ZaEvGDo
	MckDTa2xJGQ6DfHGIOlXnk24c+X+cZiKZaPF10OLO6OhOzNPJb9/tyYDY7j+1ZWVcfBiWcnx6Uu
	dAIxAHOCGIui9hoyagMH8RizXkOt6BnrLYFETtA7kxwojzv3UxzVzOqBSTiMNh2KPV6+DSftq1T
	GaP7pNUtSxP2e8ISUjLl6ZNhuYrUy7yqxTDNM6hYFFcrBTPZnYQPPEYTNc8y7zCECp3vUl58BFY
	w8ANzLRmH4Uk6LlepY3EzHa5uoiwMs9nAqg/OIMUJYwQJVb0pI5YBy82d4E=
X-Received: by 2002:a17:90b:4fc6:b0:3b9:c279:8b64 with SMTP id 98e67ed59e1d1-3b9c2798d6emr1095463a91.50.1797695707142;
        Sat, 19 Dec 2026 07:55:07 -0800 (PST)
Received: from m3pro ([36.110.14.146])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b98c4f5ffdsm5243464a91.3.2026.12.19.07.54.58
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 19 Dec 2026 07:55:06 -0800 (PST)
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
Subject: [PATCH v5 6/7] arm64: defconfig: enable ARCH_PHYTIUM
Date: Sat, 19 Dec 2026 23:54:04 +0800
Message-ID: <20261219155405.37268-7-idleassetsd@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261219155405.37268-1-idleassetsd@gmail.com>
References: <20261219155405.37268-1-idleassetsd@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261219_075509_017875_6AF72BBF 
X-CRM114-Status: UNSURE (   9.66  )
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
index 7b4985b29b21..704713ad9645 100644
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
2.54.0 (Apple Git-157)


