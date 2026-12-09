Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DB5E606A68E
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 19:18:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=elrkb488;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UbS5fpQ/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Message-ID:
	Subject:Date:Cc:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=/yQDwXKx6KN1m25lOfHPePjh3B7ppLdMqO9vzPUSduY=; b=elrkb488pEOkNz8K9ScCKfPqkT
	e7inkP9bMA5r/hVh5R8OaGMXckAJmSaN7iD20hSq9L4BkZdNNJ5oqNJoMxB5+9jYKi+kDG6ZL73aN
	x3dnNnp3zcWBy6n6EYZ1VGDmAl5GF5k+TGfbRUzlF1TKvuIvY77yFN1hw6iwPKGQDV0n0x4W5C7OZ
	sQu0vXzT1p/NKkMoxjSmjvoDlHJKwtZu1FRR6jwnRwljy3T1o04eIyhZZGXAu69p+YMZbykafBYJH
	II1lJIUKfsvjzzVu8diMTohJ10E4ILVCv0ep+lezXmLe5KalOlq1L0Rs63GqPixcBn2puYvcV/JBJ
	M6EzN6fw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbNBd-0000000D3cp-2Y40;
	Wed, 09 Dec 2026 19:18:45 +0000
Received: from mail-lf1-x136.google.com ([2a00:1450:4864:20::136])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbNBX-0000000D3Yh-38NR
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 19:18:40 +0000
Received: by mail-lf1-x136.google.com with SMTP id 2adb3069b0e04-5c39dfe8f97so908395e87.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 11:18:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796843918; x=1797448718; darn=lists.infradead.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:subject:date:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/yQDwXKx6KN1m25lOfHPePjh3B7ppLdMqO9vzPUSduY=;
        b=UbS5fpQ/J3ydE+gQ+5fn+4Iqx7FtxLfefbUgS0LvYJsIPyxFg5tU/n8r746bHdZJ4x
         orQrzekOanuCvA0BPgVt4i/EoFDEWKUttuhOKjpFFGBFeMoj8LlH7Cn9R6Mvzu6BnMhm
         xhDKD+SYRPLtN+mssIThy6My5ff/9Pw5xI4eYoAyaL/bubbjXyjAvu2fFo4ClNzPpOnz
         WuuwxZ1gg5i9KUWcdhE2d7rQ47RJlOnkM3hqLFCfmkmU7fg3vS7Mz5tK657afO6ZjKUz
         tXAfU7jNKa+yCNE5Zx9dMwehJXvfUhCYuOfb5x0wbGcFXxVmx5WWpg6OLl5o/4rgw79K
         5Caw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796843918; x=1797448718;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:subject:date:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/yQDwXKx6KN1m25lOfHPePjh3B7ppLdMqO9vzPUSduY=;
        b=CTRBdMbUgtaeGR7Al71o2H3F/IqNetyX1P7lUtHk2Sf8IYEksfZr1qEAkDByZOAJUL
         +X0O8LU1oQfSbB75mWMHfa7BUR+Wtka3zwyln/hFK/4N3jL4q7u0nqRL3LBwQKP9pSrF
         OkM8uZ5lXdDzYJU5uniWEs9ygKbNDg3aazbxsq0j46X8hrUUUcHQIWeZtyOgxTNo8j5K
         Ueo6JrrhaVJYacoW0myu4bloXXDJYUDxT2fVkDZtwZV7CV675JioMr/pkRtRgs4fHRHv
         Y72RIrz3ixkdZ3m6IFVH/wF/O+MFmK380O9wmIhRJDbesa6wH+ppZtVkup6hIQeEQ96U
         nblQ==
X-Forwarded-Encrypted: i=1; AL+hErGaJStD3Gnys8ehol+XAW8vaXNvMnD7x8GiAu/KYAU4hgFpuCtmn1H1bpd0Yy/sc/v9D3M1mytqLjFazZA0WPUQ@lists.infradead.org
X-Gm-Message-State: AB4q+uGnSu7oVX3a/7IobivkJnqxY+aSXipWEP2VISbvkhakTpPK2HEp
	qQI5oqmVa80DJ969qmQTOu4Da1H+lqJDUYDpo//qL0HYuxbrkpNmK6uh
X-Gm-Gg: AZFdTZdpFAGbg7uMY6JZXeGrvDkopK0aMX/Vf2Xjr6zx5BsfkQZJBC79vnqE+9yTRdM
	90zgCM9xfaMFym4Kcf8cOeiLT1DlBRQuIATCHoYJXqpzh1qcU1hrBvv768nP5BLA+ISlJfsJOVp
	wOFcydggvwHssJzxEPQhVjD7vO80zHrMeeoHLQmMUKXnsbT5Aw1Lgzti/2qCkruNDYwm2HkGjWq
	s5xQQz+NUT/lhtEdyQ9JrLEiOzyzZ0VwtIl9eL+hzbio2Q1OoSGilvU3ag8BKuyMq0qaFI0ZTaC
	LZ61MI+YaJRW8DChN4obZiuQvdJSO37OHjmm8JftJHu2o1fRUqUKtyTHD0OLXT5QNia8LJmukFi
	QWrVSSwqQ3MR49o1OQU6pPmyJc75jU046xHtfdDRlcwdcM3OdPiY7dQdLAgaRQeY/gWJsqur1Cp
	APBuCnLsj2LLavvOvYlOiyU3WvJaV6Bbxt8LEbMgD26xqu6mCfbZgJAc0wUr8Hox+CWYGkbyU51
	ARDICjB7ZKAQckYJTjX5Ld4y5sOnaWhmEesHO0bfOqX26r+KaBIlEYgXLktbosq6wuWGsMLTdZN
	QMLQz7/y8GPMpNJoG7l3MumkJ0CLRldUvsQJEW90iv3g5EsWYc6gjudYUcHrqufLzrTHj+XYc1C
	c
X-Received: by 2002:a05:6512:b07:b0:5c3:a674:3706 with SMTP id 2adb3069b0e04-5c3b4bc3664mr986200e87.43.1796843917571;
        Wed, 09 Dec 2026 11:18:37 -0800 (PST)
Received: from [127.0.1.1] (ip-024-180.users.dtel.ru. [91.210.24.180])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c3b4595e4dsm716748e87.26.2026.12.09.11.18.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 11:18:37 -0800 (PST)
From: Fil Dunsky <filipp.dunsky@gmail.com>
To: Arnd Bergmann <arnd@arndb.de>, Linus Walleij <linusw@kernel.org>,
 Krzysztof Kozlowski <krzk@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Jiri Slaby <jirislaby@kernel.org>, Russell King <linux@armlinux.org.uk>,
 Alexandre Belloni <alexandre.belloni@bootlin.com>,
 Drew Fustini <fustini@kernel.org>, Lorenzo Pieralisi <lpieralisi@kernel.org>,
 linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org,
 Jason Li <jason.li@cortina-access.com>,
 Conor Dooley <conor.dooley@microchip.com>,
 Fil Dunsky <filipp.dunsky@gmail.com>,
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 22:16:10 +0300
Subject: [PATCH v10 03/10] dt-bindings: arm: cpus: Add Cortina Systems CS7542
 enable method
Message-ID: <20261209-cs75xx-platform-v10-3-157c730d7a41@gmail.com>
In-Reply-To: <20261209-cs75xx-platform-v10-0-157c730d7a41@gmail.com>
References: <20261209-cs75xx-platform-v10-0-157c730d7a41@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_111839_823412_50B45067 
X-CRM114-Status: GOOD (  11.04  )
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
X-Spam-Status: No, score=-13.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On the CS7542 the bootloader parks the secondary Cortex-A9 core in a WFI
loop that polls a global software register and jumps to the address
found there. Add the "cortina,cs7542-smp" enable method for it and,
as with the other release-address based methods, require cpu-release-addr
to point at that register.

Reviewed-by: Linus Walleij <linusw@kernel.org>
Acked-by: Rob Herring (Arm) <robh@kernel.org>
Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>
---
 Documentation/devicetree/bindings/arm/cpus.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/cpus.yaml b/Documentation/devicetree/bindings/arm/cpus.yaml
index 96136b70dacd..7a394c500d6e 100644
--- a/Documentation/devicetree/bindings/arm/cpus.yaml
+++ b/Documentation/devicetree/bindings/arm/cpus.yaml
@@ -269,6 +269,7 @@ properties:
           - brcm,bcm63138
           - brcm,bcm-nsp-smp
           - brcm,brahma-b15
+          - cortina,cs7542-smp
           - marvell,armada-375-smp
           - marvell,armada-380-smp
           - marvell,armada-390-smp
@@ -484,6 +485,7 @@ allOf:
         enable-method:
           enum:
             - spin-table
+            - cortina,cs7542-smp
             - renesas,r9a06g032-smp
       required:
         - enable-method

