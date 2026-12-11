Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3A3C606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 18:14:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YQg72Tsc;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=otmVuad9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=50LCxLXq1ONz60+fBQWM97PfWNlYgnOXKUeuJz0wWmg=; b=YQg72TscfIt3M7
	jjDWIPOfbiUiIZO3TGi+CwY5uqVYJUUCym5Pnziwzm3h4RNdU7brgK7NtyN9p+toi8IaMuqUYaOKA
	Br7q4vy/MkTxh1ilIzW/9CuKSTve/95mnQmxFQD3r8rhqMK7wyr6FNoNbxZK41pICN8kVRBmX4DDb
	vUzLaN+3+lP4ZKIJUX1T1c8l7IybPsjjYmz/R3ASHnXNW6uT5D3L9zSWIHGbVRD2ngJEseG9xWddT
	7Dfugr56UG23FsIRbYQHkLseyOsk2myYplm3iVLby7zGp06rPFaO3S9J9cJeD+QYtzaqvXQI1UcgW
	Asu3n9sesyfKi+HCBbVQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc58S-00000001bAI-290K;
	Fri, 11 Dec 2026 18:14:24 +0000
Received: from mail-ot1-x333.google.com ([2607:f8b0:4864:20::333])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc58B-00000001aw7-3ab3
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 18:14:09 +0000
Received: by mail-ot1-x333.google.com with SMTP id 46e09a7af769-8633b750a19so713324a34.2
        for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 10:14:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797012847; x=1797617647; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=50LCxLXq1ONz60+fBQWM97PfWNlYgnOXKUeuJz0wWmg=;
        b=otmVuad9js2/ejEXEUUO5m8u+1A6oESvnLTvbPPa7WCAr11RhLhfA85or/nSmNWVuF
         zDORIUg0ThRr3NLBz0PJv3topwJ/flHv4qIMlA12sKbQUczj2mfeQypQ/4aO3ocaqIxJ
         NpVCgiFXif4BrWc/2/vJPDQOtRjO4vZxly32kVqtyPbQHaDo+grvbfRf7XhxJbSEDkpo
         W7e4Av/d2D2yuIGCYE0hHEnlHM7ikcdCFPcLD8obzlbo1Xfc3SJ0dfXsThM0+CCyeo/6
         ZKkgMVyb2UFckwnNF5D1kP7Kb3UKIJNdyzizxQDDMA7g5oBQQT11X9guA6NqNhVCfjF1
         4x4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797012847; x=1797617647;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=50LCxLXq1ONz60+fBQWM97PfWNlYgnOXKUeuJz0wWmg=;
        b=esxsuhM7jWlZ/iyBYdeni63r06MyoF5OwptKHzUf3kbzCM6ubKERI0d2ZdljIbhem+
         6ZYEAZ4P1Du9kHMdoW85H5dYmvUXpju4T4b03xWF1K8SG2QrED00k2wRwdojW4TutAT7
         UAmpdozTAGUfpjyUosO/KHn/9mBATSTxEmHWFf5SXRm02htE2ruHw5tH5dtbDW/op84H
         0xt1PNUgek0bkalhppYs6eGY2Gs/DD80Tw1+L4wW+wK14/1bEUn/pkfifRM8vJMnHNFW
         hJJM57Ir6mETWvDsOQsuOYemiEXV7gTUdds7U7Dtc+b9Hn8zKFhqFNzk+XBjH+h4A3WY
         g+mQ==
X-Forwarded-Encrypted: i=1; AL+hErGiEWe+QctN2tyRs3+xnO8lGfw4t64CFOcaRU/ampVu3LIRypW70XZMqp5AsdegUhuHshkYsT565u/ok6qu73PR@lists.infradead.org
X-Gm-Message-State: APuU4Z8ZZrELZ3kI8GTXXbFKGx3AESfV/dPhnayc3LkqUhLMAyUcmhde
	aQ36SKQprNh7KFS3nuZKuzLVhs426ymXMQk9LCyebDyFSEPumi+wMaHn
X-Gm-Gg: AZFdTZc7hCRr1Z2PzHodvlYIBoNwqNilVHSsyt+stIxj4z9h8qkLoqHbSm576DnF70D
	4J1Ij0TMAtZ4ipnx28DfSzrmCKA5bU8CBhY98tM1c2QzL1M1epAeeG1bkOC4wI+m1Rri1xIzIh+
	26SQGnLGoB4Ls2AtajsHNOcloVF36uMg5HUpzAACe4jO9V6/xBnVm2OUGpb4MQZx5C+xYmmRnfN
	e7GLAWWW4DMIpZsnBjGAzPNppPwrc0aOGeuPOUEV3EEhMhzN2GKGiIx53iADoc+hbcSB4bTtaFg
	WJyMrvP3lkiGxWMGKsokYF+F53ukGn0JpDHsHYqP+TLGKZFb4lpr/g6wB+IbrfrzwbsTDMCxfwE
	9mPnJFs2v/QxSpmpfj1A2bYtuBiql47keSKXMQsBuBIMEL16xRZcXjU3eu9gJ+ViQ1hCbtLjZ2H
	Ez2gCE4BXwQZp5hQJKeqHrkAEO2vC++MFe6XyDcd1n7IeHWi4msslF0shlRyl1RMlmbYe16DFFq
	eKvXzg1VdM39nIQNL6nYAN7SL+IKxTRnLxK94+S9d5l8ZSi+LTP74PUg5IjegkZi6ufg7TduTuv
	1w8OKA6pY1VASatMohacwdJtmP4mEtcohtnuXiCiduKCtR5Mgfr4lJlx1KtHzdyldTphw8s0Gzt
	TeFXlKDkqzZbbIPMDtHaAOfZx2QvXrPcCKuashIyUGzomNe3Ptnt4MaM6q+Yw6OktHw6YfjifKf
	JzCfd4/rYWKO++lOTgxBfDl3VpjiAbWIxEUx5IvvH2acvZFCJhqRY6nJ95hwA1YODFVBIshmi7k
	7I=
X-Received: by 2002:a05:6830:3813:b0:863:6af3:7c32 with SMTP id 46e09a7af769-8645bfa8667mr3877034a34.29.1797012846779;
        Fri, 11 Dec 2026 10:14:06 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8646bf3dcfcsm14214a34.7.2026.12.11.10.14.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 10:14:06 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 11 Dec 2026 11:13:58 -0700
Subject: [PATCH v12 07/11] dt-bindings: serial: snps-dw-apb-uart: add
 Allwinner H616
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-submit-h616-uart-fifo-v1-v12-7-baf5da5c300f@gmail.com>
References: <20261211-submit-h616-uart-fifo-v1-v12-0-baf5da5c300f@gmail.com>
In-Reply-To: <20261211-submit-h616-uart-fifo-v1-v12-0-baf5da5c300f@gmail.com>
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
X-CRM114-CacheID: sfid-20261211_101408_010232_CB727720 
X-CRM114-Status: UNSURE (   9.09  )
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
index e2ca126d58ba..fc1289073241 100644
--- a/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
+++ b/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
@@ -60,6 +60,7 @@ properties:
           - const: renesas,rzn1-uart
       - items:
           - enum:
+              - allwinner,sun50i-h616-uart
               - anlogic,dr1v90-uart
               - brcm,bcm11351-dw-apb-uart
               - brcm,bcm21664-dw-apb-uart

-- 
2.53.0


