Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 808D1606A330
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 08:42:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tbFF36H/;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zbYuvJwT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ZsGYkHSaF8D1INVVG7IqcJD0MRHplG6cSUzvau3umEk=; b=tbFF36H/nyos20
	pfD04WfUgifdlT/VWmyaonlQMdFGPIwGiNVi2DV6CDR7tiSkO8pO7AEcfBEKftV9KfKxeaGLoNNrW
	8u17Jf4ETlloQsVXmQSF/1klMPvxNLISAEM76s04K/w1m3vB0LjQNQKUl7/GfBoTAgT94w5d4VOZh
	duvB514suFwEPlpaSEtPZ/b5swC46ZKsiKHpFuVhBftJKS+cUpATL2ZdiF6hQG586D56o15yuAPQF
	1z+L39eQv+rsoyxOieJR4dHM+wF9Uaa+jvw6zTU1/8LRmqgLlGopOC37DHeXvs9phE9jNCkD1IYdI
	g/GiH89J/UgB5abmVxrQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd1du-00000006ju1-0Mq6;
	Mon, 14 Dec 2026 08:42:46 +0000
Received: from mail-oo1-xc34.google.com ([2607:f8b0:4864:20::c34])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd1dl-00000006jfa-2sMy
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 08:42:41 +0000
Received: by mail-oo1-xc34.google.com with SMTP id 006d021491bc7-71c451c1efeso2321366eaf.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 00:42:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797237757; x=1797842557; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZsGYkHSaF8D1INVVG7IqcJD0MRHplG6cSUzvau3umEk=;
        b=zbYuvJwTCXHg5XUzVSoKovBg9qhZHsiw/KgFhT73bSpe9Vwz25KjFPSHJO2nMoFGA2
         sBFXH5UIBV968Dn3/N+T7EsIE9towm0pKustIPi/ztvCNND39E+O3hMgtcLFi4EurVSW
         ALhfv/AKdm3jBHPr24HcxMxD1eDuzyfKyWeUjdY9fuJaMkln+7OtrmeEcLozkLGn0iSw
         o83uzhBpVciOa2qbtShX3ydRVhK0Vif34GgmjVeSEcP2+MmY8nXpYdJEdQ1DWKxWegcN
         kNjICsIjGG34YtZhfUjx03UTHyNa+tnVbki7wRlPS8io/7ygYpJEil+/T8h7oDiyfu4a
         OhyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797237757; x=1797842557;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZsGYkHSaF8D1INVVG7IqcJD0MRHplG6cSUzvau3umEk=;
        b=kowr86YLkMCbkPKnTzDvVc56WNiYrlqYk24+8AU9r6Ccd4p4EjVT5Pu5RRcRpOnP41
         83KgbZhrU3YqKr4TSd6cZGiwzZLY6zHVlRikYC19bEs2f0I+RiFIegZ1t2fsI0F5l6tV
         fsRkBRrL3JkO18WfGoY8ZD2FbjQMOnCz4zErfFwILEP5b/EH/j90JezQWHCqRJMP3n3H
         tvo31glsnDji4uyExt0/RtJ5qY7PrrN9e2VZBlccfkmVFnv8ymmDPDEGIwieI2Km/QLo
         fucgWZ8bHm4AKrvOLvoq3fm/TpieJULK5SR4PJCoPYELzoCG6cyiN6Q8ab9N5ikmWDNV
         S6IA==
X-Forwarded-Encrypted: i=1; AL+hErFR9jOUwf6Hi29YnTCmdAUQ/uIreydHbn/G5si1FnBua1dYEKdR0fnFMsm6TVuzvrr9ygCDnuS1PZspZlqArtMe@lists.infradead.org
X-Gm-Message-State: APuU4Z97izIFqTTNdHByGhUEhRdNdXgIj9gsGGy3nhrfcqs5M6eNvQO/
	EWbTqqTYA0vZhTl4kqcd+hIWamZURMdOdROjHbwrwW2xaS1U69wdAY3k
X-Gm-Gg: AZFdTZf/h/JxEIcN9TFvBRLbXpdH08+hWdzYSbpFbFoa2kuAyQFxyow+785lB+Je+tG
	rExT/UyEJk687bLPJvoVY390u/wdeQfK/Z5MQYtO2T5fMHZxWNgHRGByWnIhjQfcPgM+uNI3Tff
	qYnpISdOGVyiFpv07lnCHeOpO5KzdyoIZ+73dYQV89YYtQlPZDM71bVL6j7sy4g3aFNwVBDwwqw
	nlySLpy7WJ9eyJvTuBYUVu4FGZiZKCMo4b7YCQ97BWyJ5spfoRhFZzIw1wsunt0sTQga7L/+zeF
	bTwO/coE3ND82+dWib57//XnrvfY0TPJ1GU58KNlJkJr5JPAxtQ3Km17GIKlNAmbOY9wqWHWAbE
	HD3MmQgLW2/vYvXSw1mOUaPtnuQUuX4CoUBq4/mx/5Ywb9RG+G9G7ehauvB+U+HH4JC0kHAYvv7
	CynCQ2Y/dGfWJaIOGaeE883uhbCqukd71kMhQiY6+fvOYTsf2IiXzxekk9ZGCfZzysrrPa2UZiK
	BFcra8mg9cuOpRzFcw0sfhZcQfazYsP0YFnLSB84mRNew9tkS7E1iEScnm13gzNymOejjf28AXC
	CrQi+cDNXhTwnMipyGncdjy00aRhJc2OTHam5cuULOBswZtrCRXN3e6EYBKRjVbvYTGQqnC78+3
	AyUYHDicW7WHsStMFHOTwcLKSKhq4blQIc9Zh7smyMqoT5Lcxu+nq/RmH8OGZlIyOSLs1aatBSq
	tRhNQ5QeJhRigKBUwHJjsz22DUCwmoXYMtef0YOCmJeWbNf5+xQcylLRMUrM1iV1y+JJC/qwzO6
	cyq
X-Received: by 2002:a4a:e912:0:b0:71b:89ce:bb6b with SMTP id 006d021491bc7-71c623dfab0mr5159290eaf.63.1797237756713;
        Mon, 14 Dec 2026 00:42:36 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c5dac5283sm6852446eaf.6.2026.12.14.00.42.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 00:42:36 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 14 Dec 2026 01:42:25 -0700
Subject: [PATCH v13 10/12] dt-bindings: serial: snps-dw-apb-uart: add
 Allwinner A523
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-submit-h616-uart-fifo-v1-v13-10-e5ffcdff34d8@gmail.com>
References: <20261214-submit-h616-uart-fifo-v1-v13-0-e5ffcdff34d8@gmail.com>
In-Reply-To: <20261214-submit-h616-uart-fifo-v1-v13-0-e5ffcdff34d8@gmail.com>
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
Cc: linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, James Hilliard <james.hilliard1@gmail.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.17-dev
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_004237_760064_3B90ECF7 
X-CRM114-Status: UNSURE (   9.30  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -0.8 (/)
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
X-Spam-Status: No, score=-15.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FORGED_GMAIL_RCVD,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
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


