Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86B74606A325
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 20:10:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mXP9RTww;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BZuP8GlE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=zrT6DbEJvz4ECExg43FNwTLdWyOBlYWHwiOjUGlCrug=; b=mXP9RTwwyd36K3
	ckKK+USbtZLOtqQMLqMpchrebmsmN+6u0yqyOx3pd7esRhRZu2x2kYqr6W/xjvwU41mT97Xa7P69C
	qZoeVRruBo7ObTcpoHJfiaeD8nk7DgHfZUprwY1uH5T5QIl5dSCEdpMJ+r79PBWbzUpjWhbz8iByP
	ivRs880a+ZdoAzrary1BpswgEjasBUrlCfd/i3M6lwpMf88KRcYqi22uaQlUiXJui1UqQlg1u9Wg6
	nSR5wyoH0qLFYmdQK/SOYoNCFkOlPy8mKkMiKBpOCb527qniHeVtCJV211sPPebqfWtiCHemGwFb7
	EZJu5IBHv9e+cR4HeWbw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYUBF-00000009Ini-3sR9;
	Tue, 01 Dec 2026 20:10:25 +0000
Received: from mail-ej1-x62d.google.com ([2a00:1450:4864:20::62d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYUBC-00000009Ijv-432j
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 20:10:24 +0000
Received: by mail-ej1-x62d.google.com with SMTP id a640c23a62f3a-c516a574bffso986592466b.3
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 12:10:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796155821; x=1796760621; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zrT6DbEJvz4ECExg43FNwTLdWyOBlYWHwiOjUGlCrug=;
        b=BZuP8GlE4ny4mTWVrrImRtCg1jXqpi7diSReMLS2cH24Iec+5/temx+jEITmbfQOID
         aTONdlJoJtC4ARfiiq1IcsLITewchCaVDsF2/L5xELkCBrhgTNjnvHxQjHqApdy6aTuJ
         qB4DsnT0pDlu+SwFixFMxy3XxcGZUgznOC4zrMLTkH31FTX10fVSejy58wpEYIDv+dkg
         DHKYYw37fFHBGtwj3Zigb3673DsJRHY326XWzLD5e5NLx+59O/wqP2YfgdZw32MBeLvY
         ianssoTWiivVnejWYu3Re3lUqKmbLEylzedeKTXQRweqPQv2T/hwBcI0eGY5yygja0DO
         Lndg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796155821; x=1796760621;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zrT6DbEJvz4ECExg43FNwTLdWyOBlYWHwiOjUGlCrug=;
        b=PkBCtyJ4pjExXTcBQApSrmYskTo3nL1ZMvhQlKw4vRMmjqcQWVltjA+VzWGBi/x2Cn
         N29KB56rjEu/JCLIfN5yLQmeuO+N4u6xQkobQOQq/EkIf4scvqwk/n8Qqk8+4aGxKCi8
         tYrzQGQuGpo70ZYy+nd0hDZFnTDcdJPv6EEAT88fc4yF5spyrozqw9JKsBBu2fpR8j1b
         uQT5A5D6zTR1hwRMDn+VQo9SFCWfx7G6zEnbCcaqd34L23lyBDrYHxo6Y8vFPsZx6v5o
         3ojXseK8ucubcAaZK11yNyBo5AHVNQs3WzTECics1EY8YuY6Vb0CJDAvyx4jJzYYktkA
         XTHg==
X-Forwarded-Encrypted: i=1; AL+hErGuiFr9E03Yejdur8gZHa4dqfSOA7l0onpi7AmOJkrgWEhgGsLmzdng4c73hVrWzf4+chw3ZXnJP3IKLPKEBF3A@lists.infradead.org
X-Gm-Message-State: APuU4Z+rlCxsN5V8BHkT5DqhBVDvxgl3AAdN7ShqZLeKFf25bNbuzo8f
	+QvachGoepA1DFISFNk4ZbJmDxYxMuFfdehun+hpimms3DEs9HceykT0
X-Gm-Gg: AZFdTZdsEq5NBDzvHf0p9tqRVgYN8hafjOLxJ2EhhYu+aMYeJTGaxgTyKu9sJfnVcSQ
	gcHKov7FggDR06zQVdfhVOf8Qlt8lKgsh42iyipeWKhhpOMuo4O7Qfm0f9O3BPAa6laCAfVgqWf
	EWcitQY0hHnB89d33ADGWIP7UEAEcqTspZ1HacqDCti2JiwyN2Q8QVmMDlo9cyFy1sKn4kFaDbz
	1Aa6OO2pOqA2oocfeTr0hYQOlPBdlOKzus2vhImvrB3UY+Qw0WrdY/ZI5Nt6N5Ix235n3efOlGI
	GQje+FyJTufT9aM1/bJ/M3/tUF+37N6j0rfDYClU6QwxofEdHErEp5h2gQeariWiPV+6KSA0Bce
	/QuGAOFqElVCGY0qd+HXm5RGZ1/Juc/5bZT6bWcGg7bAgexFrHkuew1grj1d/qjlgysJenp8NiF
	Ld1bsaeXy5k7tVRnrwZTwkWHr0TfNnsmDLNbghAMbkDJkW1eH/jm/jDlTDxucQutJVIBi/MlcqF
	gAfQFBEndiB8d5vDBnph5vSvQqpskneayh1FicnZWBA9FwVjEO7O6b+E3rB1uzGHxXJDGQ4qDq4
	16WV8qHmz0K0si88MV9F2HlbgGz/4lukifXigCUQ5fgTZVKglP1m6oW6REwk+9vK
X-Received: by 2002:a17:906:c10f:b0:c51:b21d:72f4 with SMTP id a640c23a62f3a-c51b21d76b4mr1872097266b.36.1796155821335;
        Tue, 01 Dec 2026 12:10:21 -0800 (PST)
Received: from [192.168.1.100] ([163.245.50.13])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c51fd431524sm299863466b.32.2026.12.01.12.10.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 12:10:21 -0800 (PST)
From: Alexander Letuchiy <asalde.le1@gmail.com>
Date: Tue, 01 Dec 2026 23:10:05 +0300
Subject: [PATCH v4 2/6] dt-bindings: serial: mediatek,uart: Add compatible
 for MT6895
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-initial-mt6895-v4-2-a7079f1d94db@gmail.com>
References: <20261201-initial-mt6895-v4-0-a7079f1d94db@gmail.com>
In-Reply-To: <20261201-initial-mt6895-v4-0-a7079f1d94db@gmail.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Sean Wang <sean.wang@mediatek.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, 
 Thomas Gleixner <tglx@kernel.org>, Kees Cook <kees@kernel.org>, 
 Tony Luck <tony.luck@intel.com>, 
 "Guilherme G. Piccoli" <gpiccoli@igalia.com>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 linux-serial@vger.kernel.org, phone-devel@vger.kernel.org, 
 Conor Dooley <conor.dooley@microchip.com>
X-Mailer: b4 0.15.2
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_121023_025643_1F011E74 
X-CRM114-Status: GOOD (  10.78  )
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add a compatible string for the UART of the MediaTek MT6895 (Dimensity
8000/8100) SoC. It works with the existing driver through the
mediatek,mt6577-uart fallback.

Acked-by: Conor Dooley <conor.dooley@microchip.com>
Reviewed-by: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Signed-off-by: Alexander Letuchiy <asalde.le1@gmail.com>
---
 Documentation/devicetree/bindings/serial/mediatek,uart.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/serial/mediatek,uart.yaml b/Documentation/devicetree/bindings/serial/mediatek,uart.yaml
index 5bd8a8853ae0..a3969cfdea7e 100644
--- a/Documentation/devicetree/bindings/serial/mediatek,uart.yaml
+++ b/Documentation/devicetree/bindings/serial/mediatek,uart.yaml
@@ -35,6 +35,7 @@ properties:
               - mediatek,mt6795-uart
               - mediatek,mt6797-uart
               - mediatek,mt6893-uart
+              - mediatek,mt6895-uart
               - mediatek,mt7622-uart
               - mediatek,mt7623-uart
               - mediatek,mt7629-uart

-- 
2.56.0


