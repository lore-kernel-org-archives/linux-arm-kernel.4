Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C62AB606A68D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 18:59:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yifFzE9T;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VwwKHMaM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=RH1FaArvbpG8pMPizkzY4hGYwnLLXa6KcNxxRdh1DdY=; b=yifFzE9TvV4UQl
	XUcE/K5/Le9SC7bhpc3RLlmWCT7h0s26Q+WMXFBoMoF/QedghIfncaGMCByTr+3hCHJfDcgIRVz0w
	eBcWFBB6yhhNN778/sdQEIwAU3xYcy6cmmi7XhrEGqBscxiEcttSyzuaBDSzRX97bWhBjmiXHX+cl
	pA0dUKyJUrr8ckL1dY5n4u6eoHQXBuHVyxcZFsOr5/7QIzBJ1dvKXkehrzIrnLZa+jjwTztrC+tLd
	QdcNr5cSz9wDO9uWcSZzocyNKYUi/4iz9kyo4Mz3tlLH43pZlY9cwg3IHP1wWHkXVPBhK9ddNn0qd
	F2BH4Q4pL1rKMhW+7gzg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeGgw-00000000Bv1-2dA2;
	Thu, 17 Dec 2026 18:59:02 +0000
Received: from mail-ot1-x32a.google.com ([2607:f8b0:4864:20::32a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeGgj-00000000Bod-334R
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 18:58:52 +0000
Received: by mail-ot1-x32a.google.com with SMTP id 46e09a7af769-8654b652497so667240a34.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 10:58:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797533929; x=1798138729; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RH1FaArvbpG8pMPizkzY4hGYwnLLXa6KcNxxRdh1DdY=;
        b=VwwKHMaMvH4TOkkhadoA0zHX6PkQckQf7v6lt6wYKQdAcePMG2uJddBsc5xaNFq2t7
         czYwUdUxwZMOmFGERFEoabtOTCy4OEe8e3pG2Jyx1WJOTN9P5PG0QgGBJFQj7p6G/vms
         GJsir+cvXjtnEALiFtD2rwyVydlTkBOhTbVHzCBvkTXFb7ZODvp5EEVyDpDcT9rpUccJ
         oreBF69UdoN2r47mGbUksmH8O4WJrrg2GA0PqFAsBVYbky1AiE6B92Vu3lcpB2Axs0Wm
         F7oFZXMa+HGkzt8rvR0WT83OfepZWDlXuS3ZXnmSb8EBrWRL5HtUyoe1tKtlsix8KDl1
         JoTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533929; x=1798138729;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RH1FaArvbpG8pMPizkzY4hGYwnLLXa6KcNxxRdh1DdY=;
        b=j7+Is4jjRVHfoWGXyhOtT8sC4FfDSHttPRqdoBnSsuHm6liZpJBT/RtRlhFDkwkpA5
         nlu+JWmomYWUM+1OIUfxqIjG/iu7kiEz4oVH3ke+p/Tt0un4+mD4K+tMHkW9qVwavy7u
         GODpwdhE+GYQn5aK0p/hXNcYKcH1z0uXbTlaKs/IPjD8mOqm/54Oi6Nr+ofX+PPNWfeA
         vgT07XMlYErMevsSMfJrQ6tdmrmux09MXs3eNh+hXApYMhgD7rVg7VyuEw3eOc7/QSBp
         bCWWCQSiY7yfiRIb/HT7T3Pqj5yp7vR1eYqQXEP+R4r3tEd16hC2SUkbUBUSyZ+gY+7r
         rVmg==
X-Forwarded-Encrypted: i=1; AL+hErEKgSOwXJ6xY7YaYtZEbnuPShKaNg4UcqRyaAbpGiqMnaPk0M0pszHugBv+1omxU+yu/q3BMQabxweRoSTGNqdV@lists.infradead.org
X-Gm-Message-State: AB4q+uEnQQxtYVmUe+HMVadYAiOOjzSzP8Hp4DZz4baujqnxZh+Lseea
	nRGtMxve0u9d65pzV9rQOLWFSOSkf6V987gOzfExAatEJSfaHl8/I1/1
X-Gm-Gg: AZFdTZfp/s896xREVrrnpvU+La/oMtDtsSyOvkEcqlxnrAUJnPD0nipNPzFkc8dRTx/
	Xob/zk2JRO0uhL471DYw5KmAsFz8e96i56AaDEMGFGGQ5dd3+Gxq/XoNg2aLyHLmm+TWlcbKUcf
	HHqiHzYwOKQ1HHKJY2MVLDYk4SF+sIIPw8pfnIZFEx/N4/lP2b1i0Y6Dt2rVBiKx3wkxsz0QgUJ
	dtXGKz1JKSHfD0vSwgEIKTwxntXOSL+b2BYqkt/4flgvB1XLXHmkLomSee8ESNTVD4/PDU/L62j
	mdj4TKEItX791/UtbgIJ6upU5/HZ/4f+9Rc8rCOOmcNBpIeAttO3/xlyhBxKOnutqDGIMsTOn8K
	Kg3DcQuRQlktCq2ip+A6Pdlzt/CVaaB6STloY71Ry+W3qYYHFh4NdXmW8l40LS3F5HG6X+7vOSf
	pFeOhWwn7MBX1WoiHoOxmCu561Y5ke1a9WNg/b2syyWSjbrAdUgp622u33VgsOi5uOcV0+C1GUa
	KJIiE2GG55DroOIYNGgKa9B6jcBoukXW+07eh/5L+iFCy9OoBYiLEunlB9j56tIex+YAijNx+Mb
	psYzrgnPYreDnkZRLSSgNUoOUU/Oj7QmCyofXRHPd7Fb4WkuZufD05QKXUZJT5b6RcTqGLRHEU4
	PMdw0ZS9JlLzl8TpMUBFHmNeRm9Eiji3+34omhKcS7xV7BKuI0nnzYuTrCgFKmDTYKi8kXnUBit
	B35u50QsXlIlMvQCNZ9Xg/vmTcJb53cMuoOp/9weMOaXOCxEADk4w05dVmu5HZZvbCSQCuR+5c7
	tQ=
X-Received: by 2002:a05:6830:b14:b0:864:4a00:97ba with SMTP id 46e09a7af769-866303d5d5bmr2193017a34.2.1797533929004;
        Thu, 17 Dec 2026 10:58:49 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-865920d84f2sm9286480a34.2.2026.12.17.10.58.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:58:48 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 17 Dec 2026 11:58:39 -0700
Subject: [PATCH v15 08/12] dt-bindings: serial: snps-dw-apb-uart: add
 Allwinner A523
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-submit-h616-uart-fifo-v1-v15-8-61903c94db4a@gmail.com>
References: <20261217-submit-h616-uart-fifo-v1-v15-0-61903c94db4a@gmail.com>
In-Reply-To: <20261217-submit-h616-uart-fifo-v1-v15-0-61903c94db4a@gmail.com>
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
Cc: Angelo Compagnucci <angelo.compagnucci@gmail.com>, 
 Crescent Hsieh <crescentcy.hsieh@moxa.com>, linux-kernel@vger.kernel.org, 
 linux-serial@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.17-dev
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_105851_125055_23EF5132 
X-CRM114-Status: UNSURE (   8.74  )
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


