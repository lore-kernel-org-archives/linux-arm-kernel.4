Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93AE2606A32E
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 12 Dec 2026 12:49:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bXFQF0k/;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SsSrixY7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=PiMmu/iWJeGbJV1p+i+iViMLeBZfMfM/E2/0mawbOlE=; b=bXFQF0k/RKKUro
	S4vtIH0eMh03+VGmKFEv65YK4ILYCjjmbouiLZqHepPRH6kb4aobu7aijDtn5plzBaJ+krgkvalGQ
	cbJZoPqB4ZFnZtbMmEtTXp5tznb5CGZ86b84YkrmvzMNKfmlEp3lT/cP63ELqJ6pebgd+WGE6iTcZ
	3MfAM1105HSxzpGbLKeeDsJiXCtaD12f/2QGbg3vKokP+ZAMnDJE+QhAxY26eB+RO7ay+E9nyXRD7
	v4mP9jiP+9IUr726+T6LYxj/TQrny7iC97idYA2/wkj32mV4/b1tvx55Ln2eNp/Fy6NxFAzjR9tOK
	xiLHDQaKpo4DLiNH1wyw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcMXb-000000034WM-3UUE;
	Sat, 12 Dec 2026 12:49:31 +0000
Received: from mail-ej1-x62c.google.com ([2a00:1450:4864:20::62c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcMXN-000000034TA-24i1
	for linux-arm-kernel@lists.infradead.org;
	Sat, 12 Dec 2026 12:49:19 +0000
Received: by mail-ej1-x62c.google.com with SMTP id a640c23a62f3a-c525b413cceso267422666b.1
        for <linux-arm-kernel@lists.infradead.org>; Sat, 12 Dec 2026 04:49:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797079756; x=1797684556; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=PiMmu/iWJeGbJV1p+i+iViMLeBZfMfM/E2/0mawbOlE=;
        b=SsSrixY7KYO4DOVwlKYUjI/kG2cwrTBrBzso0o/yt7tSdNdboFHU2ngp1mHa6u3pVe
         XK/btGNw6JmfUbuM6cOg/SkxXNx4eGUc/6Jw7I5eHq6KHQqTJAtN7M0BslPkmYaDXNLP
         a4xZ74xpofvv321yleVoL/WL9MG2bUYM/CF5IXyUCJTWMumHCMbyTmLZnp/Dlsf/Y+ej
         F/ltikmiYF9Jub2YC+sCtboH02zxiYwMSSYeY/PxymPP0X+O3vVr6jDtYy4rEXhe994K
         SfLOZI/UYP0+gENBOWq1C2saQba6dmwQLOEk9A87zdMmw6vgpsxwFqJH20nQ72nwIPVg
         TNzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797079756; x=1797684556;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PiMmu/iWJeGbJV1p+i+iViMLeBZfMfM/E2/0mawbOlE=;
        b=NWarAZbdHjZy6cwq1QcZA8q4qJeq9kYCPmBxCUB79/rJV6smDGla3abKPzkNeYpkGP
         KezeGLu61SOiAY1pbWSfqXkAFld0TtupZuO4J/P6aogigwIqXgm43tfh5tpFb8EPwSoP
         R/CUX1oMOaa12I3JlXKRSYcfhFErdQt/rdEMye2rM8MTdJq07OA/jebD+gObNPn+EdG1
         +eeQ43mAK18pqj/KG1F7U3/PNpq0FKUIHX2A1Tmh5v/pBQu8zS08dKf+nBS0bszfhDxW
         HWai2g6/lOcYzMTE8iEtb1xOP49xxoujFCBhF+SZLmT/w1f5miVfjUIEPmFMendAQL2I
         I0fQ==
X-Gm-Message-State: AB4q+uENXYig0br+d2WoJ1K2mjY7izA46kn71PW7cBlZcQGDd/tGfPKQ
	/N8irdRJB8xRea2rsb8pGnf+8aUhs64XP1OGs39imIUASe6MBnhNNzmE
X-Gm-Gg: AZFdTZfKiCxXv+Db7In2si5QGLuvkM23wFKv55gqTkNMUrhlAQwhVaN+0HCO/+s4f8s
	u1mSqDgwxF8ORZfR1tnuCiELQRoZLi52q1FZ09CW9uJzDsQhFlaHswI1u5D2J5pQ2Ce5CDupHLP
	OChLfc2JyUYNPMltJGHxb3Hb6slKX8ucNis9gclkR2NqOztjd4+1y7p1ve1r+5IFQtmS4y9jSgf
	3hCAJwdRQfOwAeEHAgM16Th54vvvUk6sqkNXO/zxxSosxVztlhuRteG7wh6h09vBymZc3v5aXAA
	0Hq3pDKQsLNktX1SnzrCFGxe3fyovfKhvaCshtw3KhyWVmyi8eM89vSOcq/vYAHmhAnGtJWpzZ9
	ERc/EHxRDKXWbWavSiUhswocI+wBvZz65Y4o73WiK5kB80EGdI2/EhK3c/rc3uT4cP0Dtl9ELGy
	nQGP9WHfua1ZfS7os9mjeS5iLgdk6mA5QnT/Vm2dB/WjAvl2f4MMu4zHhevdhsJ3cH6q5joKX+b
	Lzm+cmo4diuIFBUpfyEWfkU/CaAt1FhVL4w+MXyX/a4npcr0nQCGDA05Xo0dM3rmgHoc5BZnOqi
	CZqk19OMiQ+rqCtVASVPPwJjCw==
X-Received: by 2002:a17:907:c26:b0:c51:b3bf:14da with SMTP id a640c23a62f3a-c55edd7e120mr75504166b.39.1797079755480;
        Sat, 12 Dec 2026 04:49:15 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d094f9a2sm194804466b.20.2026.12.12.04.49.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 04:49:15 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-arm-kernel@lists.infradead.org,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Linus Walleij <linusw@kernel.org>,
	devicetree@vger.kernel.org,
	Rob Herring <robh@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Subject: Re: [PATCH v3 4/4] ARM: dts: broadcom: Add ASUS RT-AX56U
Date: Sat, 12 Dec 2026 13:49:12 +0100
Message-ID: <20261212124913.1492570-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <sashiko-outbox-258327@kernel.org>
References: <20261209080629.24676-1-wafgo01@gmail.com> <20261209080629.24676-5-wafgo01@gmail.com> <sashiko-outbox-258327@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_044917_686249_60779F20 
X-CRM114-Status: UNSURE (   7.15  )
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Does disabling /psci leave this board without any restart handler?

Without more patches, yes. Linus' patch "watchdog: bcm7038: Add a
restart callback" adds .restart to bcm7038_wdt and is applied in the
watchdog tree:

https://lore.kernel.org/linux-watchdog/20261015-genexis-xg6846-watchdog-reset-v1-1-9577d65223d5@kernel.org/

I wrote this in the cover letter and tested reboot with it.

Wadim

