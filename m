Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB5A6606A685
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 16:56:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zr6LBuWQ;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XZPfyDq5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=9UBR1AWMWn/bxuwXiX/9i8H/fsu4Tcs3by1OD53Jpwc=; b=zr6LBuWQuOY7po
	QP3BLJ6zDlXw73vZhRKqDggY4Nsk8gri4GUl7Bo3wLayl1x7Z0Ss+LIs14mQC/G3T9EViJppVQBAt
	dyaNVkzF3F+XIPR/aaLpsLcnuciyB84s8SIXk1RI8kKrKSB7DexB1P/50q9MLSKV1lWkwFJAPnNSW
	HF5jlhuyDjezOGXXR572CJ4LFZti+XXcvjJQFEHuiq4tF4hw0EjqJ+f/8GOvu4MpBmgsMxOaElTFB
	IetLihFLmBdnwY7nQYAM9mAdSamOMMVtz6c+hNLkb5EskOwvHv8FpRYbl1u6m2SAoFKUIJH7RK5vX
	oQ8XSdK2NAlo1F07pDYg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xac0a-00000006Yoo-2bXP;
	Mon, 07 Dec 2026 16:56:12 +0000
Received: from mail-wm1-x32f.google.com ([2a00:1450:4864:20::32f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xac0X-00000006YkS-4B3I
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 16:56:11 +0000
Received: by mail-wm1-x32f.google.com with SMTP id 5b1f17b1804b1-4bb6ba3b244so28119395e9.3
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 08:56:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796662568; x=1797267368; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9UBR1AWMWn/bxuwXiX/9i8H/fsu4Tcs3by1OD53Jpwc=;
        b=XZPfyDq5FzxEr8PDcrZXjqyqXUQLTf8290IAV/w1rYquyPaA20MXcir/YaDfFv/K1s
         yUigirLHgPc3rdj1P9kF8r1jNnzMkqQrr4m8Rf7UDv8+ZM0fyrWwSHXG2SPmxpZgXqIu
         NWObSgdNENfScY/ILGLN+l0F9oZw9+sPlNC5e53g3ov13LWPWeUMqxw8oq/5X4uQMCTE
         iCzdjwV7VFnkVDdxK0tZCnFBAleoCxIO155Pi/MVz1fADd5N+MYwIYm1CiPz8ynvASuf
         ylmhC8Rl3UIO0HjnbC1sA71Zi2VxpPz2fhYO8WkoFWKGMamImfObsN8stgx2zr0c3EGb
         xtIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796662568; x=1797267368;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9UBR1AWMWn/bxuwXiX/9i8H/fsu4Tcs3by1OD53Jpwc=;
        b=J7rMmFudWIfVXUq4LTSsTzGqreEhPuJ7Aw05PUNdXS7M/IItd/EPlFvIuoQb4DCXcI
         vLAd36CAChCCo7flH5IOAIoODZ+lyd3fRhf+RSgAtSqyARv5CDEGCa3LlngvOwySQS0u
         pKquUCcN5gGtk274vYZGToPqCAxmJYi1c1MbGca/exQry3DBpj5iI1VH4KhBWqAu597+
         VIhCJIIm2qd72+q3ctvi76CC0Rp1s/zsHdnhpbETs58SWdTz81JnuM2VaMC9nbAlr+CW
         r29Zry1mVZWnuMEaE8HmsjbSL8n//i6CL30qksTLk6jfUbG2hkR+vGslqWeunjnSQeaK
         vM+A==
X-Forwarded-Encrypted: i=1; AL+hErHK38hqHBUR/qGNWpo2vH9evFW49bOGhTQLTz9oCeZaI3sNZK8OB9fBx/za0frH7mAjbBBYJt6/nq3mEwQNQQ1U@lists.infradead.org
X-Gm-Message-State: APuU4Z8kdn5LAVjszVdJ8gAg4UqS5xLT56B+qI2gEsUz7UDAG42mbo2J
	tpwPFtdBu6I4Sg9ieX1Ni7zctiHma1NMpKKhYBsRt/Zb+HZnsfN3Rs9Z
X-Gm-Gg: AZFdTZe+00xKIg0P+AzrgPoPo/u1TDcSa9uP+60R5wOQKyQpVuEGTyggoE5HIgcvMxG
	RYkBLj3CZkqWiRWuXChiQ4WQpMqfLQh5Pelc9tE7F5lhV9+6bLVLgzpW0wMC/53NCX0hzKgyRf7
	bK1QRqVh+hiBexMt9sNNCatM8booU2MvYCO7DJ74GOQrsgNgIV6E1siaMUT4+aMTnH1pDsoKrWi
	bgZpr7RDDG8o3LUynZaXu4ykUdjBESeCptAweaRmp/FnA4wgKFSMZZVU3BJwEwtGYR2vTVqXU6p
	NtaWfLT+FjqN4SLMB0kJOjU6h5DMPrKmpN9K7v70otCUKRJnBOVC/Z9PpGr3/DrBsipsLoItUT6
	u5c66oZ5OwUh87PM+04HOuPXEMnjrmz0lCpr3oWbNfcW6jjnq7jbtxbVSVwcj6uRbNWHEFmEY3V
	sB4P90Kdbk59P1WIKYYLtIRhuTyXnvA+yF4JRlDPbrfouV4BgntVW9ThSj8ZoD7SMUShjR0ejU+
	pe5hyhCu3mbvXsUnn+Jc/eoVocnjm6epv8XdgQdltXtot7Yi8YB2qlh+HRfcn+47+WXkpx8UwWX
	FYlu+kOcq/+MFgoaPZEhPIUJRj2OFO3vHQ4UAv8VNEVnYTR7Btj7hbOAfLxZJvN2npusYXPgGZw
	+kFztf+2ZuA2NMMAOsg==
X-Received: by 2002:a05:600c:4514:b0:4bb:60b1:4409 with SMTP id 5b1f17b1804b1-4bbeb8d1ff0mr234360235e9.19.1796662568047;
        Mon, 07 Dec 2026 08:56:08 -0800 (PST)
Received: from [192.168.1.100] ([2a00:1370:81aa:2314:e157:3256:2dc2:48fd])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ad3a5sm31884996f8f.9.2026.12.07.08.56.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:56:07 -0800 (PST)
From: Alexander Letuchiy <asalde.le1@gmail.com>
Date: Mon, 07 Dec 2026 19:55:51 +0300
Subject: [PATCH 03/19] dt-bindings: mfd: syscon: Add MediaTek MT6895
 hardware voter
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-clk-mt6895-v1-3-50b3bea13c96@gmail.com>
References: <20261207-clk-mt6895-v1-0-50b3bea13c96@gmail.com>
In-Reply-To: <20261207-clk-mt6895-v1-0-50b3bea13c96@gmail.com>
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, Lee Jones <lee@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-clk@vger.kernel.org, linux-mediatek@lists.infradead.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 mfd@lists.linux.dev, devicetree@vger.kernel.org
X-Mailer: b4 0.15.2
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_085610_086151_B3411716 
X-CRM114-Status: GOOD (  10.10  )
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
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Document the register block of the MT6895 hardware voter (HWV), which
the MT6895 clock controllers access through the mediatek,hardware-voter
property.

On MT6895 the voter only collects clock votes; the power domains are
switched directly through SCPSYS, so there is no power controller
function to describe, unlike on MT8196.

Signed-off-by: Alexander Letuchiy <asalde.le1@gmail.com>
---
 Documentation/devicetree/bindings/mfd/syscon.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/mfd/syscon.yaml b/Documentation/devicetree/bindings/mfd/syscon.yaml
index c8bf46035913..85c9f024f23b 100644
--- a/Documentation/devicetree/bindings/mfd/syscon.yaml
+++ b/Documentation/devicetree/bindings/mfd/syscon.yaml
@@ -92,6 +92,7 @@ properties:
               - mediatek,mt2701-pctl-a-syscfg
               - mediatek,mt2712-pctl-a-syscfg
               - mediatek,mt6397-pctl-pmic-syscfg
+              - mediatek,mt6895-hwv
               - mediatek,mt7981-topmisc
               - mediatek,mt7988-topmisc
               - mediatek,mt8135-pctl-a-syscfg

-- 
2.56.1


