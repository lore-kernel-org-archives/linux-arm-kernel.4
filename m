Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 768D2606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 20:10:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qAwS7+tw;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Gj9SRoh4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=fhdQyf6FbFbh0WyyBUC7EygAiye6PpyKpdmvafidO2U=; b=qAwS7+twzdVi25
	TALMu/JXMooOFzvsqW3Ymb2lZ+fYrw/rO1lf9VOPUxR4wdEtpaS/YaAFCwqN8G4sYioUZ0GmQZXIS
	1g0RMksW06WmFKyqhte9SXYi8kanItJKagJf+Lk9e2mFnI99Dab7rRni0xC8mSkEskc/x32CXNjM0
	UxdRDTGsvCsvyjxD8H/t7ew889avV4+LLvHKlxgrWkt1dulLEvrTn5i44GGn7qOkrsqszGFrTMImK
	3OULW/hAoBvjw/LhcT3DceANEjFvxN/0tC88JQlBY9nLNmY1ho5F/5qG4svuTW76jgr9h2vz33d0d
	wKGRqgaAKVqq8UmW3rxQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYUBI-00000009Ir7-16YP;
	Tue, 01 Dec 2026 20:10:28 +0000
Received: from mail-ej1-x631.google.com ([2a00:1450:4864:20::631])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYUBF-00000009Ill-1jtr
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 20:10:26 +0000
Received: by mail-ej1-x631.google.com with SMTP id a640c23a62f3a-c4203bbb1e9so2080526866b.3
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 12:10:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796155823; x=1796760623; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fhdQyf6FbFbh0WyyBUC7EygAiye6PpyKpdmvafidO2U=;
        b=Gj9SRoh4QwN/G1mhtBgAjPwCC6ZElrLYm7EAT4RvI6C9dps4yn4gzQ3sAa/FHyW8/I
         aR6agLhwzExCKgWjwc55lCc8QXsXMpauEez15MM+hzRpy5mF5J6nyNKeDlkKFEqRCL2P
         syY9dmaRuqSX+K8A9TC9zpLJaykYI4iFvEPsxA/Ftsf5aamayH4d3d1429STCWCjDYPO
         A9MPuYx5RJy3OOthElzcrmc1tzhZmVWkV6aiNoaD5JKThXpPvy+KqR1NWV6sR0dD9lkH
         eddhARtmPfaStB1tlBPD2rzQCXnzoAUzrTfqScJzBycAWKnaMBMYMTqHSicaCwElS9bE
         YHow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796155823; x=1796760623;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fhdQyf6FbFbh0WyyBUC7EygAiye6PpyKpdmvafidO2U=;
        b=h/PFJwx5JkhpKOFVFDnPTdDAbDnaQan7n7awXjXmLkhij3Uh3W3DR6Dbn3v976Ygbn
         2HBOXEizuYCO1BB7/r30/tjPQdEy3NcnWIrhiVrXEhRSW6iQa05K/5KB1G0qbkqBknOl
         vUPaibowd9tRIqvrcQiL8VtWGenye1pRVAvXUCahf/mpF8JQJwVRMutsrmGDOCNQmB7n
         MeVrbMhoWNO/5beoAZ6kiEHT7YMdqFHSPOTLjsLGF4ZlljD6RdoktA29M2TOrp4s25/8
         WDCFBNq7ErJEtM2ZGEUOcFCCFwCpP9rXEpUkdKyVTLFwmkMkHklXGP5g1Iiem07XOFQ9
         JozQ==
X-Forwarded-Encrypted: i=1; AL+hErEbUzKR3cwR0TcQQFhzMYi187a6ugF6mR+2QmW7s6Hz04zMWNFilIkD4D7TAjxmwKNiNVAVj4OwPqyMEfLToB6x@lists.infradead.org
X-Gm-Message-State: APuU4Z/cZ4PTdRP1L8aCAHFjZ/Zl27z6ATIgzz4RukQ0xXc93p5kiSvc
	Ce/z7kf2lIw4FkhvxbBa38jsZYsVSUI6kRsJvLtgfPJqe/waCNZsbUCm
X-Gm-Gg: AZFdTZcQB+VKLv1FyJJkdPso+ETSbZVS85Cq9HdvZsjpaVr6D9WhvAkoF/a1RqaiyM3
	WulZKajWOgy4Ai9IzHBBLSdagz58tZiSt09IZORTlxZ6kOWNQZWQIRhHd9ps4sNUM0hu11Pq1c7
	oxo6kYRimvJxxR4JI0QIwe1oVuwY4T3mouZDI7WK20xOKdD6YhUuZJqZkM3q9IVIh6g/Uzt2KBd
	nkjzwEowo+1tp/ZiTbp9zqbf79sZzy9lMriHCH10pJypwKH5RUhfDExTC28ozZUltEsBQDQwe5l
	iAACGZqJFokjwcaOgBvE4yiHJHkogmsa4so/7uEeXXLaduGW3h41bFQ7qC7s5rxHFDfGKt/7Y6S
	Q0nEQKgUQniKr3ZqJhL0rjwfKOQiF3R2E5yo7KW6W+jaZSEE62S5HZAUQuPYqyniMcH9qb8Khxa
	TiEXoXFgAnW1VnAX0nrHQpGbOHtlDVaJ20r5h0eAj/LFIJT6WZkpRutSmlMUh7jj0yg/UNJ1n+R
	eVRgdUZqluRiOcH30mo6Wh1r+1IWZXJ0izp8jX4RFkm2jDPPpLQ2CdAmXSY6O8/otAXBb1C7A1Q
	dXtw8lL2MRDmQcIoYLDwcabteMbPfU5d+cZWZCr1vOsUsSaGk4jnUnZ90XX9LYtY
X-Received: by 2002:a17:906:eb56:b0:c40:36ca:9d1b with SMTP id a640c23a62f3a-c513aab5575mr2417289366b.40.1796155823390;
        Tue, 01 Dec 2026 12:10:23 -0800 (PST)
Received: from [192.168.1.100] ([163.245.50.13])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c51fd431524sm299863466b.32.2026.12.01.12.10.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 12:10:23 -0800 (PST)
From: Alexander Letuchiy <asalde.le1@gmail.com>
Date: Tue, 01 Dec 2026 23:10:06 +0300
Subject: [PATCH v4 3/6] dt-bindings: timer: mediatek,timer: Add compatible
 for MT6895
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-initial-mt6895-v4-3-a7079f1d94db@gmail.com>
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
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_121025_485673_AAE3F574 
X-CRM114-Status: GOOD (  10.97  )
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

Add a compatible string for the system timer (SYST) of the MediaTek
MT6895 (Dimensity 8000/8100) SoC. It works with the existing driver
through the mediatek,mt6765-timer fallback.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Reviewed-by: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Signed-off-by: Alexander Letuchiy <asalde.le1@gmail.com>
---
 Documentation/devicetree/bindings/timer/mediatek,timer.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/timer/mediatek,timer.yaml b/Documentation/devicetree/bindings/timer/mediatek,timer.yaml
index 337580dc77d8..ee4af54c29b5 100644
--- a/Documentation/devicetree/bindings/timer/mediatek,timer.yaml
+++ b/Documentation/devicetree/bindings/timer/mediatek,timer.yaml
@@ -40,6 +40,7 @@ properties:
       # SYST Timers
       - items:
           - enum:
+              - mediatek,mt6895-timer
               - mediatek,mt7629-timer
               - mediatek,mt8183-timer
               - mediatek,mt8186-timer

-- 
2.56.0


