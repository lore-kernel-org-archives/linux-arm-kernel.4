Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B89B9606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Sun,  6 Dec 2026 16:58:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pmlwFLXz;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=osgZ5lkq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=CnO8XGrxDY//EVqV+ZfHb5OjTjcK958OFTVTe94+40o=; b=pmlwFLXzrbPcCb
	ICXWJsXrHHsNsirO9yIWAOwwnDSR1HTd5gzq0jD4mdiPctBXYxHM/NNmpX/5QNLrHhYQlIsApe0mM
	IYphH4CLg1iqUhhWbI6Hu+tpDY7nJ6898oMVFwwQImnYkZVANfWFA1nraJCTbE/u7TCZEVOoHL+QZ
	D80pwb6sBoSRPjvVYxL4ER4aW59W6oyQzWRcB6QW+bHUxZ43eDvmMAZX+O9j2H3jzMC16CbkQC6+q
	nX6G8qy8snrDOpT4SY1UGBbR79sZXWOpSpTBnUJ1x8Ob6SR0SHg7eMtJwLoVkdbXcOJy3VSrxwajc
	KvvcHTN8xuVufBLXPqBA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaFYm-00000003p6h-3n9Z;
	Sun, 06 Dec 2026 16:58:00 +0000
Received: from mail-wr1-x430.google.com ([2a00:1450:4864:20::430])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaFYi-00000003p3L-47Sk
	for linux-arm-kernel@lists.infradead.org;
	Sun, 06 Dec 2026 16:58:00 +0000
Received: by mail-wr1-x430.google.com with SMTP id ffacd0b85a97d-4c8fef0a906so1510607f8f.1
        for <linux-arm-kernel@lists.infradead.org>; Sun, 06 Dec 2026 08:57:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796576275; x=1797181075; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CnO8XGrxDY//EVqV+ZfHb5OjTjcK958OFTVTe94+40o=;
        b=osgZ5lkq4DXZ6FBF+1dHOWU99/I13Tg+xTDhO4VyMTuwD9NggxBCKAl3EaZiueQVYA
         c9UhctWoQuKM7x9nF+u+v+GmPqc4Vlk4RdYKoJLpcY1zl6ns2BQoX2mqrj0rewRA4oaV
         9LsKAyC2xi2hq8lc+CV8PK37U3F6nvumLBBLM2sZn8HM/AwuCNI3A+VKW4x8o3Dw4FH+
         vtYyKJHgGWxnYsz1IBvuPOIuJfYpdRxk9zGUOq2ISsUXfSbPrXvnuCrsScfhmW5fc4cN
         /3uB64ZtXc8jGFYzRSLvSJ00RkxX1AGqi2D/Q0oDT/QGn1tTfHR58JXnrbIn7l9AYK9Y
         +alg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796576275; x=1797181075;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CnO8XGrxDY//EVqV+ZfHb5OjTjcK958OFTVTe94+40o=;
        b=dBgKAbf/WVqkWzWmx9o1JcAv4uFDmyRwflXVX6DtHOzuRKtZIjCYqiq9LCyGg5wDlW
         Bg4jaTJ6a3JK4kjN36EZMplmi8dwv1GqXKoK8Z6SBlAwLDCv0MKkeT/aNz8SoqFJo0wu
         2ETZnrk67TQMKnnqZY8nsQNU+bw+NkpJuSTiXRet2A7SCyZqSo/sOHh9w/rmG3Fa99Em
         u/2KTD7s/aMa4XLeeRu3Ts/sbh8g0+cd50aWokhosl1LmfJKvOt67OQve0uRClwNvLyG
         sH1REntqT5sqeFNCZofPWsY49eP+hHIf/gqDcsxcUWXx5fl/dhYRSJ1vHDK5wHHtHLU/
         +vjw==
X-Forwarded-Encrypted: i=1; AL+hErFS17O3AkwlVc9vxRwPtwM+rS+l4G8J8LvSHKO7gahwWbE5hz/aUw2Z9Z8NUOCsL6ydCzPEylDJRNKZP+E5r/P4@lists.infradead.org
X-Gm-Message-State: AB4q+uH/FGmv6nYHwPADdUn5BxlS7RqEP/VJFdLh/3p5SsKlJq8VGpG2
	FrvQpXAeAWWNw2UKq92cG1t9rr7w9SJtwwia/EtJ79RsGrsVvdUE6YdK
X-Gm-Gg: AZFdTZcNRTqEsMT6R+XA7yDNrpDYfxM3zN6BH8q7Fq5cnLm5m2ht3rZGlOFVFCBOItS
	zZm6b9/6iJzVgMLKU8mxOtE9Ybawr4D9RSi6mQehnwZbcB0BDGUuojLWJrCM+JdqsnreJawd0Jm
	1unT0+uLdYnziNPhkrcvu5Cne55g1Qhk67PhEgrQ4s05LSmelCVLmEmdC5RU02SloeBoFOXAsNA
	ZZlrKlXkvivOqv56r6L/4boI4P/jAvGBDDfrR8zqTnUm3rq1mj+x+7dXoYd3U8aUC/E1cjh5m4d
	vpQxrwhl/vGdduuA0/nxHmF9Wv8+kHJD3Qjshvo2SifxTpL34Hy7ziFISzzJkfP05bub25OJksW
	4z01lNwj5O1pGwbJ6npVv+Q2r/LEZZ3LgQjLP1XrKY3vAzpF0pdGhqzWC5DHWwewXgH5IPkqnYh
	AMqI7OP0f4dNXYSyUgHk5qak3AQTE93wyGR0aJgNV82P44/Mwp4JBWS+lrTXIaRdPdJI1FwODye
	cRXpI8P1z9f5QzG+diQiNAR4zI7QagwQwtbM3aCbkW07QjTGF19Xf5KdxQxSYtSpbvLQ6U4iEXr
	tqsPMBwoxJwCOlfbrWepn26voA==
X-Received: by 2002:a05:6000:45c1:b0:4a7:518f:bec2 with SMTP id ffacd0b85a97d-4d1e909aff5mr9039529f8f.28.1796576275054;
        Sun, 06 Dec 2026 08:57:55 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:a7a0:969:aa02:c198:7d11])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d2f5494205sm12053226f8f.6.2026.12.06.08.57.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 08:57:54 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: Jie Feng <hjf3108@gmail.com>
Cc: netdev@vger.kernel.org,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	=?utf-8?b?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>,
	Russell King <linux@armlinux.org.uk>,
	bcm-kernel-feedback-list@broadcom.com,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH net-next 0/2] Add Broadcom BCMBCA SYSTEMPORT driver
Date: Sun,  6 Dec 2026 17:57:50 +0100
Message-ID: <20261206165752.71177-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <CABOQOSVfr-ryxK4WW22Dpnj64DsoyxLeB5+=V1QMxsXLakwuZA@mail.gmail.com>
References: <20261204143652.386911-1-wafgo01@gmail.com> <CABOQOSVfr-ryxK4WW22Dpnj64DsoyxLeB5+=V1QMxsXLakwuZA@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_085757_050149_6A1BFA8A 
X-CRM114-Status: GOOD (  11.14  )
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Jie,

On Sun, 6 Dec 2026 at 15:26, Jie Feng <hjf3108@gmail.com> wrote:
> Vendor sources note this as systemport v2, but since there is no name
> collision with bcmsysport, I guess it can drop the v2 part and just
> use bcmbca_sysport.

Yes, I keep bcmbca_sysport.

> >   TOPCTRL flush instead. Is that acceptable for now?
> It might not be not fine with TX frames still in flight.

Right. In v2 the stop path first disables TX/RX in the UniMAC and pulses
the UniMAC reset, then waits until the TDMA is disabled and only after
this does the TOPCTRL flush. So there should be no frames in flight
anymore when we flush.

Thanks for the review,
Wadim

