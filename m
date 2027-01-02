Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2160606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Sat,  2 Jan 2027 14:34:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MPwalDUc;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OP6yK+zj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=hKqt32xAEMMFgya7nfrd2E7MDgGbdYpw9WrJnxXMr3A=; b=MPwalDUcMo/QgU
	ht/isfMlj/ws3owqRyVZ4CDJsB9hKF1uz2hdvWDA1mueHw373DqXxdBpGi4mDWqNfFWJ8E+nV+TLv
	prLxsq2nBq3Osxfx/OnTKLz9jnpIBgIUzoPzH4lxu4PFokVsE5UrpuvdcFGRNMwy/+WipZzMzlWjF
	xtXOFPhws8kvXCHh8ulKYYmBMq5btRTcAoinR40PnXTKVunTXZ1MIGRYEx2RUt8marg90iD8Z0sbU
	4LsRY14vusKTo8th4fC9SQB6k2Z369pG8oS9rjx1rDHXH/Hw3SZAqmACpIVYa0YmpYGZ72fAZ4c92
	j50Wixb5jrl49SNvojbQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xk0BJ-00000002dnq-2tsa;
	Sat, 02 Jan 2027 14:34:05 +0000
Received: from mail-wm1-x331.google.com ([2a00:1450:4864:20::331])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xk0BG-00000002dkp-1p5l
	for linux-arm-kernel@lists.infradead.org;
	Sat, 02 Jan 2027 14:34:03 +0000
Received: by mail-wm1-x331.google.com with SMTP id 5b1f17b1804b1-4bf379eea15so33219885e9.2
        for <linux-arm-kernel@lists.infradead.org>; Sat, 02 Jan 2027 06:34:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798900441; x=1799505241; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hKqt32xAEMMFgya7nfrd2E7MDgGbdYpw9WrJnxXMr3A=;
        b=OP6yK+zjuWquMzcEY+yFUHrfOonq98ue0yKbNGnEWO9a1xlr4/r0XPkUY+b/T+Xf9d
         KxbEn0OnUJVxmhS0jm2RpH4ZBWZ2L1PYI/NfGt2Av/EH/NPdSenTlQcBJGVkK4s3BFh3
         J6Rids1rAI0VG37qFjVrNhzbVdhfGXxzPSETE/GYUxo0NINGBFvREfsNf6R8vGH/yy0S
         H6l5D+4gd4wYhcNYYXOU0C8O3ETn1HxdQe4PKsLpOsIFbm7wPZ0Ra+Z9wPVMh5RHxWEf
         BkS0Sfpuz/faqFX7rueuEhau09d5KTmQJs9P9+VpdNelxrl2mpZmy/fu9O90H/wvSA04
         kITQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798900441; x=1799505241;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hKqt32xAEMMFgya7nfrd2E7MDgGbdYpw9WrJnxXMr3A=;
        b=vIpNf7nDXJpFrbXZWi7iuAbSweoRcHWxj5sjRQ+psEtek8I8Q7WT/ZuzpGc17505oT
         qnR3wy2F15zKM12f4Wd7ogguTR1K96imrKW2iJClrUrz1tOVCnRabZ68/5I2NGLi+6+0
         taCYGurNb6+GQSpNYH9us4dnpxwkuEfCMG50wahsNdVB8xEY1T9tKzPBG5enbvQZOtc/
         fmeRMiVW84QhWuL7DLX02PdEeNCdsVYtQYOPaffR+jp56Ld26qYZpCOLntivora6+UlJ
         xJaEWetcr2HMZ6/JijULaPwD0udlL7WtG3hObxVv6DkUq2Z0ukXlLMuQ0LF8Fu7gll+r
         kDzg==
X-Forwarded-Encrypted: i=1; AL+hErGdqqfmAgKNdfIFF3WraZ/xR/+y5iwx7+C70FjV9z3hzMKLMH7EKmfy8+V48Rp5XC60c6VXPu/NQ6oYTjFYy11a@lists.infradead.org
X-Gm-Message-State: AB4q+uG7f50LyXXiJRYLKwzps2asn+5pDO5fl3oXJCam6zmgy/imC86T
	v8sRWCywWUWaiI/d3rCbNNzxnXR7zMUVbd446e1ACXxG9YObutQGlOa8
X-Gm-Gg: AZFdTZeHsaJ9l7vDndomBxY78+gAUQRVUmD5gEQTnCozQVl67u6ZwttgkfFOj+WqFme
	8mXxTxSEc7Ccc8Ky9KFe3wYCsbth5P1ZpItANH1WRxJZyfFUBrkfvZCjrRSGS4mbm89FmGwlZCx
	QgwIovttkYbwjYGa6huMmizGxXMBFtgdiSJ/ILWBle4pLdd08J03nZHDzdNq/iOk5Wf3iir4hHA
	zlJl8/iu4IqFNQvVBnpZbm3c1p9+qLdbzuJEAyNIepeFNoQCEAxXfwv52qdf/+m6TY6e3wkpVVI
	pzbl3nR5eq3N6LzKtzltsdHTy1dHU8xRCBJ2wnb5jdtCbFsMwP4qeaSkbvGc/+jTsBUErkYA2Uk
	pOTt8QspbTA70mPhuvNdOhZm8PSLg/gpKm9qG2/i6T3YjD0MfDDBAB2sl9QUWsxx5gwTX0oFJFw
	890KSFObsLw9oJVYZdFhNsQryBlWL8ri288quTSH/W+cKZsNz8RxX28MtVYMKwqNAJn9hOCodgC
	7jjkCjsySawfuvhL05sjvp80MN57+DMXRPlixbDbr1HYFMbSajHTIZuO6VDwO0MF88a7KZ753ab
	Vx7xghzqF3XfH8bpp35tpwzxwmvT6//3NaOlCK0vyfh/vFtTlugi7MlejCmZPZ7Kr32bJA==
X-Received: by 2002:a05:600c:4e55:b0:4bf:47ed:6fd2 with SMTP id 5b1f17b1804b1-4bf47ed7361mr113981635e9.14.1798900440809;
        Sat, 02 Jan 2027 06:34:00 -0800 (PST)
Received: from [127.0.1.1] ([79.117.201.4])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb102b098sm916980685e9.7.2027.01.02.06.33.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 06:34:00 -0800 (PST)
From: Jose Manuel Delgado <jomadeto@gmail.com>
Date: Sat, 02 Jan 2027 15:33:46 +0100
Subject: [PATCH v6 2/3] dt-bindings: arm: amlogic: add Magicsee C400 Plus
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20270102-magicsee-c400-plus-v6-2-e090d6a74d53@gmail.com>
References: <20270102-magicsee-c400-plus-v6-0-e090d6a74d53@gmail.com>
In-Reply-To: <20270102-magicsee-c400-plus-v6-0-e090d6a74d53@gmail.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Jerome Brunet <jbrunet@baylibre.com>, Kevin Hilman <khilman@baylibre.com>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org, 
 Jose Manuel Delgado <jomadeto@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798900436; l=810;
 i=jomadeto@gmail.com; s=20270102; h=from:subject:message-id;
 bh=hjEsxWRj/UTGHTRC/lPd5MGF+sPA7bcRHFs26N3obY4=;
 b=jtZp4JUGLX8Fx8gra+8MP12LGNO7VnJdteW5jgd9DpoYdl9/99BqbZZacntggUnlkh7Vz1ap+
 G5C9ArArkfYBKxNsofGfXyDyKplykmo3cxVu8zLPXrlMciT+ZWS0lhv
X-Developer-Key: i=jomadeto@gmail.com; a=ed25519;
 pk=6rbeOYZ5L5xTv+UcgGvzqAev1CQDmqqEb+7hwO9nPJ4=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20270102_063402_491695_2FAC915B 
X-CRM114-Status: UNSURE (   9.20  )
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add the board compatible for the Magicsee C400 Plus, an Amlogic S912
(GXM) based TV box.

Signed-off-by: Jose Manuel Delgado <jomadeto@gmail.com>
---
 Documentation/devicetree/bindings/arm/amlogic.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/arm/amlogic.yaml b/Documentation/devicetree/bindings/arm/amlogic.yaml
index 3c732230bfa1..5e734be14b45 100644
--- a/Documentation/devicetree/bindings/arm/amlogic.yaml
+++ b/Documentation/devicetree/bindings/arm/amlogic.yaml
@@ -133,6 +133,7 @@ properties:
               - khadas,vim2
               - kingnovel,r-box-pro
               - libretech,aml-s912-pc
+              - magicsee,c400-plus
               - minix,neo-u9h
               - nexbox,a1
               - oranth,tx9-pro

-- 
2.98.0


