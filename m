Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08A63606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Sun,  6 Dec 2026 07:01:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yXocUw2y;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a/vVYsQX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=VZRDWv/pNVjK6R+VIWTtV1XmfjXTyzI0K0KKy8w3pCU=; b=yXocUw2ytHprH3ujSgaJuYjkXh
	8aHON5DhFyzVbh6fWwMkFNFi+/J6tdMVBguyfBaBSezmnipcQbzaMjr9x9NpHnqGUQhMNw08faXSo
	/Kf3zJ4SBejIdT6RzO2/ox+0wRpUWJP/T1jFogYnkpOiG0g0Ted109hTrJKrzEJqWxgWpvVMINcvK
	hwaG0jKEVfK0R+YrCUc5mAdiQkM3hbkh5nkzTMTyKHd1j8HWbMvHBOLoqO/JVkNDDdjf6snZyf6N6
	aMUIpcAJpaT0A4kKS1L2kLbALqjmFCQjbakDehSBX6vT1AuRh0IQ5ViX7mmxB/ovWIbwNtLho+gHg
	Av7/A6Hg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa6Er-00000003LbP-2tiL;
	Sun, 06 Dec 2026 07:00:49 +0000
Received: from mail-ed1-x532.google.com ([2a00:1450:4864:20::532])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa6Eo-00000003LZb-0Ue4
	for linux-arm-kernel@lists.infradead.org;
	Sun, 06 Dec 2026 07:00:47 +0000
Received: by mail-ed1-x532.google.com with SMTP id 4fb4d7f45d1cf-6bc48670261so5346167a12.1
        for <linux-arm-kernel@lists.infradead.org>; Sat, 05 Dec 2026 23:00:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796540444; cv=none;
        d=google.com; s=arc-20260327;
        b=j7MxeFm0I02562wHS1mlE1tlTtvSlKEPZhKC3TJ+SrKBYiPWEY8ZHMmI/8uDozvBni
         BMUAnoK4BcdgelxZUVo2Mu/MxgqI4D67MaxXyqFCTJkZyS1bS7hNKsfUYyvUE7KWmiG1
         4ET95BC5ZhhsOcL26LoD/H6/eIbOcAvz0GjYNKuvfArqa1k0vJ3isHuxauEU3QKEmZMe
         4nyyKf8LzWCmPdZerztXhlGm47yE62b9D3Bw0+I6MTL5CqZ2jaaCqRzreIAdYiNzfbBP
         wlNTaytTMwfj+Fcvxb6lL3S288PM5gUySQSlzetouqSU6DyXWWr4guCOJR3bIULBj9i8
         wOFg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=VZRDWv/pNVjK6R+VIWTtV1XmfjXTyzI0K0KKy8w3pCU=;
        fh=4AHvs77bueiX1DsnimyBejdlAoo5TBfpGJv/Fzwwg14=;
        b=Jp56H63uPs4JN+54Ie/IrMLjgX8mWwFjyXUYm+RX/A+IOy64Y7eazzPqlXN2Z9eRXt
         Oy5U+G0eHVdo6U5Mr3NxrBb3MDthwgZVyBIoFnqYPeLDIEMC5rzVzW9hzdK70DFZx+w/
         XtM1ROF+iU2OHYjvmI/tj8JWQ8LWZ1Cvxe4fsh52rskltXGFHK41iW4ENJo/ijoWWI33
         0Wohw4qlCYC7wzwV0yuc4X/0uQ7m9wia+XSQnul0cYW5k36uGwmKjsY3yXyjzP8esq0z
         d+TeLnfZK8VahssaHLfBVw0fpd/dHZn3b1CeYEx4JCXZ8p0nF+YblFMDbq57z8K2mWZp
         /jDg==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796540444; x=1797145244; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VZRDWv/pNVjK6R+VIWTtV1XmfjXTyzI0K0KKy8w3pCU=;
        b=a/vVYsQXJTG13Cv9b5xO0w3RsQxUUr+hcgHl+U7DaVmPThU7WtAWWm1C6/IMsSn08Z
         le8ofIonFkvfgnfb8z/B8akleRNIzw/Xq9r2nffgiK10h32137L1VbodCiv1rGTb25O/
         jjl3PnMs0HNgY3AJIUqlZM3hS398iDe5OB1AK7dNtLOgLFLClF5x71yHm7g5rzs3EKsR
         52yjNp3WZBT4QJ2ZKb0Bo0M8CNN6f/T8hzlf7DbKXJI0XEp00s/velUsEhkwkEb1bsnz
         2uadj/oxBsP/QUB2Kb75OjIdHvEm3cczk2ddIOIbjc/wEsLfSsNjMuw8Nd24DGXt2EaX
         JoQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796540444; x=1797145244;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=VZRDWv/pNVjK6R+VIWTtV1XmfjXTyzI0K0KKy8w3pCU=;
        b=XeQpm2a/LEI4yks//23M+xGB0wD8UN1quXkhs+X+arYnJOl+q0e45HOVo37vsKsuqJ
         WeULsSY2V0wtpN+fc7FEcPptXpfMHBt7VJAK3mi0zCOYRHh9Q9z7WLMTph+Ewq4p/N1P
         KcZFuaBoFnuQNlnUH5lvrRRoaU7J3/QhL1uKS1Ch2KIrrdwB5rqtRZcqxXJ4yERYU4Rd
         sH/boT6cjL40nBLNmsVV+70172QEyh9MLms/kAuZY8aw26s+p7uALUoeE/gAkfK8gR6j
         kejGyeYbEDWI5a1njRZFCs74JiOSS/Mme2yVSZgI6TTFQPjBC/ZJMr6FJeueTHhVgjV3
         zM4Q==
X-Forwarded-Encrypted: i=1; AL+hErFoP7GSIu0HYDdHECqyD1JcD45Ux9QhET2Hw65yHI2CEuSIxlgJAProyAx4GWaGHu34ZyGHNN+1GLBwEKYHM82b@lists.infradead.org
X-Gm-Message-State: AB4q+uHXOu7L9xgh78AYfB/asyTLm6DDSmiEl1ww77a3UFyZlMRNsAS7
	MoqJnBuxC3F/beDUfNOxUcBlOx3aYMS+XjQXt/4yhowWtoDBGFatZoDyD/EN7EfzGwRKdauTwHa
	yYnAlas5j0Ypvnx5steGvf0ZWLOltnuA=
X-Gm-Gg: AZFdTZf6ccv0CYHGUcQNvTtfX3TnJ9u87GDilKgQCzHLPTHG6HTnWi4MZxptc+kW4zr
	i5MI2WK/2I2YUWVB4tu8ZbHiXk8RHz9r+ABrUH57f1OrnJ3pOwOIpGglAk23zPmp6poyicLgNZF
	gCnTQFOTRpa0QeB7hhGEqt8iUInWv4CPRSQd/BkYh8jCIco2qvaD3UofiVrtzRqmiCjNCKVK+md
	WbChJCpEavgQHTez7pEP66ObTPybSuvuGxqDejh0jI9BpITUFZ2mxEovVRAkgbFQ2jwZAxJe2ep
	Lm6/rzQ647vDmduKAT1bJzmG0ws37RejJ2eAYEfJZBNpZZfzuIERJvlFMIkXK0WS8tRs0mtiLem
	MjouFkZJldzWWmkOTv1gBLoV3823/SFvbZuk=
X-Received: by 2002:a17:906:9fd1:b0:c52:58b1:aae4 with SMTP id
 a640c23a62f3a-c5258b1ab7amr519571866b.21.1796540443456; Sat, 05 Dec 2026
 23:00:43 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261201-hwmon-da9091-v7-0-cfe7a426f645@gmail.com>
In-Reply-To: <20261201-hwmon-da9091-v7-0-cfe7a426f645@gmail.com>
From: Sander Speetjens <sander.speetjens@gmail.com>
Date: Sun, 6 Dec 2026 08:00:00 +0100
X-Gm-Features: Aa3M54rdb7MBrTK4f1CogygxdXq-0VsJTZ1fpuc735jcnrpDeqRbb4X4f2N5NTI
Message-ID: <CAAOJLPG=ryGbG-78Vxf=PeQmX3v2fGr1Hmr29iNn7oHyi0hjpg@mail.gmail.com>
Subject: Re: [PATCH v7 0/3] hwmon: add Raspberry Pi 5 PMIC driver
To: Florian Fainelli <florian.fainelli@broadcom.com>
Cc: Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, Stefan Wahren <wahrenst@gmx.net>, 
	Guenter Roeck <linux@roeck-us.net>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	linux-kernel@vger.kernel.org, linux-rpi-kernel@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, linux-hwmon@vger.kernel.org, 
	linux-doc@vger.kernel.org, Peter Robinson <pbrobinson@gmail.com>
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261205_230046_209960_387160EC 
X-CRM114-Status: GOOD (  10.81  )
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
X-Spam-Status: No, score=-8.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Florian,

 > This patch is making changes in a non-hwmon include file, so I can
 > not apply it, or at least not without an Acked-by: from a maintainer.
 > Assuming it will be applied through some other tree,
 > Acked-by: Guenter Roeck <linux@roeck-us.net>
Guenter has Acked the hwmon portions but noted that the series also
touches the non-hwmon raspberrypi-firmware header, so he prefers not
to take it without an Ack (or for it to go through another tree)

Stefan Wahren has already Reviewed-by the later patches (2/3 and 3/3).

The series is already based on your broadcom/stblinux tree. Would you
prefer to take the firmware property tag patch (and possibly the
whole series) into your tree? That seems the cleanest route.

Thanks,
Sander Speetjens

