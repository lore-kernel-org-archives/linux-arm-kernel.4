Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB01C606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 03:29:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=usQNO2yF;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tYk838FM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=RH1FaArvbpG8pMPizkzY4hGYwnLLXa6KcNxxRdh1DdY=; b=usQNO2yFYrWFMD
	s8tRzqs79JlGkaiULzx6Luy1167B+d7lSzIEVzrepzm6T6WSBqdCW1P2jWuosXBdFOJlDGbE4EPxN
	i2izr70M/lXPQ6/PGGPCFB8lQn657uueD2B5iesGLiNV5FGT+GFOy5ZQOqzM5iVvOY/MO7DRCZgGA
	L8HlnRrPttzQi75SVwStG5ONYeDJTc6VYHDegbYygKHezUccFbMhFJ4fJ8lgiGv7v+2JOdt/cq718
	NTFBuTLdS3BvmoOnbAftOKYx6+e5Enn4WVMdhpPbwIcSWEgSVAZVD/sPDFL/0kxdH5635PXgnfSvM
	F8bqCrlZWCGWEW9KEmMA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdfhm-0000000CGI9-3QN6;
	Wed, 16 Dec 2026 03:29:26 +0000
Received: from mail-ot1-x332.google.com ([2607:f8b0:4864:20::332])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdfhg-0000000CG9Y-25TT
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 03:29:22 +0000
Received: by mail-ot1-x332.google.com with SMTP id 46e09a7af769-8651abf0325so886949a34.3
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 19:29:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797391760; x=1797996560; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RH1FaArvbpG8pMPizkzY4hGYwnLLXa6KcNxxRdh1DdY=;
        b=tYk838FM+6Vpa8/XIw8zdboD91h913sCsFR0LwJEtQFBcc9ds9JUFApAcK396cCqlE
         7xqF0wBjQhAqTpDd5I0UXYsKYpjgo7TX2sxl+GpmFBS1Kqp0+6EOs2LSbxzmkSKojoT3
         ruiekXU+o7UqU9OnawoFix7RbPvSlT3oMhmNBGRBeBzsmOTU4A+lPQhL8yV8MmvqKz1e
         +N47H30gqtn0hnkZXbzHx5Yh59pD4br/gK0k1RJXRPUbPadN+h76qjTrhW8KxEHliOmR
         Uy00r1mWyTxDxO9dVR46UI+OFj7KMRmxptsgIAK3f4099VmbMYXlM5mUIhTME3gmIh2V
         5oRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797391760; x=1797996560;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RH1FaArvbpG8pMPizkzY4hGYwnLLXa6KcNxxRdh1DdY=;
        b=gI01TgCadXOObIZtT9RZGix5vmMOF3sMG/NRoCYFYpxGUaxOJzGAjkzBgOu8y5qDsL
         qUFUTt1Oc/0Eoq/LtOZx0JNh30qPTyM24ihj7rFRibdN/rRhn2YKklqX6L9a6buJ8SaN
         je+3kNmpl1CqYYpUVn+5Yuo7+hEDLMwBXT0cjbAzt3b198hqRjcik9hnQtfAc9Y9S0J7
         x8NzaK+i10Mtncd1UFDIsLwIS2aXKsl2DsP72EN1tUcPiXchO0M1y9ThR49oU3b6Jb0e
         n0a3rTP9DpAtDW35O6g/0uNftiwKiwTiWd/cDFW0HzV368M+cdyXuzR3nG8kaRFHxk0Q
         iJGA==
X-Forwarded-Encrypted: i=1; AL+hErGSxnjKD047VTAW5EjBaXOXsS9aTCgVfe64+E12GrouQq+o+hm85yYt4DgwgT70XeQ8n17ghQwCasUNWfUSrF2n@lists.infradead.org
X-Gm-Message-State: AB4q+uHPvURyEtpXYPc/SzmMXBPzCNIxWXRyzACGCP4js0i0Lv6+veA+
	+4XOslN4EcSwqjChcTv2QHSofdlnwUpMQD9IZI2fcz0IxsiLMzrKzheW
X-Gm-Gg: AZFdTZearmMvh8pq9H2XPN9Q6ZcTMd6zQP9We8je5r8c3XTtwvbCZaPQgIvl+SL/RPN
	9CSC09muKUYD0nmW7+chJsNU0mggxjv85flBoLXkU7jwYD3YX+HnDdwbh1O/sltCc6q2vYeJ8U9
	xQ9rnbJmlYkK35ApnOEVl9GlX4hN5hYfxNT9ncqZu23Yi7ytUhyM4yvnGxoI1ue3sA5vqH8v6F5
	S5gJfNOBUGlBvRnZf/i+VWkStFhJcRUyzNJAVVEZvd7hFkVOeIkw7CVC8oZauC34dAJLLclPV7K
	igO1wUyACnj7JGEL6SFHNQ7Ef39xISqmKmsoN7gmwqzYNVYmmbzJAHVEGqBbJzd95zFfErZGY/d
	f6EKLwzfY8iuDATtd6+HOLlSOoLu9IsvPjyMcaw2PCLaUBzqxjrh5bIy6BqXFDbXrvZdh5WYKEp
	Df+lhnnzDaTmliMEVGWuA+rz0G8TdGPZWjgon5tNIkP0pxEvclxvl1Dwin0VWzRn7UBa639qCqc
	Kxg95SJvEYekHzaUTzuud3WerDKknNBRlxsVWJcn8ME+H1Dijz7GsRoXigHbcEc8wNo2uf8VTD9
	EbIQlJaZa1pq9Thzxvn48VKHn6nJDknvLNE6TuiBddoygt1qJsAGfd/u3mpBf6lW/kW50AMGH63
	aRJobMBbWGxzJ7VHRp/Oq5UnqXK13vvmQCjx39VkAC81T42u+Xza1M7OfFJ2XTLAIDI52q1wW3v
	LsCV25cDEZkI3ejncQMMbchX5KYfUH9reZ5u5Cf5q2RKAzvWiuxAkisd3DWZ7CwyiYAVOiDEDNg
	+E=
X-Received: by 2002:a05:6830:264b:b0:85d:4ed7:1caa with SMTP id 46e09a7af769-8661cf7dc34mr692145a34.29.1797391759656;
        Tue, 15 Dec 2026 19:29:19 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-865961e02a5sm4039854a34.23.2026.12.15.19.29.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 19:29:19 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 20:29:08 -0700
Subject: [PATCH v14 11/13] dt-bindings: serial: snps-dw-apb-uart: add
 Allwinner A523
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-submit-h616-uart-fifo-v1-v14-11-5236b215cfdb@gmail.com>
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
X-CRM114-CacheID: sfid-20261215_192920_544959_BC94E650 
X-CRM114-Status: UNSURE (   9.54  )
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
index 35555f3bd309..7ba89b02fcf5 100644
--- a/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
+++ b/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
@@ -60,6 +60,7 @@ properties:
       - items:
           - enum:
               - allwinner,sun50i-h616-uart
+              - allwinner,sun55i-a523-uart
               - ambarella,cv75-uart
               - anlogic,dr1v90-uart
               - brcm,bcm11351-dw-apb-uart

-- 
2.53.0


