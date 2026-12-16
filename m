Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 671FD606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 03:29:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=h+P4g0Zo;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZvUiowMg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=0X464QL/9DfFzqfa4BP/boaAY+jjEiUmO6GvD0hjrOg=; b=h+P4g0Zo3KldUw
	wT4dHAyi0pAh330IS+Tqb56svt7iN76e6UVLV6NEzQCneggUMgFeSzZNk3F8Qbwlgcbs2Qtm+rd7I
	G0xmtTFx0ipdLtly6pNYyLuwuWWAqrf8kbbEOarhidWeVcj0ax1GcEqIHcfZ/8i7+P5R7/wfky55R
	IAGXuQMIfVchISuaJ/ud15Civkf7WBMBx7wsXcqHaCaiw9nmFgcxcPKuSbrDQAij9KJHjMWFkMcgL
	rxifeRfN9EWJQYwNFZEaaQzJHwfWHrGCyX2Fu6ootJ+Udk0ME1OLHZCn3FVesFuuKxlMwNwYUIHk5
	Sm2hjnwEqfCzauGXNewQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdfhm-0000000CGGn-0i8D;
	Wed, 16 Dec 2026 03:29:26 +0000
Received: from mail-oo1-xc34.google.com ([2607:f8b0:4864:20::c34])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdfhe-0000000CG6j-1yxg
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 03:29:20 +0000
Received: by mail-oo1-xc34.google.com with SMTP id 006d021491bc7-70bf1671c21so949564eaf.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 19:29:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797391757; x=1797996557; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0X464QL/9DfFzqfa4BP/boaAY+jjEiUmO6GvD0hjrOg=;
        b=ZvUiowMgo5CxBINQ/XImJ03A++lhrEFx/iVLsDh+OPfIdzlyQnQ2v/1MObT3yJqi5W
         yOFzXjAX0ZqIvDlstk0LcQ0b+ytX+yUHsProP3m6UgPEqLnjNnhQmquWtoTZtgzn6Las
         Efo0PWh4B6pQXIPYSQWutprc8LEFjdvFLrZThs3SlzstAczanMkOc77jS/aO4wAMdLTB
         3okTWbv0y2fKkZfKm5f0gAKbwx1WIfSID0zu8AP8BCbVsOMCVAwPoJEZsdS1O8TGooEe
         KqnyjuCqtos7Rw6BPqkPaoC5ZgDPlt/xeY7TpaaLSnSNdGcuSkFYaFwjrmOsIaUlfPxs
         VrYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797391757; x=1797996557;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0X464QL/9DfFzqfa4BP/boaAY+jjEiUmO6GvD0hjrOg=;
        b=p77QEQarMOyZAC/k+gYMzOT0HinOo44oxnpdgvhz7Gp3AaQTJKyHlpETcIHGU3iFnS
         cfsxXkAIMJd6GdSCYHQ6+Dd9uNlul0pDeJeaBOvDv0axq4//48gn41cxG37wvxsGKn1H
         BCF623uqLNr20EXt+DxLjkuoFu8u2a6KYub3Bl6HDb/lmRvPWYnfezOCZ+m5i/tYO2fi
         ptmzErJMekTqbgs/6KYLl8vNevLBqufPIHB8Cd6rCPh+WZZ3jMJiW3EiIhd1SVnqQv6t
         MT2uB/M7gZTJ8cadbFmTY5TbGFqeOsYfypiJLL8FnK8Nc7LOX/pOo7FzxPdDdeRj8Bwj
         fs+g==
X-Forwarded-Encrypted: i=1; AL+hErH6uTu62g8ype7riuvdgl47deohAOCFU2PfRPML0B3hmAFVcLzErsk1cOa5bHBh1T5vLfsW/tQk7OeI02pX/rPs@lists.infradead.org
X-Gm-Message-State: AB4q+uH9AR0hKXeHeavUIlqtw9S0Pyh3LsSQy7O2gBJ+DBMqlyyz6CBP
	ItNAND1mit58aMEai6Swo8HvCmaNPjWg3c3APNHVgauIL2FMtBNQ9ah9
X-Gm-Gg: AZFdTZdo5rA3iwTEwSCUIshqv5vZPVixmdtk+9fQOX9aUmLvqeOS6PDLND3P+Iz1nH+
	hvkDwLfcjsfr4IkGZdtzuxs6cD/3gcmXGU1LXo+X4BR38XfJE+e2nL0N1hgBy/exfbCjwcDXFFi
	3bVRAxO/Q3/d4hyfw0c8KKMYZQ8dLVuNdNtIvjjHDMU7ORRKYsFsT+ghw992qgspXJESMpieOnZ
	BSCjkb4zPkpLHrmVxQSOOD+Etk9f14DFfxh9bfRlHtsd1E2B67eaSdW23MDDpFEnrgqQ8Mh+9qL
	q1VwQn9JpmJ/O3o+8GsPbE00nMpoUBWcXsNh9DrmfBS0cC7HTRjS5VtkdhmrRF8AWETZuJjFw/N
	M0gh+1V9zm2U+ljcHjSlbqqQoYIb2XRfv4iUUcgAqA3QY8ab/Xc3/d7X96wcUO83M/n3Kewc508
	FCURidQyhX6xZs+8PfeboIkYWaO6SvXjr6rXqb4Kf6Lk4JICZvusS62w4tyyFp0AHX5/mUpuGb7
	IzvoF30Y9IuKAzf+CGe2tMS7BKBtaB1yQSLM/Vagz0bF2sEPW8wt3PBvIGRwhB8ULIM0loMqUIJ
	+hy1kqHxyqvdPynVH46Sbf1vZBDUcVuSkPK5ujZXdslagmUyNEpaxKlJvJKYtI3nCU6r3iV3BNY
	u6tgZirERyYuujFToSZ9bs59+IFciL02X1n4UFXc2ZYULvTPvx94bfBCa8enJaugM6hXOfb+vkM
	bzjzZOdWHysYGN6jKs2xeKl5bofxJ51lj6xOpxqREmhtyrUOCOZ7AMyVatp4OJO8u4PmLuhljp3
	vo=
X-Received: by 2002:a05:6820:810c:b0:71c:3bb2:2690 with SMTP id 006d021491bc7-71f6ebc2ad0mr1034801eaf.90.1797391757346;
        Tue, 15 Dec 2026 19:29:17 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-865961e02a5sm4039854a34.23.2026.12.15.19.29.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 19:29:17 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 20:29:06 -0700
Subject: [PATCH v14 09/13] dt-bindings: serial: snps-dw-apb-uart: add
 Allwinner H616
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-submit-h616-uart-fifo-v1-v14-9-5236b215cfdb@gmail.com>
References: <20261215-submit-h616-uart-fifo-v1-v14-0-5236b215cfdb@gmail.com>
In-Reply-To: <20261215-submit-h616-uart-fifo-v1-v14-0-5236b215cfdb@gmail.com>
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, 
 Benjamin Larsson <benjamin.larsson@genexis.eu>, 
 Christian Marangi <ansuelsmth@gmail.com>
Cc: Crescent Hsieh <crescentcy.hsieh@moxa.com>, 
 linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, James Hilliard <james.hilliard1@gmail.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.17-dev
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_192918_524876_43372DC0 
X-CRM114-Status: UNSURE (   9.65  )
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

The H616 UART has 256-byte transmit and receive FIFOs, but its DesignWare
component parameter register does not report the FIFO depth. Its optional
register layout also differs from the generic DesignWare integration.

Add a specific compatible to identify this fixed configuration, retaining
snps,dw-apb-uart as a fallback.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml b/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
index f380cb0237a9..35555f3bd309 100644
--- a/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
+++ b/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
@@ -59,6 +59,7 @@ properties:
           - const: renesas,rzn1-uart
       - items:
           - enum:
+              - allwinner,sun50i-h616-uart
               - ambarella,cv75-uart
               - anlogic,dr1v90-uart
               - brcm,bcm11351-dw-apb-uart

-- 
2.53.0


