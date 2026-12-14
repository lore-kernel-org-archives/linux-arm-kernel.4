Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A963606A32E
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 08:42:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Z+uwHuUM;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sTwLseYq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=50LCxLXq1ONz60+fBQWM97PfWNlYgnOXKUeuJz0wWmg=; b=Z+uwHuUMdI/Rw/
	/hlZmy71WNqIa4lEPbu04s03TSTGDoVbjamFG6KzMUUjLzoDpjH6NmTfezG5QI4KYVNZPQH6YFgQ4
	Kn6jBlLztMetjKij+8y6Zoz1bOV8LD8OOPcXIYn0yzeY5bDNPJ0yPUZiaCfxFApFw+AQmrx6VVrJ6
	l1Lc19RgU2rM3+HcbuYqBtoJ0WpXIr0Sv3bhZv7yOq5AgPw4THkJPjVlJAi6TdDy9uWRqyTkINbl8
	CeUoVJGHDj7tJoOYxdfAlVCcbQKKvtAr/L7SN7f6mY/FILn7n94TAFgddOg6JTV17nSpdJCHOz5v2
	XpFMnkWRoMWzcuEV3Trg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd1dt-00000006jst-2ce0;
	Mon, 14 Dec 2026 08:42:45 +0000
Received: from mail-oi1-x22e.google.com ([2607:f8b0:4864:20::22e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd1dj-00000006jbd-1CvY
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 08:42:36 +0000
Received: by mail-oi1-x22e.google.com with SMTP id 5614622812f47-4ed6d69bdfaso1777548b6e.3
        for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 00:42:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797237754; x=1797842554; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=50LCxLXq1ONz60+fBQWM97PfWNlYgnOXKUeuJz0wWmg=;
        b=sTwLseYqYAXI3M8AL3zl7ZalpXBkf25w8LMPpLqR/ZrVEgi07/zfMyPlF9EgFQZ1QD
         F/7rBEIQjKCg1fPa/JzFbtnSYnWqrC37uikDdUnvkbsUquGYRgHiRAf+esI/SPcfqWqp
         x/U7kVBumyMIzd03PPhMMynZphIt+N0+9z7RQZL706kqNdQI0ChkzNWDxeujG5gkT+ri
         2ocLMlVG2tpt77SjiSDpZvOKibOfH4DLna6tgoNjBgCjbT/GZIYBlRq0KPlkWnvz3c2Z
         G6QK96YJg8sPWkEm/F0pqOeQRFxTnoSHLBAJkAoQpExPadd61RHnff1R3vCClk4ubfEI
         Refw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797237754; x=1797842554;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=50LCxLXq1ONz60+fBQWM97PfWNlYgnOXKUeuJz0wWmg=;
        b=VRpOiteWjZjfZIK5Ld3BYWDHSpZddP4dpOlNmBXQCaKTb30Pgjrl1OctrfwGEiUnso
         bUSzAR0/h3A6WlhO6KnaXUvkHmkPRR0GQkgnJZo9TQXXWJ8+wPUuX+YOd8FEj+YmP1u4
         O4zxlASgn6x2w5bH4sOU23bRgEq7L7KqzYiqdAyIICI6jCwDk7lw64AiASgaTzqQuVTp
         jFzQVII6mJftDJpLuarPb63cLZuBxb7F0E8yV3ydKIFRNPBlPsiJxkakhBrcQyChY4Ji
         w/ggV8TD5ZAn4cO+fklmJETqFpIm8ufD8eaIF4ICFltxXFlXVUwg+GgO/q/zkcuetT9m
         cG7Q==
X-Forwarded-Encrypted: i=1; AL+hErFXHPif29AWyrdQwahHAWixTYECJ+dgInxKFkzuND/opjbZHn3gRfksNUdbT2CB8/IkYmPQJ0f0TPvbgxpyA+jP@lists.infradead.org
X-Gm-Message-State: APuU4Z8R5xxSnD4neDuEGx25WRUE+70+5vHvAxbr5uZ0rx/zvV1d67r5
	3GqBwtw1alZGbsFWy9kT5q/tk/zZfpHrbWkpmRzmAuHZ5cUrLIwGAlN8
X-Gm-Gg: AZFdTZfvrzpCmg8iZvOzw7ngPFOA2BnrFXk3GV23gJFVTBPfkPyaLaA+PPvKBIrQeEZ
	StDgmaH2/8gRLaWt+kIVD51ZDbU342XTXc4ABn4ap+C7gWzqajUgo4GegTfoxNkufGgfX1AuwNr
	J4tw0ruZtbMplbsp70qywP4EGpXkCrnAs87meFmhaYY0Zdkykc9MVuuOwcU/rGf24T8aFgOZ8I7
	kOKWe2W1tHSlnrxukBAR7OWDinHGIh+N3NbKCF9VOLKt1PKrXrVB82dAbl5kzp8Fofx+ZwuzUlS
	WlBHHeQ9FW4S/d69euy86BKzLotQxTyUbOhiouSHhS0G/vHIK2szSjOlXo7UcmMztLOv0q3hrCV
	Izkhq2ecxXWBEAbg2WYoqFaQuxZBClu8Avanf0QGJtwaHSPbO/KX7LcXP5pjz9BwuvYg89aVGS7
	Zr1afCIgSOMHuiijlzrEq1JoPrvDdsVLAbdrrlqgeI5ZH48h2kkg8kGW0QWt+YSBjZWaqqtGUaa
	yGRt7mdNQh1RmH2Cw5K72O4vmrJ8zYskkd9kM8LiWXYt3qHgm20NLKqPhwpYmPPO/rszukbzk6S
	8t8zIHUXJlBMSXIbujhLR6qGy6rjKdZu9vmfzRaCnX7CRQOwyOG51QObsLIZ5D1Y1diJpe+gjnk
	/83Q9JjzGyxR8lOmV3rwtq+35nMm1QUPbb7irkzElMMl1mfdAcrThZvGj8xkSguXeWnjlbM2UKB
	fLGWDbJ278b46dkcPnZL/T8zHNVee1oi7ejUKzKaF0xMgyew1FG8rmyXbKH7hUyWW1ozoWmM7on
	LOD5PxYv4TUCHlE6XMhxGfkkQ==
X-Received: by 2002:a4a:e90b:0:b0:71b:cd75:ea0b with SMTP id 006d021491bc7-71c621cda7fmr5855503eaf.5.1797237754312;
        Mon, 14 Dec 2026 00:42:34 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c5dac5283sm6852446eaf.6.2026.12.14.00.42.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 00:42:33 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 14 Dec 2026 01:42:23 -0700
Subject: [PATCH v13 08/12] dt-bindings: serial: snps-dw-apb-uart: add
 Allwinner H616
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-submit-h616-uart-fifo-v1-v13-8-e5ffcdff34d8@gmail.com>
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
X-CRM114-CacheID: sfid-20261214_004235_374109_CD66B80D 
X-CRM114-Status: UNSURE (   9.31  )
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


