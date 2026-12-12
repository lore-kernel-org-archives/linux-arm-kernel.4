Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F78F606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 12 Dec 2026 12:49:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Pw6WxVTy;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SEPEbDQr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=vATJd6lm5P5tlPbPDSCS93JQXiGnDX++fk7KDm7ptnA=; b=Pw6WxVTyexxWCE
	fnW9pwi+mZ9PLpgUGNmIfALmwVzjG2UxLGJwoPPGpLpJ2YgbO2GqYHgy8tmPlRM0ml4e2qU3KtWfN
	bDHB6daGOjFr7O1IE2ze6/N2kNUuaLDybxAghkRYHWJKqRPn3WKeTBUY/KtmhDD9ea+L6uiHEdmn5
	0lxn8PjIY6dAY4Ba/ubRlbyailhm7bAA02x9LUfvCtIcUj/kuHkUcvcmnjsXewWH9udrqtsxkYNCa
	nwTuff7Oxs+g/d6bRPSNd2rUhIeMWfvh8kgloxT9i8xldtZjIdZs5q2WX3TFSPn4cTjkT/lZpg8xN
	UvXOcawkxnc4tOuF6tNg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcMXL-000000034Sp-30EL;
	Sat, 12 Dec 2026 12:49:15 +0000
Received: from mail-ej1-x629.google.com ([2a00:1450:4864:20::629])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcMXH-000000034Ri-1bFQ
	for linux-arm-kernel@lists.infradead.org;
	Sat, 12 Dec 2026 12:49:13 +0000
Received: by mail-ej1-x629.google.com with SMTP id a640c23a62f3a-c5272b99fabso258122266b.2
        for <linux-arm-kernel@lists.infradead.org>; Sat, 12 Dec 2026 04:49:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797079748; x=1797684548; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vATJd6lm5P5tlPbPDSCS93JQXiGnDX++fk7KDm7ptnA=;
        b=SEPEbDQreO7ayoqpgcvvszJfoKEqevB+GtFcnjfKRHUaeugDa4gfYT7BIpikF70YWg
         a9gsULUqkDCzE8iLwbFfeZZAlTCLU6L8/9cXw3ZY/I1GWFooRhB2XdzDMZCs5+qMk2vU
         X7lXbZN0WpWqB+g0dXNzPbWuZ1Lw8iN64uNzinsCB2bfgaW3G9+uGmYEVw7zKoolWt0q
         f6+Td5BBEY7CViib/RrmmNAsA6AxrSRCCAEhfhfPLvaWyxJIuevg5oP72jL+NZ8NEh3u
         jLHdbBwB1XFOzV55Rv0p/DPgQVYLvlFnkwfkvInI3JLihX6zlQJhSSh3bD4sdRLKgTD6
         Vyrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797079748; x=1797684548;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vATJd6lm5P5tlPbPDSCS93JQXiGnDX++fk7KDm7ptnA=;
        b=IeB2EBDJ//g3WVcaViOoqFjiDPzdegxO5qkhbRQ9XbLWEyfKvfv+2PZbOqyEHuRk32
         BWX2hcpaw5wJvFrv1x/cLgkX2KY/VMYatR63SkSMNDfXVB/9gw8RKSA8sYW+DEIoI3jA
         LkBsrzdRu9YixOtqV6a7UPslMnEBUFbAw+q69MNKXvwtbKO/CJT4wM9Aguc+ySWwROuO
         YU4JJOkKOTivVrSkCF44xzdT3khJ/AaJlOz3qX/NkFCh+ewh2mA9+aks/GvLp9KHdsKv
         CJAawpokXddVJ/fKukyeNquc2kETDkBJsCgaVDa5GeKM19IonPeVJQkC+aOPjjP27Jdq
         g92g==
X-Gm-Message-State: AB4q+uE61jaIH55FyyW/EvoySY1MIEdnjZ1NXqESkMsYffe0PUcZhw8c
	jmiRK2MSNAnAMP8I4Y71j1FaYolKEdyYlMiO1mGZy223Kvdc+mL556xL
X-Gm-Gg: AZFdTZcF5EAUuZ6p8jyNtSL6oNqZaiWLlAaUh7+XLfl2eCsTfdvaS8hAwr+wO10hMD5
	IdXdzbDNtQf46EKM3bPBkHJgrSZfb3PVzvv2vALuAKR9ryht3oQNBDQSR8UvyHemTJrh/M4ntpp
	c59ZnupCPe88XPSJe/clVPAxTsDAy5wmLvmEltPjLivlHZfd8FYH9Djq79Np/eLj/RXrAZUtrxH
	ASB72kwiyRriUbOKWjviJEvFV8T1pqys8VybYaRkUTuaXmkoQAgddgN3mva+uRId5xLLLMABf4y
	m/WdEeLJlDtm7edjoGqJC0yOL+hWPlTEy8Qrim23mCsu1R6QnnLIi5G3E9Eh5Go20ajJCejsNSM
	GEaDj3IxJnSpDD5Qd6MXEeRscXuhu2c1znORwrHoZKILyaZCFZTVT2qw2omM/yRME+ZFJKsbhN5
	N/ayGoqldMfQipiZr6OKnddnCu3iMa394SSST2D0v/p4SvA83MtADybfuw5gwzA4tpdRhxhWI0L
	2wj5W/+J0hYKLY9WC2hAGghxEzvqmf+GSGDRvsro4XrgSEOfcDfQ6HNW82wqrHyl/PIwpe1ZIPW
	UFybtmdsEfZGFwDLSVJkIQGWp0ps2wVKlAdkhvdQg5tpKwmx2Zms5s1pHvd/232NELyhyY+hIw=
	=
X-Received: by 2002:a17:906:c14c:b0:c49:9231:5518 with SMTP id a640c23a62f3a-c55edda97e4mr102476566b.21.1797079748357;
        Sat, 12 Dec 2026 04:49:08 -0800 (PST)
Received: from localhost (ip-084-119-181-099.um24.pools.vodafone-ip.de. [84.119.181.99])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0950074sm189118566b.15.2026.12.12.04.49.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 04:49:07 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	=?utf-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>,
	Linus Walleij <linusw@kernel.org>,
	Jie Feng <hjf3108@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Lee Jones <lee@kernel.org>,
	Ray Jui <ray.jui@broadcom.com>,
	Scott Branden <scott.branden@broadcom.com>,
	Russell King <linux@armlinux.org.uk>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	bcm-kernel-feedback-list@broadcom.com,
	devicetree@vger.kernel.org,
	mfd@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 1/4] dt-bindings: mfd: brcm,twd: Add BCM47622
Date: Sat, 12 Dec 2026 13:48:57 +0100
Message-ID: <20261212124900.1492494-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210-loutish-brass-spoonbill-dfa9ea@quoll>
References: <20261209080629.24676-1-wafgo01@gmail.com> <20261209080629.24676-2-wafgo01@gmail.com> <20261210-loutish-brass-spoonbill-dfa9ea@quoll>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_044911_435952_BDC83008 
X-CRM114-Status: UNSURE (   9.36  )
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Krzysztof,

On Thu, Dec 10, 2026 at 09:16:52AM +0100, Krzysztof Kozlowski wrote:
> Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Thanks! But I will drop this patch in v4: Linus and William said the
watchdog is a separate block at 0x480, so there is no TWD node for
BCM47622 anymore.

Wadim

