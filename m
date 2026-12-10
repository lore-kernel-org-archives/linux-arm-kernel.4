Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB447606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 09:24:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4Od5bJBS;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aBTlYbwa
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ZsGYkHSaF8D1INVVG7IqcJD0MRHplG6cSUzvau3umEk=; b=4Od5bJBSu1njZX
	aMH9sufdlH88ve1oXLGJnZJkvpPjAotPkXgJX5VkXN4vQTPf5M6k6Hy9Vf10ITGYhZ1pEAcQEZYOv
	0Ippfo7iQWhVD//ufAsZ3d2ZcUnCZ6vFS8/VWs+NraTycyrdP6dP4SdqbEotT63PHQHv6tSA7TpnM
	7pwG6xI3czi2TfX99CSMJUWHqu2Ku9vH4gvolihYAJ5wJSTERjvZvZKXhEOiV23bqkR1aR9tFuqHV
	AZpVRe2CiSI/ptQ0KWnlbJ2UDarot97oX1o7/ZAv1AwMgweI7/dpabQkWdjigvDnyAItxujuhv8qF
	HUuBxSzpITXObHayFoEw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbaNr-0000000EKAQ-3IRl;
	Thu, 10 Dec 2026 09:24:15 +0000
Received: from mail-ot1-x32e.google.com ([2607:f8b0:4864:20::32e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbaNe-0000000EJvv-2pW2
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 09:24:05 +0000
Received: by mail-ot1-x32e.google.com with SMTP id 46e09a7af769-86103aaac12so458410a34.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 01:24:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796894641; x=1797499441; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZsGYkHSaF8D1INVVG7IqcJD0MRHplG6cSUzvau3umEk=;
        b=aBTlYbwa4MZ3T1PS10oPEzSy10GExR9tG58R36FOaJDee5oHPX4pN1sCy2G5Aies/t
         vxY+gYjRDjGk2BCkp/P2+nEYSWBPDJ2IOXuK9u5Nc91koNqh2cDVNEHoFtOwxvH7M6B2
         SUbbWI3oUShnqIUFH8z5ad+hRD0kQEiW/RMcKKviKXyZCb84VOWNxGhXtNE5FvmIVAqX
         J9WTibZxUm4m520T+GU6SLB/O4H3Zx0RC6SVMkL3EftFg15enmpC3DoUxuB7XElJTh3/
         nsWoLleZBifzeJjZ7ybK4c4cwJHVFOPl5u+03g9zy87QeZcK502Y8BIGnbQgzbu6l8dO
         w5Ug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796894641; x=1797499441;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZsGYkHSaF8D1INVVG7IqcJD0MRHplG6cSUzvau3umEk=;
        b=v00KhKBdo0irVmzG51Ac/3KvFyuvtbEm8NDljRMAkjYPE7AwJ0JwuBKkrWH3Nbi8nK
         lklNr3fesU5RKoQ4EK57Hwxa+v+bjUxH3zYqkqNGNjvbRpLjYfbZ5wxCEtiPToNfVq0Q
         KOuFzX0XDmsWVJzWkmHifUSZ3T869UtCEGtP2URR7eNqXhQHDVU7TIIVx0Ecgvqu+W33
         cyXYC57dKzEbkCtDtne0CJuGB9mRyl59skl95xOHe2fIOsITE5WN9Szq3EaCpiY9193M
         DMHWr5iJTVCqi1uDZmAb0PtqJVuycp3qpa66WmigNRvHJfTvuUUSWyts8CtGQ4pXwXR3
         x/fg==
X-Forwarded-Encrypted: i=1; AL+hErGr3usXJJwhER/R2dixpudj9fzND+rmGCbF0dphLj/xRtKbJ9xa9qxOxvv3t1ozE6YZIkxYiGlPrXIdJ8D37Q5l@lists.infradead.org
X-Gm-Message-State: APuU4Z8idrUWG7OnKAfsJnK+gVejR+JKhf3WSJLYDjgnXnSqCCb9vvTf
	xsbHaSiF6PjNbEhwRJ2GRxzajIAUQ+8uVHtoVouVK1wyGlZSILsShOH6
X-Gm-Gg: AZFdTZfrgb9YtX6OHG4fOlM6vmpM0WoXNam9X44W6PxlgiuNGh/Ukdc/RXEJhCacodd
	bhxxP0p0X2M8IkAyjUL1U60eK8vAIB2rAazjeLEvCJzTlVl6epZ0k+tcDuKx412Leaw5wW0uLRf
	KTqP/GtwSVEcFVUJ8aDbxL0dHIbVCALySUUcm4d12wtCxiFIJQua3LLVp9Sd/mZdynO6qMZcrW7
	s7yV6wHBs5eTjD+DSWUKMrhnz9IYz5GCCkO2ZAWdNEjV8xz5zm0asjYToUlF4yxTtqROqMwzYTZ
	/DHO0faTTm//GwH//wMSttsulG29hcFz66BUf5bet8P3fylM4u7imKNa5SydVZKToKh/5BQ2SDl
	Ht6krsT4FRe39no7P931E5Ko+725w0poweK700qvKTVywuu3cGTY9fffmkQTRcuKVIRqi9ktZR2
	x4OmOzpuuvrFcLlOsljhQMT/DPdQS5Y3GugjhKMfZCh4mhveao6+y0oRAQy8f16mFDVfSMnwjWN
	y38kOF2lYdfEErxpHnopmM916vBKdLD26FEqI/JeYDX2JXeNS97Fkw+b+rzQwn2rPRdtqUo9rHF
	iLAxi/zW9jzw+Vt0aSl4Xv/7zd63jHOUyIN4dM3Pq38H7bL/x04ugm6BP9FTOQo0YelqQgdAMda
	eiq+VSEl/uQlgWfKqfvg98BVQ3L9L1BB/9C/ftpOtuvu5VBFz2wBUQ6OTy2PEF12Ll/Ngud4ySg
	XjUtfokJT+VexceYP9wg+glEBlUVra9GskjR4nx8aeoRnfsj4UXidvK69V8mNa7hN1+KO15Sd9V
	cM=
X-Received: by 2002:a05:6830:4c0d:b0:864:4c59:b0b0 with SMTP id 46e09a7af769-8644c59b106mr1434596a34.10.1796894641350;
        Thu, 10 Dec 2026 01:24:01 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8643d55c418sm4588915a34.3.2026.12.10.01.24.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 01:24:00 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 10 Dec 2026 02:23:08 -0700
Subject: [PATCH v11 09/11] dt-bindings: serial: snps-dw-apb-uart: add
 Allwinner A523
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-submit-h616-uart-fifo-v1-v11-9-fe3dc3b3570c@gmail.com>
References: <20261210-submit-h616-uart-fifo-v1-v11-0-fe3dc3b3570c@gmail.com>
In-Reply-To: <20261210-submit-h616-uart-fifo-v1-v11-0-fe3dc3b3570c@gmail.com>
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>
Cc: linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, James Hilliard <james.hilliard1@gmail.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.17-dev
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_012402_826714_696C9F84 
X-CRM114-Status: UNSURE (   9.26  )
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The A523 UART integration has different FIFO depths across its controllers
and reports each controller's depth in the FIFO Clock Control register.
The receive thresholds follow the standard DesignWare FIFO-relative
mapping, while the optional-register layout differs from the generic
DesignWare integration.

Add a compatible for this integration, also used by A527 and T527, with
snps,dw-apb-uart as a fallback.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml b/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
index fc1289073241..ea6ce99178e3 100644
--- a/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
+++ b/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
@@ -61,6 +61,7 @@ properties:
       - items:
           - enum:
               - allwinner,sun50i-h616-uart
+              - allwinner,sun55i-a523-uart
               - anlogic,dr1v90-uart
               - brcm,bcm11351-dw-apb-uart
               - brcm,bcm21664-dw-apb-uart

-- 
2.53.0


