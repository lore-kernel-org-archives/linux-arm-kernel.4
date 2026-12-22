Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFA2B6071B41
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 16:10:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GPBycuCO;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i5pLR86B
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:MIME-Version:References:In-Reply-To:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=YfX0qDTEUyAZ2PQy2pl1AkUMigtj2msOAYrkbbZFGY4=; b=GPBycuCOR4n+9wV9ktDN6hwt6N
	vnqEfkXYH/pqSUwX8PLGBXOTuNSP+SdhCozYm7zuf7p+/CZDQnyr+hzjrnWWrZzhYZDkTtYTQXbDm
	sa30snLTIZodJ11QZNfUfhwX3b7XsixrzmHeKHdHLJGTKGZzGnm5WI0MECO7f0Oq3B8YBszml+HEx
	DLLHlOnH+Sm1eXFPNzEi4gO5DoKkH9U2j5mZKCefngvYSd2IKMaBBELIi8a7PlLpyIkQGI+c6hiEn
	4ZppWw+CPPgPFA+W/FoaS40Vxn5f8K+byDN0S+NEOPIlyUqvmfhw24bYuO1krEFVIx6bFtnaCazLs
	IlXX5bRg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg2RF-0000000B0P7-2TWY;
	Tue, 22 Dec 2026 16:10:09 +0000
Received: from mail-oo2-x08.google.com ([2607:f8b0:4864:31::8])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg2R7-0000000B0Kv-2I0L
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 16:10:03 +0000
Received: by mail-oo2-x08.google.com with SMTP id 006d021491bc7-731ddb224feso433477eaf.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 08:10:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797955800; cv=none;
        d=google.com; s=arc-20260327;
        b=kB6obiEp+k2ZxD1IxXUYTJv+jxOmaz5D4tZ+Yuin8jWd/E5qkmgQaJ7GosJc9tsTZv
         QKUAHyF2XL81wDp30HrLM/8/9URLZ7HFvBq+NNqIBKq6AhT/sfO2BSGFLycsspCKf4sK
         kPrXNDBxEh9ETQJ9kdr3JOT7exuQdBakl8HYPHaUPFlrviOJL6YcUgCVW+AWlRMEle9w
         qEW0MXnZJzeoZAxOFq+29RlqNdiaQozCYV0Ojs5K9SzrlnJOKAhxUJFGdWVywH3RxYMl
         a8cgDCKer3osqKftZyCwhC7ic5nB+N43s4kEcOZ21KBW3boEIXQw3Ndfvfou56CBo8ZU
         IdVA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=YfX0qDTEUyAZ2PQy2pl1AkUMigtj2msOAYrkbbZFGY4=;
        fh=IXf//oNLWMl0DjjPE6EZ5MHEqEkaHlPKElX0lEJA7Dc=;
        b=O8ki8/Z+DRZEtp8TxhyrS7pZv1wJ4JNAe2dCvZ9+MgUsOjpPDDygLOQOOpowkpMm2G
         zw4701LEw6xLb1jnYqMeDEnwHe5DBBJY8Adt96ws1ZInBB8FafNVEj+v5K5xjIXoFeFe
         1qk8elKjg6u9mzPsOirBG32gS6HZH/E2VXUTWNq1aXyE2vx0jXMtBK57O9D2Ae909JvD
         WZ/Q68uMYLQIrSOAvMyGvQr0YLIpR0BUgKnDV4a3uxWSHlLB8YyGsXojGcPnYt8TKY4X
         AOmDX+U9nZyO0pasdhp+BkNgOihqh09EXVurTN/Rp4hAsE/KoX9cO/2IkD7vpJRqS1DV
         AC1Q==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797955800; x=1798560600; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YfX0qDTEUyAZ2PQy2pl1AkUMigtj2msOAYrkbbZFGY4=;
        b=i5pLR86Btz+p0wAozY3FAzfdNmiKeR69mEgl4XD+/5wez67pRdYRx7CrR7z6laL/tp
         /OAaD74W8ZwZnsoXxBPNMVYisB6/6hzEKigsB5uUasNh8dt7Zp0wNch4uXx7c+inGCGZ
         6ZVSzgARZuLoj/C34fecFGUJYElxAMH19KFvKPxDYTgjYMHN5cJFBMfqnursoMIGYipE
         rQ4yuWGzEzgLCNQSf4mGMv95idh6B7ZTEpz6s5o4ia/MLjtEYmVQg3ZXAY/xyQS28bQm
         o4IftoSK9J1rDJG1b+VCYUVKQ9Er91cP1h7Wyzwzs6qzmGYWgGp8ATHDsCmpl/tZKnNz
         S1gQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797955800; x=1798560600;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=YfX0qDTEUyAZ2PQy2pl1AkUMigtj2msOAYrkbbZFGY4=;
        b=w27AzIppWzXbzb9mUXWzjpS7aYE3CmteZ3PqMvE+WE62IhjVkdIW7/9CKDD+kbXg45
         NdlLoY87EhBwGBKRiSc6B4Rc2BNSro9BDHbqkQxU5oDMjA1D6MWx/3GTPUrbJUIIm9HY
         XRSl3+5g1U7UsNnMMn05oFsz7D/0jIQ1cUw16uQlRDi4Rx6qmK0N/yL7IS5BDfylZl/d
         CwxkAdRindEmfDcLOzM2Tb9iVoN7eKp6dr6ICE/Pw9/u8Mxo1ABabAqTCocESi4ynitB
         L9m0HuvrqIdDMoVR3cxNIRutiv32j5flp2a7s15il7/Sp8KOZJbPMZqxV1Hmk1PHTs25
         EQ6A==
X-Forwarded-Encrypted: i=1; AL+hErF85Vm0SUqqLcJ2inL3LzOcoyWZIMaIV06BuHJkCKmXqq3cjd+1bOpi9WPWAlM9Wm0D82Anrkvs9X4xF/OmT5xi@lists.infradead.org
X-Gm-Message-State: AB4q+uGfbCFcaEHp9bxc4nAtVKixsXnxaKOfWLPOCYBL/+TEJnyCfRfJ
	9QYXClHlTkGU4BD3Ow7gQrmdBGJy+cQD/sVJy1w/5XyFRa2jCgz2gnnYpSRBG1dndziEqHgmwm8
	FivvRxqlEOA03hqlWfZhUIqIS1PfLPu0=
X-Gm-Gg: AZFdTZdP7uYiS9iLMivdfF6XFEfrwq1C9Xwt/mWYZwV3wCk4hxVaIqtX8y9fW5Poon5
	Qb5nG3yMpo7Ip2xdNMygWwdTUBIIMoGLh93q/uXFwIl0GeFHW88QMi5mApVpt6hxJlvVPm2VOpf
	yShbXas/i9+Oa2wJvFV7SzNfo0fHwpm6SZVDz57sEex2UUuacDscPVedAVYsFgW7Nl9F1n21qHR
	wqkKb3SMYwzQSuoAG4P68g2vcGRqWTHf+VHWNmbXVn6CoYEP4t6rNhrw2sS5L6jrJ+6d7s2IVVz
	I5eQCIEWxqPYyNtxUCLWs0r/DL9gEg3ARFj1WL6imlZURybfQNDHGBGA6PILGV04EuWaXfUhdyP
	KUYSS9pDUfTr76JsU39CMF+Bw6JlhxvD4YhljmslTsCxZgLYZwLzMmX32Qw==
X-Received: by 2002:a05:6820:c0cc:10b0:733:37b6:8d01 with SMTP id
 006d021491bc7-73ac68683c1mr1402492eaf.66.1797955800408; Tue, 22 Dec 2026
 08:10:00 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Tue, 22 Dec 2026 08:10:00 -0800
In-Reply-To: <20261221-educational-stirring-meerkat-a06aea@quoll>
References: <20261221-phy-samsung-usb2-exynos7420-hsic-v3-0-e13d378aa7ba@gmail.com>
 <20261221-phy-samsung-usb2-exynos7420-hsic-v3-1-e13d378aa7ba@gmail.com> <20261221-educational-stirring-meerkat-a06aea@quoll>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Jiang Tianyou <jiangtianyou189@gmail.com>
Date: Tue, 22 Dec 2026 08:10:00 -0800
X-Gm-Features: Aa3M54qVRkNcrMZ2_BqEtiU9VVUPSJ9pdHu7cbdOPTAl6Iv7RquY-EqL4WGoxmM
Message-ID: <CANiBRxcXOGJFZf8=NEG+PE0jk+2OKfND=h=0ogYN5iw9-coPHg@mail.gmail.com>
Subject: Re: [PATCH v3 1/2] dt-bindings: phy: samsung,usb2-phy: Describe
 Exynos7420 HSIC
To: krzk@kernel.org
Cc: robh@kernel.org, s.nawrocki@samsung.com, peter.griffin@linaro.org, 
	conor+dt@kernel.org, krzk+dt@kernel.org, vkoul@kernel.org, 
	devicetree@vger.kernel.org, neil.armstrong@linaro.org, 
	linux-arm-kernel@lists.infradead.org, linux-phy@lists.infradead.org, 
	m.szyprowski@samsung.com, linux-kernel@vger.kernel.org, 
	alim.akhtar@samsung.com, mani@kernel.org, linux-samsung-soc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_081002_320530_67874CF5 
X-CRM114-Status: UNSURE (   9.41  )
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
X-Spam-Status: No, score=-8.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Krzysztof,

> Does it? Where?

I meant the downstream exynos7420.dtsi [1]. The EHCI, OHCI and USB2
PHY nodes all list gates 5020 through 5028. I should have cited the
file directly in reply to your question.

> Drop "(12 MHz on Exynos7420)"

I removed that parenthesis in v4.

> I have doubts these clocks really are inputs to this device.

I can't establish that from the downstream list. I also overstated
what the power sequence does. HOSTEHCICTRL is at offset 0x30 in the
PHY register window. Accessing it doesn't show that the PHY needs
the host controller's AHB, AHB-to-AXI or AXI upsizer clocks.

The upstream EHCI and OHCI drivers enable usbhost before powering
on the PHY and power off the PHY before gating usbhost on suspend.
That ordering is relevant to the 48 MHz host clock too. In my held
local draft I fixed the misleading <&host_aclk> example phandle to
<&phy_aclk>, and I'm holding the binding while checking actual
hardware clock-gating dependencies on the board (there is no public
Exynos7420 TRM). Once I have that evidence, would moving ahb,
ahb2axi, axius and usbhost onto the EHCI/OHCI bindings and drivers
be the direction you prefer before freezing any PHY ABI?

[1] https://github.com/project289/android_kernel_samsung_universal7420/blob/cfd6a2f80d15ff7b8e71a8a3c85b4d174c4bf378/arch/arm64/boot/dts/exynos7420.dtsi#L1127-L1155

Best regards,
Jiang Tianyou

