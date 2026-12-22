Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4354606A333
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 11:03:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ocmuFYjV;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=O+/jvK7M
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-Id:Date:References:
	In-Reply-To:Cc:To:From:Subject:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=QUPjILivMUnKdPX/vmOdIG95Mb1k/U+agjqtkyw1pvA=; b=ocmuFYjVmr4+eU
	JOKSTHNatZlSRkSurcEhR5PqMO/aPZYoyv9sxNo/QsQ+niPomaDg9N4dPWSYWY6A7mSpM0AFf/+uB
	MXhkKZ6sKJ8nm3OtLVC3klsOtm6xi4UK6XvxRTI+QH64LNG2leSpXSIVA1Jqi5qYB88BFTUKTJLNy
	BS+/LkunbF66Jaw4viJkge9pHnb1nsOR6zBk+IXbL3LceJs+odhohvk9pJ0DLv+OfQ4ZSP4f3emit
	F+pGaC44E/sPUJqtyH/OyEHVZsHCMmWmwBkUDJsF9lbEBAZDs3e8wkJTG+ymwzwW3tGtbdQdBLbzZ
	Mo/Fzs+2lGcSwHiPRUyw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfxeI-0000000AT3v-0DKK;
	Tue, 22 Dec 2026 11:03:18 +0000
Received: from mail-wm1-x32e.google.com ([2a00:1450:4864:20::32e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfxeE-0000000AT39-1bND
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 11:03:16 +0000
Received: by mail-wm1-x32e.google.com with SMTP id 5b1f17b1804b1-4bc2a925194so5498225e9.3
        for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 03:03:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797937392; x=1798542192; darn=lists.infradead.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=QUPjILivMUnKdPX/vmOdIG95Mb1k/U+agjqtkyw1pvA=;
        b=O+/jvK7M/o/UejDEj2HdvZOiBkw/UX95ilCcI3gRLqyaVfc5DU79BTmg1DbGqccy8O
         1ugaa2s/uDUbJoSh4XH3ftPWSJ3v8yYk61JX3ubKf8ijsZLtbJWkFwk24qXuHssWAjtc
         +F/D11pyPJlSYOF4Q28i9NzkvNATD2HGfAZ5mvurO6M69w5LrAnzodvhM2k/Ilm3lXyA
         BHHq3W6myFAIc1hu29OwVqcAqgmx+2yjcKnIsAVZx90H5UQK8/g53Ul3ETMACns06+GM
         9StE9VAHBAopD264hS9hKLffmj/cVO26X5DRpD/iwTQIvjOm5aC3HoKs4Wv6FJDy+zVA
         4hBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797937392; x=1798542192;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QUPjILivMUnKdPX/vmOdIG95Mb1k/U+agjqtkyw1pvA=;
        b=wgl/qKxzOEOYTlfU1L5Dk6kw1kk7mZ3RfWd2mcX443R98WZdl0QAXz0xUdxG937noJ
         TisFF+/gZAQNfSUDiRdV7UkmKAnxTQoqdCopBIOhCmq24T/NwtjV0b2qqlP3NzGRb/ux
         AFZiOPhJ2rC5oclqxzmO5iCxqR2R8EneRm0P4XeTgf0iASV2/ohtiCSzYKWZUMD3KFI3
         vU8HuXHUkLleNC8WywwK9KMyw92FWt5zXrFZwOOiaYShGoQ6hlkpRAxw9kKNrZZCcpv0
         8p7Z1INfchzyzlLO6OQh7lDg5L7ae/Uo5xYfYmKS+AEknq9CYDyFvb/pTkIjI8a01+DH
         AKAg==
X-Forwarded-Encrypted: i=1; AL+hErGSGxMzo9kapjO8TPlgBxvWUgEPGlEJGdDeg5NwoflcVbYN+f9n4v4qOTpxo6nGOLi73aQp5LN0tLe/CpZSTCaJ@lists.infradead.org
X-Gm-Message-State: AB4q+uHAhbMAvQLLrit85qyauYqu2aLmgZiFinano/G5IjIiz2SIRmQg
	X5JawWzIKJhP7Ly7q/hveHlUlA0HhMc65VO2r6Rqk5xOSFU33y5pKSPMjAhkiYpHA4A=
X-Gm-Gg: AZFdTZex1KiQPTvZmwUHfEgKkcl98CX8F4aKfvSFGXwDA4yYhHsj4eMtEzsDJXrtLgB
	4V7HX69i9GYCEa4Rqvde8VVAHUSGmqM2H0CG+sQE81nWQjbrCnZCxlITwY/ti2ncBb0rvlvuzsi
	sC8Nkk7By1fcsI0FiJrvFUnYo8rH0GVsLCPNHiXnGzTV7IbK7tqWxgM3IZ3t5R2Kp2EQX0jmJB3
	Y63z1LtyM3xB0GXhf9QIAUYm22ksLCgZX8AJQ2gTBlqWb22+VY6qijUDn+IEYxGcvG6nbFU3xoV
	2NIUNZJsvdn1GSBfGWOb10Fyzu/p0GESEYxilxQRLVAb4w/IUjWas2pbIbhNOiiQcpowVSYOzXS
	UQP15M3HdQ88jzIJB0UVkpPhisNhttwdzJiW9Otipowytv7fD6CMSwsMLkEDreUNRSloDdNZBn7
	FcuOx0DwTBL7jMBmE1PtKuIbvISkO9wZRPcs2XL/uwfWYogvGcqhgpBVe2aiatyQTvUOmoMC05i
	N1IU61NnvWhJrJvF6PblUgyBOjmv9xGuJFMhiTt2u7uARzVt1Co6ZauzJlAcHqdji27QStT/XJX
	N3AJYLWQwEN38U8dDtYDAqEQV4QEUDbNB6sit9i3GuRJy8k=
X-Received: by 2002:a05:600c:1989:b0:4bd:b2e4:98a1 with SMTP id 5b1f17b1804b1-4bdcf8aae73mr27633735e9.14.1797937389364;
        Tue, 22 Dec 2026 03:03:09 -0800 (PST)
Received: from [127.0.1.1] ([151.42.79.162])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda4aee05fsm217394625e9.4.2026.12.22.03.03.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 03:03:08 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH] rtc: meson-vrtc: arm the wake-up alarm at power-off
From: Valerio Setti <vsetti@baylibre.com>
To: Jerome Brunet <jbrunet@baylibre.com>
Cc: Alexandre Belloni <alexandre.belloni@bootlin.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 linux-rtc@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-amlogic@lists.infradead.org
In-Reply-To: <20261217-amlogic-shutdown-rtc-v1-1-da21eb89012b@baylibre.com>
References: <20261217-amlogic-shutdown-rtc-v1-1-da21eb89012b@baylibre.com>
Date: Tue, 22 Dec 2026 12:02:57 +0100
Message-Id: <179793737771.1530479.1791821394081983382.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=635; i=vsetti@baylibre.com;
 h=from:subject:message-id; bh=HLkcaL8fl6EF1GX1mh+HVIhM+w3CChipYRyz4nYpvAM=;
 b=kA0DAAoW3kuTbdE6AQAByyZiAGsqWOmjkEgSUjlKn1PKzB2mWcXX/ijwKyep+85+/98Itt6wR
 Yh1BAAWCgAdFiEEBJfe+3B1JuEzYMlw3kuTbdE6AQAFAmsqWOkACgkQ3kuTbdE6AQAE8gEAzfIB
 bqf52ItnMixjzHfFviK4XvzzzvCZn3pZY6CwaxMBAJqYkmVoiHyslydON3tZo3dfSzrTkrjUpQE
 zhQZxjKQG
X-Developer-Key: i=vsetti@baylibre.com; a=openpgp;
 fpr=0497DEFB707526E13360C970DE4B936DD13A0100
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_030314_889147_376DF88D 
X-CRM114-Status: GOOD (  11.06  )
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
X-Spam-Status: No, score=-15.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> The firmware of Amlogic's system control processor wakes the system the
> number of seconds in AO_DEBUG_REG2 after it goes down. The driver writes
> it at suspend only, so an alarm set before a power-off, such as with
> "rtcwake -m off", never powers the system back on.
> 
> Arm the alarm in the shutdown callback as well, at power-off only: on
> reboot, the register would keep an alarm for the next power-off.
> 
> Signed-off-by: Jerome Brunet <jbrunet@baylibre.com>
>

Tested on an OdroidC2 (GXBB) board and it works fine.

Tested-by: Valerio Setti <vsetti@baylibre.com>

-- 
Valerio Setti <vsetti@baylibre.com>

